import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show LibraryScrollDirection, NavbarPosition;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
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

const _total = 200;

/// [_total] movies, served a page at a time.
class _MoviesItemsApi extends Fake implements ItemsApi {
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
    final start = invocation.namedArguments[#startIndex] as int? ?? 0;
    final limit = invocation.namedArguments[#limit] as int? ?? _total;
    return Future.value({
      'Items': [
        for (var i = start; i < _total && i < start + limit; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'UserData': const {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': _total,
    });
  }
}

int _number(MediaCard card) =>
    int.parse(card.posterBadgeItemId!.substring('movie-'.length));

void main() {
  late UserPreferences prefs;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.itemsApi).thenReturn(_MoviesItemsApi());
    when(() => client.imageApi).thenReturn(_MockImageApi());
    final factory = _MockClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _MockPluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    GetIt.instance
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<MdbListRepository>(
        MdbListRepository(client, TmdbRepository(client)),
      )
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<BackgroundService>(_FakeBackgroundService());
  });

  tearDown(tearDownBottomNav);

  Finder cards() => find.descendant(
    of: find.byType(CustomScrollView),
    matching: find.byType(MediaCard),
  );

  Rect viewport(WidgetTester tester) =>
      tester.getRect(find.byType(CustomScrollView));

  MediaCard? focusedCard(WidgetTester tester) => tester
      .widgetList<MediaCard>(cards())
      .where((card) => card.focusNode?.hasPrimaryFocus ?? false)
      .firstOrNull;

  int focused(WidgetTester tester) {
    final card = focusedCard(tester);
    expect(
      card,
      isNotNull,
      reason: 'a card holds focus, not ${FocusManager.instance.primaryFocus}',
    );
    return _number(card!);
  }

  /// Numbers of the cards with any part on screen.
  Set<int> onScreen(WidgetTester tester) => {
    for (final element in cards().evaluate())
      if (tester
          .getRect(find.byWidget(element.widget))
          .deflate(1)
          .overlaps(viewport(tester)))
        _number(element.widget as MediaCard),
  };

  Future<void> pumpLibrary(
    WidgetTester tester,
    LibraryScrollDirection direction,
    double scale,
  ) async {
    useTvView(tester);
    tester.view.physicalSize = const Size(960, 540) * scale;
    await prefs.set(UserPreferences.libraryScrollDirection('lib-1'), direction);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: tvAppBuilder,
        home: const LibraryBrowseScreen(libraryId: 'lib-1'),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await settleFocus(tester);
    tester
        .widgetList<MediaCard>(cards())
        .firstWhere((card) => _number(card) == 1)
        .focusNode!
        .requestFocus();
    await settleFocus(tester);
    expect(focused(tester), 1);
  }

  Future<void> settlePage(WidgetTester tester) async {
    await settleFocus(tester);
    // Cards new to the screen build a few a frame.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
  }

  for (final direction in LibraryScrollDirection.values) {
    for (final scale in [1.0, 2.0]) {
      final name = '${direction.name} at ${scale}x';

      testWidgets('$name pages to the end and back with nothing unseen', (
        tester,
      ) async {
        await pumpLibrary(tester, direction, scale);
        for (final (key, step) in [
          (LogicalKeyboardKey.mediaFastForward, 1),
          (LogicalKeyboardKey.mediaRewind, -1),
        ]) {
          final seen = onScreen(tester);
          var stuck = 0;
          for (var press = 0; press < 150 && stuck < 3; press++) {
            final from = focused(tester);
            await tester.sendKeyEvent(key);
            await settlePage(tester);
            final now = focused(tester);
            stuck = now == from ? stuck + 1 : 0;
            expect((now - from) * step, greaterThanOrEqualTo(0));
            seen.addAll(onScreen(tester));
            final rect = tester.getRect(find.byWidget(focusedCard(tester)!));
            expect(
              viewport(tester).inflate(1).contains(rect.topLeft) &&
                  viewport(tester).inflate(1).contains(rect.bottomRight),
              isTrue,
              reason: 'card $now at $rect is whole in ${viewport(tester)}',
            );
          }
          expect(seen.length, _total, reason: 'every card came on screen');
          if (step < 0) expect(focused(tester), 1);
        }
      });

      testWidgets('$name keeps focus on a card while the key is held', (
        tester,
      ) async {
        await pumpLibrary(tester, direction, scale);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.mediaFastForward);
        var last = 1;
        for (var repeat = 0; repeat < 12; repeat++) {
          // Android repeats a held key about every 50 ms.
          for (var frame = 0; frame < 3; frame++) {
            await tester.pump(const Duration(milliseconds: 16));
          }
          await tester.sendKeyRepeatEvent(LogicalKeyboardKey.mediaFastForward);
          final card = focusedCard(tester);
          if (card != null) {
            expect(_number(card), greaterThanOrEqualTo(last));
            last = _number(card);
          }
        }
        await tester.sendKeyUpEvent(LogicalKeyboardKey.mediaFastForward);
        await settlePage(tester);
        debugPrint('$name held to ${focused(tester)}');
        expect(focused(tester), greaterThanOrEqualTo(last));
        expect(focused(tester), greaterThan(40));
      });
    }
  }
}
