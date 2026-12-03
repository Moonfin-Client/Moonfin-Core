import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_rows.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle, RecommendationSystemSource;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_phone_episodes.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_series.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_tabs.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _Client extends Mock implements MediaServerClient {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _PlaybackApi extends Mock implements PlaybackApi {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _PluginSync extends Mock implements PluginSyncService {}

class _ItemsApi extends Mock implements ItemsApi {
  final pending = <String, Completer<Map<String, dynamic>>>{};
  int perSeason = 2;

  /// Seasons 4 and up, and a Specials season, with no episodes loaded.
  int extraSeasons = 0;

  /// A collection's members, for every `getItems` the page makes.
  List<Map<String, dynamic>>? members;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final members = this.members;
    if (invocation.memberName == #getItems && members != null) {
      return Future.value(<String, dynamic>{
        'Items': members,
        'TotalRecordCount': members.length,
      });
    }
    return super.noSuchMethod(invocation);
  }

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) => (pending[itemId] = Completer<Map<String, dynamic>>()).future;

  @override
  Future<Map<String, dynamic>> getSimilarItems(
    String itemId, {
    int? limit,
    String? bypass,
  }) async => {
    'Items': [
      for (var i = 0; i < 12; i++)
        {'Id': 'like-$i', 'Name': 'Like $i', 'Type': 'Series'},
    ],
  };

  @override
  Future<Map<String, dynamic>> getSeasons(
    String seriesId, {
    String? fields,
  }) async => {
    'Items': [
      for (final n in [1, 2])
        {
          'Id': 'season-$n',
          'Name': 'Season $n',
          'Type': 'Season',
          'IndexNumber': n,
          'ChildCount': perSeason,
          'SeriesId': 'show',
        },
      {
        'Id': 'season-3',
        'Name': 'Season 3',
        'Type': 'Season',
        'IndexNumber': 3,
        'ChildCount': 0,
        'SeriesId': 'show',
      },
      if (extraSeasons > 0)
        {
          'Id': 'season-0',
          'Name': 'Specials',
          'Type': 'Season',
          'IndexNumber': 0,
          'ChildCount': 1,
          'SeriesId': 'show',
        },
      for (var n = 4; n < 4 + extraSeasons; n++)
        {
          'Id': 'season-$n',
          'Name': 'Season $n',
          'Type': 'Season',
          'IndexNumber': n,
          'ChildCount': 3,
          'SeriesId': 'show',
        },
    ],
  };

  @override
  Future<Map<String, dynamic>> getEpisodes(
    String seriesId, {
    String? seasonId,
    String? fields,
  }) async => {
    'Items': [
      for (final s in [1, 2])
        for (var e = 1; e <= perSeason; e++)
          {
            'Id': 'ep-$s-$e',
            'Name': 'Episode $s.$e',
            'Type': 'Episode',
            'SeriesId': 'show',
            'SeriesName': 'The Show',
            'SeasonId': 'season-$s',
            'ParentIndexNumber': s,
            'IndexNumber': e,
            'RunTimeTicks': 47 * 60 * 10000000,
            'UserData': {'Played': s == 1},
          },
    ],
  };
}

class _ImageApi extends Fake implements ImageApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => 'http://test-server/image';
}

