import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/focused_item_notifier.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/logo_view.dart';
import 'package:moonfin/ui/widgets/focused_item_hud.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/offline_aware_image.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/modern/modern_detail_content.dart';
import 'package:moonfin/ui/screens/detail/modern/widgets/pinned_grid_header.dart';
import 'package:moonfin/ui/screens/detail/modern/widgets/details_tab_bar.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_home_row.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:playback_core/playback_core.dart';

class MockItemDetailViewModel extends Mock implements ItemDetailViewModel {}
class MockPluginSyncService extends Mock implements PluginSyncService {}
class MockSeerrPreferences extends Mock implements SeerrPreferences {}
class MockMediaServerClient extends Mock implements MediaServerClient {}
class MockMediaServerClientFactory extends Mock
    implements MediaServerClientFactory {}
class MockPlaybackApi extends Mock implements PlaybackApi {}
class MockImageApi extends Mock implements ImageApi {}
class MockItemsApi extends Mock implements ItemsApi {}
class MockUserRepository extends Mock implements UserRepository {}
class MockOfflineRepository extends Mock implements OfflineRepository {}
class MockPlaybackManager extends Mock implements PlaybackManager {}
class MockQueueService extends Mock implements QueueService {}
class MockSeerrMediaDetailViewModel extends Mock
    implements SeerrMediaDetailViewModel {}
