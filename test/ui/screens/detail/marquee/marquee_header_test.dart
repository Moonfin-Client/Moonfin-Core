import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart'
    show DetailActionButtons;
import 'package:moonfin/ui/screens/detail/marquee/marquee_bulbs.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_episode_list.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_header.dart';
import 'package:moonfin/ui/screens/detail/nouveau/details/nouveau_details_section.dart';
import 'package:moonfin/ui/screens/detail/nouveau/hero/nouveau_action_buttons.dart';
import 'package:moonfin/ui/screens/detail/nouveau/hero/nouveau_hero.dart';
import 'package:moonfin/ui/screens/detail/nouveau/hero/nouveau_track_summary.dart';
import 'package:moonfin/ui/screens/detail/nouveau/nouveau_detail_content.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_landscape_media_card.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_poster_card.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_segmented_selector.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _ImageApi extends Mock implements ImageApi {}

class _PluginSync extends Mock implements PluginSyncService {}

class _SessionRepository extends Mock implements SessionRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _QueueService extends Mock implements QueueService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;
  late UserPreferences prefs;

  Map<String, dynamic> series() => {
    'Id': 'series-1',
    'Name': 'The Show',
    'Type': 'Series',
    'Overview': 'The whole show.',
    'Genres': const ['Animation', 'Comedy'],
    'Status': 'Continuing',
    'ProductionYear': 1997,
    'CommunityRating': 8.7,
    'ProviderIds': const {},
    // A cast, so the page has a section under the season posters.
    'People': [
      for (var i = 1; i <= 6; i++)
        {'Id': 'person-$i', 'Name': 'Actor $i', 'Type': 'Actor'},
    ],
  };

  // A film left 24 minutes in, with a French soundtrack.
  Map<String, dynamic> movie() => {
    'Id': 'movie-1',
    'Name': 'The Film',
    'Type': 'Movie',
    'Overview': 'The whole film.',
    'Genres': const ['Comedy'],
    'ProductionYear': 2026,
    'RunTimeTicks': 91 * 60 * 10000000,
    'ProviderIds': const {},
    'UserData': {
      'PlaybackPositionTicks': 24 * 60 * 10000000,
      'PlayedPercentage': 26.0,
    },
    'MediaSources': [
      {
        'Id': 'source-movie',
        'Size': 2630000000,
        'MediaStreams': [
          {
            'Type': 'Video',
            'Index': 0,
            'Codec': 'hevc',
            'Width': 1920,
            'Height': 1080,
          },
          {
            'Type': 'Audio',
            'Index': 1,
            'Codec': 'eac3',
            'Channels': 6,
            'Language': 'fre',
          },
        ],
      },
    ],
  };

  Map<String, dynamic> season(int number) => {
    'Id': 'season-$number',
    'Name': 'Book $number',
    'Type': 'Season',
    'IndexNumber': number,
    'SeriesId': 'series-1',
    'SeriesName': 'The Show',
    'Overview': 'Season $number synopsis.',
    'ProviderIds': const {},
  };

  Map<String, dynamic> episode(int season, int number) => {
    'Id': 'episode-$season-$number',
    'Name': 'Episode $season.$number',
    'Type': 'Episode',
    'IndexNumber': number,
    'ParentIndexNumber': season,
    'SeasonId': 'season-$season',
    'SeriesId': 'series-1',
    'SeriesName': 'The Show',
    'Overview': 'Synopsis of $season.$number.',
    'RunTimeTicks': 22 * 60 * 10000000,
    'ProviderIds': const {},
    // Season 2 was left six minutes into its second episode.
    if (season == 2 && number == 2)
      'UserData': {
        'PlaybackPositionTicks': 6 * 60 * 10000000,
        'PlayedPercentage': 27.0,
      },
    // The third episode carries what a season never has: a rating, a genre
    // and the technical badges.
    if (number == 3) ...{
      'CommunityRating': 8.1,
      'Genres': const ['Drama'],
      'MediaSources': [
        {
          'Id': 'source-$season-$number',
          'Size': 214000000,
          'MediaStreams': [
            {
              'Type': 'Video',
              'Index': 0,
              'Codec': 'hevc',
              'Width': 1920,
              'Height': 1080,
            },
            {
              'Type': 'Audio',
              'Index': 1,
              'Codec': 'aac',
              'Channels': 2,
              'Language': 'fre',
            },
            {'Type': 'Subtitle', 'Index': 2, 'Language': 'eng'},
          ],
        },
      ],
    },
  };

  setUp(() async {
    await GetIt.instance.reset();
    client = _Client();
    itemsApi = _ItemsApi();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.tmdbReviewsAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    GetIt.instance.registerSingleton<UserRepository>(UserRepository());
    GetIt.instance.registerSingleton<PlaybackManager>(_PlaybackManager());
    GetIt.instance.registerSingleton<OfflineRepository>(_OfflineRepository());
    when(
      () => GetIt.instance<PlaybackManager>().queueService,
    ).thenReturn(_QueueService());
    final offline = GetIt.instance<OfflineRepository>();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(
      () => offline.getSeriesEpisodes(any()),
    ).thenAnswer((_) async => const []);
    when(
      () => offline.getSeasonEpisodes(any()),
    ).thenAnswer((_) async => const []);
    final seerrStore = PreferenceStore();
    await seerrStore.init();
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(seerrStore, _SessionRepository()),
    );

    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    GetIt.instance.registerSingleton<RowDataSource>(RowDataSource(client));
    GetIt.instance.registerSingleton<MediaServerClient>(client);

    final items = <String, Map<String, dynamic>>{
      'series-1': series(),
      'movie-1': movie(),
      'season-1': season(1),
      'season-2': season(2),
      for (final s in [1, 2])
        for (final e in [1, 2, 3]) 'episode-$s-$e': episode(s, e),
    };
    for (final MapEntry(:key, :value) in items.entries) {
      when(() => itemsApi.getItem(key)).thenAnswer((_) async => value);
      when(
        () => itemsApi.getItem(key, mediaSourceId: any(named: 'mediaSourceId')),
      ).thenAnswer((_) async => value);
    }
    when(
      () => itemsApi.getSeasons('series-1', fields: any(named: 'fields')),
    ).thenAnswer((_) async => {
      'Items': [season(1), season(2)],
    });
    for (final s in [1, 2]) {
      when(
        () => itemsApi.getEpisodes(
          'series-1',
          seasonId: 'season-$s',
          fields: any(named: 'fields'),
        ),
      ).thenAnswer((_) async => {
        'Items': [for (final e in [1, 2, 3]) episode(s, e)],
      });
    }
  });

  tearDown(() => GetIt.instance.reset());

  ItemDetailViewModel createVm(
    String itemId, {
    AggregatedItem? cardItem,
    String? contextSeasonId,
    List<AggregatedItem>? seasonEpisodes,
  }) => ItemDetailViewModel(
    itemId: itemId,
    contextSeasonId: contextSeasonId,
    client: client,
    mutations: ItemMutationRepository(client),
    mdbListRepository: MdbListRepository(client, TmdbRepository(client)),
    tmdbRepository: TmdbRepository(client),
    cardItem: cardItem,
    seasonEpisodes: seasonEpisodes,
  );

  Future<void> pumpMarquee(
    WidgetTester tester, {
    String? openSeasonId,
    String? openEpisodeId,
    Size size = const Size(1600, 2400),
    FocusNode? entryNode,
    bool autoPlay = false,
    bool routed = false,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);

    final vm = createVm('series-1');
    await vm.load();
    final details = ValueNotifier<NouveauDetailsSource?>(null);
    final page = Scaffold(
          body: Builder(
            builder: (context) => NouveauDetailContent(
            heroTop: marqueeHeaderTop(context, prefs),
            initialFocusNode: entryNode,
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            selectedMediaSourceId: null,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
            sectionOrder: marqueeSectionOrder,
            detailsFrom: details,
            headerBuilder: (key, onNavigateDown) => MarqueeHeader(
              key: key,
              seriesViewModel: vm,
              createViewModel: createVm,
              prefs: prefs,
              visibility: DetailSectionVisibility.all,
              selectedMediaSourceId: null,
              onSelectedMediaSourceChanged: (_) {},
              initialFocusNode: entryNode,
              autoPlay: autoPlay,
              actionsExpanded: false,
              onActionsExpandedChanged: (_) {},
              onNavigateDown: onNavigateDown,
              openSeasonId: openSeasonId,
              openEpisodeId: openEpisodeId,
              detailsFrom: details,
            ),
          ),
          ),
        );
    final theme = AppTheme.buildTheme(ThemeRegistry.active);
    await tester.pumpWidget(
      routed
          // Any page it opens, the player say, just shows where it goes.
          ? MaterialApp.router(
              theme: theme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: GoRouter(
                routes: [GoRoute(path: '/', builder: (_, _) => page)],
                errorBuilder: (_, state) => Text('opened ${state.uri}'),
              ),
            )
          : MaterialApp(
              theme: theme,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: page,
            ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
  }

  Finder cardOf(String id) => find.byWidgetPredicate(
    (widget) => widget is NouveauLandscapeMediaCard && widget.item.id == id,
  );

  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
  }

  Finder posterOf(String title) => find.byWidgetPredicate(
    (widget) => widget is NouveauPosterCard && widget.title == title,
  );

  List<String> pickedIds(WidgetTester tester) => [
    for (final card in tester.widgetList<NouveauLandscapeMediaCard>(
      find.byType(NouveauLandscapeMediaCard),
    ))
      if (card.isSelected) card.item.id,
  ];

  Finder bulbsOf(String id) => find.byWidgetPredicate(
    (widget) => widget is MarqueeBulbs && widget.key == ValueKey(id),
  );

  bool chasing(WidgetTester tester, String id) =>
      tester.widget<MarqueeBulbs>(bulbsOf(id)).chasing;

  List<String> rowItemIds(WidgetTester tester) => [
    for (final card in tester.widgetList<NouveauLandscapeMediaCard>(
      find.byType(NouveauLandscapeMediaCard),
    ))
      card.item.id,
  ];

  bool focusInRow() =>
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<LockedFocusRow<AggregatedItem>>() !=
      null;

  test('cast, reviews and similar titles come first, in that order', () {
    expect(marqueeSectionOrder.take(3), [
      NouveauSection.people,
      NouveauSection.reviews,
      NouveauSection.discovery,
    ]);
    expect(marqueeSectionOrder, isNot(contains(NouveauSection.episodes)));
  });

  testWidgets('the series tab lists every season, with no episode row', (
    tester,
  ) async {
    await pumpMarquee(tester);

    expect(find.text('Series'), findsOneWidget);
    expect(find.text('Book 1'), findsWidgets);
    expect(find.text('Book 2'), findsWidgets);
    expect(find.byType(NouveauLandscapeMediaCard), findsNothing);
  });

  testWidgets('a season lists only its episodes and opens where it was left', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-2');

    expect(rowItemIds(tester), ['episode-2-1', 'episode-2-2', 'episode-2-3']);
    expect(pickedIds(tester), ['episode-2-2']);
    expect(find.text('Synopsis of 2.2.'), findsOneWidget);
    expect(find.text('Season 2 synopsis.'), findsNothing);
  });

  testWidgets('a season never started opens on its first episode', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');

    expect(pickedIds(tester), ['episode-1-1']);
    expect(find.text('Synopsis of 1.1.'), findsOneWidget);
  });

  testWidgets('switching tabs swaps the row in place', (tester) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    expect(rowItemIds(tester).first, 'episode-1-1');

    await tester.tap(find.text('Book 2').first);
    await settle(tester);

    expect(rowItemIds(tester).first, 'episode-2-1');
  });

  testWidgets('switching seasons never shows the season in the hero', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    final pending = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('episode-2-2')).thenAnswer((_) => pending.future);
    when(
      () => itemsApi.getItem(
        'episode-2-2',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) => pending.future);

    await tester.tap(find.text('Book 2').first);
    await settle(tester);
    // Season 1's episode stays up, still picked, while season 2's loads.
    // Neither season itself ever takes the hero.
    expect(find.text('Synopsis of 1.1.'), findsOneWidget);
    expect(find.text('Season 1 synopsis.'), findsNothing);
    expect(find.text('Season 2 synopsis.'), findsNothing);
    expect(pickedIds(tester), ['episode-1-1']);

    pending.complete(episode(2, 2));
    await settle(tester);
    expect(find.text('Synopsis of 2.2.'), findsOneWidget);
    expect(rowItemIds(tester).first, 'episode-2-1');
  });

  testWidgets('the selected tab has its bulbs, chasing while its season loads', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    expect(chasing(tester, 'season-1'), isFalse);

    final pending = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('season-2')).thenAnswer((_) => pending.future);
    when(
      () => itemsApi.getItem(
        'season-2',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) => pending.future);

    await tester.tap(find.text('Book 2').first);
    await settle(tester);
    expect(bulbsOf('season-1'), findsNothing);
    expect(chasing(tester, 'season-2'), isTrue);

    pending.complete(season(2));
    await settle(tester);
    expect(chasing(tester, 'season-2'), isFalse);
  });

  testWidgets('a picked poster shows its season, and a second click opens it', (
    tester,
  ) async {
    await pumpMarquee(tester);
    final before = tester.getTopLeft(posterOf('Book 2')).dy;

    expect(find.text('Continuing'), findsOneWidget);

    await tester.tap(posterOf('Book 2'));
    await settle(tester);
    // The series stays, with the season's name for its status and the
    // season's synopsis.
    expect(find.text('Season 2 synopsis.'), findsOneWidget);
    expect(find.text('The whole show.'), findsNothing);
    expect(find.text('Continuing'), findsNothing);
    expect(find.text('ANIMATION  •  COMEDY'), findsOneWidget);
    expect(find.text('Book 2'), findsNWidgets(3));
    final poster = tester.getSize(posterOf('Book 2'));
    expect(poster.height / poster.width, closeTo(1.5, 0.01));
    expect(tester.widget<NouveauPosterCard>(posterOf('Book 2')).isSelected, isTrue);
    expect(tester.getTopLeft(posterOf('Book 2')).dy, before);
    expect(find.byType(NouveauLandscapeMediaCard), findsNothing);

    // The Series tab again brings the series back.
    await tester.tap(find.text('Series'));
    await settle(tester);
    expect(find.text('Season 2 synopsis.'), findsNothing);

    await tester.tap(posterOf('Book 2'));
    await settle(tester);
    await tester.tap(posterOf('Book 2'));
    await settle(tester);
    expect(rowItemIds(tester).first, 'episode-2-1');
  });

  testWidgets('Play on a started episode only says where it resumes', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-2');

    expect(find.textContaining('Resume from 6m'), findsOneWidget);
    expect(find.textContaining('remaining'), findsNothing);
    // No progress bar under the label either.
    final row = tester.widget<NouveauActionButtons>(
      find.byType(NouveauActionButtons),
    );
    expect(row.primaryAction?.progress, isNull);
  });

  testWidgets("an episode card's menu is the action row's, for that episode", (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    final rowLabels = [
      for (final action in tester
          .widget<NouveauActionButtons>(find.byType(NouveauActionButtons))
          .secondaryActions)
        action.label,
    ];

    await tester.longPress(cardOf('episode-1-3'));
    await settle(tester);

    expect(pickedIds(tester), ['episode-1-3']);
    expect(find.text('Synopsis of 1.3.'), findsOneWidget);
    // Every row action is listed, the ones on show in the row too.
    for (final label in rowLabels) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    expect(find.text('Play'), findsNWidgets(2));
    expect(find.text('Hide from Next Up'), findsNothing);
  });

  testWidgets('an episode link opens its season with that episode picked', (
    tester,
  ) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      openEpisodeId: 'episode-1-2',
    );

    expect(pickedIds(tester), ['episode-1-2']);
    expect(find.text('Synopsis of 1.2.'), findsOneWidget);
  });

  testWidgets('clicking a card hands the hero and the details to it', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    expect(find.text('Synopsis of 1.1.'), findsOneWidget);

    await tester.tap(cardOf('episode-1-3'));
    await settle(tester);

    expect(find.text('Synopsis of 1.3.'), findsOneWidget);
    expect(find.text('Synopsis of 1.1.'), findsNothing);
    // The title sits under the logo, since the cards no longer carry one.
    expect(find.text('Episode 1.3'), findsOneWidget);
    final section = tester.widget<NouveauDetailsSection>(
      find.byType(NouveauDetailsSection),
    );
    expect(section.item.id, 'episode-1-3');
  });

  testWidgets('the hero keeps what it shows until the pick has loaded', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    final pending = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('episode-1-3')).thenAnswer((_) => pending.future);
    when(
      () => itemsApi.getItem(
        'episode-1-3',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) => pending.future);

    await tester.tap(cardOf('episode-1-3'));
    await settle(tester);

    // Picked at once, but the episode before stays up, with nothing half
    // drawn.
    expect(pickedIds(tester), ['episode-1-3']);
    expect(find.text('Synopsis of 1.1.'), findsOneWidget);

    pending.complete(episode(1, 3));
    await settle(tester);

    expect(find.text('Synopsis of 1.3.'), findsOneWidget);
    expect(find.text('Synopsis of 1.1.'), findsNothing);
  });

  testWidgets('the cards carry no title block under the artwork', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');

    for (final card in tester.widgetList<NouveauLandscapeMediaCard>(
      find.byType(NouveauLandscapeMediaCard),
    )) {
      expect(card.hideDetails, isTrue);
    }
  });

  testWidgets('a phone held upright lists the episodes instead of a row', (
    tester,
  ) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(400, 2400),
    );

    expect(find.byType(MarqueeEpisodeList), findsOneWidget);
    expect(find.byType(NouveauLandscapeMediaCard), findsNothing);
    expect(find.text('1. Episode 1.1'), findsOneWidget);
    // Nothing is picked in a list, so the hero keeps the season.
    expect(find.text('Season 1 synopsis.'), findsOneWidget);
  });

  testWidgets('a picked episode says when it ends', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    await tester.tap(cardOf('episode-1-2'));
    await settle(tester);

    expect(find.textContaining('Ends at'), findsOneWidget);
  });

  testWidgets('the row stays put between a plain episode and a richer one', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    final before = tester.getTopLeft(cardOf('episode-1-1')).dy;

    await tester.tap(cardOf('episode-1-3'));
    await settle(tester);
    expect(find.text('Synopsis of 1.3.'), findsOneWidget);
    expect(tester.getTopLeft(cardOf('episode-1-1')).dy, before);

    await tester.tap(cardOf('episode-1-1'));
    await settle(tester);
    expect(tester.getTopLeft(cardOf('episode-1-1')).dy, before);
  });

  testWidgets('a card the pointer picked is where focus comes back to', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-1');
    await tester.tap(cardOf('episode-1-3'));
    await settle(tester);

    final row = tester.state<LockedFocusRowState<AggregatedItem>>(
      find.byType(LockedFocusRow<AggregatedItem>),
    );
    row.requestFocusFromMemory();
    await settle(tester);

    expect(pickedIds(tester), ['episode-1-3']);
  });

  testWidgets('Play on a season plays the episode it opens on', (
    tester,
  ) async {
    await pumpMarquee(tester, openSeasonId: 'season-2', autoPlay: true);

    // The season opens where it was left, and Marquee plays that episode.
    final hero = tester.widget<NouveauHero>(find.byType(NouveauHero));
    expect(hero.item.id, 'episode-2-2');
    // Leaving the autoplay address is the first step, and this test has no
    // router for it.
    expect('${tester.takeException()}', contains('GoRouter'));
  });

  testWidgets('without autoplay nothing starts on its own', (tester) async {
    await pumpMarquee(tester, openSeasonId: 'season-2');
    expect(tester.takeException(), isNull);
  });

  testWidgets('on TV an episode opened from Home has focus on its card', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      openEpisodeId: 'episode-1-2',
      size: const Size(960, 540),
    );
    await settle(tester);

    expect(focusInRow(), isTrue);
    expect(pickedIds(tester), ['episode-1-2']);
    // Its play mark is as small as the watched tick.
    final play = find.descendant(
      of: cardOf('episode-1-2'),
      matching: find.byIcon(Icons.play_arrow_rounded),
    );
    expect(
      tester.getSize(find.ancestor(of: play, matching: find.byType(Container)).first),
      const Size(26, 26),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settle(tester);
    expect(focusInRow(), isTrue);
    expect(pickedIds(tester), ['episode-1-3']);
  });

  testWidgets('on TV holding Select on the picked episode opens its menu '
      'at once', (tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      openEpisodeId: 'episode-1-2',
      size: const Size(960, 540),
    );
    await settle(tester);
    expect(focusInRow(), isTrue);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    // The hold, then one frame.
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();
    await tester.pump();
    expect(find.byType(Dialog), findsOneWidget);
    // A long list scrolls on a short screen rather than running off it.
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(SingleChildScrollView),
      ),
      findsOneWidget,
    );
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
  });

  testWidgets('a TV screen shows the tabs, the whole row and Play at once', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(960, 540),
    );

    expect(tester.getTopLeft(find.text('Series')).dy, greaterThan(0));
    expect(
      tester.getBottomLeft(cardOf('episode-1-1')).dy,
      lessThanOrEqualTo(540),
    );
    expect(
      tester.getBottomLeft(find.byType(NouveauActionButtons)).dy,
      lessThanOrEqualTo(540),
    );

    // The remote picks the third episode.
    final row = tester.getTopLeft(cardOf('episode-1-1')).dy;
    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusFromMemory();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settle(tester);
    expect(pickedIds(tester), ['episode-1-3']);
    // The remote stays on the row, with Play left for when it goes down.
    expect(focusInRow(), isTrue);
    // The date and the rating share one line. The score sits in the top
    // half of its two line badge, and a second line would be ~30px lower.
    expect(
      tester.getCenter(find.text('8.1')).dy,
      closeTo(tester.getCenter(find.text('S1 E3')).dy, 12),
    );
    expect(tester.getTopLeft(cardOf('episode-1-1')).dy, row);
  });

  testWidgets('on TV the remote stays on a season poster and shows them whole', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));

    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusFromMemory();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settle(tester);
    await settle(tester);

    expect(tester.widget<NouveauPosterCard>(posterOf('Book 2')).isSelected, isTrue);
    expect(focusInRow(), isTrue);
    expect(tester.getBottomLeft(posterOf('Book 2')).dy, lessThanOrEqualTo(540));
    expect(
      tester.getTopLeft(find.text('Season 2 synopsis.')).dy,
      greaterThanOrEqualTo(0),
    );
  });

  testWidgets('on TV a season opened from its poster shows from the top', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));
    double page() =>
        Scrollable.of(tester.element(find.byType(MarqueeHeader))).position.pixels;

    // Down to the bottom of the page, then back up to the posters, which
    // leaves the page scrolled to show them whole.
    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusFromMemory();
    await settle(tester);
    for (var i = 0; i < 8; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settle(tester);
    }
    var ups = 0;
    while (!focusInRow() && ups++ < 12) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settle(tester);
    }
    expect(focusInRow(), isTrue);
    expect(page(), greaterThan(0));

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settle(tester);
    await settle(tester);
    expect(find.byType(NouveauPosterCard), findsNothing);
    expect(page(), 0);

    // Up from the episodes stops at the tabs, short of the menu.
    expect(focusInRow(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await settle(tester);
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<NouveauSegmentedSelector<String>>(),
      isNotNull,
    );
  });

  testWidgets("a season leaves the show's info to the Series tab and ends its "
      'buttons with what will play', (tester) async {
    await prefs.set(UserPreferences.detailShowTechnicalDetails, true);
    await pumpMarquee(tester, openSeasonId: 'season-1');
    await tester.tap(cardOf('episode-1-3'));
    await settle(tester);

    expect(find.text('DRAMA'), findsNothing);
    // The badges are gone from the hero. The Details section keeps its own.
    expect(
      find.descendant(
        of: find.byType(NouveauHero),
        matching: find.text('HEVC'),
      ),
      findsNothing,
    );
    final summary = find.descendant(
      of: find.byType(NouveauActionButtons),
      matching: find.byType(NouveauTrackSummary),
    );
    expect(summary, findsOneWidget);
    final tracks = tester.widget<NouveauTrackSummary>(summary);
    expect(tracks.audio, 'FRE');
    expect(tracks.subtitles, isNotNull);
    expect(tracks.resolution, '1080p');
    expect(tracks.size, '204 MB');

    // The Series tab still shows the show's genres and status.
    await tester.tap(find.text('Series'));
    await settle(tester);
    expect(find.text('ANIMATION  •  COMEDY'), findsOneWidget);
    expect(find.text('Continuing'), findsOneWidget);
    expect(find.byType(NouveauTrackSummary), findsNothing);
  });

  testWidgets("on TV the show's ratings get a line under its year", (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));

    expect(
      tester.getCenter(find.text('8.7')).dy,
      greaterThan(tester.getBottomLeft(find.text('1997')).dy),
    );
    // The genres sit under the logo, as on the other screens.
    expect(
      tester.getTopLeft(find.text('ANIMATION  •  COMEDY')).dy,
      greaterThan(
        tester
            .getBottomLeft(
              find.descendant(
                of: find.byType(NouveauHero),
                matching: find.text('The Show'),
              ),
            )
            .dy,
      ),
    );
  });

  testWidgets('on TV coming back up to the season posters shows them whole', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));

    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusFromMemory();
    await settle(tester);
    // Down to the bottom of the page, then back up to the posters.
    var downs = 0;
    while (focusInRow() && downs++ < 3) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settle(tester);
    }
    for (var i = 0; i < 6; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settle(tester);
    }
    var ups = 0;
    while (!focusInRow() && ups++ < 12) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settle(tester);
    }
    await settle(tester);

    expect(focusInRow(), isTrue);
    expect(tester.getBottomLeft(posterOf('Book 1')).dy, lessThanOrEqualTo(540));
    expect(tester.getTopLeft(posterOf('Book 1')).dy, greaterThanOrEqualTo(0));
  });

  testWidgets("on TV a season's tab takes the remote to its next episode", (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));

    tester
        .state<NouveauSegmentedSelectorState<String>>(
          find.byType(NouveauSegmentedSelector<String>),
        )
        .requestFocusAt('season-2');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settle(tester);
    await settle(tester);

    // Season 2 was left part way through its second episode.
    expect(focusInRow(), isTrue);
    expect(
      tester.widget<NouveauLandscapeMediaCard>(cardOf('episode-2-2')).isFocused,
      isTrue,
    );
    expect(pickedIds(tester), ['episode-2-2']);
  });

  testWidgets('on TV Down from the navbar lands on the tabs, then the row', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    final entry = FocusNode(debugLabel: 'screenEntry');
    addTearDown(entry.dispose);

    bool focusInTabs() =>
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<NouveauSegmentedSelector<String>>() !=
        null;

    // A season, left on one of its cards.
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(960, 540),
      entryNode: entry,
    );
    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusFromMemory();
    await settle(tester);

    expect(NavigationLayout.focusDetailsPlayButton(), isTrue);
    await settle(tester);
    expect(focusInTabs(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await settle(tester);
    expect(focusInRow(), isTrue);

    // The Series tab, where Resume used to take it.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await settle(tester);
    expect(focusInTabs(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settle(tester);
    expect(find.text('Continuing'), findsOneWidget);
    FocusManager.instance.primaryFocus?.unfocus();
    await settle(tester);
    expect(NavigationLayout.focusDetailsPlayButton(), isTrue);
    await settle(tester);
    expect(focusInTabs(), isTrue);
  });

  testWidgets('moving along the season posters never shows the show synopsis', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(tester, size: const Size(960, 540));

    tester
        .state<LockedFocusRowState<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .requestFocusAt(0);
    await settle(tester);
    expect(find.text('Season 1 synopsis.'), findsOneWidget);

    // Season 2 takes its time, the way a real server does.
    final pending = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('season-2')).thenAnswer((_) => pending.future);
    when(
      () => itemsApi.getItem(
        'season-2',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) => pending.future);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    final seen = <String>[];
    for (var i = 0; i < 80; i++) {
      await tester.pump(const Duration(milliseconds: 16));
      for (final text in [
        'The whole show.',
        'Season 1 synopsis.',
        'Season 2 synopsis.',
      ]) {
        if (find.text(text).evaluate().isNotEmpty &&
            (seen.isEmpty || seen.last != text)) {
          seen.add(text);
        }
      }
      if (i == 40) pending.complete(season(2));
    }
    expect(seen, ['Season 1 synopsis.', 'Season 2 synopsis.']);
  });

  testWidgets('a film shows only where it resumes, and what will play under '
      'its buttons', (tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(960, 540);
    addTearDown(tester.view.reset);
    final vm = createVm('movie-1');
    await vm.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: NouveauDetailContent(
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            selectedMediaSourceId: null,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
            sectionOrder: marqueeSectionOrder,
            showPlaybackProgress: false,
            trackSummary: NouveauTrackSummaryPlace.underActions,
          ),
        ),
      ),
    );
    await settle(tester);

    // A label too long for its pill scrolls, drawn twice.
    expect(find.textContaining('Resume from 24m'), findsWidgets);
    expect(find.textContaining('remaining'), findsNothing);
    final row = tester.widget<NouveauActionButtons>(
      find.byType(NouveauActionButtons),
    );
    expect(row.primaryAction?.progress, isNull);

    // With the technical details setting off, as it is by default.
    final summary = find.byType(NouveauTrackSummary);
    expect(summary, findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(NouveauActionButtons),
        matching: summary,
      ),
      findsNothing,
    );
    final tracks = tester.widget<NouveauTrackSummary>(summary);
    expect(tracks.audio, 'FRE');
    expect(tracks.resolution, '1080p');
    expect(tracks.size, '2.45 GB');
    expect(
      tester.getTopLeft(summary).dy,
      greaterThan(tester.getBottomLeft(find.byType(NouveauActionButtons)).dy),
    );
  });

  Finder inHero(String text) => find.descendant(
    of: find.byType(NouveauHero),
    matching: find.text(text),
  );

  testWidgets('on a phone the Series tab leads with the logo, all centered', (
    tester,
  ) async {
    await pumpMarquee(tester, size: const Size(400, 2400));

    // No logo in the test, so the show's name stands in for it.
    final logo = tester.getRect(inHero('The Show'));
    final genres = tester.getRect(inHero('ANIMATION  •  COMEDY'));
    expect(genres.top, greaterThan(logo.bottom));
    expect(genres.top - logo.bottom, lessThan(40));
    for (final rect in [
      logo,
      genres,
      tester.getRect(inHero('Continuing')),
    ]) {
      expect(rect.center.dx, closeTo(200, 2));
    }
    expect(
      tester.widget<Text>(inHero('The whole show.')).textAlign,
      TextAlign.justify,
    );
  });

  testWidgets('on a phone a season has its name under the logo, close to the '
      'tabs', (tester) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(400, 2400),
    );

    final logo = tester.getRect(inHero('The Show'));
    final title = tester.getRect(inHero('Book 1'));
    expect(title.top, greaterThanOrEqualTo(logo.bottom));
    expect(title.center.dx, closeTo(200, 2));
    // No empty genre line kept between the tabs and the logo.
    expect(logo.top - tester.getBottomLeft(find.text('Series')).dy, lessThan(100));
  });

  void failToLoad(String id) {
    when(() => itemsApi.getItem(id)).thenThrow(Exception('offline'));
    when(
      () => itemsApi.getItem(id, mediaSourceId: any(named: 'mediaSourceId')),
    ).thenThrow(Exception('offline'));
  }

  void loadAgain(String id, Map<String, dynamic> item) {
    when(() => itemsApi.getItem(id)).thenAnswer((_) async => item);
    when(
      () => itemsApi.getItem(id, mediaSourceId: any(named: 'mediaSourceId')),
    ).thenAnswer((_) async => item);
  }

  testWidgets('a season that fails to load offers Retry, as does its tab', (
    tester,
  ) async {
    failToLoad('season-2');
    await pumpMarquee(tester, openSeasonId: 'season-2');
    await settle(tester);

    expect(find.text('Retry'), findsOneWidget);
    expect(chasing(tester, 'season-2'), isFalse);

    loadAgain('season-2', season(2));
    await tester.tap(find.text('Retry'));
    await settle(tester);
    await settle(tester);
    expect(find.text('Retry'), findsNothing);
    expect(pickedIds(tester), ['episode-2-2']);
  });

  testWidgets('an opening episode that fails leaves the season in the hero', (
    tester,
  ) async {
    failToLoad('episode-2-2');
    await pumpMarquee(tester, openSeasonId: 'season-2');
    await settle(tester);

    expect(tester.widget<NouveauHero>(find.byType(NouveauHero)).item.id,
        'season-2');
    expect(chasing(tester, 'season-2'), isFalse);
  });

  testWidgets('a TV keeps the row even in a narrow upright window', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(400, 800),
    );

    expect(find.byType(MarqueeEpisodeList), findsNothing);
    expect(find.byType(LockedFocusRow<AggregatedItem>), findsOneWidget);
  });

  /// Stubs what playing needs, and returns the stubbed playItems call.
  Future<void> Function() stubPlayback() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(<dynamic>[]);
    final manager = GetIt.instance<PlaybackManager>();
    when(manager.consumeSkipExternalRoutingOnce).thenReturn(false);
    when(() => manager.bringupState).thenReturn(
      const PlaybackBringupState.idle(),
    );
    when(() => manager.playbackDeferredToExternalPlayer).thenReturn(false);
    Future<void> playItems() => manager.playItems(
      any(),
      startIndex: any(named: 'startIndex'),
      startPosition: any(named: 'startPosition'),
      audioStreamIndex: any(named: 'audioStreamIndex'),
      subtitleStreamIndex: any(named: 'subtitleStreamIndex'),
      audioSelectionExplicit: any(named: 'audioSelectionExplicit'),
      subtitleSelectionExplicit: any(named: 'subtitleSelectionExplicit'),
      mediaSourceId: any(named: 'mediaSourceId'),
      enableDirectPlay: any(named: 'enableDirectPlay'),
      enableDirectStream: any(named: 'enableDirectStream'),
    );
    when(playItems).thenAnswer((_) async {});
    return playItems;
  }

  /// What the last play asked for: the episode and the version.
  (String, String?) lastPlayed() {
    final manager = GetIt.instance<PlaybackManager>();
    final call = verify(
      () => manager.playItems(
        captureAny(),
        startIndex: captureAny(named: 'startIndex'),
        startPosition: any(named: 'startPosition'),
        audioStreamIndex: any(named: 'audioStreamIndex'),
        subtitleStreamIndex: any(named: 'subtitleStreamIndex'),
        audioSelectionExplicit: any(named: 'audioSelectionExplicit'),
        subtitleSelectionExplicit: any(named: 'subtitleSelectionExplicit'),
        mediaSourceId: captureAny(named: 'mediaSourceId'),
        enableDirectPlay: any(named: 'enableDirectPlay'),
        enableDirectStream: any(named: 'enableDirectStream'),
      ),
    );
    final [queue as List, start as int, source] = call.captured.sublist(
      call.captured.length - 3,
    );
    return ((queue[start] as AggregatedItem).id, source as String?);
  }

  Future<void> tapCardPlay(WidgetTester tester, String id) => tester.tap(
    find.descendant(
      of: cardOf(id),
      matching: find.byIcon(Icons.play_arrow_rounded),
    ),
    warnIfMissed: false,
  );

  testWidgets("a card's Play plays its episode with that episode's version", (
    tester,
  ) async {
    stubPlayback();
    await pumpMarquee(tester, openSeasonId: 'season-2', routed: true);
    expect(pickedIds(tester), ['episode-2-2']);
    // Another version picked for the episode in the hero.
    tester
        .widget<NouveauHero>(find.byType(NouveauHero))
        .onSelectedMediaSourceChanged('version-b');
    await settle(tester);

    await tapCardPlay(tester, 'episode-2-3');
    // Picked first, before the player covers the page.
    await tester.pump();
    expect(pickedIds(tester), ['episode-2-3']);
    await settle(tester);
    expect(lastPlayed(), ('episode-2-3', null));
    // Back from the player, the episode that has it plays with it.
    final player = find.textContaining('opened /');
    if (player.evaluate().isNotEmpty) {
      Navigator.of(tester.element(player)).pop();
      await settle(tester);
    }
    await tapCardPlay(tester, 'episode-2-2');
    await settle(tester);
    expect(lastPlayed(), ('episode-2-2', 'version-b'));
  });

  testWidgets('Play retries an episode that failed to load ahead', (
    tester,
  ) async {
    final playItems = stubPlayback();
    failToLoad('episode-2-3');
    await pumpMarquee(tester, openSeasonId: 'season-2', routed: true);

    // Still failing: it says so and plays nothing.
    await tapCardPlay(tester, 'episode-2-3');
    await settle(tester);
    expect(find.text('Failed to load'), findsOneWidget);
    verifyNever(playItems);

    // Back online, the same press plays it.
    loadAgain('episode-2-3', episode(2, 3));
    await tapCardPlay(tester, 'episode-2-3');
    await settle(tester);
    expect(lastPlayed().$1, 'episode-2-3');
  });

  testWidgets("a season whose episodes fail to load offers Retry", (
    tester,
  ) async {
    when(
      () => itemsApi.getEpisodes(
        'series-1',
        seasonId: 'season-2',
        fields: any(named: 'fields'),
      ),
    ).thenThrow(Exception('offline'));
    await pumpMarquee(tester, openSeasonId: 'season-2');
    await settle(tester);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets("on a phone the menu of the episode on top uses the hero's row", (
    tester,
  ) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      openEpisodeId: 'episode-1-2',
      size: const Size(400, 2400),
    );
    expect(
      tester.widget<NouveauHero>(find.byType(NouveauHero)).item.id,
      'episode-1-2',
    );

    await tester.tap(
      find
          .descendant(
            of: find.byType(MarqueeEpisodeList),
            matching: find.byTooltip('More'),
          )
          .at(1),
    );
    await settle(tester);

    // One row for the episode, so no key is used twice.
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DetailActionButtons && widget.itemId == 'episode-1-2',
        skipOffstage: false,
      ),
      findsOneWidget,
    );
    expect(find.byType(Dialog), findsOneWidget);
  });

  testWidgets("on a phone an episode's menu is the action row's", (
    tester,
  ) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(400, 2400),
    );

    await tester.tap(
      find
          .descendant(
            of: find.byType(MarqueeEpisodeList),
            matching: find.byTooltip('More'),
          )
          .at(2),
    );
    await settle(tester);

    final offstageRow = find.descendant(
      of: find.byWidgetPredicate(
        (widget) =>
            widget is DetailActionButtons && widget.itemId == 'episode-1-3',
        skipOffstage: false,
      ),
      matching: find.byType(NouveauActionButtons, skipOffstage: false),
      skipOffstage: false,
    );
    final row = tester.widget<NouveauActionButtons>(offstageRow);
    expect(row.primaryAction?.label, 'Play');
    for (final action in row.secondaryActions) {
      expect(find.text(action.label), findsWidgets, reason: action.label);
    }
    // Not the generic menu.
    expect(find.text('Hide from Next Up'), findsNothing);
    // The hero keeps the season.
    expect(find.text('Season 1 synopsis.'), findsOneWidget);
  });

  int countOf(String type) => find
      .byWidgetPredicate((widget) => widget.runtimeType.toString() == type)
      .evaluate()
      .length;

  testWidgets('on a phone a season poster opens its season at once', (
    tester,
  ) async {
    await pumpMarquee(tester, size: const Size(400, 2400));

    await tester.tap(posterOf('Book 2'));
    await settle(tester);

    expect(find.byType(MarqueeEpisodeList), findsOneWidget);
    expect(find.text('1. Episode 2.1'), findsOneWidget);
  });

  testWidgets('on a phone the buttons under Play fill their row, then More', (
    tester,
  ) async {
    await pumpMarquee(
      tester,
      openSeasonId: 'season-1',
      size: const Size(400, 2400),
    );

    final row = tester.widget<NouveauActionButtons>(
      find.byType(NouveauActionButtons),
    );
    // 360 across holds five 52 wide buttons and their gaps.
    final total = row.secondaryActions.length;
    expect(total, greaterThan(5));
    expect(countOf('_NouveauCircleActionButton'), 4);
    expect(countOf('_NouveauMoreButton'), 1);

    // Spread out to Play's two edges.
    Finder typed(String type) => find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString() == type,
    );
    final play = tester.getRect(typed('_NouveauPrimaryButton'));
    expect(
      tester.getRect(typed('_NouveauCircleActionButton').first).left,
      closeTo(play.left, 1),
    );
    expect(
      tester.getRect(typed('_NouveauMoreButton')).right,
      closeTo(play.right, 1),
    );

    // The list's titles keep to one line, and each says when it would end.
    expect(tester.widget<Text>(find.text('1. Episode 1.1')).maxLines, 1);
    expect(
      find.descendant(
        of: find.byType(MarqueeEpisodeList),
        matching: find.textContaining('22m · Ends at '),
      ),
      findsNWidgets(3),
    );

    // More lists the rest, and only the rest.
    await tester.tap(find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString() == '_NouveauMoreButton',
    ));
    await settle(tester);
    for (final action in row.secondaryActions.skip(4)) {
      expect(find.text(action.label), findsWidgets, reason: action.label);
    }
    expect(find.text(row.secondaryActions.first.label), findsNothing);
  });

  testWidgets('on a wide screen a film has its genres under the logo, and '
      'what will play under the buttons', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1600, 1000);
    addTearDown(tester.view.reset);
    final vm = createVm('movie-1');
    await vm.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: NouveauDetailContent(
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            selectedMediaSourceId: null,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
            sectionOrder: marqueeSectionOrder,
            showPlaybackProgress: false,
            trackSummary: NouveauTrackSummaryPlace.underActions,
            genresBelowLogo: true,
          ),
        ),
      ),
    );
    await settle(tester);

    final logo = tester.getRect(inHero('The Film'));
    final genres = tester.getRect(inHero('COMEDY'));
    expect(genres.top, greaterThan(logo.bottom));
    expect(genres.left, closeTo(logo.left, 2));
    // A little room under the logo, and the info line close under them.
    expect(genres.top - logo.bottom, greaterThanOrEqualTo(16));
    final info = tester.getRect(
      find.descendant(
        of: find.byType(NouveauHero),
        matching: find.textContaining('2026'),
      ).first,
    );
    expect(info.top - genres.bottom, lessThanOrEqualTo(16));

    final summary = find.byType(NouveauTrackSummary);
    expect(summary, findsOneWidget);
    expect(
      tester.getTopLeft(summary).dy,
      greaterThan(tester.getBottomLeft(find.byType(NouveauActionButtons)).dy),
    );
  });

  testWidgets('on a wide screen the show has its genres under the logo, '
      'close to what follows', (tester) async {
    await pumpMarquee(tester);

    final logo = tester.getRect(inHero('The Show'));
    final genres = tester.getRect(inHero('ANIMATION  •  COMEDY'));
    expect(genres.top - logo.bottom, greaterThanOrEqualTo(16));
    final next = find
        .descendant(of: find.byType(NouveauHero), matching: find.byType(Text))
        .evaluate()
        .map((e) => tester.getRect(find.byWidget(e.widget)).top)
        .where((top) => top > genres.bottom)
        .reduce((a, b) => a < b ? a : b);
    // The status badge's text sits inside its pill.
    expect(next - genres.bottom, lessThanOrEqualTo(22));
  });

  testWidgets('on a phone a film leads with its logo, all centered', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(400, 2400);
    addTearDown(tester.view.reset);
    final vm = createVm('movie-1');
    await vm.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: NouveauDetailContent(
            viewModel: vm,
            prefs: prefs,
            backdropUrl: ValueNotifier<String?>(null),
            selectedMediaSourceId: null,
            onSelectedMediaSourceChanged: (_) {},
            actionsExpanded: false,
            onActionsExpandedChanged: (_) {},
            sectionOrder: marqueeSectionOrder,
            showPlaybackProgress: false,
            trackSummary: NouveauTrackSummaryPlace.underActions,
            centeredOnPhone: true,
            showEndTime: true,
          ),
        ),
      ),
    );
    await settle(tester);

    final logo = tester.getRect(inHero('The Film'));
    final genres = tester.getRect(inHero('COMEDY'));
    expect(genres.top, greaterThan(logo.bottom));
    final center = tester.getRect(find.byType(NouveauHero)).center.dx;
    expect(logo.center.dx, closeTo(center, 2));
    expect(genres.center.dx, closeTo(center, 2));
    expect(
      tester.widget<Text>(inHero('The whole film.')).textAlign,
      TextAlign.justify,
    );
    expect(countOf('_NouveauMoreButton'), lessThanOrEqualTo(1));
    expect(
      find.descendant(
        of: find.byType(NouveauHero),
        matching: find.textContaining('Ends at '),
      ),
      findsOneWidget,
    );

    // What will play sits under the buttons, centered.
    final summary = tester.getRect(find.byType(NouveauTrackSummary));
    expect(
      summary.top,
      greaterThan(tester.getBottomLeft(find.byType(NouveauActionButtons)).dy),
    );
    expect(summary.center.dx, closeTo(center, 2));
  });
}