class _BackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  List<String> backdropUrlsFor(AggregatedItem item) => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  final played = <String>[];

  @override
  Future<void> playForItem(AggregatedItem item) async => played.add(item.id);

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  late _ItemsApi itemsApi;
  late _ThemeMusic themeMusic;
  late UserPreferences prefs;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    final client = _Client();
    itemsApi = _ItemsApi();
    themeMusic = _ThemeMusic();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final offline = _OfflineRepository();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(() => offline.getSeriesEpisodes(any()))
        .thenAnswer((_) async => const []);
    when(() => offline.getSeasonEpisodes(any()))
        .thenAnswer((_) async => const []);
    final playback = _PlaybackManager();
    when(() => playback.state).thenReturn(PlayerState());
    when(() => playback.queueService).thenReturn(QueueService());
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    final tmdb = TmdbRepository(client);
    GetIt.instance
      ..unregister<PlaybackManager>()
      ..registerSingleton<PlaybackManager>(playback)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<TmdbRepository>(tmdb)
      ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<OfflineRepository>(offline)
      ..registerSingleton<BackgroundService>(_BackgroundService())
      ..registerSingleton<ThemeMusicService>(themeMusic)
      ..registerSingleton<BlockedContentGate>(
        BlockedContentGate(client, prefs),
      );
  });

  tearDown(tearDownBottomNav);

  const show = {
    'Id': 'show',
    'Name': 'The Show',
    'Type': 'Series',
    'ChildCount': 3,
    'Taglines': ['Remember my name.'],
    'Overview': 'A teacher turns cook.',
  };

  Future<void> openShow(
    WidgetTester tester, {
    InterfaceLayout layout = InterfaceLayout.desktop,
    Map<String, dynamic> item = show,
    bool withPlayer = false,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = switch (layout) {
      InterfaceLayout.tv => const Size(1920, 1080),
      InterfaceLayout.phone => const Size(400, 870),
      _ => const Size(1440, 900),
    };
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(layout);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );
    await tester.pumpWidget(
      withPlayer
          // A router with a stand-in player, for a test that plays.
          ? MaterialApp.router(
              theme: AppTheme.buildTheme(ThemeRegistry.active),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: GoRouter(
                routes: [
                  GoRoute(
                    path: '/',
                    builder: (_, _) => const ItemDetailScreen(itemId: 'show'),
                  ),
                  GoRoute(
                    path: Destinations.videoPlayer,
                    builder: (_, _) => const Text('player'),
                  ),
                ],
              ),
            )
          : MaterialApp(
              theme: AppTheme.buildTheme(ThemeRegistry.active),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const ItemDetailScreen(itemId: 'show'),
            ),
    );
    itemsApi.pending['show']!.complete(item);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('a show has a tab per season with episodes, and its seasons '
      'row on the Series tab', (tester) async {
    await openShow(tester);

    // Season 3 has no episodes, so no tab.
    expect(find.text('Series'), findsOneWidget);
    expect(find.text('Season 1'), findsWidgets);
    expect(find.text('Season 2'), findsWidgets);
    expect(find.text('Season 3'), findsNothing);
    expect(find.text('Remember my name.'), findsOneWidget);
    expect(find.text('Seasons · 2'), findsOneWidget);

    // A season tab: its episodes, and the hero on the first one not
    // watched, by number and name.
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);
    expect(find.text('E1 · Episode 2.1'), findsOneWidget);
    expect(find.text('S2 · E1 · Episode 2.1'), findsOneWidget);
    expect(find.text('Remember my name.'), findsNothing);

    // A click on another episode puts it in the hero.
    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E2 · Episode 2.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  Map<String, dynamic> episode(int s, int e, {bool played = false}) => {
    'Id': 'ep-$s-$e',
    'Name': 'Episode $s.$e',
    'Type': 'Episode',
    'SeriesId': 'show',
    'SeriesName': 'The Show',
    'SeasonId': 'season-$s',
    'ParentIndexNumber': s,
    'IndexNumber': e,
    'Overview': 'Overview $s.$e',
    'UserData': {'Played': played},
  };

  testWidgets('a picked episode keeps the last one in the hero until it is '
      'in', (tester) async {
    await openShow(tester);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Overview 2.1'), findsOneWidget);

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E1 · Episode 2.1'), findsOneWidget);
    expect(find.text('Overview 2.1'), findsOneWidget);

    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E2 · Episode 2.2'), findsOneWidget);
    expect(find.text('Overview 2.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the Direct Play check stays up from one episode to the next '
      'until the new answer is in', (tester) async {
    final playbackApi = _PlaybackApi();
    // Other parts of the page ask too, so every question is kept.
    final answers = <String, List<Completer<Map<String, dynamic>>>>{};
    when(
      () => playbackApi.getPlaybackInfo(
        any(),
        requestBody: any(named: 'requestBody'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((i) {
      final answer = Completer<Map<String, dynamic>>();
      answers
          .putIfAbsent(i.positionalArguments.first as String, () => [])
          .add(answer);
      return answer.future;
    });
    when(
      () => GetIt.instance<MediaServerClient>().playbackApi,
    ).thenReturn(playbackApi);
    Map<String, dynamic> withFile(int s, int e) => {
      ...episode(s, e),
      'MediaSources': [
        {'Id': 'src-$s-$e', 'Container': 'mkv', 'MediaStreams': const []},
      ],
    };
    Map<String, dynamic> verdict(bool direct) => {
      'MediaSources': [
        {
          'Id': 'src',
          'SupportsDirectPlay': direct,
          // A source with no streams that can't play is asked about again.
          'MediaStreams': [
            {'Type': 'Video', 'Index': 0, 'Codec': 'h264'},
          ],
        },
      ],
    };

    await openShow(tester);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(withFile(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    for (final a in answers['ep-2-1']!) {
      a.complete(verdict(true));
    }
    await tester.pump();
    final yes = find.text('Direct Play on this device', skipOffstage: false);
    expect(yes, findsOneWidget);

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-2']!.complete(withFile(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E2 · Episode 2.2'), findsOneWidget);
    // Still asking about E2: E1's answer stays up rather than blinking out.
    expect(answers['ep-2-2'], isNotNull);
    expect(yes, findsOneWidget);

    for (final a in answers['ep-2-2']!) {
      a.complete(verdict(false));
    }
    await tester.pump();
    expect(yes, findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a clicked episode keeps the scroll, the row and the rows '
      'below in place', (tester) async {
    itemsApi.perSeason = 8;
    await openShow(tester);
    tester.view.physicalSize = const Size(1440, 700);
    await tester.pump();
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    final scroll = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    scroll.jumpTo(scroll.maxScrollExtent);
    await tester.pump();
    final offset = scroll.pixels;
    final rowTop = tester.getTopLeft(find.text('Season 2 · 8 episodes')).dy;
    final cardX = tester.getTopLeft(find.text('E2 · Episode 2.2')).dx;

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    // No synopsis this time: the hero keeps its room all the same.
    itemsApi.pending['ep-2-2']!.complete({...episode(2, 2), 'Overview': null});
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('S2 · E2 · Episode 2.2'), findsOneWidget);
    // Picked without taking focus, so the row doesn't slide to it.
    expect(tester.getTopLeft(find.text('E2 · Episode 2.2')).dx, cardX);

    // The arrows on the title line page the row.
    final row = tester
        .state<ScrollableState>(
          find
              .ancestor(
                of: find.text('E2 · Episode 2.2'),
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position;
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(row.pixels, greaterThan(0));
    expect(scroll.pixels, offset);
    expect(tester.getTopLeft(find.text('Season 2 · 8 episodes')).dy, rowTop);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a click wins over the card the remote left focus on, keeps '
      'the page where it is, and the arrows go on from it', (tester) async {
    itemsApi.perSeason = 8;
    await openShow(tester);
    tester.view.physicalSize = const Size(1440, 700);
    await tester.pump();
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    // The remote left focus on the row, on E1.
    final row = tester.widget<LockedFocusRow<MarqueeCard>>(
      find.ancestor(
        of: find.text('E1 · Episode 2.1'),
        matching: find.byType(LockedFocusRow<MarqueeCard>),
      ),
    );
    row.focusNode!.requestFocus();
    await tester.pump(const Duration(milliseconds: 600));
    final page = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    page.jumpTo(page.maxScrollExtent);
    await tester.pump();
    final bottom = page.pixels;
    expect(bottom, greaterThan(0));

    await tester.tap(find.text('E3 · Episode 2.3'));
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-3']!.complete(episode(2, 3));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('S2 · E3 · Episode 2.3'), findsOneWidget);
    final lit = [
      for (final e in find.byType(MediaCard).evaluate())
        if ((e.widget as MediaCard).externalIsFocused ?? false)
          (e.widget as MediaCard).title,
    ];
    expect(lit, ['E3 · Episode 2.3']);
    expect(page.pixels, bottom);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'marquee-row-click');

    // Right goes to the next episode, not to the buttons.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-4']!.complete(episode(2, 4));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E4 · Episode 2.4'), findsOneWidget);
    expect(page.pixels, bottom);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a watched season opens on its first episode, which reads '
      'Replay', (tester) async {
    await openShow(tester);
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-1-1']!.complete(episode(1, 1, played: true));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S1 · E1 · Episode 1.1'), findsOneWidget);
    expect(find.text('Replay'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a card button plays an episode or opens a season without '
      'picking it first', (tester) async {
    await openShow(tester);
    // Seasons: every poster has an open button.
    expect(find.byIcon(Icons.arrow_forward_rounded), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.arrow_forward_rounded).last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);

    // Episodes: every card has one, the one in the hero too.
    expect(find.byIcon(Icons.play_arrow_rounded), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.play_arrow_rounded).last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2 · E2 · Episode 2.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV the rows under the hero take focus without moving the '
      'page, and a season tab hands focus to its episode', (tester) async {
    await openShow(tester, layout: InterfaceLayout.tv);
    // Short enough for the page to scroll, tall enough for the rows.
    tester.view.physicalSize = const Size(1920, 600);
    await tester.pump(const Duration(seconds: 1));
    final page = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    List<String> lit() => [
      for (final e in find.byType(MediaCard).evaluate())
        if ((e.widget as MediaCard).externalIsFocused ?? false)
          (e.widget as MediaCard).title ?? "",
    ];

    // The page could scroll.
    expect(page.maxScrollExtent, greaterThan(0));
    // Down from the strip to the seasons row: the page stays put.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 600));
    // A scroll would start after that frame.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(lit(), ['Season 1']);
    expect(page.pixels, 0);

    // Select on a season tab: focus goes on to the episode it opens on.
    Focus.of(tester.element(find.text('Season 2').first)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(lit(), ['E1 · Episode 2.1']);
    expect(
      find.ancestor(
        of: find.byWidgetPredicate(
          (w) => w is Focus && w.focusNode == FocusManager.instance.primaryFocus,
        ),
        matching: find.byType(LockedFocusRow<MarqueeCard>),
      ),
      findsOneWidget,
    );
    expect(page.pixels, 0);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('leaving a tab whose row had focus leaves no card lit on the '
      'next one', (tester) async {
    itemsApi.perSeason = 8;
    await openShow(tester);
    List<String> lit() => [
      for (final e in find.byType(MediaCard).evaluate())
        if ((e.widget as MediaCard).externalIsFocused ?? false)
          (e.widget as MediaCard).title ?? "",
    ];
    LockedFocusRowState<MarqueeCard> rowOf(String card) => tester.state(
      find.ancestor(
        of: find.text(card),
        matching: find.byType(LockedFocusRow<MarqueeCard>),
      ),
    );

    // The remote leaves focus on E4 of Season 2.
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    rowOf('E1 · Episode 2.1').requestFocusAt(3);
    await tester.pump(const Duration(milliseconds: 600));

    // Season 1, all watched, opens on its first episode, the only one lit.
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(lit(), ['E1 · Episode 1.1']);

    // The Series tab has no poster picked, so nothing lit.
    rowOf('E1 · Episode 1.1').requestFocusAt(3);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Series'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(lit(), isEmpty);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a season poster shows its season in the hero, and opens its '
      'tab on a second click', (tester) async {
    await openShow(tester);
    final poster = find.text('Season 2').last;
    await tester.ensureVisible(poster);
    await tester.tap(poster);
    await tester.pump(const Duration(milliseconds: 600));
    // The show stays until the season is in.
    expect(find.text('Remember my name.'), findsOneWidget);
    itemsApi.pending['season-2']!.complete({
      'Id': 'season-2',
      'Name': 'Season 2',
      'Type': 'Season',
      'IndexNumber': 2,
      'SeriesId': 'show',
      'SeriesName': 'The Show',
      'Overview': 'The second season.',
    });
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('The second season.'), findsOneWidget);
    expect(find.text('Seasons · 2'), findsOneWidget);

    await tester.tap(find.text('Season 2').last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a series page opened for an episode lands on its season with '
      'it picked', (tester) async {
    MarqueeOpenOn.set(
      seriesId: 'show',
      seasonId: 'season-1',
      episodeId: 'ep-1-2',
    );
    await openShow(tester);

    expect(find.text('Season 1 · 2 episodes'), findsOneWidget);
    expect(find.text('S1 · E2 · Episode 1.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV a series page opened for an episode focuses its card, '
      'not Play', (tester) async {
    itemsApi.perSeason = 8;
    MarqueeOpenOn.set(
      seriesId: 'show',
      seasonId: 'season-1',
      episodeId: 'ep-1-4',
    );
    await openShow(tester, layout: InterfaceLayout.tv);
    await tester.pump(const Duration(seconds: 1));

    final focused = FocusManager.instance.primaryFocus!;
    expect(
      find.ancestor(
        of: find.byWidgetPredicate((w) => w is Focus && w.focusNode == focused),
        matching: find.byType(LockedFocusRow<MarqueeCard>),
      ),
      findsOneWidget,
    );
    expect(find.text('S1 · E4 · Episode 1.4'), findsOneWidget);
    expect(
      [
        for (final e in find.byType(MediaCard).evaluate())
          if ((e.widget as MediaCard).externalIsFocused ?? false)
            (e.widget as MediaCard).title,
      ],
      ['E4 · Episode 1.4'],
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on TV each row down the Series tab ends up wholly in view, '
      'and stays put when the picked season comes in late', (tester) async {
    await prefs.set(
      UserPreferences.recommendationSystemSource,
      RecommendationSystemSource.server,
    );
    await openShow(
      tester,
      layout: InterfaceLayout.tv,
      item: {
        ...show,
        // No tagline: the line under the logo is empty until a season is
        // picked.
        'Taglines': const [],
        'People': [
          for (var i = 0; i < 14; i++)
            {'Id': 'p$i', 'Name': 'Actor $i', 'Type': 'Actor'},
        ],
        // A Details section under the rows, as on a real show.
        'Studios': [
          for (var i = 0; i < 6; i++) {'Name': 'Studio $i', 'Id': 's$i'},
        ],
      },
    );
    // A 1080p TV: 960 by 540 logical pixels.
    tester.view.devicePixelRatio = 2;
    await tester.pump(const Duration(seconds: 1));
    final view = tester.getRect(find.byType(Scrollable).first);
    Rect focusedRow() => tester.getRect(
      find
          .byWidgetPredicate(
            (w) =>
                w is Focus &&
                w.focusNode == FocusManager.instance.primaryFocus,
          )
          .first,
    );

    for (final title in ['Seasons · 2', 'Cast · 14', 'More Like This']) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(title), findsOneWidget);
      final rect = focusedRow();
      expect(rect.top, greaterThanOrEqualTo(view.top), reason: title);
      expect(rect.bottom, lessThanOrEqualTo(view.bottom), reason: title);
    }

    // Season 1, picked on the way down, comes in now: its name takes the
    // line under the logo, and nothing below moves.
    final before = focusedRow();
    itemsApi.pending['season-1']!.complete({
      'Id': 'season-1',
      'Name': 'Season 1',
      'Type': 'Season',
      'SeriesId': 'show',
      'IndexNumber': 1,
      'Overview': 'A long season synopsis. ' * 20,
    });
    await tester.pump(const Duration(seconds: 1));
    expect(focusedRow(), before);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on the phone a season lists its episodes: a row opens its '
      'sheet, the still plays it, and the hero never changes', (tester) async {
    await openShow(tester, layout: InterfaceLayout.phone, withPlayer: true);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.byType(MarqueeEpisodeList), findsOneWidget);
    expect(find.byType(MarqueeCardRow), findsNothing);
    expect(find.text('E2 · Episode 2.2'), findsOneWidget);
    // The show stays in the hero.
    expect(find.text('Remember my name.'), findsOneWidget);
    final strips = find.byType(DetailActionButtons, skipOffstage: false);
    final before = strips.evaluate().length;

    // The row: the episode's sheet, its strip once the episode is in.
    await tester.ensureVisible(find.text('E2 · Episode 2.2'));
    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.byType(MarqueeEpisodeSheet), findsOneWidget);
    expect(find.text('S2 · E2'), findsOneWidget);
    expect(find.text('Episode 2.2'), findsOneWidget);
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(
      find.descendant(
        of: find.byType(MarqueeEpisodeSheet),
        matching: find.byType(DetailActionButtons),
      ),
      findsOneWidget,
    );
    expect(find.text('Overview 2.2'), findsWidgets);
    expect(find.text('Remember my name.'), findsOneWidget);

    // Closed, then the still of E1: it plays through a strip off screen.
    Navigator.of(tester.element(find.byType(MarqueeEpisodeSheet))).pop();
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final playback = GetIt.instance<PlaybackManager>();
    await tester.tap(
      find.descendant(
        of: find.byType(MarqueeEpisodeList),
        matching: find.byIcon(Icons.play_circle_fill_rounded),
      ).first,
    );
    await tester.pump();
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    expect(strips.evaluate().length, before + 1);
    verify(playback.beginPlaybackPreparation).called(1);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('player'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on the phone a chip with a long text wraps instead of '
      'overflowing', (tester) async {
    await openShow(
      tester,
      layout: InterfaceLayout.phone,
      item: {
        ...show,
        'Studios': [
          {'Name': 'A studio with a name far too long for one line', 'Id': 's'},
        ],
      },
    );
    final name = find.text('A studio with a name far too long for one line');
    await tester.ensureVisible(name);
    await tester.pump();
    expect(tester.getSize(name).width, lessThanOrEqualTo(400));
    // An overflow would have been reported as an exception.
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on the phone a show with many seasons keeps one line of tabs: '
      'Specials, then a picker that lists every season', (tester) async {
    itemsApi.extraSeasons = 5;
    await openShow(tester, layout: InterfaceLayout.phone);
    Finder tab(String label) => find.descendant(
      of: find.byType(MarqueeTabs),
      matching: find.text(label),
    );

    expect(tab('Series'), findsOneWidget);
    expect(tab('Specials'), findsOneWidget);
    expect(tab('Seasons'), findsOneWidget);
    expect(tab('Season 1'), findsNothing);
    expect(tab('Season 8'), findsNothing);

    await tester.tap(tab('Seasons'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.byType(MarqueeSeasonSheet), findsOneWidget);
    final inSheet = find.descendant(
      of: find.byType(MarqueeSeasonSheet),
      matching: find.text('Season 2'),
    );
    expect(inSheet, findsOneWidget);
    await tester.tap(inSheet);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));

    // The sheet is gone, the picker names the season, and its list is up.
    expect(find.byType(MarqueeSeasonSheet), findsNothing);
    expect(tab('Season 2'), findsOneWidget);
    expect(tab('Seasons'), findsNothing);
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a collection: its films in the order Play goes on the first tab, '
      'its people on their own tab', (tester) async {
    Map<String, dynamic> film(String name, int year, {Map? user}) => {
      'Id': name,
      'Name': name,
      'Type': 'Movie',
      'ProductionYear': year,
      'RunTimeTicks': 2 * 60 * 60 * 10000000,
      'UserData': user ?? {'Played': false},
      'People': [
        {'Id': 'p-$name', 'Name': 'Actor of $name', 'Type': 'Actor'},
      ],
    };
    // The server's order, which Play follows by default.
    itemsApi.members = [
      film('Fellowship', 2001, user: {'Played': true}),
      film(
        'Towers',
        2002,
        user: {'Played': false, 'PlaybackPositionTicks': 600000000},
      ),
      film('Return', 2003),
    ];
    await openShow(
      tester,
      item: {'Id': 'show', 'Name': 'The Rings', 'Type': 'BoxSet'},
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Collection'), findsOneWidget);
    expect(find.text('Cast & Crew'), findsOneWidget);
    expect(find.text('NOW SHOWING · 3 FILMS'), findsOneWidget);
    expect(find.textContaining('2001–2003 · '), findsOneWidget);
    // No logo: the name keeps the logo's box (124 on desktop), so the hero
    // keeps its air.
    expect(
      tester.getTopLeft(find.textContaining('2001–2003 · ')).dy -
          tester.getBottomLeft(find.text('NOW SHOWING · 3 FILMS')).dy,
      greaterThan(124),
    );
    // Part way through: Play resumes the second film.
    expect(find.text('2 of 3'), findsOneWidget);
    expect(find.text('Movies · 3'), findsOneWidget);
    final x = [
      for (final name in ['Fellowship', 'Towers', 'Return'])
        tester.getTopLeft(find.text(name)).dx,
    ];
    expect(x, orderedEquals([...x]..sort()));
    // The sort control, at the server's order.
    expect(find.text('Server Order'), findsOneWidget);
    // A new sort reorders Play's queue, and the row with it.
    await tester.tap(find.text('Server Order'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await tester.tap(find.text('Release Order (Descending)'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final after = [
      for (final name in ['Return', 'Towers', 'Fellowship'])
        tester.getTopLeft(find.text(name)).dx,
    ];
    expect(after, orderedEquals([...after]..sort()));
    // The people wait on their tab.
    expect(find.text('Actor of Towers'), findsNothing);

    await tester.tap(find.text('Cast & Crew'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Actor of Towers'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
