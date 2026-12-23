import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show LibraryStyle, NavbarPosition;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/focus/grid_focus_node_mixin.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _MoviesItemsApi extends Fake implements ItemsApi {
  _MoviesItemsApi(this.count);

  final int count;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      return Future.value(const {
        'Id': 'lib-1',
        'Name': 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': 'movies',
      });
    }
    return Future.value({
      'Items': [
        for (var i = 0; i < count; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': 2000 + i,
            'UserData': {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': count,
    });
  }
}

const _itemCount = 24;

class _SpyTraversalPolicy extends ReadingOrderTraversalPolicy {
  final List<String?> invalidatedWhileFocused = [];

  @override
  void invalidateScopeData(FocusScopeNode node) {
    invalidatedWhileFocused.add(FocusManager.instance.primaryFocus?.debugLabel);
    super.invalidateScopeData(node);
  }
}

Future<int> _pumpTvLibraryBrowse(
  WidgetTester tester, {
  _SpyTraversalPolicy? policy,
}) async {
  PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  PlatformDetection.setTvMode(true);
  addTearDown(() => PlatformDetection.setTvMode(false));

  tester.view.physicalSize = const Size(1920, 1080);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
  final router = GoRouter(
    initialLocation: '/library',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const SizedBox.shrink(),
        routes: [
          GoRoute(
            path: 'library',
            builder: (_, _) {
              const screen = LibraryBrowseScreen(libraryId: 'lib-1');
              return policy == null
                  ? screen
                  : FocusTraversalGroup(policy: policy, child: screen);
            },
          ),
        ],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(body: Text(state.uri.toString())),
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: tvAppBuilder,
      routerConfig: router,
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);

  final sliverGrid = tester.widget<SliverGrid>(find.byType(SliverGrid).first);
  final delegate =
      sliverGrid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
  final cols = delegate.crossAxisCount;
  expect(cols, greaterThanOrEqualTo(3));
  expect(_itemCount, greaterThanOrEqualTo(cols * 2));
  return cols;
}

FocusNode _gridCardNode(int index) {
  final label = 'grid_item:$index';
  return FocusManager.instance.rootScope.traversalDescendants.firstWhere(
    (node) => node.debugLabel == label,
    orElse: () => fail('Could not find focus node with debugLabel "$label"'),
  );
}

int? _focusedGridIndex() {
  final label = FocusManager.instance.primaryFocus?.debugLabel;
  if (label == null || !label.startsWith('grid_item:')) return null;
  return int.tryParse(label.substring('grid_item:'.length));
}

Future<void> _focusGridCard(WidgetTester tester, int index) async {
  _gridCardNode(index).requestFocus();
  await settleFocus(tester);
  expect(_focusedGridIndex(), index);
}

Future<void> _pressArrow(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await settleFocus(tester);
}

void main() {
  group('LibraryBrowseScreen TV D-pad directional focus', () {
    late UserPreferences prefs;

    setUp(() async {
      prefs = (await setUpBottomNav()).prefs;
      await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      await prefs.set(UserPreferences.libraryStyle, LibraryStyle.classic);

      final client = _MockClient();
      when(() => client.baseUrl).thenReturn('http://server');
      when(() => client.userId).thenReturn('user-1');
      when(() => client.serverType).thenReturn(ServerType.jellyfin);
      when(() => client.itemsApi).thenReturn(_MoviesItemsApi(_itemCount));
      when(() => client.imageApi).thenReturn(_MockImageApi());

      final factory = _MockClientFactory();
      when(() => factory.clientForServerOrActive(any())).thenReturn(client);

      final plugin = _MockPluginSync();
      when(() => plugin.seerrAvailable).thenReturn(false);
      when(() => plugin.pluginAvailable).thenReturn(false);
      when(() => plugin.calendarAvailable).thenReturn(false);

      final tmdb = TmdbRepository(client);
      GetIt.instance
        ..unregister<PluginSyncService>()
        ..registerSingleton<PluginSyncService>(plugin)
        ..unregister<MediaServerClientFactory>()
        ..registerSingleton<MediaServerClientFactory>(factory)
        ..registerSingleton<MediaServerClient>(client)
        ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
        ..registerSingleton<RowDataSource>(RowDataSource(client))
        ..registerSingleton<BackgroundService>(_FakeBackgroundService());
    });

    tearDown(tearDownBottomNav);

    testWidgets('Left -> Down -> Right stays in row 2 instead of jumping to row 1', (
      tester,
    ) async {
      final policy = _SpyTraversalPolicy();
      final cols = await _pumpTvLibraryBrowse(tester, policy: policy);

      // Start at row 1 (0-indexed row 0), column 1.
      const startIndex = 1;
      await _focusGridCard(tester, startIndex);

      // Left -> row 1, column 0.
      await _pressArrow(tester, LogicalKeyboardKey.arrowLeft);
      expect(_focusedGridIndex(), 0);
      policy.invalidatedWhileFocused.clear();

      // Down -> row 2, column 0 (must invalidate directional history before
      // shifting focus so Flutter < 3.50 does not retain row-1 history).
      await _pressArrow(tester, LogicalKeyboardKey.arrowDown);
      expect(_focusedGridIndex(), cols);
      expect(
        policy.invalidatedWhileFocused,
        contains('grid_item:0'),
        reason:
            'TV Down must explicitly invalidate scope traversal data while '
            'leaving grid_item:0 instead of relying on Flutter 3.50+ '
            '_handleFocusChanged',
      );

      // Right -> MUST move to row 2, column 1 (not jump back up to index 1).
      await _pressArrow(tester, LogicalKeyboardKey.arrowRight);
      expect(
        _focusedGridIndex(),
        cols + 1,
        reason:
            'After Left -> Down -> Right, focus must move to row 2 col 1 '
            '(index ${cols + 1}), not jump diagonally back to row 1 col 1 '
            '(index $startIndex). Focused: '
            '${FocusManager.instance.primaryFocus?.debugLabel}',
      );
    });

    testWidgets('Right -> Down -> Left stays in row 2 instead of jumping to row 1', (
      tester,
    ) async {
      final cols = await _pumpTvLibraryBrowse(tester);

      // Start at row 1 (0-indexed row 0), column 0.
      const startIndex = 0;
      await _focusGridCard(tester, startIndex);

      // Right -> row 1, column 1.
      await _pressArrow(tester, LogicalKeyboardKey.arrowRight);
      expect(_focusedGridIndex(), 1);

      // Down -> row 2, column 1.
      await _pressArrow(tester, LogicalKeyboardKey.arrowDown);
      expect(_focusedGridIndex(), cols + 1);

      // Left -> MUST move to row 2, column 0 (not jump back up to index 0).
      await _pressArrow(tester, LogicalKeyboardKey.arrowLeft);
      expect(
        _focusedGridIndex(),
        cols,
        reason:
            'After Right -> Down -> Left, focus must move to row 2 col 0 '
            '(index $cols), not jump diagonally back to row 1 col 0 '
            '(index $startIndex). Focused: '
            '${FocusManager.instance.primaryFocus?.debugLabel}',
      );
    });

    testWidgets('Left -> Down -> Left stays in row 2 instead of jumping to row 1', (
      tester,
    ) async {
      final cols = await _pumpTvLibraryBrowse(tester);

      // Start at row 1 (0-indexed row 0), column 2.
      const startIndex = 2;
      await _focusGridCard(tester, startIndex);

      // Left -> row 1, column 1.
      await _pressArrow(tester, LogicalKeyboardKey.arrowLeft);
      expect(_focusedGridIndex(), 1);

      // Down -> row 2, column 1.
      await _pressArrow(tester, LogicalKeyboardKey.arrowDown);
      expect(_focusedGridIndex(), cols + 1);

      // Left -> MUST move to row 2, column 0 (not jump back up to row 1).
      await _pressArrow(tester, LogicalKeyboardKey.arrowLeft);
      expect(
        _focusedGridIndex(),
        cols,
        reason:
            'After Left -> Down -> Left, focus must move to row 2 col 0 '
            '(index $cols), not jump back up to row 1. Focused: '
            '${FocusManager.instance.primaryFocus?.debugLabel}',
      );
    });

    testWidgets('Left -> Up -> Right invalidates history and stays in row 1', (
      tester,
    ) async {
      final policy = _SpyTraversalPolicy();
      final cols = await _pumpTvLibraryBrowse(tester, policy: policy);

      // Start at row 2 (0-indexed row 1), column 1.
      final startIndex = cols + 1;
      await _focusGridCard(tester, startIndex);

      // Left -> row 2, column 0.
      await _pressArrow(tester, LogicalKeyboardKey.arrowLeft);
      expect(_focusedGridIndex(), cols);
      policy.invalidatedWhileFocused.clear();

      // Up -> row 1, column 0 (must invalidate directional history before
      // shifting focus).
      await _pressArrow(tester, LogicalKeyboardKey.arrowUp);
      expect(_focusedGridIndex(), 0);
      expect(
        policy.invalidatedWhileFocused,
        contains('grid_item:$cols'),
        reason:
            'TV Up must explicitly invalidate scope traversal data while '
            'leaving grid_item:$cols',
      );

      // Right -> MUST move to row 1, column 1 (not jump back down to row 2).
      await _pressArrow(tester, LogicalKeyboardKey.arrowRight);
      expect(_focusedGridIndex(), 1);
    });
  });

  testWidgets(
    'requestFocusClearingTraversalHistory invalidates both FocusTraversalGroups sharing one FocusScope',
    (tester) async {
      final sourcePolicy = _SpyTraversalPolicy();
      final targetPolicy = _SpyTraversalPolicy();
      final sourceNode = FocusNode(debugLabel: 'source');
      final targetNode = FocusNode(debugLabel: 'target');
      addTearDown(sourceNode.dispose);
      addTearDown(targetNode.dispose);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: FocusScope(
            child: Row(
              children: [
                FocusTraversalGroup(
                  policy: sourcePolicy,
                  child: Focus(
                    focusNode: sourceNode,
                    child: const SizedBox(width: 40, height: 40),
                  ),
                ),
                FocusTraversalGroup(
                  policy: targetPolicy,
                  child: Focus(
                    focusNode: targetNode,
                    child: const SizedBox(width: 40, height: 40),
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      sourceNode.requestFocus();
      await tester.pump();
      expect(FocusManager.instance.primaryFocus, sourceNode);
      sourcePolicy.invalidatedWhileFocused.clear();
      targetPolicy.invalidatedWhileFocused.clear();

      requestFocusClearingTraversalHistory(targetNode);
      await tester.pump();

      expect(FocusManager.instance.primaryFocus, targetNode);
      expect(sourcePolicy.invalidatedWhileFocused, contains('source'));
      expect(targetPolicy.invalidatedWhileFocused, contains('source'));
    },
  );

  testWidgets(
    'requestFocusClearingTraversalHistory skips invalidation when target cannot take focus',
    (tester) async {
      final policy = _SpyTraversalPolicy();
      final sourceNode = FocusNode(debugLabel: 'source');
      final disabledNode = FocusNode(
        debugLabel: 'disabled',
        canRequestFocus: false,
      );
      addTearDown(sourceNode.dispose);
      addTearDown(disabledNode.dispose);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: FocusScope(
            child: FocusTraversalGroup(
              policy: policy,
              child: Row(
                children: [
                  Focus(
                    focusNode: sourceNode,
                    child: const SizedBox(width: 40, height: 40),
                  ),
                  Focus(
                    focusNode: disabledNode,
                    canRequestFocus: false,
                    child: const SizedBox(width: 40, height: 40),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      sourceNode.requestFocus();
      await tester.pump();
      expect(FocusManager.instance.primaryFocus, sourceNode);
      policy.invalidatedWhileFocused.clear();

      requestFocusClearingTraversalHistory(disabledNode);
      await tester.pump();

      expect(FocusManager.instance.primaryFocus, sourceNode);
      expect(policy.invalidatedWhileFocused, isEmpty);
    },
  );
}
