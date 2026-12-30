import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DesktopUiScale, DetailScreenStyle;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/ui/screens/detail/detail_screen_picker.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/kids/kids_detail_content.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episodes_section.dart';
import 'package:moonfin/ui/screens/detail/modern/modern_detail_content.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/logo_view.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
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

Future<UserPreferences> _preferences() async {
  SharedPreferences.setMockInitialValues({});
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;
  late UserPreferences prefs;

  setUp(() async {
    await GetIt.instance.reset();
    client = _Client();
    itemsApi = _ItemsApi();
    prefs = await _preferences();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);

    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    // Minimalist hands non-video types to Spotlight, which asks for this.
    when(() => plugin.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    GetIt.instance.registerSingleton<UserRepository>(UserRepository());
    GetIt.instance.registerSingleton<PlaybackManager>(_PlaybackManager());
    GetIt.instance.registerSingleton<OfflineRepository>(_OfflineRepository());
    final playback = GetIt.instance<PlaybackManager>();
    when(() => playback.queueService).thenReturn(_QueueService());
    when(
      () => GetIt.instance<OfflineRepository>().getItem(any()),
    ).thenAnswer((_) async => null);
    when(
      () => GetIt.instance<OfflineRepository>().getSeriesEpisodes(any()),
    ).thenAnswer((_) async => const []);
    when(
      () => GetIt.instance<OfflineRepository>().getSeasonEpisodes(any()),
    ).thenAnswer((_) async => const []);
    final seerrStore = PreferenceStore();
    await seerrStore.init();
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(seerrStore, _SessionRepository()),
    );

    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    final imageApi = _ImageApi();
    when(
      () => imageApi.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/primary');
    when(
      () => imageApi.getLogoImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/logo');
    when(
      () => imageApi.getBackdropImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        index: any(named: 'index'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://test-server/backdrop');
    when(() => client.imageApi).thenReturn(imageApi);
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    GetIt.instance.registerSingleton<RowDataSource>(RowDataSource(client));
    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() => GetIt.instance.reset());

  Map<String, dynamic> itemData(
    String type, {
    String id = 'item-1',
    List<Map<String, dynamic>> chapters = const [],
    List<Map<String, dynamic>> people = const [],
  }) => {
    'Id': id,
    'Name': '$type title',
    'Type': type,
    'Overview': 'A useful detail overview',
    'Chapters': chapters,
    'People': people,
    'ProviderIds': const {},
  };

  ItemDetailViewModel viewModel(String type, {Map<String, dynamic>? data}) {
    final vm = ItemDetailViewModel(
      itemId: 'item-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, TmdbRepository(client)),
      tmdbRepository: TmdbRepository(client),
    );
    final raw = data ?? itemData(type);
    when(() => itemsApi.getItem('item-1')).thenAnswer((_) async => raw);
    when(
      () => itemsApi.getItem(
        'item-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) async => raw);
    return vm;
  }

  Future<void> pumpContent(
    WidgetTester tester,
    ItemDetailViewModel vm, {
    Size size = const Size(1200, 2200),
    bool kids = false,
  }) async {
    // The surface as well as the MediaQuery. A faked MediaQuery alone steers
    // which layout the screen picks but leaves it laying out against the
    // default view, so anything sized from its own constraints gets measured
    // at a size no test asked for.
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);

    final keepWatching = FocusNode();
    addTearDown(keepWatching.dispose);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await vm.load();
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(size: size),
        child: MaterialApp(
          theme: AppTheme.buildTheme(ThemeRegistry.active),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            // The detail screen rebuilds this whenever either one changes.
            body: ListenableBuilder(
              listenable: Listenable.merge([vm, prefs]),
              builder: (context, _) => kids
                  ? KidsDetailContent(
                      viewModel: vm,
                      prefs: prefs,
                      onSelectedMediaSourceChanged: (_) {},
                      initialFocusNode: keepWatching,
                    )
                  // Through the picker, which hands what Minimalist doesn't
                  // draw to Spotlight or Modern.
                  : buildDetailContent(
                      pickDetailScreen(
                        type: vm.item?.type,
                        style: DetailScreenStyle.minimalist,
                      ),
                      DetailContentArgs(
                        viewModel: vm,
                        prefs: prefs,
                        backdropUrl: ValueNotifier<String?>(null),
                        onSelectedMediaSourceChanged: (_) {},
                        autoPlay: false,
                        actionsExpanded: false,
                        onActionsExpandedChanged: (_) {},
                        onBackdropItemFocused: (_) {},
                        onPlayFromChapter: (_) {},
                        onToggleNavbar: (_) {},
                        onCollapseBiography: () {},
                        onOpenFullPage: () {},
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  Map<String, dynamic> ratedMovie() => {
    ...itemData('Movie'),
    'CommunityRating': 7.8,
    'CriticRating': 91,
  };

  testWidgets('a rated item gets a ratings row', (tester) async {
    final vm = viewModel('Movie', data: ratedMovie());
    await pumpContent(tester, vm);

    expect(find.byType(RatingsRow), findsOneWidget);
    expect(find.text('7.8'), findsOneWidget);
  });

  testWidgets('the ratings run wider than the title measure', (tester) async {
    // Comfortably past the 760 the title and buttons cap at.
    final vm = viewModel('Movie', data: ratedMovie());
    await pumpContent(tester, vm, size: const Size(1920, 1080));

    final box = tester.renderObject(find.byType(RatingsRow)) as RenderBox;
    expect(box.constraints.maxWidth, greaterThan(1000));
  });

  testWidgets('Kids Mode takes the ratings away', (tester) async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);

    final vm = viewModel('Movie', data: ratedMovie());
    await pumpContent(tester, vm);

    expect(find.byType(RatingsRow), findsNothing);
  });

  testWidgets('an unrated item draws no row at all', (tester) async {
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);

    expect(find.byType(RatingsRow), findsNothing);
  });

  // A trailer falls through to Spotlight, which is the only route a test has
  // to that screen without standing a second harness up.
  testWidgets('Spotlight draws a row for a score the viewer set alone', (
    tester,
  ) async {
    final vm = viewModel('Trailer', data: {
      ...itemData('Trailer'),
      'UserData': {'Rating': 9.0},
    });
    await pumpContent(tester, vm);

    expect(find.byType(RatingsRow), findsOneWidget);
  });

  testWidgets('the screen is artwork, a title and the buttons', (tester) async {
    await pumpContent(tester, viewModel('Movie'));

    expect(find.byKey(const ValueKey('minimalist-branding')), findsOneWidget);
    expect(find.byKey(const ValueKey('minimalist-actions')), findsOneWidget);
  });

  testWidgets('a movie gets no episode rail and no season tabs, even with extras', (tester) async {
    when(() => itemsApi.getSpecialFeatures('item-1')).thenAnswer(
      (_) async => [
        {'Id': 'bts-1', 'Type': 'Video', 'ExtraType': 'BehindTheScenes', 'Name': 'Making of'},
      ],
    );
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byKey(const ValueKey('minimalist-episode-rail')), findsNothing);
    expect(find.byType(SlidingPillTabs), findsNothing);
  });

  testWidgets('a movie with extras shows the Extras action button which opens the modal', (tester) async {
    when(() => itemsApi.getSpecialFeatures('item-1')).thenAnswer(
      (_) async => [
        {'Id': 'bts-1', 'Type': 'Video', 'ExtraType': 'BehindTheScenes', 'Name': 'Making of'},
      ],
    );
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byIcon(Icons.video_library_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.video_library_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Behind the Scenes'), findsOneWidget);
    expect(find.text('Making of'), findsOneWidget);
  });

  testWidgets('hiding DetailSection.extras removes the Extras action button', (tester) async {
    when(() => itemsApi.getSpecialFeatures('item-1')).thenAnswer(
      (_) async => [
        {'Id': 'bts-1', 'Type': 'Video', 'ExtraType': 'BehindTheScenes', 'Name': 'Making of'},
      ],
    );
    prefs.set(detailSectionLayout.hiddenPreference, 'extras');
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byIcon(Icons.video_library_outlined), findsNothing);
  });

  testWidgets('Kids Mode leaves the Extras action button out', (tester) async {
    when(() => itemsApi.getSpecialFeatures('item-1')).thenAnswer(
      (_) async => [
        {'Id': 'bts-1', 'Type': 'Video', 'ExtraType': 'BehindTheScenes', 'Name': 'Making of'},
      ],
    );
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byIcon(Icons.video_library_outlined), findsNothing);
  });

  void stubCollection() {
    when(() => itemsApi.getAncestors('item-1')).thenAnswer(
      (_) async => [
        {'Id': 'boxset-1', 'Type': 'BoxSet', 'Name': 'The Saga'},
      ],
    );
    final members = {
      'Items': [
        {'Id': 'item-1', 'Type': 'Movie', 'Name': 'Movie title'},
        {'Id': 'sequel-1', 'Type': 'Movie', 'Name': 'The Sequel'},
      ],
    };
    when(
      () => itemsApi.getItems(
        parentId: 'boxset-1',
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer((_) async => members);
  }

  testWidgets('a movie in a collection shows the Collections button which '
      'opens it', (tester) async {
    stubCollection();
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    // The detail screen normally requests this data for the visible layout.
    await vm.loadParentCollections();
    await tester.pump();

    expect(find.byIcon(Icons.collections_bookmark_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.collections_bookmark_outlined));
    await tester.pumpAndSettle();

    expect(find.text('The Saga'), findsWidgets);
    expect(find.text('The Sequel'), findsOneWidget);
  });

  for (final kidsMode in [false, true]) {
    testWidgets('a collection keeps Minimalist and opens its movies from a '
        'button (Kids Mode $kidsMode)', (tester) async {
      when(
        () => itemsApi.getItems(
          parentId: 'item-1',
          startIndex: any(named: 'startIndex'),
          limit: any(named: 'limit'),
          fields: any(named: 'fields'),
        ),
      ).thenAnswer(
        (_) async => {
          'Items': [
            {'Id': 'film-1', 'Type': 'Movie', 'Name': 'First film'},
            {'Id': 'film-2', 'Type': 'Movie', 'Name': 'Second film'},
          ],
          'TotalRecordCount': 2,
        },
      );
      await prefs.set(UserPreferences.kidsModeEnabled, kidsMode);
      await pumpContent(tester, viewModel('BoxSet'));

      expect(find.byKey(const ValueKey('minimalist-actions')), findsOneWidget);
      await tester.tap(find.byIcon(Icons.collections_bookmark_outlined));
      await tester.pumpAndSettle();

      expect(find.text('First film'), findsOneWidget);
      expect(find.text('Second film'), findsOneWidget);
    });
  }

  testWidgets('Kids Mode leaves the Collections button out', (tester) async {
    stubCollection();
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    await pumpContent(tester, viewModel('Movie'));

    expect(find.byIcon(Icons.collections_bookmark_outlined), findsNothing);
  });

  testWidgets('what it leaves out, it leaves out for good', (tester) async {
    // The whole point of the style. A movie carrying people, chapters and
    // studios still renders none of them, so this fails the day someone adds
    // a cast row back in because the data was sitting right there.
    final data = itemData(
      'Movie',
      chapters: [
        {'Name': 'Chapter one', 'StartPositionTicks': 0},
        {'Name': 'Chapter two', 'StartPositionTicks': 6000000000},
      ],
      people: [
        {'Id': 'p1', 'Name': 'An actor', 'Type': 'Actor'},
        {'Id': 'p2', 'Name': 'A director', 'Type': 'Director'},
      ],
    );
    await pumpContent(tester, viewModel('Movie', data: data));

    expect(find.text('An actor'), findsNothing);
    expect(find.text('A director'), findsNothing);
    expect(find.text('Chapter one'), findsNothing);
    expect(find.text('A useful detail overview'), findsNothing);
  });

  testWidgets('a person falls through to a style that can draw one', (
    tester,
  ) async {
    // Minimalist covers video. Anything else would render as a blank screen
    // rather than an incomplete one, so it hands over instead.
    await pumpContent(tester, viewModel('Person'));

    expect(find.byKey(const ValueKey('minimalist-actions')), findsNothing);
  });

  testWidgets('an episode shows the show above its own name', (tester) async {
    final data = itemData('Episode')
      ..['Name'] = 'Robot Rampage'
      ..['SeriesName'] = 'The Backyardigans';
    await pumpContent(tester, viewModel('Episode', data: data));

    expect(find.byKey(const ValueKey('minimalist-branding')), findsOneWidget);
    final name = tester.widget<Text>(
      find.byKey(const ValueKey('minimalist-episode-name')),
    );
    expect(name.data, 'Robot Rampage');
    // Without a logo the show falls back to its name, so both lines show and
    // the episode isn't left looking like the whole series.
    expect(find.text('The Backyardigans'), findsOneWidget);
  });

  testWidgets('an episode lists its season unless More Episodes is hidden', (
    tester,
  ) async {
    await pumpContent(tester, viewModel('Episode'));
    expect(find.byType(MinimalistEpisodesSection), findsOneWidget);

    await prefs.set(detailSectionLayout.hiddenPreference, 'moreEpisodes');
    await pumpContent(tester, viewModel('Episode'));
    expect(find.byType(MinimalistEpisodesSection), findsNothing);
  });

  testWidgets('a hidden logo leaves the title in its place', (tester) async {
    final data = itemData('Movie')..['ImageTags'] = {'Logo': 'logo-tag'};
    final branding = find.byKey(const ValueKey('minimalist-branding'));
    final title = find.descendant(
      of: branding,
      matching: find.text('Movie title'),
    );

    await pumpContent(tester, viewModel('Movie', data: data));
    expect(find.descendant(of: branding, matching: find.byType(LogoView)),
        findsOneWidget);
    expect(title, findsNothing);

    await prefs.set(detailSectionLayout.hiddenPreference, 'logo');
    await pumpContent(tester, viewModel('Movie', data: data));
    expect(find.byType(LogoView), findsNothing);
    expect(title, findsOneWidget);
  });

  testWidgets('a hidden logo names the show above an episode', (tester) async {
    final data = itemData('Episode')
      ..['Name'] = 'Robot Rampage'
      ..['SeriesName'] = 'The Backyardigans'
      ..['SeriesId'] = 'series-1'
      ..['ParentLogoImageTag'] = 'logo-tag';
    await prefs.set(detailSectionLayout.hiddenPreference, 'logo');
    await pumpContent(tester, viewModel('Episode', data: data));

    expect(find.byType(LogoView), findsNothing);
    expect(find.text('The Backyardigans'), findsOneWidget);
  });

  // Minimalist hands a trailer to Spotlight, so these reach Spotlight's hero.
  testWidgets('Spotlight swaps a hidden logo for the title and drops the '
      'tagline', (tester) async {
    final data = {
      ...itemData('Trailer'),
      'ImageTags': {'Logo': 'logo-tag'},
      'Taglines': ['Every one of them'],
    };

    await pumpContent(tester, viewModel('Trailer', data: data));
    expect(find.byType(LogoView), findsOneWidget);
    expect(find.text('EVERY ONE OF THEM'), findsOneWidget);

    await prefs.set(detailSectionLayout.hiddenPreference, 'logo,tagline');
    await pumpContent(tester, viewModel('Trailer', data: data));
    expect(find.byType(LogoView), findsNothing);
    expect(find.text('Trailer title'), findsOneWidget);
    expect(find.text('EVERY ONE OF THEM'), findsNothing);
  });

  testWidgets('Spotlight leaves out a hidden biography', (tester) async {
    await pumpContent(tester, viewModel('Person'));
    expect(find.textContaining('A useful detail overview'), findsOneWidget);

    await prefs.set(detailSectionLayout.hiddenPreference, 'biography');
    await pumpContent(tester, viewModel('Person'));
    expect(find.textContaining('A useful detail overview'), findsNothing);
  });

  testWidgets('a movie gets no second line under its title', (tester) async {
    await pumpContent(tester, viewModel('Movie'));
    expect(find.byKey(const ValueKey('minimalist-episode-name')), findsNothing);
  });

  /// A series whose episodes span [seasons] seasons, three per season.
  ItemDetailViewModel seriesWithSeasons(int seasons) {
    final vm = viewModel('Series');
    final episodes = <Map<String, dynamic>>[
      for (var s = 1; s <= seasons; s++)
        for (var e = 1; e <= 3; e++)
          {
            'Id': 's${s}e$e',
            'Name': 'Episode $e',
            'Type': 'Episode',
            'IndexNumber': e,
            'ParentIndexNumber': s,
            'SeriesId': 'item-1',
          },
    ];
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer((_) async => {'Items': episodes});
    return vm;
  }

  testWidgets('the Specials tab puts specials in number order', (
    tester,
  ) async {
    // The server's order, with each special where it aired.
    final vm = viewModel('Series');
    Map<String, dynamic> episode(int season, int number) => {
      'Id': 's${season}e$number',
      'Name': 'Episode $number',
      'Type': 'Episode',
      'IndexNumber': number,
      'ParentIndexNumber': season,
      'SeriesId': 'item-1',
    };
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [episode(1, 1), episode(0, 2), episode(1, 2), episode(0, 1)],
      },
    );

    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    final rail = tester.widget<LockedFocusRow<AggregatedItem>>(
      find.byType(LockedFocusRow<AggregatedItem>),
    );
    expect(rail.items.map((e) => e.id), ['s0e1', 's0e2']);
    expect(
      vm.seriesEpisodes.map((e) => e.id),
      ['s1e1', 's0e2', 's1e2', 's0e1'],
    );
  });

  for (final kids in [false, true]) {
    testWidgets('an episode with no season number has a season to pick in '
        '${kids ? 'Kids Mode' : 'Minimalist'}', (tester) async {
      final vm = viewModel('Series');
      when(
        () => itemsApi.getEpisodes(
          any(),
          seasonId: any(named: 'seasonId'),
          fields: any(named: 'fields'),
        ),
      ).thenAnswer(
        (_) async => {
          'Items': [
            for (final (id, season) in [('stray', null), ('numbered', 1)])
              {
                'Id': id,
                'Name': id,
                'Type': 'Episode',
                'ParentIndexNumber': season,
                'SeasonId': 'season-$season',
                'SeasonName': 'Season Unknown',
              },
          ],
        },
      );
      await pumpContent(tester, vm, kids: kids, size: const Size(1280, 720));
      await tester.pump(const Duration(milliseconds: 500));
      Iterable<String> shown() => tester
          .widget<LockedFocusRow<AggregatedItem>>(
            find.byType(LockedFocusRow<AggregatedItem>),
          )
          .items
          .map((e) => e.id);
      expect(shown(), ['numbered']);

      await tester.tap(
        kids
            ? find.byIcon(Icons.more_horiz_rounded)
            : find.text('Season Unknown'),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(shown(), ['stray']);
    });
  }

  testWidgets('one season keeps its tab and still shows the episodes', (
    tester,
  ) async {
    await pumpContent(tester, seriesWithSeasons(1));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SlidingPillTabs), findsOneWidget);
    expect(find.byKey(const ValueKey('minimalist-episode-rail')), findsOneWidget);
  });

  testWidgets('a show offers the extras of the season its rail is on', (
    tester,
  ) async {
    final vm = seriesWithSeasons(1);
    when(() => itemsApi.getSeasons('item-1', fields: any(named: 'fields')))
        .thenAnswer(
          (_) async => {
            'Items': [
              {
                'Id': 'season-1',
                'Type': 'Season',
                'IndexNumber': 1,
                'SpecialFeatureCount': 1,
              },
            ],
          },
        );
    when(() => itemsApi.getSpecialFeatures('season-1')).thenAnswer(
      (_) async => [
        {
          'Id': 'gag-1',
          'Type': 'Video',
          'ExtraType': 'BehindTheScenes',
          'Name': 'Gag reel',
        },
      ],
    );
    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byIcon(Icons.video_library_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Gag reel'), findsOneWidget);
  });

  testWidgets('with one season the rail stays the way in, not its tab', (
    tester,
  ) async {
    // Coming down from the play button aims at one node, and a lone tab
    // there would only cost an extra press on the way to the episodes.
    await pumpContent(tester, seriesWithSeasons(1));
    await tester.pump(const Duration(milliseconds: 500));

    final rail = tester.widget<LockedFocusRow<AggregatedItem>>(
      find.byType(LockedFocusRow<AggregatedItem>),
    );
    final tabs = tester.widget<SlidingPillTabs>(find.byType(SlidingPillTabs));
    expect(rail.focusNode, isNotNull);
    expect(tabs.focusNode, isNot(same(rail.focusNode)));
  });

  testWidgets('more than one season puts the entry on the tabs instead', (
    tester,
  ) async {
    await pumpContent(tester, seriesWithSeasons(3));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(SlidingPillTabs), findsOneWidget);
    final rail = tester.widget<LockedFocusRow<AggregatedItem>>(
      find.byType(LockedFocusRow<AggregatedItem>),
    );
    expect(rail.focusNode, isNull);
  });

  testWidgets('an episode opens the rail on itself, not the first episode', (
    tester,
  ) async {
    HubFocusMemory.clearAll();
    addTearDown(HubFocusMemory.clearAll);
    final data = itemData('Episode')
      ..['IndexNumber'] = 10
      ..['ParentIndexNumber'] = 2
      ..['SeriesId'] = 'series-1';
    final vm = viewModel('Episode', data: data);
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          for (var s = 1; s <= 2; s++)
            for (var e = 1; e <= 12; e++)
              {
                'Id': s == 2 && e == 10 ? 'item-1' : 's${s}e$e',
                'Name': 'Episode $e',
                'Type': 'Episode',
                'IndexNumber': e,
                'ParentIndexNumber': s,
                'SeriesId': 'series-1',
              },
        ],
      },
    );

    await pumpContent(tester, vm);
    await tester.pump(const Duration(milliseconds: 500));

    final rail = find.byType(LockedFocusRow<AggregatedItem>);
    final items = tester
        .widget<LockedFocusRow<AggregatedItem>>(rail)
        .items
        .map((e) => e.id)
        .toList();
    expect(items.indexOf('item-1'), 9);
    // It's in view before focus gets there.
    final scroll = tester.state<ScrollableState>(
      find.descendant(of: rail, matching: find.byType(Scrollable)).first,
    );
    expect(scroll.position.pixels, greaterThan(0));

    // Two seasons, so the way in is the tabs, and Down from them lands on it.
    final tabs = tester.widget<SlidingPillTabs>(find.byType(SlidingPillTabs));
    tabs.focusNode!.requestFocus();
    await tester.pump();
    expect(tabs.focusNode!.hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 500));

    final railState = tester.state<LockedFocusRowState<AggregatedItem>>(rail);
    final primary = FocusManager.instance.primaryFocus;
    expect(
      primary?.context
          ?.findAncestorStateOfType<LockedFocusRowState<AggregatedItem>>(),
      same(railState),
      reason: 'Down from the tabs should put focus in the rail',
    );
    expect(railState.focusedIndex, 9);
  });

  testWidgets('Kids Mode opens a show on its first episode not watched yet', (
    tester,
  ) async {
    HubFocusMemory.clearAll();
    addTearDown(HubFocusMemory.clearAll);
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    final vm = viewModel('Series');
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          for (var s = 1; s <= 2; s++)
            for (var e = 1; e <= 6; e++)
              {
                'Id': 's${s}e$e',
                'Name': 'Episode $e',
                'Type': 'Episode',
                'IndexNumber': e,
                'ParentIndexNumber': s,
                'SeriesId': 'item-1',
                'UserData': {'Played': s == 1 || e < 4},
              },
        ],
      },
    );

    await pumpContent(tester, vm, kids: true, size: const Size(1280, 720));
    await tester.pump(const Duration(milliseconds: 500));

    final rail = find.byType(LockedFocusRow<AggregatedItem>);
    final items = tester.widget<LockedFocusRow<AggregatedItem>>(rail).items;
    expect(items.first.id, 's2e1');
    expect(
      tester.state<LockedFocusRowState<AggregatedItem>>(rail).focusedIndex,
      3,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Kids Mode gives a movie Play, Favorite and its other movies', (
    tester,
  ) async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    when(
      () => itemsApi.getItems(
        ids: any(named: 'ids'),
        includeItemTypes: any(named: 'includeItemTypes'),
        recursive: any(named: 'recursive'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        limit: any(named: 'limit'),
        enableImageTypes: any(named: 'enableImageTypes'),
        imageTypeLimit: any(named: 'imageTypeLimit'),
        enableUserData: any(named: 'enableUserData'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          for (final id in ['item-1', 'other-1', 'other-2'])
            {'Id': id, 'Name': id, 'Type': 'Movie'},
        ],
      },
    );

    await pumpContent(
      tester,
      viewModel('Movie'),
      kids: true,
      size: const Size(1280, 720),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final l10n = AppLocalizations.of(
      tester.element(find.byType(KidsDetailContent)),
    );
    expect(find.text(l10n.play), findsOneWidget);
    expect(find.text(l10n.favorite), findsOneWidget);
    expect(find.text(l10n.shufflePickSurprise), findsNothing);
    final rail = find.byType(LockedFocusRow<AggregatedItem>);
    expect(
      tester.widget<LockedFocusRow<AggregatedItem>>(rail).items.map((m) => m.id),
      ['other-1', 'other-2'],
    );
    expect(tester.takeException(), isNull);
  });

  const landscape = Size(1600, 900);

  testWidgets('an episode shows its own still beside the title', (
    tester,
  ) async {
    final data = itemData('Episode')..['ImageTags'] = {'Primary': 'still-tag'};
    await pumpContent(tester, viewModel('Episode', data: data), size: landscape);

    expect(
      find.byKey(const ValueKey('minimalist-episode-still')),
      findsOneWidget,
    );
  });

  testWidgets('no still means no empty frame where one would go', (
    tester,
  ) async {
    await pumpContent(tester, viewModel('Episode'), size: landscape);
    expect(find.byKey(const ValueKey('minimalist-episode-still')), findsNothing);
  });

  testWidgets('the series thumbnail setting keeps the still off screen', (
    tester,
  ) async {
    // That preference exists to keep episode stills out of sight, so the one
    // place the still is largest has to honour it.
    await prefs.set(UserPreferences.detailUseSeriesThumbnails, true);
    final data = itemData('Episode')..['ImageTags'] = {'Primary': 'still-tag'};
    await pumpContent(tester, viewModel('Episode', data: data), size: landscape);

    expect(find.byKey(const ValueKey('minimalist-episode-still')), findsNothing);
  });

  testWidgets('a movie gets no still beside its title', (tester) async {
    final data = itemData('Movie')..['ImageTags'] = {'Primary': 'poster-tag'};
    await pumpContent(tester, viewModel('Movie', data: data), size: landscape);

    expect(find.byKey(const ValueKey('minimalist-episode-still')), findsNothing);
  });

  /// The canvas every TV normalizes to, and the raw one an Android TV reports
  /// on its own. The screen has to hold together on both.
  const tvCanvases = {
    'the normalized TV canvas': Size(1324, 745),
    'a raw 1080p Android TV canvas': Size(960, 540),
  };

  for (final entry in tvCanvases.entries) {
    testWidgets('the rail leaves the title and buttons alone on ${entry.key}', (
      tester,
    ) async {
      for (final scale in DesktopUiScale.values) {
        await prefs.set(UserPreferences.desktopUiScale, scale);
        await pumpContent(tester, seriesWithSeasons(3), size: entry.value);
        await tester.pump(const Duration(milliseconds: 500));

        // An overflow throws in a widget test, and an overflow here means
        // the rail has grown into the room the buttons above it are using.
        expect(
          tester.takeException(),
          isNull,
          reason: '${entry.key} at ${scale.name}',
        );

        final rail = tester.widget<LockedFocusRow<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        );
        final tabs = tester.getRect(find.byType(SlidingPillTabs));
        final actions = tester.getRect(
          find.byKey(const ValueKey('minimalist-actions')),
        );
        expect(
          actions.bottom,
          lessThanOrEqualTo(tabs.top + 0.01),
          reason:
              'the buttons sat on the season tabs on '
              '${entry.key} at ${scale.name}',
        );

        // Everything the rail draws has to fit inside the height it declared,
        // or the row scrolls out of step with its own arithmetic.
        final railBox = tester.getSize(
          find.byKey(const ValueKey('minimalist-episode-rail')),
        );
        expect(
          railBox.height,
          closeTo(rail.height, 0.01),
          reason: '${entry.key} at ${scale.name}',
        );
      }
    });
  }

  testWidgets('a phone held sideways scrolls to the rail instead of drawing '
      'the buttons over it', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    const size = Size(844, 390);
    await pumpContent(tester, seriesWithSeasons(3), size: size);
    await tester.pump(const Duration(milliseconds: 500));

    final actions = find.byKey(const ValueKey('minimalist-actions'));
    final tabs = find.byType(SlidingPillTabs);
    expect(
      tester.getRect(actions).bottom,
      lessThan(tester.getRect(tabs).top),
    );

    await tester.drag(actions, const Offset(0, -400));
    await tester.pumpAndSettle();
    final rail = find.byKey(const ValueKey('minimalist-episode-rail'));
    expect(tester.getRect(rail).bottom, lessThan(size.height));
  });

  for (final size in const [
    Size(667, 375),
    Size(678, 466),
    Size(700, 600),
  ]) {
    testWidgets('an episode keeps its buttons in one row under its still at '
        '$size', (tester) async {
      seriesWithSeasons(3);
      final data = itemData('Episode')
        ..['Name'] = 'A long episode name ' * 4
        ..['SeriesId'] = 'series-1'
        ..['ParentIndexNumber'] = 1
        ..['ImageTags'] = {'Primary': 'still-tag'};
      await pumpContent(tester, viewModel('Episode', data: data), size: size);
      await tester.pump(const Duration(milliseconds: 500));

      expect(tester.takeException(), isNull);
      final still = tester.getRect(
        find.byKey(const ValueKey('minimalist-episode-still')),
      );
      final actions = tester.getRect(
        find.byKey(const ValueKey('minimalist-actions')),
      );
      expect(still.bottom, lessThanOrEqualTo(actions.top));
      expect(actions.right, greaterThan(still.left));
      expect(actions.height, lessThan(100));
    });
  }

  Map<String, dynamic> episodeWithStill() => itemData('Episode')
    ..['SeriesId'] = 'series-1'
    ..['ParentIndexNumber'] = 1
    ..['ImageTags'] = {'Primary': 'still-tag'};

  testWidgets('the buttons keep focus when they move under the still', (
    tester,
  ) async {
    seriesWithSeasons(3);
    await pumpContent(
      tester,
      viewModel('Episode', data: episodeWithStill()),
      size: const Size(860, 600),
    );
    await tester.pump(const Duration(milliseconds: 500));
    final actions = find.byKey(const ValueKey('minimalist-actions'));
    final still = find.byKey(const ValueKey('minimalist-episode-still'));
    expect(
      tester.getRect(actions).right,
      lessThanOrEqualTo(tester.getRect(still).left),
    );

    final state = tester.state(actions);
    final node = tester
        .widgetList<Focus>(
          find.descendant(of: actions, matching: find.byType(Focus)),
        )
        .map((focus) => focus.focusNode)
        .nonNulls
        .where((node) => node.canRequestFocus)
        .last;
    node.requestFocus();
    await tester.pump();
    expect(FocusManager.instance.primaryFocus, same(node));

    tester.view.physicalSize = const Size(780, 600);
    await tester.pump();
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(actions).top,
      greaterThanOrEqualTo(tester.getRect(still).bottom),
    );
    expect(tester.state(actions), same(state));
    expect(FocusManager.instance.primaryFocus, same(node));
  });

  testWidgets('a longer button row goes under the still sooner', (
    tester,
  ) async {
    Future<bool> under() async {
      seriesWithSeasons(3);
      await pumpContent(
        tester,
        viewModel('Episode', data: episodeWithStill()),
        size: const Size(880, 600),
      );
      await tester.pump(const Duration(milliseconds: 500));
      return tester
              .getRect(find.byKey(const ValueKey('minimalist-actions')))
              .top >=
          tester
              .getRect(find.byKey(const ValueKey('minimalist-episode-still')))
              .bottom;
    }

    expect(await under(), isFalse);
    await prefs.set(UserPreferences.detailButtonsMaxVisible, 5);
    expect(await under(), isTrue);
  });

  testWidgets('Kids Mode keeps its buttons beside the still while they fit', (
    tester,
  ) async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    seriesWithSeasons(3);
    await pumpContent(
      tester,
      viewModel('Episode', data: episodeWithStill()),
      size: const Size(700, 600),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final actions = find.byKey(const ValueKey('minimalist-actions'));
    final still = find.byKey(const ValueKey('minimalist-episode-still'));
    expect(
      tester.getRect(actions).right,
      lessThanOrEqualTo(tester.getRect(still).left),
    );
  });

  testWidgets('a short phone held upright scrolls to the rail', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    const size = Size(466, 560);
    seriesWithSeasons(3);
    final data = itemData('Episode')
      ..['Name'] = 'A long episode name of two lines'
      ..['SeriesId'] = 'series-1'
      ..['ParentIndexNumber'] = 1
      ..['CommunityRating'] = 6.4;
    await pumpContent(tester, viewModel('Episode', data: data), size: size);
    await tester.pump(const Duration(milliseconds: 500));

    expect(tester.takeException(), isNull);
    final rail = find.byKey(const ValueKey('minimalist-episode-rail'));
    expect(tester.getRect(rail).bottom, greaterThan(size.height));

    await tester.drag(
      find.byKey(const ValueKey('minimalist-branding')),
      const Offset(0, -400),
    );
    await tester.pumpAndSettle();
    expect(tester.getRect(rail).bottom, lessThan(size.height));
  });

  testWidgets('an episode keeps its buttons beside its still on a tablet', (
    tester,
  ) async {
    seriesWithSeasons(3);
    final data = itemData('Episode')
      ..['SeriesId'] = 'series-1'
      ..['ParentIndexNumber'] = 1
      ..['ImageTags'] = {'Primary': 'still-tag'};
    await pumpContent(
      tester,
      viewModel('Episode', data: data),
      size: const Size(1180, 820),
    );
    await tester.pump(const Duration(milliseconds: 500));

    final still = tester.getRect(
      find.byKey(const ValueKey('minimalist-episode-still')),
    );
    final actions = tester.getRect(
      find.byKey(const ValueKey('minimalist-actions')),
    );
    expect(actions.bottom, moreOrLessEquals(still.bottom, epsilon: 1));
    expect(actions.right, lessThanOrEqualTo(still.left));
  });

  testWidgets('a small canvas gets more than three cards', (tester) async {
    // A 1080p Android TV hands Flutter 960 points. A card sized for a wider
    // canvas takes better than a quarter of that, which fits three.
    await pumpContent(tester, seriesWithSeasons(3), size: const Size(960, 540));
    await tester.pump(const Duration(milliseconds: 500));

    final rail = tester.widget<LockedFocusRow<AggregatedItem>>(
      find.byType(LockedFocusRow<AggregatedItem>),
    );
    final railWidth = tester
        .getSize(find.byKey(const ValueKey('minimalist-episode-rail')))
        .width;
    final visible = railWidth / (rail.itemExtent + rail.itemSpacing);

    expect(rail.itemExtent, lessThan(266));
    expect(visible, greaterThan(4.0));
  });

  testWidgets('falls back to Modern for playlists', (tester) async {
    when(() => itemsApi.getPlaylistItems('item-1')).thenAnswer(
      (_) async => {'Items': []},
    );
    await pumpContent(tester, viewModel('Playlist'));
    await tester.pumpAndSettle();
    expect(find.byType(ModernDetailContent), findsOneWidget);
  });
}
