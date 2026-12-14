import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_rows.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/upcoming_episode_info.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/data/services/upcoming_episode_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/ui/navigation/focus_route_observer.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle, RecommendationSystemSource;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_hero.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_lists.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_phone_episodes.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_series.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_tabs.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_shimmer.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_skeleton.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../../support/pump_cards.dart';
import '../../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _Client extends Mock implements MediaServerClient {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {
  /// The version each [playItems] call asked for.
  final playedSources = <String?>[];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final answer = super.noSuchMethod(invocation);
    if (invocation.memberName != #playItems) return answer;
    playedSources.add(invocation.namedArguments[#mediaSourceId] as String?);
    return answer ?? Future<void>.value();
  }
}

class _PlaybackApi extends Mock implements PlaybackApi {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _ServerRepository extends Mock implements ServerRepository {}

class _PluginSync extends Mock implements PluginSyncService {}

class _ItemsApi extends Mock implements ItemsApi {
  final pending = <String, Completer<Map<String, dynamic>>>{};
  int perSeason = 2;

  /// Seasons 4 and up, and a Specials season, with no episodes loaded.
  int extraSeasons = 0;

  /// A collection's members, for every `getItems` the page makes.
  List<Map<String, dynamic>>? members;

  /// Items by the first type a `getItems` asks for: an album's tracks
  /// ('Audio'), an artist's albums ('MusicAlbum'). A playlist's entries
  /// come from [members].
  Map<String, List<Map<String, dynamic>>> byType = {};

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final members = this.members;
    final types = invocation.namedArguments[#includeItemTypes] as List?;
    final typed = types == null ? null : byType[types.first];
    if (invocation.memberName == #getItems && typed != null) {
      return Future.value(<String, dynamic>{
        'Items': typed,
        'TotalRecordCount': typed.length,
      });
    }
    if (invocation.memberName == #getPlaylistItems && members != null) {
      return Future.value(<String, dynamic>{
        'Items': members,
        'TotalRecordCount': members.length,
      });
    }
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

  /// Holds the show's seasons back until completed.
  Completer<void>? seasonsGate;

  @override
  Future<Map<String, dynamic>> getSeasons(
    String seriesId, {
    String? fields,
  }) async {
    await seasonsGate?.future;
    return _seasons;
  }

  Map<String, dynamic> get _seasons => {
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

  /// Holds the show's episodes back until completed.
  Completer<void>? episodesGate;

  /// How many episode loads fail before one gets through.
  int episodeFailures = 0;

  @override
  Future<Map<String, dynamic>> getEpisodes(
    String seriesId, {
    String? seasonId,
    String? fields,
  }) async {
    await episodesGate?.future;
    if (episodeFailures > 0) {
      episodeFailures--;
      throw Exception('server down');
    }
    return _episodes;
  }

  Map<String, dynamic> get _episodes => {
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

class _Upcoming extends Fake implements UpcomingEpisodeService {
  @override
  UpcomingEpisodeInfo? getCached(String seriesId) => UpcomingEpisodeInfo(
    seasonNumber: 3,
    episodeNumber: 1,
    airDate: DateTime.now().add(const Duration(days: 30)),
  );
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  final played = <String>[];

  @override
  Future<void> playForItem(AggregatedItem item) async => played.add(item.id);

  @override
  Future<void> fadeOutAndStop() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// The title of the card row that holds focus: null when focus is outside
/// every row, or nowhere.
String? focusedRowTitle() => FocusManager.instance.primaryFocus?.context
    ?.findAncestorWidgetOfExactType<MarqueeCardRow>()
    ?.title;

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
    when(() => factory.serverIdOf(client)).thenReturn('srv');
    final servers = _ServerRepository();
    when(() => servers.getServer('srv')).thenReturn(
      Server(
        id: 'srv',
        name: 'Server',
        address: 'http://test-server',
        version: '12.4.0',
        serverType: ServerType.jellyfin,
        dateAdded: DateTime(2026),
      ),
    );
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.seerrEntryAvailable).thenReturn(false);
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
      ..registerSingleton<ServerRepository>(servers)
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
  tearDown(MarqueeOpenOn.clear);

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
    Future<void> Function()? whileLoading,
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
                observers: [FocusRouteObserver(), routeLifecycleObserver],
                routes: [
                  GoRoute(
                    path: '/',
                    builder: (_, _) => const ItemDetailScreen(itemId: 'show'),
                  ),
                  GoRoute(
                    path: Destinations.videoPlayer,
                    builder: (_, _) => const Text('player'),
                  ),
                  GoRoute(
                    path: Destinations.audioPlayer,
                    builder: (_, _) => const Text('audio player'),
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
    await whileLoading?.call();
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
    expect(find.text('2 Seasons'), findsOneWidget);

    // A season tab: its episodes, and the hero on the first one not
    // watched, by number and name.
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);
    expect(find.text('E1 · Episode 2.1'), findsOneWidget);
    expect(find.text('S2:E1 · Episode 2.1'), findsOneWidget);
    expect(find.text('Remember my name.'), findsNothing);

    // A click on another episode puts it in the hero.
    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);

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

  testWidgets('a picked episode shows its card at once, the last one\'s '
      'strip standing in, dimmed, until it is in', (tester) async {
    await openShow(tester);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Overview 2.1'), findsOneWidget);
    double stripOpacity() => tester
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.byType(DetailActionButtons),
                matching: find.byType(AnimatedOpacity),
              )
              .first,
        )
        .opacity;
    expect(stripOpacity(), 1);

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    // The text is the new card's straight away; E1's strip waits, dimmed.
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
    expect(find.text('Overview 2.1'), findsNothing);
    expect(stripOpacity(), lessThan(1));

    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
    expect(find.text('Overview 2.2'), findsOneWidget);
    expect(stripOpacity(), 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('an episode whose progress is on another version plays that '
      'version, until the viewer picks one', (tester) async {
    await openShow(tester, withPlayer: true);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    Map<String, dynamic> version(String id, int ticks) => {
      ...episode(2, 1),
      'Id': id,
      'MediaSources': [
        // Jellyfin 12 lists the version in progress first.
        {'Id': 'ep-2-1-uncut', 'Name': 'Uncut'},
        {'Id': 'ep-2-1', 'Name': 'Theatrical'},
      ],
      'UserData': {'Played': false, 'PlaybackPositionTicks': ticks},
    };
    // Answers for both versions, whichever the page asked for.
    Future<void> answer() async {
      for (final (id, ticks) in [
        ('ep-2-1', 0),
        ('ep-2-1-uncut', 10 * 60 * 10000000),
      ]) {
        itemsApi.pending.remove(id)?.complete(version(id, ticks));
        await tester.pump();
      }
      // Play looks ahead to the next episode.
      itemsApi.pending.remove('ep-2-2')?.complete(episode(2, 2));
      await tester.pump(const Duration(milliseconds: 600));
    }

    DetailActionButtons strip() =>
        tester.widget(find.byType(DetailActionButtons));

    final playback = GetIt.instance<PlaybackManager>() as _PlaybackManager;
    when(() => playback.bringupState).thenReturn(
      const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
    );
    when(() => playback.playbackDeferredToExternalPlayer).thenReturn(false);
    Future<void> play() async {
      FocusManager.instance.rootScope.descendants
          .firstWhere((n) => n.debugLabel == 'detailInitialContent')
          .requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await answer();
    }

    await answer();
    expect(strip().itemId, 'ep-2-1');
    expect(strip().selectedMediaSourceId, 'ep-2-1-uncut');
    await play();
    expect(playback.playedSources.last, 'ep-2-1-uncut');
    GoRouter.of(tester.element(find.text('player'))).pop();
    await tester.pump(const Duration(milliseconds: 600));
    await answer();

    // What the strip's version selector does with a pick.
    strip().viewModel.pickedMediaSourceId = 'ep-2-1';
    strip().onSelectedMediaSourceChanged('ep-2-1');
    await tester.pump();
    await answer();
    expect(strip().selectedMediaSourceId, 'ep-2-1');
    await play();
    expect(playback.playedSources.last, 'ep-2-1');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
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
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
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

    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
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

    expect(find.text('S2:E3 · Episode 2.3'), findsOneWidget);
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
    expect(find.text('S2:E4 · Episode 2.4'), findsOneWidget);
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
    expect(find.text('S1:E1 · Episode 1.1'), findsOneWidget);
    expect(find.text('Replay'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a card button plays an episode or opens a season without '
      'picking it first', (tester) async {
    await openShow(tester, withPlayer: true);
    // Seasons: every poster has an open button.
    expect(find.byIcon(Icons.arrow_forward_rounded), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.arrow_forward_rounded).last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);

    // Episodes: every card has one, the one in the hero too.
    expect(find.byIcon(Icons.play_arrow_rounded), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.play_arrow_rounded).last);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);

    // It plays once its strip is in.
    final playback = GetIt.instance<PlaybackManager>();
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    verify(playback.beginPlaybackPreparation).called(1);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('player'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a card play left behind with its season never starts later '
      'on a plain click', (tester) async {
    await openShow(tester, withPlayer: true);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));

    // Play on E2 while it loads, then off to Season 1 before it's in.
    await tester.tap(find.byIcon(Icons.play_arrow_rounded).last);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));

    // Back on Season 2, a plain click on E2 only shows it.
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
    verifyNever(GetIt.instance<PlaybackManager>().beginPlaybackPreparation);
    expect(find.text('player'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on TV, back from playing an episode puts focus back on its '
      'card', (tester) async {
    await openShow(tester, layout: InterfaceLayout.tv, withPlayer: true);
    Focus.of(tester.element(find.text('Season 2').first)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    expect(focusedRowTitle(), 'Season 2 · 2 episodes');

    // Select on the episode in the hero plays it.
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('player'), findsOneWidget);
    // The page reloads the episode once playback is up.
    itemsApi.pending['ep-2-1']?.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    // Stopping reports how far it got.
    userDataSync.publish('ep-2-1', {
      'PlaybackPositionTicks': 6000000000,
      'PlayedPercentage': 30.0,
      'Played': false,
    });
    addTearDown(userDataSync.reset);
    await tester.pump(const Duration(milliseconds: 600));

    GoRouter.of(tester.element(find.text('player'))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(focusedRowTitle(), 'Season 2 · 2 episodes');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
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
    expect(focusedRowTitle(), 'Season 2 · 2 episodes');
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
    expect(find.text('2 Seasons'), findsOneWidget);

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
    expect(find.text('S1:E2 · Episode 1.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the episode row opens at its picked card without focus, '
      'for a mouse or a touch', (tester) async {
    itemsApi.perSeason = 8;
    MarqueeOpenOn.set(
      seriesId: 'show',
      seasonId: 'season-1',
      episodeId: 'ep-1-4',
    );
    await openShow(tester);
    // The row moves after its first frame.
    await tester.pump();

    expect(find.text('S1:E4 · Episode 1.4'), findsOneWidget);
    expect(focusedRowTitle(), isNull);
    final card = find.text('E4 · Episode 1.4');
    final row = find
        .ancestor(of: card, matching: find.byType(Scrollable))
        .first;
    expect(tester.state<ScrollableState>(row).position.pixels, greaterThan(0));
    // At the row's start, where focus would bring it, not scrolled past it.
    expect(
      tester.getTopLeft(card).dx - tester.getTopLeft(row).dx,
      inInclusiveRange(-1, 40),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('another season opens its row at its own start card', (
    tester,
  ) async {
    itemsApi.perSeason = 8;
    MarqueeOpenOn.set(
      seriesId: 'show',
      seasonId: 'season-1',
      episodeId: 'ep-1-4',
    );
    await openShow(tester);
    await tester.pump();
    double rowOffset(String card) => tester
        .state<ScrollableState>(
          find
              .ancestor(of: find.text(card), matching: find.byType(Scrollable))
              .first,
        )
        .position
        .pixels;
    expect(rowOffset('E4 · Episode 1.4'), greaterThan(0));

    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Season 2 · 8 episodes'), findsOneWidget);
    expect(rowOffset('E1 · Episode 2.1'), 0);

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
    await pumpCards(tester);

    expect(focusedRowTitle(), 'Season 1 · 8 episodes');
    expect(find.text('S1:E4 · Episode 1.4'), findsOneWidget);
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

    // Focus sits in the row's own node, or in one of its cards.
    bool focusIn(String label) {
      final focus = FocusManager.instance.primaryFocus;
      return focus != null &&
          [focus, ...focus.ancestors].any((n) => n.debugLabel == label);
    }

    for (final (title, node) in [
      ('2 Seasons', 'detail-row-seasons'),
      ('Cast · 14', 'detail-people-cast'),
      ('More Like This', 'detail-row-similar'),
    ]) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(title), findsOneWidget);
      expect(focusIn(node), isTrue, reason: title);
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
    expect(find.text('S2:E2'), findsOneWidget);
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
    // No logo: the name sits right under the kicker, not at the foot of
    // the logo's box (124 on desktop).
    expect(
      tester.getTopLeft(find.textContaining('2001–2003 · ')).dy -
          tester.getBottomLeft(find.text('NOW SHOWING · 3 FILMS')).dy,
      lessThan(124),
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

  testWidgets('on TV a neighbour loading leaves the page alone, and cards '
      'passed over load nothing', (tester) async {
    itemsApi.perSeason = 8;
    await openShow(tester, layout: InterfaceLayout.tv);
    await tester.pump(const Duration(seconds: 1));
    Focus.of(tester.element(find.text('Season 2').first)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    // E1 settled: its neighbour E2 is loading.
    expect(itemsApi.pending.keys, contains('ep-2-2'));

    // E2 coming in is off screen: the page doesn't rebuild for it.
    final tabs = tester.widget(find.byType(MarqueeTabs));
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 300));
    expect(identical(tester.widget(find.byType(MarqueeTabs)), tabs), isTrue);

    // Five quick moves, E1 to E6: only E6 and its neighbours load.
    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 60));
    }
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('S2:E6 · Episode 2.6'), findsOneWidget);
    expect(itemsApi.pending.keys, containsAll(['ep-2-5', 'ep-2-6', 'ep-2-7']));
    expect(itemsApi.pending.keys, isNot(contains('ep-2-3')));
    expect(itemsApi.pending.keys, isNot(contains('ep-2-4')));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on TV the picked episode telling the page nothing changed '
      'leaves it alone', (tester) async {
    await openShow(tester, layout: InterfaceLayout.tv);
    await tester.pump(const Duration(seconds: 1));
    Focus.of(tester.element(find.text('Season 2').first)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));

    final vm = tester.widget<MarqueeHero>(find.byType(MarqueeHero)).vm;
    expect(vm.itemId, 'ep-2-1');
    final tabs = tester.widget(find.byType(MarqueeTabs));
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    vm.notifyListeners();
    await tester.pump(const Duration(milliseconds: 300));
    expect(identical(tester.widget(find.byType(MarqueeTabs)), tabs), isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on TV moving along the episodes lights one card at a time',
      (tester) async {
    itemsApi.perSeason = 8;
    await openShow(tester, layout: InterfaceLayout.tv);
    await tester.pump(const Duration(seconds: 1));
    Focus.of(tester.element(find.text('Season 2').first)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 600));
    await pumpCards(tester);
    List<String> lit() => [
      for (final e in find.byType(MediaCard).evaluate())
        if ((e.widget as MediaCard).externalIsFocused ?? false)
          (e.widget as MediaCard).title ?? "",
    ];
    expect(lit(), ['E1 · Episode 2.1']);

    // Before the pick catches up, E1 is still the pick: only E2 is lit.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 20));
    expect(lit(), ['E2 · Episode 2.2']);
    await tester.pump(const Duration(milliseconds: 600));
    expect(lit(), ['E2 · Episode 2.2']);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('an audiobook: its cover, its chapters in a row on the first '
      'tab with the current one marked, and a chapter plays from there', (
    tester,
  ) async {
    const minute = 60 * 10000000;
    Map<String, dynamic> file(String name, Map<String, dynamic> user) => {
      'Id': name,
      'Name': name,
      'Type': 'Audio',
      'RunTimeTicks': 30 * minute,
      'UserData': user,
    };
    itemsApi.members = [
      file('Launch', {'Played': true}),
      file('Orbit', {'Played': false, 'PlaybackPositionTicks': 10 * minute}),
      file('Landing', {'Played': false}),
    ];
    final playback = GetIt.instance<PlaybackManager>();
    when(
      () => playback.playItems(any(), startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async {});
    await openShow(
      tester,
      withPlayer: true,
      item: {
        'Id': 'show',
        'Name': 'Project Hail Mary',
        'Type': 'AudioBook',
        'IsFolder': true,
        'Author': 'Andy Weir',
        'RunTimeTicks': 90 * minute,
      },
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NOW PLAYING'), findsOneWidget);
    expect(find.text('Andy Weir'), findsOneWidget);
    expect(find.text('Audiobook'), findsOneWidget);
    expect(find.text('2 / 3'), findsOneWidget);
    expect(find.text('Chapters · 3'), findsOneWidget);
    expect(find.byType(MarqueeChapterTile), findsNWidgets(3));
    // Resuming the second chapter, twenty minutes of it left, fifty of the
    // book.
    expect(find.text('Chapter 2 of 3 · 50m left'), findsOneWidget);
    expect(find.text('20:00 remaining'), findsOneWidget);
    // The first is done.
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(find.text('30:00'), findsNWidgets(2));

    await tester.tap(find.text('Landing'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final played = verify(
      () => playback.playItems(
        captureAny(),
        startIndex: captureAny(named: 'startIndex'),
      ),
    ).captured;
    expect([for (final i in played.first as List) (i as AggregatedItem).name], [
      'Launch',
      'Orbit',
      'Landing',
    ]);
    expect(played.last, 2);
    expect(find.text('audio player'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a book: its cover beside the title, its author and series '
      'under it, and how far in on the ticket', (tester) async {
    await openShow(
      tester,
      item: {
        'Id': 'show',
        'Name': 'Dune Messiah',
        'Type': 'Book',
        'Author': 'Frank Herbert',
        'SeriesName': 'Dune Chronicles',
        'IndexNumber': 2,
        'UserData': {'Played': false, 'PlayedPercentage': 46.0},
      },
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NOW READING'), findsOneWidget);
    expect(find.text('Dune Messiah'), findsWidgets);
    expect(
      find.text('Frank Herbert · Dune Chronicles, book 2'),
      findsOneWidget,
    );
    expect(find.text('46%'), findsOneWidget);
    // The title sits beside the cover, not under it.
    final title = tester.getTopLeft(find.text('Dune Messiah').first);
    final kicker = tester.getBottomLeft(find.text('NOW READING'));
    expect(title.dx, greaterThan(kicker.dx + 100));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('an audiobook with a series id: the other books of its series '
      'on the first tab', (tester) async {
    Map<String, dynamic> book(String id, String name) => {
      'Id': id,
      'Name': name,
      'Type': 'AudioBook',
      'SeriesId': 'series-dcc',
    };
    itemsApi.members = [
      book('b1', 'Dungeon Crawler Carl'),
      book('show', "Carl's Doomsday Scenario"),
      book('b3', 'The Dungeon Anarchist'),
    ];
    await openShow(
      tester,
      item: {
        'Id': 'show',
        'Name': "Carl's Doomsday Scenario",
        'Type': 'AudioBook',
        'SeriesId': 'series-dcc',
        'SeriesName': 'Dungeon Crawler Carl',
      },
    );
    // The parental gate reads the series' rating first.
    itemsApi.pending['series-dcc']!.complete({
      'Id': 'series-dcc',
      'Name': 'Dungeon Crawler Carl',
      'Type': 'BookSeries',
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Dungeon Crawler Carl · 3'), findsOneWidget);
    expect(find.text('The Dungeon Anarchist'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on desktop a book picked in the series row takes the hero '
      'in place, the synopsis beside the cover, nothing below moving', (
    tester,
  ) async {
    Map<String, dynamic> book(String id, String name, {String? overview}) => {
      'Id': id,
      'Name': name,
      'Type': 'AudioBook',
      'SeriesId': 'series-dcc',
      'SeriesName': 'Dungeon Crawler Carl',
      'Author': 'Matt Dinniman',
      'Overview': ?overview,
    };
    itemsApi.members = [
      book('b1', 'Dungeon Crawler Carl'),
      book('show', 'The Gate', overview: 'Carl and Donut go down.'),
      book('b3', 'The Anarchist'),
    ];
    await openShow(
      tester,
      item: book('show', 'The Gate', overview: 'Carl and Donut go down.'),
    );
    itemsApi.pending['series-dcc']!.complete({
      'Id': 'series-dcc',
      'Name': 'Dungeon Crawler Carl',
      'Type': 'BookSeries',
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // The synopsis sits beside the cover, under the title.
    final synopsis = tester.getTopLeft(find.text('Carl and Donut go down.'));
    final kicker = tester.getBottomLeft(find.text('NOW PLAYING'));
    expect(synopsis.dx, greaterThan(kicker.dx + 100));
    Offset strip() => tester.getTopLeft(find.byType(DetailActionButtons));
    final before = strip();
    expect(find.text('The Anarchist'), findsOneWidget);

    // A click shows the book in the hero at once, from its card.
    await tester.tap(find.text('The Anarchist'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('The Anarchist'), findsNWidgets(2));
    expect(find.text('NOW PLAYING'), findsOneWidget);
    expect(find.text('Carl and Donut go down.'), findsNothing);
    expect(strip(), before);

    // Then from its own model, still in place.
    itemsApi.pending['b3']!.complete(book('b3', 'The Anarchist'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('The Anarchist'), findsNWidgets(2));
    expect(strip(), before);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the chapter row follows the picked audiobook, the last one '
      'standing in while its own load', (tester) async {
    const minute = 60 * 10000000;
    Map<String, dynamic> book(String id, String name, int chapters) => {
      'Id': id,
      'Name': name,
      'Type': 'AudioBook',
      'SeriesId': 'series-dcc',
      'SeriesName': 'Dungeon Crawler Carl',
      'RunTimeTicks': chapters * 10 * minute,
      'Chapters': [
        for (var i = 0; i < chapters; i++)
          {'Name': '$name part ${i + 1}', 'StartPositionTicks': i * 10 * minute},
      ],
    };
    itemsApi.members = [book('show', 'One', 2), book('b2', 'Two', 3)];
    await openShow(tester, item: book('show', 'One', 2));
    itemsApi.pending['series-dcc']!.complete({
      'Id': 'series-dcc',
      'Name': 'Dungeon Crawler Carl',
      'Type': 'BookSeries',
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Chapters · 2'), findsOneWidget);

    // Picked: its chapters aren't in yet, the page's stay.
    await tester.tap(find.text('Two'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Chapters · 2'), findsOneWidget);

    itemsApi.pending['b2']!.complete(book('b2', 'Two', 3));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Chapters · 3'), findsOneWidget);
    expect(find.text('Two part 3'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV a picked book without a synopsis leaves the strip '
      'where it was', (tester) async {
    Map<String, dynamic> book(String id, String name, {String? overview}) => {
      'Id': id,
      'Name': name,
      'Type': 'Book',
      'SeriesId': 'series-d',
      'SeriesName': 'Dune',
      'Overview': ?overview,
    };
    itemsApi.members = [
      book('show', 'Dune', overview: 'Spice. ' * 40),
      book('b2', 'A very long title that would never fit on a single line'),
    ];
    await openShow(
      tester,
      layout: InterfaceLayout.tv,
      item: book('show', 'Dune', overview: 'Spice. ' * 40),
    );
    itemsApi.pending['series-d']!.complete({
      'Id': 'series-d',
      'Name': 'Dune',
      'Type': 'BookSeries',
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await pumpCards(tester);
    Offset strip() => tester.getTopLeft(find.byType(DetailActionButtons));
    final before = strip();

    await tester.tap(
      find
          .text('A very long title that would never fit on a single line')
          .first,
    );
    await tester.pump();
    itemsApi.pending['b2']!.complete(
      book('b2', 'A very long title that would never fit on a single line'),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(strip(), before);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV the chapter row takes focus on the current one, and '
      'Select plays from the one focused', (tester) async {
    const minute = 60 * 10000000;
    Map<String, dynamic> file(String name, Map<String, dynamic> user) => {
      'Id': name,
      'Name': name,
      'Type': 'Audio',
      'RunTimeTicks': 30 * minute,
      'UserData': user,
    };
    itemsApi.members = [
      file('Launch', {'Played': true}),
      file('Orbit', {'Played': false, 'PlaybackPositionTicks': 10 * minute}),
      file('Landing', {'Played': false}),
      file('Home', {'Played': false}),
    ];
    final playback = GetIt.instance<PlaybackManager>();
    when(
      () => playback.playItems(any(), startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async {});
    await openShow(
      tester,
      layout: InterfaceLayout.tv,
      withPlayer: true,
      item: {
        'Id': 'show',
        'Name': 'Project Hail Mary',
        'Type': 'AudioBook',
        'IsFolder': true,
      },
    );
    await tester.pump(const Duration(seconds: 1));
    List<String> lit() => [
      for (final e in find.byType(MediaCard).evaluate())
        if ((e.widget as MediaCard).externalIsFocused ?? false)
          (e.widget as MediaCard).title ?? '',
    ];

    // Down from the strip: the row, on the chapter being listened to.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 300));
    expect(lit(), ['Orbit']);

    // Right along it.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 300));
    expect(lit(), ['Landing']);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final played = verify(
      () => playback.playItems(
        any(),
        startIndex: captureAny(named: 'startIndex'),
      ),
    ).captured;
    expect(played.single, 2);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  // ---- Music and playlists ---------------------------------------------------

  const minute = 60 * 10000000;
  Map<String, dynamic> track(String id, String name, {int minutes = 4}) => {
    'Id': id,
    'Name': name,
    'Type': 'Audio',
    'MediaType': 'Audio',
    'RunTimeTicks': minutes * minute,
  };
  const album = {
    'Id': 'show',
    'Name': 'Random Access Memories',
    'Type': 'MusicAlbum',
    'ProductionYear': 2013,
    'AlbumArtists': [
      {'Id': 'dp', 'Name': 'Daft Punk'},
    ],
  };

  testWidgets('an album: its cover and artist, its tracks in two columns, '
      'the Artist tab with the artist\'s albums, and a track plays from '
      'there', (tester) async {
    itemsApi.byType = {
      'Audio': [
        track('t1', 'Give Life Back to Music'),
        track('t2', 'The Game of Love', minutes: 5),
        track('t3', 'Contact', minutes: 6),
      ],
      'MusicAlbum': [
        {
          'Id': 'homework',
          'Name': 'Homework',
          'Type': 'MusicAlbum',
          'ProductionYear': 1997,
        },
        album,
      ],
    };
    final playback = GetIt.instance<PlaybackManager>();
    when(
      () => playback.playItems(any(), startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async {});
    await openShow(tester, withPlayer: true, item: album);
    itemsApi.pending['dp']!.complete({
      'Id': 'dp',
      'Name': 'Daft Punk',
      'Type': 'MusicArtist',
    });
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NOW PLAYING'), findsOneWidget);
    expect(find.text('Daft Punk'), findsOneWidget);
    expect(find.text('Album'), findsOneWidget);
    expect(find.text('Tracklist · 3'), findsOneWidget);
    // Nothing started: the stub counts the tracks, the info line too.
    expect(find.text('3 tracks'), findsOneWidget);
    expect(find.textContaining('3 tracks · 15m'), findsOneWidget);
    expect(find.text('6:00'), findsOneWidget);
    // Two columns, read down then across: the third track starts the
    // second.
    final first = tester.getTopLeft(find.text('Give Life Back to Music'));
    final third = tester.getTopLeft(find.text('Contact'));
    expect(third.dx, greaterThan(first.dx + 200));
    expect(third.dy, first.dy);

    await tester.tap(find.text('Artist'));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Homework'), findsOneWidget);
    expect(find.text('Daft Punk'), findsWidgets);
    expect(find.text('Tracklist · 3'), findsNothing);

    await tester.tap(find.text('Album'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('The Game of Love'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final played = verify(
      () => playback.playItems(
        captureAny(),
        startIndex: captureAny(named: 'startIndex'),
      ),
    ).captured;
    expect((played.first as List).length, 3);
    expect(played.last, 1);
    expect(find.text('audio player'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('an album resuming: Track N on the ticket and that track '
      'marked', (tester) async {
    itemsApi.byType = {
      'Audio': [
        {
          ...track('t1', 'One'),
          'UserData': {'Played': true},
        },
        {
          ...track('t2', 'Two'),
          'UserData': {'Played': false, 'PlaybackPositionTicks': minute},
        },
      ],
    };
    await openShow(
      tester,
      item: {
        ...album,
        'UserData': {'Played': false, 'PlayedPercentage': 50.0},
      },
    );
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Track 2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('an artist: albums oldest first on the first tab, how many on '
      'the kicker and the ticket', (tester) async {
    itemsApi.byType = {
      'MusicAlbum': [
        {
          'Id': 'ram',
          'Name': 'Random Access Memories',
          'Type': 'MusicAlbum',
          'ProductionYear': 2013,
        },
        {
          'Id': 'homework',
          'Name': 'Homework',
          'Type': 'MusicAlbum',
          'ProductionYear': 1997,
        },
      ],
      'Audio': [track('t1', 'Da Funk')],
    };
    await openShow(
      tester,
      item: {
        'Id': 'show',
        'Name': 'Daft Punk',
        'Type': 'MusicArtist',
        'ProductionLocations': ['Paris, France'],
        'PremiereDate': '1993-01-01T00:00:00Z',
        'EndDate': '2021-02-22T00:00:00Z',
      },
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NOW PLAYING · 2 ALBUMS'), findsOneWidget);
    expect(find.text('Paris, France · 1993–2021'), findsOneWidget);
    expect(find.text('2 albums'), findsWidgets);
    expect(find.text('Albums · 2'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Homework')).dx,
      lessThan(tester.getTopLeft(find.text('Random Access Memories')).dx),
    );
    for (final tab in ['Artist', 'Similar', 'Details']) {
      expect(
        find.descendant(of: find.byType(MarqueeTabs), matching: find.text(tab)),
        tab == 'Details' ? findsNothing : findsOneWidget,
        reason: tab,
      );
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a playlist: its entries in order with thumbnails, what it '
      'holds on the media line, and an entry plays from there', (tester) async {
    itemsApi.members = [
      {
        'Id': 'arrival',
        'Name': 'Arrival',
        'Type': 'Movie',
        'ProductionYear': 2016,
        'RunTimeTicks': 116 * minute,
      },
      {
        'Id': 'bee',
        'Name': 'Bit by a Dead Bee',
        'Type': 'Episode',
        'SeriesName': 'Breaking Bad',
        'ParentIndexNumber': 2,
        'IndexNumber': 3,
        'RunTimeTicks': 47 * minute,
      },
      {
        ...track('lucky', 'Get Lucky', minutes: 6),
        'Album': 'Random Access Memories',
        'AlbumArtists': [
          {'Id': 'dp', 'Name': 'Daft Punk'},
        ],
      },
    ];
    final playback = GetIt.instance<PlaybackManager>();
    when(
      () => playback.playItems(any(), startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async {});
    // The video launcher checks the start went past preparing.
    when(() => playback.bringupState).thenReturn(
      const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
    );
    when(() => playback.playbackDeferredToExternalPlayer).thenReturn(false);
    await openShow(
      tester,
      withPlayer: true,
      item: {'Id': 'show', 'Name': 'Friday night', 'Type': 'Playlist'},
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('NOW PLAYING · 3 ITEMS'), findsOneWidget);
    expect(find.text('Items · 3'), findsOneWidget);
    expect(find.text('3 items'), findsWidgets);
    expect(find.text('1 film  ·  1 episode  ·  1 track'), findsOneWidget);
    expect(find.text('Movie · 2016'), findsOneWidget);
    expect(find.text('Breaking Bad · S2:E3'), findsOneWidget);
    expect(find.text('Daft Punk · Random Access Memories'), findsOneWidget);
    expect(find.text('1h 56m'), findsOneWidget);
    expect(find.text('6:00'), findsOneWidget);
    // In the playlist's own order.
    expect(
      tester.getTopLeft(find.text('Arrival')).dy,
      lessThan(tester.getTopLeft(find.text('Get Lucky')).dy),
    );

    await tester.tap(find.text('Bit by a Dead Bee'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final played = verify(
      () => playback.playItems(
        captureAny(),
        startIndex: captureAny(named: 'startIndex'),
      ),
    ).captured;
    expect(played.last, 1);
    expect(find.text('player'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('on the phone a playlist entry has its ⋮ (the shared track '
      'menu)', (tester) async {
    itemsApi.members = [track('lucky', 'Get Lucky')];
    await openShow(
      tester,
      layout: InterfaceLayout.phone,
      item: {'Id': 'show', 'Name': 'Friday night', 'Type': 'Playlist'},
    );
    await tester.pump(const Duration(seconds: 1));

    final more = find.descendant(
      of: find.byType(MarqueeNumberedList),
      matching: find.byIcon(Icons.more_vert),
    );
    expect(more, findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV the track list is one stop: it enters on the track '
      'Play resumes, the arrows move along, Up leaves at the top', (
    tester,
  ) async {
    itemsApi.byType = {
      'Audio': [
        {
          ...track('t1', 'One'),
          'UserData': {'Played': true},
        },
        {
          ...track('t2', 'Two'),
          'UserData': {'Played': false, 'PlaybackPositionTicks': minute},
        },
        track('t3', 'Three'),
      ],
    };
    final playback = GetIt.instance<PlaybackManager>();
    when(
      () => playback.playItems(any(), startIndex: any(named: 'startIndex')),
    ).thenAnswer((_) async {});
    await openShow(
      tester,
      layout: InterfaceLayout.tv,
      withPlayer: true,
      item: {
        ...album,
        'UserData': {'Played': false, 'PlayedPercentage': 50.0},
      },
    );
    await tester.pump(const Duration(seconds: 1));

    final list = tester.widget<MarqueeNumberedList>(
      find.byType(MarqueeNumberedList),
    );
    // It enters on Two, the track Play resumes (index 1). Three tracks in
    // two columns: One and Two, then Three.
    list.node.requestFocus();
    await tester.pump();
    // Up to One, and Up again leaves the list for the strip.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(list.node.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(list.node.hasFocus, isFalse);

    // Back in, on Two again: Up to One, Right to Three, Select plays it.
    list.node.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final played = verify(
      () => playback.playItems(
        captureAny(),
        startIndex: captureAny(named: 'startIndex'),
      ),
    ).captured;
    expect(played.last, 2);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  // ---- People ----------------------------------------------------------------

  testWidgets('a person: round photo, facts under the name, filmography with '
      'roles on the first tab, no ticket, the biography in Details', (
    tester,
  ) async {
    Map<String, dynamic> title(
      String id,
      String name,
      String type,
      int year,
      String role, {
      String? show,
    }) => {
      'Id': id,
      'Name': name,
      'Type': type,
      'ProductionYear': year,
      'SeriesId': ?show,
      'People': [
        {'Id': 'show', 'Name': 'Bryan Cranston', 'Role': role},
      ],
    };
    itemsApi.byType = {
      'Movie': [
        title('bb', 'Breaking Bad', 'Series', 2008, 'Walter White'),
        title('drive', 'Drive', 'Movie', 2011, 'Shannon'),
        title('office-4', 'The Office 4', 'Episode', 2009, 'Himself',
            show: 'office'),
      ],
    };
    await openShow(
      tester,
      item: {
        'Id': 'show',
        'Name': 'Bryan Cranston',
        'Type': 'Person',
        'PremiereDate': '1956-03-07T00:00:00Z',
        'ProductionLocations': ['Hollywood, California'],
        'Overview': 'An American actor.',
      },
    );
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('IN 3 TITLES'), findsOneWidget);
    expect(
      find.textContaining('Born Mar 7, 1956 · Age '),
      findsOneWidget,
    );
    expect(find.textContaining('Hollywood, California'), findsOneWidget);
    expect(find.text('Filmography · 2'), findsOneWidget);
    expect(find.text('Walter White · 2008'), findsOneWidget);
    expect(find.text('Shannon · 2011'), findsOneWidget);
    // The guest episode waits on the Series tab.
    expect(find.text('The Office 4'), findsNothing);
    final tabs = find.byType(MarqueeTabs);
    for (final tab in ['Person', 'Movies', 'Series', 'Details']) {
      expect(
        find.descendant(of: tabs, matching: find.text(tab)),
        findsOneWidget,
        reason: tab,
      );
    }
    expect(find.descendant(of: tabs, matching: find.text('Crew')), findsNothing);
    // No ticket: every button is an icon tile.
    expect(find.text('Favorite'), findsNothing);

    await tester.tap(find.descendant(of: tabs, matching: find.text('Series')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Guest Appearances · 1'), findsOneWidget);
    expect(find.text('Himself · 2009'), findsOneWidget);

    await tester.tap(find.descendant(of: tabs, matching: find.text('Details')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Biography'), findsOneWidget);
    expect(find.text('An American actor.'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on desktop a person link shows the hand cursor', (tester) async {
    itemsApi.byType = {'Movie': []};
    await openShow(
      tester,
      item: {
        'Id': 'show',
        'Name': 'Bryan Cranston',
        'Type': 'Person',
        'ProviderIds': {'Imdb': 'nm0186505'},
      },
    );
    await tester.pump(const Duration(seconds: 1));
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    addTearDown(mouse.removePointer);
    await mouse.moveTo(tester.getCenter(find.byTooltip('IMDb')));
    await tester.pump();
    expect(
      RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1),
      SystemMouseCursors.click,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on the phone a person with more tabs than fit keeps one line, '
      'the last tab opening the others in a sheet', (tester) async {
    itemsApi.byType = {
      'Movie': [
        {'Id': 'drive', 'Name': 'Drive', 'Type': 'Movie', 'ProductionYear': 2011},
        {'Id': 'bb', 'Name': 'Breaking Bad', 'Type': 'Series',
            'ProductionYear': 2008},
        {'Id': 'clip', 'Name': 'A Clip', 'Type': 'MusicVideo',
            'ProductionYear': 2015},
      ],
    };
    await openShow(
      tester,
      layout: InterfaceLayout.phone,
      item: {
        'Id': 'show',
        'Name': 'Bryan Cranston',
        'Type': 'Person',
        'Overview': 'An American actor.',
      },
    );
    await tester.pump(const Duration(seconds: 1));

    // Person · Movies · Series · Music Videos · Details: five for four places.
    final tabs = find.byType(MarqueeTabs);
    Finder tab(String label) =>
        find.descendant(of: tabs, matching: find.text(label));
    expect(tab('Series'), findsOneWidget);
    expect(tab('Music Videos'), findsNothing);
    expect(tab('Details'), findsNothing);
    expect(tab('More'), findsOneWidget);

    // The test font is wider than the real one: the bar scrolls to it.
    await tester.ensureVisible(tab('More'));
    await tester.tap(tab('More'));
    await tester.pumpAndSettle();
    final sheet = find.byType(MarqueeTabSheet);
    expect(find.descendant(of: sheet, matching: find.text('Music Videos')),
        findsOneWidget);
    await tester.tap(find.descendant(of: sheet, matching: find.text('Details')));
    await tester.pumpAndSettle();

    // The last tab now names the open one.
    expect(sheet, findsNothing);
    expect(tab('Details'), findsOneWidget);
    expect(tab('More'), findsNothing);
    expect(find.text('Biography'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  for (final layout in [InterfaceLayout.desktop, InterfaceLayout.phone]) {
    testWidgets('the page skeleton puts the tab bar (and the kicker) where '
        'the page does: ${layout.name}', (tester) async {
      final skeleton = find.descendant(
        of: find.byType(MarqueeSkeleton),
        matching: find.byType(SkeletonBox),
      );
      late Rect bar;
      late Offset kicker;
      await openShow(
        tester,
        layout: layout,
        whileLoading: () async {
          await tester.pump();
          bar = tester.getRect(skeleton.first);
          kicker = tester.getTopLeft(skeleton.at(1));
        },
      );

      expect(find.byType(MarqueeSkeleton), findsNothing);
      final tabs = find.byType(MarqueeTabs);
      expect(tester.getTopLeft(tabs).dy, closeTo(bar.top, 1));
      expect(tester.getSize(tabs).height, closeTo(bar.height, 1));
      if (layout == InterfaceLayout.desktop) {
        expect(tester.getTopLeft(tabs).dx, closeTo(bar.left, 1));
        // The kicker's grey bar sits in the middle of its line.
        final real = tester.getRect(find.text('NOW SHOWING'));
        expect(kicker.dx, closeTo(real.left, 1));
        expect(kicker.dy, inInclusiveRange(real.top, real.bottom));
      }

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('a season tab grey while its episodes load, then the cards', (
    tester,
  ) async {
    final gate = itemsApi.episodesGate = Completer<void>();
    await openShow(tester);
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(MarqueeLoadingRow), findsOneWidget);

    gate.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(MarqueeLoadingRow), findsNothing);
    expect(find.text('Season 1 · 2 episodes'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a season tab whose episodes failed offers Retry, which loads '
      'them', (tester) async {
    itemsApi.episodeFailures = 1;
    await openShow(tester);
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Failed to load'), findsOneWidget);
    expect(find.byType(MarqueeLoadingRow), findsNothing);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Failed to load'), findsNothing);
    expect(find.text('Season 1 · 2 episodes'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV Retry keeps the remote: focus waits on the season tab, '
      'then goes to the episodes once they are in', (tester) async {
    itemsApi.episodeFailures = 1;
    await openShow(tester, layout: InterfaceLayout.tv);
    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 400));
    Focus.of(tester.element(find.text('Retry'))).requestFocus();
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'detail-episodes-retry',
    );

    // The second load is slow: focus waits on the tab while it runs.
    final gate = itemsApi.episodesGate = Completer<void>();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Failed to load'), findsNothing);
    expect(find.byType(MarqueeLoadingRow), findsOneWidget);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'detail-season-season-1',
    );

    gate.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));
    expect(focusedRowTitle(), 'Season 1 · 2 episodes');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  for (final layout in [InterfaceLayout.desktop, InterfaceLayout.tv]) {
    testWidgets('a show with many seasons keeps its tab bar to the hero '
        'width: ${layout.name}', (tester) async {
      itemsApi.extraSeasons = 20;
      await openShow(tester, layout: layout);
      final bar = find
          .descendant(
            of: find.byType(MarqueeTabs),
            matching: find.byType(DecoratedBox),
          )
          .first;
      final strip = tester.getRect(find.byType(DetailActionButtons).first);
      // The bar ends no further right than the strip of buttons under it.
      expect(tester.getRect(bar).right, lessThanOrEqualTo(strip.right + 1));

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    });
  }

  testWidgets('Select on a strip that waits for a new pick plays nothing',
      (tester) async {
    await openShow(tester, withPlayer: true);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));
    // The keyboard on Play, then a click on E2's own Play, E2 still loading.
    FocusManager.instance.rootScope.descendants
        .firstWhere((n) => n.debugLabel == 'detailInitialContent')
        .requestFocus();
    await tester.pump();
    await tester.tap(
      find.descendant(
        of: find.ancestor(
          of: find.text('E2 · Episode 2.2'),
          matching: find.byType(MediaCard),
        ),
        matching: find.byIcon(Icons.play_arrow_rounded),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('S2:E2 · Episode 2.2'), findsOneWidget);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'detailInitialContent',
    );

    final playback = GetIt.instance<PlaybackManager>();
    clearInteractions(playback);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump(const Duration(milliseconds: 300));
    // E1's strip stands in, dimmed: it must not play E1.
    verifyNever(playback.beginPlaybackPreparation);

    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on the phone an episode that failed to load offers Retry in '
      'its sheet, which asks again', (tester) async {
    await openShow(tester, layout: InterfaceLayout.phone);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.ensureVisible(find.text('E2 · Episode 2.2'));
    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    final first = itemsApi.pending['ep-2-2']!;
    first.completeError(Exception('server down'));
    await tester.pump(const Duration(milliseconds: 600));

    final sheet = find.byType(MarqueeEpisodeSheet);
    expect(
      find.descendant(of: sheet, matching: find.text('Failed to load')),
      findsOneWidget,
    );
    await tester.tap(find.descendant(of: sheet, matching: find.text('Retry')));
    await tester.pump();
    expect(itemsApi.pending['ep-2-2'], isNot(same(first)));
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(
      find.descendant(of: sheet, matching: find.byType(DetailActionButtons)),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on desktop an episode that failed to load asks again when '
      'it is picked again', (tester) async {
    await openShow(tester);
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump(const Duration(milliseconds: 600));

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump(const Duration(milliseconds: 600));
    final first = itemsApi.pending['ep-2-2']!;
    first.completeError(Exception('server down'));
    await tester.pump(const Duration(milliseconds: 600));

    await tester.tap(find.text('E2 · Episode 2.2'));
    await tester.pump();
    expect(itemsApi.pending['ep-2-2'], isNot(same(first)));
    itemsApi.pending['ep-2-2']!.complete(episode(2, 2));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Overview 2.2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a narrow browser window reaches the phone list with the '
      'keyboard: the still and the row both take focus', (tester) async {
    await openShow(tester);
    tester.view.physicalSize = const Size(560, 900);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(MarqueeEpisodeList), findsOneWidget);

    bool inList() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<MarqueeEpisodeList>() !=
        null;
    // The list is a stop of the page: it hands focus to its first row.
    FocusManager.instance.rootScope.descendants
        .firstWhere((n) => n.debugLabel == 'detail-episodes')
        .requestFocus();
    await tester.pump();
    expect(inList(), isTrue);
    // From the still to the row, which Enter opens.
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(inList(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.byType(MarqueeEpisodeSheet), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });


  testWidgets('a page opened on a late season scrolls the tab bar to its '
      'tab, though focus is elsewhere', (tester) async {
    itemsApi.extraSeasons = 12;
    MarqueeOpenOn.set(seriesId: 'show', seasonId: 'season-15');
    await openShow(tester);
    await tester.pump(const Duration(seconds: 1));

    final bar = find.descendant(
      of: find.byType(MarqueeTabs),
      matching: find.byType(Scrollable),
    );
    final tab = find.descendant(
      of: find.byType(MarqueeTabs),
      matching: find.text('Season 15'),
    );
    final view = tester.getRect(bar.first);
    final rect = tester.getRect(tab);
    expect(rect.left, greaterThanOrEqualTo(view.left));
    expect(rect.right, lessThanOrEqualTo(view.right));
    // Scrolled, not focused: focus stays where the page put it.
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<MarqueeTabs>(),
      isNull,
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a picked poster without focus has its own look: a faint '
      'ring and no zoom', (tester) async {
    await openShow(tester);
    final poster = find.text('Season 2').last;
    await tester.ensureVisible(poster);
    await tester.tap(poster);
    await tester.pump(const Duration(milliseconds: 600));

    final card = tester.widget<MediaCard>(
      find.ancestor(of: poster, matching: find.byType(MediaCard)),
    );
    expect(card.externalIsFocused, isTrue);
    expect(card.cardFocusExpansion, isFalse);
    expect(card.focusColor!.a, lessThan(1));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a long press on a season poster picks it and opens its More '
      'menu', (tester) async {
    // One button on the row, so the rest are behind More.
    await prefs.set(UserPreferences.detailButtonsMaxVisible, 1);
    await openShow(tester);
    final poster = find.text('Season 2').last;
    await tester.ensureVisible(poster);
    // Counted before, so a More label already on screen can't pass for the
    // menu.
    final before = find.text('More Actions').evaluate().length;
    await tester.longPress(poster);
    await tester.pump(const Duration(milliseconds: 300));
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
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('The second season.'), findsOneWidget);
    expect(find.text('More Actions').evaluate().length, before + 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a season menu still waiting is dropped when another page '
      'goes on top', (tester) async {
    await prefs.set(UserPreferences.detailButtonsMaxVisible, 1);
    await openShow(tester, withPlayer: true);
    final poster = find.text('Season 2').last;
    await tester.ensureVisible(poster);
    await tester.longPress(poster);
    await tester.pump(const Duration(milliseconds: 300));

    // Another page on top before the season is in.
    GoRouter.of(tester.element(poster)).push(Destinations.audioPlayer);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['season-2']!.complete({
      'Id': 'season-2',
      'Name': 'Season 2',
      'Type': 'Season',
      'IndexNumber': 2,
      'SeriesId': 'show',
      'SeriesName': 'The Show',
    });
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('audio player'), findsOneWidget);
    expect(find.text('More Actions'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a picked season keeps the show\'s line under the logo: no '
      'season name there', (tester) async {
    await openShow(tester, item: {...show, 'Taglines': const []});
    Finder underLogo(String text) => find.descendant(
      of: find.byType(MarqueeHero),
      matching: find.text(text),
    );
    final poster = find.text('Season 2').last;
    await tester.ensureVisible(poster);
    await tester.tap(poster);
    await tester.pump(const Duration(milliseconds: 600));
    itemsApi.pending['season-2']!.complete({
      'Id': 'season-2',
      'Name': 'Season 2',
      'Type': 'Season',
      'IndexNumber': 2,
      'SeriesId': 'show',
      'Overview': 'The second season.',
    });
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('The second season.'), findsOneWidget);
    expect(underLogo('Season 2'), findsNothing);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on the Series tab a show\'s pills sit after the Seasons '
      'title, not in the info line', (tester) async {
    await openShow(
      tester,
      item: {
        ...show,
        'Status': 'Continuing',
        'Genres': ['Drama'],
      },
    );
    final pill = find.text('Continuing');
    expect(pill, findsOneWidget);
    expect(
      find.descendant(of: find.byType(MarqueeHero), matching: pill),
      findsNothing,
    );
    expect(find.text('3 Seasons · Drama'), findsOneWidget);
    final title = tester.getRect(find.text('2 Seasons'));
    final rect = tester.getRect(pill);
    expect(rect.left, greaterThan(title.right));
    expect(rect.center.dy, moreOrLessEquals(title.center.dy, epsilon: 4));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('the next episode pill sits after the last season\'s title '
      'only', (tester) async {
    GetIt.instance.registerSingleton<UpcomingEpisodeService>(_Upcoming());
    addTearDown(GetIt.instance.unregister<UpcomingEpisodeService>);
    await openShow(tester);
    final next = find.textContaining('(S3:E1)');
    expect(next, findsOneWidget);

    await tester.tap(find.text('Season 1').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(next, findsNothing);

    await tester.tap(find.text('Season 2').first);
    await tester.pump(const Duration(milliseconds: 600));
    expect(next, findsOneWidget);
    final title = tester.getRect(find.text('Season 2 · 2 episodes'));
    final rect = tester.getRect(next);
    expect(rect.left, greaterThan(title.right));
    expect(rect.center.dy, moreOrLessEquals(title.center.dy, epsilon: 4));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('on TV, Up from the cast to the season posters brings the '
      'page back to the top', (tester) async {
    await openShow(
      tester,
      layout: InterfaceLayout.tv,
      item: {
        ...show,
        'People': [
          for (var i = 0; i < 14; i++)
            {'Id': 'p$i', 'Name': 'Actor $i', 'Type': 'Actor'},
        ],
      },
    );
    tester.view.devicePixelRatio = 2;
    await tester.pump(const Duration(seconds: 1));
    ScrollPosition page() =>
        tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    bool focusIn(String label) {
      final focus = FocusManager.instance.primaryFocus;
      return focus != null &&
          [focus, ...focus.ancestors].any((n) => n.debugLabel == label);
    }

    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(focusIn('detail-people-cast'), isTrue);
    expect(page().pixels, greaterThan(0));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(focusIn('detail-row-seasons'), isTrue);
    expect(page().pixels, 0);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('a page opened on a season keeps its skeleton until the '
      'seasons are in, rather than showing the Series tab first', (
    tester,
  ) async {
    itemsApi.seasonsGate = Completer<void>();
    MarqueeOpenOn.set(
      seriesId: 'show',
      seasonId: 'season-2',
      episodeId: 'ep-2-1',
    );
    await openShow(tester);

    expect(find.byType(MarqueeSkeleton), findsOneWidget);
    expect(find.byType(MarqueeTabs), findsNothing);

    itemsApi.seasonsGate!.complete();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(MarqueeSkeleton), findsNothing);
    expect(find.text('Season 2 · 2 episodes'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('an episode page covered while it loads opens its show once '
      'back on top', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );
    var opened = 0;
    final router = GoRouter(
      observers: [routeLifecycleObserver],
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('home')),
        GoRoute(
          path: '/episode',
          builder: (_, _) => const ItemDetailScreen(itemId: 'ep-2-1'),
        ),
        GoRoute(path: '/cover', builder: (_, _) => const Text('cover')),
        GoRoute(
          path: '/item/:id',
          builder: (_, state) {
            opened++;
            return Text('page ${state.pathParameters['id']}');
          },
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    unawaited(router.push('/episode'));
    await tester.pump();
    unawaited(router.push('/cover'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    // The episode comes in under the other page: no redirect yet.
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump();
    itemsApi.pending['show']?.complete(show);
    await tester.pump(const Duration(milliseconds: 600));
    expect(opened, 0);

    // Back on top, it goes.
    router.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('page show'), findsOneWidget);
    expect(opened, 1);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });

  testWidgets('an episode card opens its show at once, without waiting for '
      'the full episode', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1440, 900);
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.marquee,
    );
    final card = AggregatedItem(
      id: 'ep-2-1',
      serverId: 'http://test-server',
      rawData: episode(2, 1),
    );
    var opened = 0;
    final router = GoRouter(
      routes: [
        // Home, with the card the episode page opens from.
        GoRoute(path: '/', builder: (_, _) => const Text('home')),
        GoRoute(
          path: '/episode',
          builder: (_, _) => ItemDetailScreen(itemId: 'ep-2-1', cardItem: card),
        ),
        GoRoute(
          path: '/item/:id',
          builder: (_, state) {
            opened++;
            return Text('page ${state.pathParameters['id']}');
          },
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    unawaited(router.push('/episode'));
    await tester.pump();
    await tester.pump();

    // The show's page is on its way before the full episode came.
    expect(opened, 1);
    // It lands on the episode's page as that leaves, which builds it again:
    // no second show page.
    itemsApi.pending['ep-2-1']!.complete(episode(2, 1));
    await tester.pump();
    itemsApi.pending['show']!.complete(show);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('page show'), findsOneWidget);
    expect(opened, 1);
    final open = MarqueeOpenOn.take('show');
    expect(open?.seasonId, 'season-2');
    expect(open?.episodeId, 'ep-2-1');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 4));
  });
}