class MockMdbListRepository extends Mock implements MdbListRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late MockItemDetailViewModel vm;
  late MockPluginSyncService pluginSyncService;
  late MockSeerrPreferences seerrPrefs;
  late MockMediaServerClient mediaClient;
  late MockImageApi imageApi;
  late MockUserRepository userRepo;
  late MockOfflineRepository offlineRepo;
  late MockMdbListRepository mdbList;
  late FocusedItemNotifier focusedMember;

  setUpAll(() => registerFallbackValue(
        AggregatedItem(id: 'fallback', serverId: 'server-1', rawData: const {}),
      ));

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.detailScreenStyle, DetailScreenStyle.modern);
    await prefs.set(UserPreferences.detailExpandedTabs, true);

    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    pluginSyncService = MockPluginSyncService();
    when(() => pluginSyncService.seerrAvailable).thenReturn(false);
    when(() => pluginSyncService.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSyncService);

    seerrPrefs = MockSeerrPreferences();
    when(() => seerrPrefs.labelOrDefault(any())).thenReturn('Discover');
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    mediaClient = MockMediaServerClient();
    when(() => mediaClient.serverType).thenReturn(ServerType.jellyfin);
    imageApi = MockImageApi();
    when(() => mediaClient.imageApi).thenReturn(imageApi);
    when(
      () => imageApi.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://server/img');
    GetIt.instance.registerSingleton<MediaServerClient>(mediaClient);

    userRepo = MockUserRepository();
    when(() => userRepo.currentUserStream).thenAnswer((_) => const Stream.empty());
    when(() => userRepo.currentUser).thenReturn(null);
    GetIt.instance.registerSingleton<UserRepository>(userRepo);

    offlineRepo = MockOfflineRepository();
    when(() => offlineRepo.getSeriesEpisodes(any())).thenAnswer((_) async => []);
    when(() => offlineRepo.getSeasonEpisodes(any())).thenAnswer((_) async => []);
    when(() => offlineRepo.getItem(any())).thenAnswer((_) async => null);
    GetIt.instance.registerSingleton<OfflineRepository>(offlineRepo);

    final playbackManager = MockPlaybackManager();
    final queueService = MockQueueService();
    when(() => playbackManager.queueService).thenReturn(queueService);
    when(() => queueService.currentItem).thenReturn(null);
    when(() => playbackManager.currentResolution).thenReturn(null);
    GetIt.instance.registerSingleton<PlaybackManager>(playbackManager);

    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);

    vm = MockItemDetailViewModel();
    when(() => vm.seasons).thenReturn([]);
    when(() => vm.episodes).thenReturn([]);
    when(() => vm.seriesEpisodes).thenReturn([]);
    when(() => vm.seasonsLoaded).thenReturn(false);
    when(() => vm.episodesLoaded).thenReturn(false);
    when(() => vm.seriesEpisodesLoaded).thenReturn(false);
    when(() => vm.similar).thenReturn([]);
    when(() => vm.reviews).thenReturn(const []);
    when(() => vm.collectionItems).thenReturn([]);
    when(() => vm.missingCollectionItems).thenReturn([]);
    when(() => vm.showsMissingCollectionItems(prefs)).thenAnswer(
      (_) => prefs.get(UserPreferences.seerrShowMissingCollectionItems),
    );
    when(() => vm.parentCollections).thenReturn([]);
    when(() => vm.playlistItems).thenReturn([]);
    when(() => vm.playlistIndexBuilding).thenReturn(false);
    when(() => vm.tracks).thenReturn([]);
    when(() => vm.albums).thenReturn([]);
    when(() => vm.filmography).thenReturn([]);
    when(() => vm.features).thenReturn([]);
    when(() => vm.extras).thenReturn([]);
    when(() => vm.seerr).thenReturn(null);
    when(() => vm.state).thenReturn(ItemDetailState.ready);
    when(() => vm.isCardCopy).thenReturn(false);
    when(() => vm.error).thenReturn(null);
    when(() => vm.effectiveSeasonId).thenReturn(null);
    when(() => vm.selectedAudioIndex).thenReturn(null);
    when(() => vm.selectedSubtitleIndex).thenReturn(null);
    when(() => vm.actors).thenReturn([]);
    when(() => vm.directors).thenReturn([]);
    when(() => vm.writers).thenReturn([]);
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.localPersonId).thenReturn(null);
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.loadAllSeriesEpisodes()).thenAnswer((_) async {});
    when(() => vm.addListener(any())).thenReturn(null);
    when(() => vm.removeListener(any())).thenReturn(null);
    when(() => vm.ratings).thenReturn({});
    when(() => vm.ratingPages).thenReturn({});
    when(() => vm.imageApi).thenReturn(imageApi);
    when(() => vm.canManagePlaylistTracks).thenReturn(false);
    when(() => vm.playlistLoadingMore).thenReturn(false);
    when(() => vm.filmographyMovies).thenReturn([]);
    when(() => vm.filmographySeries).thenReturn([]);
    when(() => vm.filmographyGuestEpisodes).thenReturn([]);
    when(() => vm.filmographyMusicVideos).thenReturn([]);
    when(() => vm.supportsNumericUserRatings).thenReturn(false);
    when(() => vm.supportsPersonalRating).thenReturn(true);
    when(() => vm.actionsSettled).thenReturn(true);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.isRatingMutationInProgress).thenReturn(false);
    when(() => vm.contextSeasonId).thenReturn(null);
    mdbList = MockMdbListRepository();
    focusedMember = FocusedItemNotifier(prefs, mdbList);
    when(() => vm.focusedMember).thenReturn(focusedMember);
  });

  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    return GetIt.instance.reset();
  });

  String selectedTabLabel(WidgetTester tester) {
    final bar = tester.widget<DetailsTabBar>(find.byType(DetailsTabBar));
    return bar.labels[bar.selectedIndex];
  }

  AggregatedItem seriesItem() => AggregatedItem(
        id: 'series-1',
        serverId: 'server-1',
        rawData: const {'Id': 'series-1', 'Name': 'Arcane', 'Type': 'Series'},
      );

  Widget buildTestWidget({FocusNode? initialFocusNode, String? backdropUrl}) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ModernDetailContent(
          viewModel: vm,
          prefs: prefs,
          initialFocusNode: initialFocusNode,
          backdropUrl: ValueNotifier<String?>(backdropUrl),
          onSelectedMediaSourceChanged: (_) {},
          actionsExpanded: false,
          onActionsExpandedChanged: (_) {},
        ),
      ),
    );
  }

  Future<void> openCollection(WidgetTester tester) async {
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'boxset-1',
        serverId: 'server-1',
        rawData: const {
          'Id': 'boxset-1',
          'Name': '1001 Movies You Must See Before You Die',
          'Type': 'BoxSet',
          'Studios': [
            {'Id': 'studio-1', 'Name': '20th Century Fox'},
          ],
        },
      ),
    );
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> loadCollectionMovie(WidgetTester tester) async {
    when(() => vm.collectionItems).thenReturn([
      AggregatedItem(
        id: 'movie-1',
        serverId: 'server-1',
        rawData: const {'Id': 'movie-1', 'Name': 'Alien', 'Type': 'Movie'},
      ),
    ]);
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('a score the viewer set alone is enough to draw the row', (tester) async {
    when(() => vm.item).thenReturn(AggregatedItem(
      id: 'movie-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'movie-1',
        'Name': 'Arcane',
        'Type': 'Movie',
        'UserData': {'Rating': 9.0},
      },
    ));

    await tester.pumpWidget(buildTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(RatingsRow), findsWidgets);
  });

  testWidgets('Kids Mode leaves the ratings off', (tester) async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    when(() => vm.item).thenReturn(AggregatedItem(
      id: 'movie-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'movie-1',
        'Name': 'Arcane',
        'Type': 'Movie',
        'CommunityRating': 8.1,
        'UserData': {'Rating': 9.0},
      },
    ));

    await tester.pumpWidget(buildTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(RatingsRow), findsNothing);
  });

  testWidgets('with the backdrop switched off only the background is left', (
    tester,
  ) async {
    const url = 'http://server/backdrop.jpg';
    final backdrop = find.byWidgetPredicate(
      (w) => w is OfflineAwareImage && w.imageUrl == url,
    );
    when(() => vm.item).thenReturn(AggregatedItem(
      id: 'movie-1',
      serverId: 'server-1',
      rawData: const {'Id': 'movie-1', 'Name': 'Arcane', 'Type': 'Movie'},
    ));

    await tester.pumpWidget(buildTestWidget(backdropUrl: url));
    await tester.pump(const Duration(milliseconds: 100));
    expect(backdrop, findsOneWidget);

    await prefs.set(UserPreferences.detailsBackdropEnabled, false);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(buildTestWidget(backdropUrl: url));
    await tester.pump(const Duration(milliseconds: 100));
    expect(backdrop, findsNothing);
  });

  testWidgets('Series reserves Seasons tab at index 0 and renders SkeletonHomeRow while seasons are empty', (tester) async {
    when(() => vm.item).thenReturn(seriesItem());
    when(() => vm.seasons).thenReturn([]);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // The Seasons tab label should be present even though seasons is empty
    expect(find.text('Seasons'), findsOneWidget);

    // SkeletonHomeRow should be rendered in the tab body
    expect(find.byType(SkeletonHomeRow), findsOneWidget);
  });

  testWidgets('a tab arriving ahead of the selected one leaves the selection where it was', (tester) async {
    when(() => vm.item).thenReturn(seriesItem());
    when(() => vm.similar).thenReturn([
      AggregatedItem(
        id: 'similar-1',
        serverId: 'server-1',
        rawData: const {'Id': 'similar-1', 'Name': 'Vi', 'Type': 'Series'},
      ),
    ]);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    // Seasons, Episodes, Similar. No Cast tab yet, the server has not sent one.
    expect(selectedTabLabel(tester), 'Seasons');
    await tester.tap(find.text('Similar'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(selectedTabLabel(tester), 'Similar');

    // The cast lands, which puts a new tab in front of the selected one.
    when(() => vm.actors).thenReturn([
      <String, dynamic>{'Id': 'p1', 'Name': 'Hailee Steinfeld', 'Type': 'Actor'},
    ]);
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cast'), findsOneWidget);
    expect(selectedTabLabel(tester), 'Similar');
  });

  testWidgets('Details asks how an item would play only when it has a media source', (tester) async {
    final factory = MockMediaServerClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(mediaClient);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    final playbackApi = MockPlaybackApi();
    when(() => mediaClient.playbackApi).thenReturn(playbackApi);
    when(() => mediaClient.userId).thenReturn('user-1');
    Future<Map<String, dynamic>> playbackInfo() => playbackApi.getPlaybackInfo(
          any(),
          requestBody: any(named: 'requestBody'),
          userId: 'user-1',
        );
    when(playbackInfo).thenAnswer(
      (_) async => {
        'MediaSources': [
          {'Id': 'source-1', 'SupportsDirectPlay': true},
        ],
      },
    );
    AggregatedItem item(String type, [Map<String, dynamic>? source]) => AggregatedItem(
          id: 'item-1',
          serverId: 'server-1',
          rawData: {
            'Id': 'item-1',
            'Name': 'Favorites',
            'Type': type,
            if (source != null) 'MediaSources': [source],
          },
        );

    // A playlist or an album draws its first tab, which is Details until its
    // tracks load.
    for (final type in const ['Playlist', 'MusicAlbum', 'Movie']) {
      when(() => vm.item).thenReturn(item(type));
      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));
    }
    verifyNever(playbackInfo);

    when(() => vm.item).thenReturn(item('Movie', {'Id': 'source-1'}));
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    verify(playbackInfo).called(1);
  });

  testWidgets('a collection opens on Movies when its studios load before its movies', (tester) async {
    await openCollection(tester);
    expect(selectedTabLabel(tester), 'Studios');

    await loadCollectionMovie(tester);
    expect(selectedTabLabel(tester), 'Movies');
  });

  testWidgets('a collection stays on Studios when the user picks it before its movies load', (tester) async {
    await openCollection(tester);
    await tester.tap(find.text('Studios'));
    await tester.pump(const Duration(milliseconds: 100));

    await loadCollectionMovie(tester);
    expect(selectedTabLabel(tester), 'Studios');
  });

  testWidgets('a collection stays on Studios when the user moves down into it before its movies load', (tester) async {
    await openCollection(tester);
    tester.widget<DetailsTabBar>(find.byType(DetailsTabBar)).focusNodeFor(0).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 100));

    await loadCollectionMovie(tester);
    expect(selectedTabLabel(tester), 'Studios');
  });

  testWidgets('a collection stays on Movies when the user clicks it after it loads', (tester) async {
    await openCollection(tester);
    await loadCollectionMovie(tester);
    await tester.tap(find.text('Movies'));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    expect(selectedTabLabel(tester), 'Movies');
  });

  testWidgets('a collection of Live TV channels opens on Other with the channels in it', (tester) async {
    await openCollection(tester);
    when(() => vm.collectionItems).thenReturn([
      AggregatedItem(
        id: 'channel-1',
        serverId: 'server-1',
        rawData: const {'Id': 'channel-1', 'Name': 'BBC One', 'Type': 'TvChannel'},
      ),
      AggregatedItem(
        id: 'channel-2',
        serverId: 'server-1',
        rawData: const {'Id': 'channel-2', 'Name': 'BBC Two', 'Type': 'TvChannel'},
      ),
    ]);
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(selectedTabLabel(tester), 'Other');
    expect(find.text('BBC One'), findsOneWidget);
    expect(find.text('BBC Two'), findsOneWidget);
  });

  testWidgets('a Series with no seasons says so once the fetch is done', (tester) async {
    when(() => vm.item).thenReturn(seriesItem());
    when(() => vm.seasons).thenReturn([]);
    when(() => vm.seasonsLoaded).thenReturn(true);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(SkeletonHomeRow), findsNothing);
    expect(find.text('No Seasons loaded'), findsOneWidget);
  });

  testWidgets('a Season with no episodes says so once the fetch is done', (tester) async {
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'season-1',
        serverId: 'server-1',
        rawData: const {'Id': 'season-1', 'Name': 'Season 1', 'Type': 'Season'},
      ),
    );
    when(() => vm.episodes).thenReturn([]);
    when(() => vm.episodesLoaded).thenReturn(true);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(SkeletonHomeRow), findsNothing);
    expect(find.text('No episodes loaded'), findsOneWidget);
  });

  testWidgets('Season reserves Episodes tab at index 0 and renders SkeletonHomeRow while episodes are empty', (tester) async {
    final seasonItem = AggregatedItem(
      id: 'season-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'season-1',
        'Name': 'Season 1',
        'Type': 'Season',
      },
    );

    when(() => vm.item).thenReturn(seasonItem);
    when(() => vm.episodes).thenReturn([]);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // The Episodes tab label should be present even though episodes is empty
    expect(find.text('Episodes'), findsOneWidget);

    // SkeletonHomeRow should be rendered in the tab body
    expect(find.byType(SkeletonHomeRow), findsOneWidget);
  });

  testWidgets('Episode reserves Episodes tab at index 0 and renders SkeletonHomeRow while episodes are empty', (tester) async {
    final episodeItem = AggregatedItem(
      id: 'episode-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'episode-1',
        'Name': 'Episode 1',
        'Type': 'Episode',
      },
    );

    when(() => vm.item).thenReturn(episodeItem);
    when(() => vm.episodes).thenReturn([]);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // The Episodes tab label should be present even though episodes is empty
    expect(find.text('Episodes'), findsOneWidget);

    // SkeletonHomeRow should be rendered in the tab body
    expect(find.byType(SkeletonHomeRow), findsOneWidget);
  });

  testWidgets('an episode borders itself in its season and Down from the tab lands on it', (tester) async {
    AggregatedItem episode(int number) => AggregatedItem(
          id: 'episode-$number',
          serverId: 'server-1',
          rawData: {
            'Id': 'episode-$number',
            'Name': 'Episode $number',
            'Type': 'Episode',
            'IndexNumber': number,
          },
        );
    final season = [episode(1), episode(2), episode(3)];
    when(() => vm.item).thenReturn(season[1]);
    when(() => vm.episodes).thenReturn(season);
    when(() => vm.episodesLoaded).thenReturn(true);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    final cards = tester.widgetList<DetailEpisodeCard>(find.byType(DetailEpisodeCard));
    expect(cards.map((c) => c.isActive), [false, true, false]);

    final bar = tester.widget<DetailsTabBar>(find.byType(DetailsTabBar));
    bar.focusNodeFor(bar.selectedIndex).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 100));

    expect(FocusManager.instance.primaryFocus?.debugLabel, 'episodesCurrent');
  });

  testWidgets('episodes with no season number get their own group, last', (tester) async {
    when(() => vm.item).thenReturn(seriesItem());
    when(() => vm.seasonNumbers).thenReturn({});
    when(() => vm.seriesEpisodesLoaded).thenReturn(true);
    when(() => vm.seriesEpisodes).thenReturn([
      for (final season in [null, 0, 1])
        AggregatedItem(
          id: 'in-$season',
          serverId: 'server-1',
          rawData: {'Id': 'in-$season', 'Type': 'Episode', 'ParentIndexNumber': season},
        ),
    ]);
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Episodes').first);
    await tester.pump(const Duration(milliseconds: 500));

    final card = tester.widget<DetailEpisodeCard>(find.byType(DetailEpisodeCard));
    expect(card.episode.id, 'in-0');
    double top(String label) => tester.getTopLeft(find.text(label)).dy;
    expect(top('Season 0'), lessThan(top('Season 1')));
    expect(top('Season 1'), lessThan(top('Other')));
  });

  Future<void> hideSections(String ids) =>
      prefs.set(detailSectionLayout.hiddenPreference, ids);

  AggregatedItem movieItem() => AggregatedItem(
        id: 'movie-1',
        serverId: 'server-1',
        rawData: const {'Id': 'movie-1', 'Name': 'Alien', 'Type': 'Movie'},
      );

  testWidgets('hiding the selected tab opens the first tab, not the one that slid into its place', (tester) async {
    when(() => vm.item).thenReturn(seriesItem());
    when(() => vm.actors).thenReturn([
      <String, dynamic>{'Id': 'p1', 'Name': 'Hailee Steinfeld', 'Type': 'Actor'},
    ]);
    when(() => vm.similar).thenReturn([
      AggregatedItem(
        id: 'similar-1',
        serverId: 'server-1',
        rawData: const {'Id': 'similar-1', 'Name': 'Vi', 'Type': 'Series'},
      ),
    ]);

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Cast'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(selectedTabLabel(tester), 'Cast');

    // Similar moves up into the slot Cast held.
    await hideSections('cast');
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cast'), findsNothing);
    expect(selectedTabLabel(tester), 'Seasons');

    // The selection moved for good, so Cast coming back leaves it alone.
    await hideSections('');
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cast'), findsOneWidget);
    expect(selectedTabLabel(tester), 'Seasons');
  });

  testWidgets('an episode drops its Episodes tab with More episodes hidden, a season keeps it', (tester) async {
    await hideSections('moreEpisodes');
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'episode-1',
        serverId: 'server-1',
        rawData: const {'Id': 'episode-1', 'Name': 'Episode 1', 'Type': 'Episode'},
      ),
    );
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Episodes'), findsNothing);

    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'season-1',
        serverId: 'server-1',
        rawData: const {'Id': 'season-1', 'Name': 'Season 1', 'Type': 'Season'},
      ),
    );
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Episodes'), findsOneWidget);
  });

  testWidgets('a guest star gets Guest Appearances and Music Videos tabs that '
      'their switches take away', (tester) async {
    final episode = AggregatedItem(
      id: 'episode-9',
      serverId: 'server-1',
      rawData: const {
        'Id': 'episode-9',
        'Name': 'The Visit',
        'Type': 'Episode',
        'SeriesId': 'other-show',
        'SeriesName': 'Other Show',
      },
    );
    final video = AggregatedItem(
      id: 'video-1',
      serverId: 'server-1',
      rawData: const {'Id': 'video-1', 'Name': 'Single', 'Type': 'MusicVideo'},
    );
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'person-1',
        serverId: 'server-1',
        rawData: const {'Id': 'person-1', 'Name': 'Ada', 'Type': 'Person'},
      ),
    );
    when(() => vm.supportsPersonFavorites).thenReturn(true);
    when(() => vm.seerrCredits).thenReturn(null);
    when(() => vm.filmography).thenReturn([episode, video]);
    when(() => vm.filmographyGuestEpisodes).thenReturn([episode]);
    when(() => vm.filmographyMusicVideos).thenReturn([video]);
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Guest Appearances'), findsOneWidget);
    expect(find.text('Music Videos'), findsOneWidget);
    expect(find.text('Appearances'), findsNothing);

    await hideSections('guestAppearances,musicVideos');
    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Guest Appearances'), findsNothing);
    expect(find.text('Music Videos'), findsNothing);
    // The catch-all tab can't bring them back either.
    expect(find.text('Appearances'), findsNothing);
  });

  testWidgets('with every tab hidden there is no tab bar and Down from Play stays off the navbar', (tester) async {
    var navbarFocused = 0;
    NavigationLayout.focusNavbarNotifier.value = () => navbarFocused++;
    addTearDown(() => NavigationLayout.focusNavbarNotifier.value = null);
    final playNode = FocusNode(debugLabel: 'play');
    addTearDown(playNode.dispose);

    // A movie with nothing else to show only has its Details tab.
    await hideSections('mediaInfo');
    when(() => vm.item).thenReturn(movieItem());
    await tester.pumpWidget(buildTestWidget(initialFocusNode: playNode));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(DetailsTabBar), findsNothing);

    playNode.requestFocus();
    await tester.pump();
    expect(playNode.hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 100));

    expect(navbarFocused, 0);
  });

  testWidgets('with the Seerr genres hidden, Down from the Seerr tab lands on its recommendations', (tester) async {
    final seerr = MockSeerrMediaDetailViewModel();
    when(() => seerr.state).thenReturn(
      const SeerrMediaDetailState(
        movie: SeerrMovieDetails(
          id: 42,
          title: 'Alien',
          genres: [SeerrGenre(id: 1, name: 'Horror')],
        ),
        recommendations: [SeerrDiscoverItem(id: 1, title: 'Aliens')],
      ),
    );
    when(() => seerr.canReportIssue).thenReturn(false);
    when(() => seerr.canManageRequests).thenReturn(false);
    when(() => vm.seerr).thenReturn(seerr);
    when(() => vm.item).thenReturn(movieItem());
    // Leaves the Seerr tab as the only one.
    await hideSections('seerrGenresTags,mediaInfo');

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    final bar = tester.widget<DetailsTabBar>(find.byType(DetailsTabBar));
    expect(bar.labels, ['Discover']);
    expect(find.text('Aliens'), findsOneWidget);

    bar.focusNodeFor(0).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'seerrRecommendationsFirst',
    );
  });

  group('a series Episodes tab with next up far down the list', () {
    late List<AggregatedItem> season;

    setUp(() {
      AggregatedItem episode(int number) => AggregatedItem(
            id: 'episode-$number',
            serverId: 'server-1',
            rawData: {
              'Id': 'episode-$number',
              'Name': 'Episode $number',
              'Type': 'Episode',
              'ParentIndexNumber': 1,
              'IndexNumber': number,
            },
          );
      season = [for (var i = 1; i <= 12; i++) episode(i)];
      when(() => vm.item).thenReturn(seriesItem());
      when(() => vm.seriesEpisodes).thenReturn(season);
      when(() => vm.seriesEpisodesLoaded).thenReturn(true);
      when(() => vm.nextUp).thenReturn(season[9]);
    });

    Finder nextUpCard() => find.byWidgetPredicate(
          (widget) => widget is DetailEpisodeCard && widget.isActive,
        );

    bool onScreen(WidgetTester tester, Finder finder) {
      final rect = tester.getRect(finder);
      final view = tester.view;
      return rect.top >= 0 &&
          rect.bottom <= view.physicalSize.height / view.devicePixelRatio;
    }

    // A scroll's animation only starts ticking on the frame after it begins.
    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));
    }

    testWidgets('a click opens it on next up', (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Episodes'));
      await settle(tester);

      expect(selectedTabLabel(tester), 'Episodes');
      expect(onScreen(tester, nextUpCard()), isTrue);
    });

    testWidgets('focus reaching the tab leaves the page where it is, so the '
        'tab stays in view', (tester) async {
      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      // With Expanded Tabs, focus on a tab opens it.
      final bar = tester.widget<DetailsTabBar>(find.byType(DetailsTabBar));
      bar.focusNodeFor(bar.labels.indexOf('Episodes')).requestFocus();
      await settle(tester);

      expect(selectedTabLabel(tester), 'Episodes');
      expect(onScreen(tester, find.text('Episodes')), isTrue);
    });

    testWidgets('a tab focused while its episodes load stays in view once '
        'they arrive', (tester) async {
      when(() => vm.seriesEpisodes).thenReturn(const []);
      when(() => vm.seriesEpisodesLoaded).thenReturn(false);
      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      await tester.tap(find.text('Episodes'));
      await settle(tester);
      final bar = tester.widget<DetailsTabBar>(find.byType(DetailsTabBar));
      bar.focusNodeFor(bar.labels.indexOf('Episodes')).requestFocus();
      await settle(tester);

      when(() => vm.seriesEpisodes).thenReturn(season);
      when(() => vm.seriesEpisodesLoaded).thenReturn(true);
      await tester.pumpWidget(buildTestWidget());
      await settle(tester);

      expect(find.byType(DetailEpisodeCard), findsWidgets);
      expect(onScreen(tester, find.text('Episodes')), isTrue);
    });
  });

  for (final type in ['Episode', 'Season']) {
    testWidgets('${type}s show the series logo from their own item without fetching the series', (tester) async {
      final itemsApi = MockItemsApi();
      when(() => mediaClient.itemsApi).thenReturn(itemsApi);
      when(
        () => imageApi.getLogoImageUrl(
          any(),
          maxWidth: any(named: 'maxWidth'),
          tag: any(named: 'tag'),
        ),
      ).thenAnswer(
        (invocation) =>
            'http://server/logo/${invocation.positionalArguments.first}?tag=${invocation.namedArguments[#tag]}',
      );
      when(() => vm.item).thenReturn(AggregatedItem(
        id: 'child-1',
        serverId: 'server-1',
        rawData: {
          'Id': 'child-1',
          'Name': 'Pilot',
          'Type': type,
          'SeriesId': 'series-1',
          'SeriesName': 'Arcane',
          'ParentLogoItemId': 'logo-owner-1',
          'ParentLogoImageTag': 'logo-tag',
        },
      ));

      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));

      final logos = tester.widgetList<LogoView>(find.byType(LogoView));
      expect(logos.map((l) => l.imageUrl), contains('http://server/logo/logo-owner-1?tag=logo-tag'));
      verifyNever(() => itemsApi.getItem(any()));
    });
  }

  testWidgets('an episode of a series without a logo shows the series name and fetches nothing', (tester) async {
    final itemsApi = MockItemsApi();
    when(() => mediaClient.itemsApi).thenReturn(itemsApi);
    when(() => vm.item).thenReturn(AggregatedItem(
      id: 'episode-1',
      serverId: 'server-1',
      rawData: const {
        'Id': 'episode-1',
        'Name': 'Pilot',
        'Type': 'Episode',
        'SeriesId': 'series-1',
        'SeriesName': 'Arcane',
      },
    ));

    await tester.pumpWidget(buildTestWidget());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Arcane'), findsWidgets);
    verifyNever(() => itemsApi.getItem(any()));
  });
  group('the details over a collection\'s grid', () {
    setUp(() {
      // A focused card scrolls the page, which asks for the next page.
      when(() => vm.loadMoreCollectionItems()).thenAnswer((_) async {});
      when(() => vm.loadMorePlaylistItems()).thenAnswer((_) async {});
    });

    AggregatedItem alien({
      String id = 'movie-1',
      String name = 'Alien',
      Map<String, Object?> extra = const {},
    }) =>
        AggregatedItem(
          id: id,
          serverId: 'server-1',
          rawData: {
            'Id': id,
            'Name': name,
            'Type': 'Movie',
            'ProductionYear': 1979,
            'RunTimeTicks': 70200000000,
            'OfficialRating': '15',
            'CommunityRating': 8.5,
            ...extra,
          },
        );

    List<AggregatedItem> films(int count) => [
          for (var i = 0; i < count; i++)
            if (i == 0) alien() else alien(id: 'movie-$i', name: 'Film $i'),
        ];

    Finder inHud(Finder finder) =>
        find.descendant(of: find.byType(FocusedItemHud), matching: finder);

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    Future<void> focusFirstCard(WidgetTester tester) async {
      tester.widget<MediaCard>(find.byType(MediaCard).first).focusNode!.requestFocus();
      await settle(tester);
    }

    testWidgets('show the focused title as a Library page does', (tester) async {
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);

      expect(find.byType(PinnedGridHeader), findsOneWidget);
      expect(inHud(find.text('Alien')), findsNothing);

      await focusFirstCard(tester);

      expect(inHud(find.text('Alien')), findsOneWidget);
      expect(inHud(find.text('1979')), findsOneWidget);
      expect(inHud(find.text('1h 57m')), findsOneWidget);
      expect(inHud(find.text('15')), findsOneWidget);
      final row = tester.widget<RatingsRow>(inHud(find.byType(RatingsRow)));
      expect(row.communityRating, 8.5);
    });

    testWidgets('draw the ratings by the Details Page settings, as a Library page does', (tester) async {
      await prefs.set(UserPreferences.showRatingLabels, false);
      await prefs.set(UserPreferences.homeRowsShowRatingLabels, true);
      await prefs.set(UserPreferences.enabledRatings, 'tomatoes,stars');
      await prefs.set(UserPreferences.homeRowsEnabledRatings, 'stars');
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);
      await focusFirstCard(tester);

      final row = tester.widget<RatingsRow>(inHud(find.byType(RatingsRow)));
      expect(row.showLabels, isFalse);
      expect(row.enabledRatings, 'tomatoes,stars');
    });

    testWidgets('add the MDBList ratings once they arrive', (tester) async {
      await prefs.set(UserPreferences.enableAdditionalRatings, true);
      when(
        () => mdbList.getRatingsForItem(
          any(),
          episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
        ),
      ).thenAnswer((_) async => {'tomatoes': 98.0});
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);

      await focusFirstCard(tester);

      final row = tester.widget<RatingsRow>(inHud(find.byType(RatingsRow)));
      expect(row.ratings, {'tomatoes': 98.0});
    });

    testWidgets('line up with the left edge of a full grid', (tester) async {
      when(() => vm.collectionItems).thenReturn(films(12));
      await openCollection(tester);
      await focusFirstCard(tester);

      final gridLeft = tester.getTopLeft(find.byType(MediaCard).first).dx;
      expect(tester.getTopLeft(inHud(find.text('Alien'))).dx, gridLeft);
      expect(tester.getTopLeft(inHud(find.byType(RatingsRow))).dx, gridLeft);
    });

    testWidgets('stay at the top of the page once the grid scrolls past them', (tester) async {
      when(() => vm.collectionItems).thenReturn(films(40));
      await openCollection(tester);
      await focusFirstCard(tester);
      for (var i = 0; i < 4; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await settle(tester);
      }

      final page = find
          .ancestor(
            of: find.byType(PinnedGridHeader),
            matching: find.byType(Scrollable),
          )
          .first;
      expect(
        tester.getTopLeft(find.byType(FocusedItemHud)).dy,
        tester.getTopLeft(page).dy,
      );
      expect(focusedMember.value.item?.id, isNot('movie-1'));
      expect(inHud(find.text(focusedMember.value.item!.name)), findsOneWidget);
    });

    testWidgets('keep a focused card clear of them in a short window', (tester) async {
      tester.view.physicalSize = const Size(800, 500);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await prefs.set(
        UserPreferences.desktopUiScale,
        DesktopUiScale.greatGrandparents,
      );
      when(() => vm.collectionItems).thenReturn(films(40));
      await openCollection(tester);
      await focusFirstCard(tester);
      for (var i = 0; i < 3; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await settle(tester);
      }

      final details = tester.getRect(find.byType(FocusedItemHud));
      expect(focusedMember.value.item?.id, isNot('movie-1'));
      expect(primaryFocus!.rect.top, greaterThanOrEqualTo(details.bottom));
    });

    testWidgets('show in a collection that is only in Seerr', (tester) async {
      when(() => vm.isSeerrOnly).thenReturn(true);
      when(() => vm.missingCollectionItems).thenReturn([
        AggregatedItem(
          id: '348',
          serverId: 'seerr',
          rawData: const {
            'Id': '348',
            'Name': 'Alien',
            'Type': 'Movie',
            'ProductionYear': 1979,
          },
        ),
      ]);
      await openCollection(tester);
      await focusFirstCard(tester);

      expect(inHud(find.text('Alien')), findsOneWidget);
    });

    testWidgets('clear once focus leaves the grid', (tester) async {
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);
      await focusFirstCard(tester);
      expect(inHud(find.text('Alien')), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settle(tester);
      await tester.pump();

      expect(primaryFocus?.debugLabel, startsWith('tab_'));
      expect(focusedMember.value.item, isNull);
      expect(inHud(find.text('Alien')), findsNothing);
    });

    testWidgets('show the title under the pointer, and clear when it leaves, as a Library page does', (tester) async {
      // Tall enough for the grid to be on screen under the pointer.
      tester.view.physicalSize = const Size(1600, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);

      await mouse.moveTo(tester.getCenter(find.byType(MediaCard).first));
      await settle(tester);
      expect(inHud(find.text('Alien')), findsOneWidget);

      await mouse.moveTo(const Offset(1, 1));
      await settle(tester);
      expect(focusedMember.value.item, isNull);
    });

    testWidgets('draw ratings for a title missing from the library without asking the server for it', (tester) async {
      final itemsApi = MockItemsApi();
      when(() => mediaClient.itemsApi).thenReturn(itemsApi);
      await prefs.set(UserPreferences.enableAdditionalRatings, true);
      when(
        () => mdbList.getRatingsForItem(
          any(),
          episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
        ),
      ).thenAnswer((_) async => null);
      when(() => vm.collectionItems).thenReturn(const []);
      when(() => vm.missingCollectionItems).thenReturn([
        AggregatedItem(
          id: '348',
          serverId: 'seerr',
          rawData: const {
            'Id': '348',
            'Name': 'Alien',
            'Type': 'Movie',
            'ProductionYear': 1979,
            'ProviderIds': {'Tmdb': '348'},
          },
        ),
      ]);
      await prefs.set(UserPreferences.seerrShowMissingCollectionItems, true);
      await openCollection(tester);

      await focusFirstCard(tester);

      expect(inHud(find.text('Alien')), findsOneWidget);
      expect(inHud(find.text('1979')), findsOneWidget);
      verify(
        () => mdbList.getRatingsForItem(
          any(that: isA<AggregatedItem>().having((i) => i.tmdbId, 'tmdbId', '348')),
          episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
        ),
      ).called(1);
      verifyNever(() => itemsApi.getItem(any(), fields: any(named: 'fields')));
    });

    testWidgets('are left off on a phone, which has no focus or pointer to follow', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      when(() => vm.collectionItems).thenReturn([alien()]);
      await openCollection(tester);

      expect(find.byType(PinnedGridHeader), findsNothing);
    });

    testWidgets('stay off the other grids on a detail page', (tester) async {
      when(() => vm.item).thenReturn(alien());
      when(() => vm.similar).thenReturn([
        AggregatedItem(
          id: 'similar-1',
          serverId: 'server-1',
          rawData: const {'Id': 'similar-1', 'Name': 'Aliens', 'Type': 'Movie'},
        ),
      ]);
      await tester.pumpWidget(buildTestWidget());
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Similar'));
      await tester.pump(const Duration(milliseconds: 100));

      expect(selectedTabLabel(tester), 'Similar');
      expect(find.byType(MediaCard), findsWidgets);
      expect(find.byType(PinnedGridHeader), findsNothing);
    });
  });
}
