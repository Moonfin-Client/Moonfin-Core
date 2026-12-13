import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_row_source.dart';
import 'package:moonfin/ui/screens/home/home_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _MockArbiter extends Mock implements PlaybackArbiter {}

class _MockThemeMusic extends Mock implements ThemeMusicService {}

class _MockScreensaver extends Mock implements ScreensaverController {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

class _Rows extends ChangeNotifier implements HomeRowSource {
  _Rows(this.rows, this.imageApi);

  @override
  final List<HomeRow> rows;
  final ImageApi imageApi;

  @override
  bool get isLoading => false;
  @override
  bool get hasDeferredSections => false;
  @override
  void loadSectionsNear(Iterable<HomeRow> nearRows) {}
  @override
  Future<void> refresh({
    bool preserveExisting = true,
    bool newMediaBar = false,
  }) async {}
  @override
  Future<void> loadMoreForRow(int rowIndex) async {}
  @override
  ImageApi imageApiForServer(String serverId) => imageApi;
}

AggregatedItem _movie(String id) => AggregatedItem(
  id: id,
  serverId: 'server',
  rawData: {'Id': id, 'Name': 'Movie $id', 'Type': 'Movie'},
);

HomeRow _row(String id, String title) => HomeRow(
  id: id,
  title: title,
  rowType: HomeRowType.pluginDynamic,
  items: [for (var i = 0; i < 4; i++) _movie('$id-$i')],
);

void main() {
  late UserPreferences prefs;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    final playback = _MockPlaybackManager();
    when(() => playback.state).thenReturn(PlayerState());
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
    GetIt.instance.registerSingleton<PlaybackArbiter>(_MockArbiter());
    GetIt.instance.registerSingleton<ThemeMusicService>(_MockThemeMusic());
    GetIt.instance.registerSingleton<ScreensaverController>(_MockScreensaver());
    final itemsApi = _MockItemsApi();
    when(
      () => itemsApi.getItem(any(), fields: any(named: 'fields')),
    ).thenThrow(Exception('offline'));
    final client = _MockClient();
    when(() => client.itemsApi).thenReturn(itemsApi);
    final factory = _MockClientFactory();
    when(() => factory.getClientIfExists(any())).thenReturn(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    PlatformDetection.setTvMode(true);
  });

  tearDown(() async {
    PlatformDetection.setTvMode(false);
    await GetIt.instance.reset();
  });

  Future<void> pumpRows(
    WidgetTester tester,
    List<HomeRow> rows, {
    double height = 1080,
  }) async {
    tester.view.physicalSize = Size(1920, height);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final source = _Rows(rows, _MockImageApi());
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: HomeRowList(
                    viewModel: source,
                    mediaBarViewModel: null,
                    prefs: prefs,
                    selectedItemNotifier: ValueNotifier(null),
                    onItemSelected: (_, {preserveBackground = false}) {},
                    isHoverPausedNotifier: ValueNotifier(false),
                    isScrolledToTopNotifier: ValueNotifier(true),
                    autofocusFirstRow: true,
                  ),
                ),
              ],
            ),
          ),
        ),
        GoRoute(
          path: '/item/:id',
          builder: (_, state) => Text('opened ${state.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>).first,
        )
        .requestFocusAt(0);
    await tester.pump(const Duration(milliseconds: 600));
  }

  final genre = _row('pluginDynamic:genres:server:home:genre-3', 'Genre');
  final christmas = _row(
    'pluginDynamic:collections:server:home:box-7',
    'Christmas',
  );

  final christmasToo = _row(
    'pluginDynamic:collections:server:home:box-8',
    'Holidays',
  );

  bool headerFocused() =>
      FocusManager.instance.primaryFocus?.debugLabel?.startsWith(
        'homeRowSeeAll:',
      ) ??
      false;

  LockedFocusRowState<AggregatedItem> rowState(WidgetTester tester, int i) =>
      tester.state<LockedFocusRowState<AggregatedItem>>(
        find.byType(LockedFocusRow<AggregatedItem>).at(i),
      );

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump(const Duration(milliseconds: 600));
  }

  testWidgets('a collection row shows See All in its header and a plain row '
      'does not', (tester) async {
    await pumpRows(tester, [
      _row('pluginDynamic:genres:server:home:genre-3', 'Genre'),
      _row('pluginDynamic:collections:server:home:box-7', 'Christmas'),
    ]);
    expect(find.text('See All'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Focus &&
            (w.focusNode?.debugLabel?.startsWith('homeRowSeeAll:') ?? false),
      ),
      findsOneWidget,
    );
    // The button leaves the header as tall as a row's without one.
    double titleToCards(String title, int row) =>
        tester.getRect(find.byType(LockedFocusRow<AggregatedItem>).at(row)).top -
        tester.getRect(find.text(title)).top;
    expect(
      titleToCards('Christmas', 1),
      moreOrLessEquals(titleToCards('Genre', 0), epsilon: 0.01),
    );
    // The title keeps its room beside the button.
    final title = tester.getRect(find.text('Christmas'));
    expect(title.width, greaterThan(0));
    expect(
      tester.getRect(find.text('See All')).left,
      greaterThan(title.right),
    );
  });

  testWidgets('a pinned playlist row gets See All too', (tester) async {
    await pumpRows(tester, [
      _row('pluginDynamic:playlists:server:playlist:pl-1', 'Watchlist'),
    ]);
    expect(find.text('See All'), findsOneWidget);
  });

  testWidgets('Up from the first card stops at See All, then leaves the row',
      (tester) async {
    await pumpRows(tester, [genre, christmas]);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(rowState(tester, 1).hasFocusedItem, isTrue);

    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(headerFocused(), isTrue);

    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(headerFocused(), isFalse);
    expect(rowState(tester, 1).hasFocusedItem, isTrue);
    expect(rowState(tester, 1).focusedIndex, 0);

    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(headerFocused(), isFalse);
    expect(rowState(tester, 0).hasFocusedItem, isTrue);
  });

  testWidgets('Up from a later card leaves the row directly', (tester) async {
    await pumpRows(tester, [genre, christmas]);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(rowState(tester, 1).focusedIndex, 1);

    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(headerFocused(), isFalse);
    expect(rowState(tester, 0).hasFocusedItem, isTrue);
  });

  testWidgets('Select on See All opens the collection', (tester) async {
    await pumpRows(tester, [genre, christmas]);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(headerFocused(), isTrue);

    await press(tester, LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(find.text('opened box-7'), findsOneWidget);
  });

  testWidgets('a held Up passes the header on its way up', (tester) async {
    await pumpRows(tester, [genre, christmas, christmasToo], height: 2400);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(rowState(tester, 2).hasFocusedItem, isTrue);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 50));
    expect(headerFocused(), isTrue);
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 600));
    expect(headerFocused(), isFalse);
    expect(rowState(tester, 0).hasFocusedItem, isTrue);
  });

  testWidgets('tapping the row title opens the collection', (tester) async {
    await pumpRows(tester, [genre, christmas]);
    await tester.tap(find.text('Christmas'));
    await tester.pumpAndSettle();
    expect(find.text('opened box-7'), findsOneWidget);
  });

  testWidgets('tapping See All opens the collection', (tester) async {
    await pumpRows(tester, [genre, christmas]);
    await tester.tap(find.text('See All'));
    await tester.pumpAndSettle();
    expect(find.text('opened box-7'), findsOneWidget);
  });
}
