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
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/screens/detail/layout/layout_detail_content.dart';
import 'package:moonfin/ui/screens/detail/stage/stage_detail_content.dart';
import 'package:moonfin/ui/screens/detail/stage/stage_track_chips.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/detail_reviews.dart';
import 'package:moonfin/ui/widgets/focus/focusable_button.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_item_status.dart';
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

class _SeerrViewModel extends Mock implements SeerrMediaDetailViewModel {}

/// A real view model with the Seerr lookup handed in directly.
class _StubbedViewModel extends ItemDetailViewModel {
  _StubbedViewModel({
    required super.itemId,
    required super.client,
    required super.mutations,
    required super.mdbListRepository,
    required super.tmdbRepository,
  });

  SeerrMediaDetailViewModel? seerrOverride;
  SeerrCollection? collectionOverride;
  bool seerrOnlyOverride = false;

  @override
  SeerrCollection? get movieSeerrCollection => collectionOverride;

  SeerrCollection? boxSetCollectionOverride;
  SeerrUser? seerrUserOverride;

  @override
  SeerrCollection? get seerrCollection =>
      boxSetCollectionOverride ?? super.seerrCollection;

  @override
  SeerrUser? get seerrUser => seerrUserOverride ?? super.seerrUser;

  @override
  bool get isSeerrOnly => seerrOnlyOverride || super.isSeerrOnly;

  List<TmdbReview>? reviewsOverride;

  @override
  SeerrMediaDetailViewModel? get seerr => seerrOverride ?? super.seerr;

  @override
  List<TmdbReview> get reviews => reviewsOverride ?? super.reviews;
}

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
    when(() => plugin.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    GetIt.instance.registerSingleton<UserRepository>(UserRepository());
    GetIt.instance.registerSingleton<PlaybackManager>(_PlaybackManager());
    GetIt.instance.registerSingleton<OfflineRepository>(_OfflineRepository());
    final playback = GetIt.instance<PlaybackManager>();
    when(() => playback.queueService).thenReturn(_QueueService());
    when(() => GetIt.instance<OfflineRepository>().getItem(any()))
        .thenAnswer((_) async => null);
    when(() => GetIt.instance<OfflineRepository>().getSeriesEpisodes(any()))
        .thenAnswer((_) async => const []);
    when(() => GetIt.instance<OfflineRepository>().getSeasonEpisodes(any()))
        .thenAnswer((_) async => const []);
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

  Map<String, dynamic> itemData(String type) => {
    'Id': 'item-1',
    'Name': '$type title',
    'Type': type,
    'Overview': 'A useful detail overview',
    'ProviderIds': const {},
  };

  _StubbedViewModel viewModel(String type, {Map<String, dynamic>? data}) {
    final vm = _StubbedViewModel(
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
    Size size = const Size(1920, 1080),
    FocusNode? playNode,
    LayoutContainer? root,
  }) async {
    // The surface as well as the MediaQuery. A faked MediaQuery alone steers
    // which layout the screen picks but leaves it laying out against the
    // default view, so anything sized from its own constraints gets measured
    // at a size no test asked for.
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);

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
              builder: (context, _) => root == null
                  ? StageDetailContent(
                      initialFocusNode: playNode,
                      viewModel: vm,
                      prefs: prefs,
                      backdropUrl: ValueNotifier<String?>(null),
                      selectedMediaSourceId: null,
                      onSelectedMediaSourceChanged: (_) {},
                      actionsExpanded: false,
                      onActionsExpandedChanged: (_) {},
                    )
                  // A theme's tree lays the page out from Stage's parts.
                  : LayoutDetailContent(
                      root: root,
                      initialFocusNode: playNode,
                      viewModel: vm,
                      prefs: prefs,
                      backdropUrl: ValueNotifier<String?>(null),
                      onSelectedMediaSourceChanged: (_) {},
                      actionsExpanded: false,
                      onActionsExpandedChanged: (_) {},
                    ),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
  }

  Map<String, dynamic> movieWithTracks() {
    const streams = [
      {'Type': 'Video', 'Index': 0, 'Codec': 'hevc'},
      {
        'Type': 'Audio',
        'Index': 1,
        'DisplayTitle': 'English TrueHD 7.1',
        'Language': 'eng',
        'IsDefault': true,
      },
      {
        'Type': 'Audio',
        'Index': 2,
        'DisplayTitle': 'Spanish EAC3 5.1',
        'Language': 'spa',
      },
      {
        'Type': 'Subtitle',
        'Index': 3,
        'DisplayTitle': 'English SDH',
        'Language': 'eng',
      },
    ];
    return {
      ...itemData('Movie'),
      'MediaStreams': streams,
      'MediaSources': [
        {'Id': 'source-1', 'Name': '4K', 'MediaStreams': streams},
      ],
    };
  }

  testWidgets('reviews get a rail that the Reviews switch takes away', (
    tester,
  ) async {
    const TmdbReview review = (
      author: 'Critic',
      rating: 8.0,
      content: 'Loved it.',
      createdAt: null,
      avatarUrl: null,
      url: null,
    );
    final vm = viewModel('Movie')..reviewsOverride = const [review, review];
    await pumpContent(tester, vm);
    expect(find.byType(DetailReviewsRow), findsOneWidget);

    await prefs.set(detailSectionLayout.hiddenPreference, 'reviews');
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(DetailReviewsRow), findsNothing);
  });

  testWidgets('a movie leads with its poster', (tester) async {
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm);

    expect(find.byKey(const ValueKey('stage-poster')), findsOneWidget);
    expect(find.text('Movie title'), findsOneWidget);
  });

  testWidgets('a button limit stops at five on a phone but not beside the '
      'poster on a desktop', (tester) async {
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await prefs.set(UserPreferences.detailButtonsMaxVisible, 9);
    int? count() => tester
        .widget<DetailActionButtons>(find.byType(DetailActionButtons))
        .maxVisibleButtonsOverride;

    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpContent(tester, viewModel('Movie'), size: const Size(390, 844));
    expect(count(), 5);

    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpContent(tester, viewModel('Movie'));
    expect(count(), 10);
  });

  testWidgets('All still fits only Play, three circles and More', (
    tester,
  ) async {
    await prefs.set(UserPreferences.detailButtonsMaxVisible, -1);
    await pumpContent(tester, viewModel('Movie', data: movieWithTracks()));

    expect(
      tester
          .widget<DetailActionButtons>(find.byType(DetailActionButtons))
          .maxVisibleButtonsOverride,
      5,
    );
    expect(find.byIcon(Icons.more_horiz), findsOneWidget);
    // All's own row scrolls sideways instead of folding into More.
    expect(
      find.byWidgetPredicate(
        (w) => '${w.runtimeType}' == '_HorizontalActionRow',
      ),
      findsNothing,
    );
  });

  group("a movie's Seerr collection", () {
    setUp(() {
      final plugin = GetIt.instance<PluginSyncService>();
      when(() => plugin.seerrAvailable).thenReturn(true);
    });

    _SeerrViewModel seerrWith({required bool canRequest4k}) {
      final seerr = _SeerrViewModel();
      when(() => seerr.state).thenReturn(
        const SeerrMediaDetailState(
          movie: SeerrMovieDetails(id: 1, title: 'Movie title'),
          currentUser: SeerrUser(id: 1, permissions: SeerrPermission.admin),
        ),
      );
      when(() => seerr.relatedLoadComplete).thenReturn(true);
      when(() => seerr.canRequest).thenReturn(false);
      when(() => seerr.canRequest4k).thenReturn(canRequest4k);
      when(() => seerr.canRequestAdvanced).thenReturn(false);
      when(() => seerr.canManageRequests).thenReturn(false);
      when(() => seerr.canReportIssue).thenReturn(false);
      return seerr;
    }

    SeerrCollection saga(int? otherStatus) => SeerrCollection(
      id: 10,
      name: 'The Saga',
      parts: [
        const SeerrDiscoverItem(id: 1, mediaType: 'movie', title: 'One'),
        SeerrDiscoverItem(
          id: 2,
          mediaType: 'movie',
          title: 'Two',
          mediaInfo: otherStatus == null
              ? null
              : SeerrMediaInfo(status: otherStatus),
        ),
      ],
    );

    testWidgets('can be requested while another title is missing', (
      tester,
    ) async {
      final vm = viewModel('Movie')
        ..seerrOverride = seerrWith(canRequest4k: false)
        ..collectionOverride = saga(null);
      await pumpContent(tester, vm);

      expect(find.byIcon(Icons.library_add_outlined), findsOneWidget);
      expect(find.byIcon(Icons.collections_bookmark_outlined), findsNothing);
    });

    testWidgets('reads out its label on a title only Seerr has', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      final seerr = seerrWith(canRequest4k: false);
      when(() => seerr.canRequest).thenReturn(true);
      final vm = viewModel('Movie')
        ..seerrOnlyOverride = true
        ..seerrOverride = seerr
        ..collectionOverride = saga(null);
      await pumpContent(tester, vm);

      expect(find.text('Request'), findsOneWidget);
      final label = find.text('Request Collection');
      expect(label, findsOneWidget);
      expect(tester.getSize(label).width, greaterThan(80));
    });

    testWidgets('stays out of the row while Seerr is off', (tester) async {
      final plugin = GetIt.instance<PluginSyncService>();
      when(() => plugin.seerrAvailable).thenReturn(false);
      final vm = viewModel('Movie')
        ..seerrOverride = seerrWith(canRequest4k: false)
        ..collectionOverride = saga(null);
      await pumpContent(tester, vm);

      expect(find.byIcon(Icons.library_add_outlined), findsNothing);
      expect(find.byIcon(Icons.collections_bookmark_outlined), findsNothing);
    });

    testWidgets('is a link once the rest is there and Seerr has no 4K', (
      tester,
    ) async {
      final vm = viewModel('Movie')
        ..seerrOverride = seerrWith(canRequest4k: false)
        ..collectionOverride = saga(SeerrMediaStatus.available);
      await pumpContent(tester, vm);

      expect(find.byIcon(Icons.library_add_outlined), findsNothing);
      expect(find.byIcon(Icons.collections_bookmark_outlined), findsOneWidget);
    });

    testWidgets('can still be requested in 4K where Seerr has it', (
      tester,
    ) async {
      final vm = viewModel('Movie')
        ..seerrOverride = seerrWith(canRequest4k: true)
        ..collectionOverride = saga(SeerrMediaStatus.available);
      await pumpContent(tester, vm);

      expect(find.byIcon(Icons.library_add_outlined), findsOneWidget);
    });
  });

  group("a box set's Seerr collection", () {
    setUp(() {
      final plugin = GetIt.instance<PluginSyncService>();
      when(() => plugin.seerrAvailable).thenReturn(true);
    });

    _StubbedViewModel boxSet(int? otherStatus) => viewModel('BoxSet')
      ..seerrUserOverride = const SeerrUser(
        id: 1,
        permissions: SeerrPermission.request,
      )
      ..boxSetCollectionOverride = SeerrCollection(
        id: 10,
        name: 'The Saga',
        parts: [
          const SeerrDiscoverItem(
            id: 1,
            mediaType: 'movie',
            title: 'One',
            mediaInfo: SeerrMediaInfo(status: SeerrMediaStatus.available),
          ),
          SeerrDiscoverItem(
            id: 2,
            mediaType: 'movie',
            title: 'Two',
            mediaInfo: otherStatus == null
                ? null
                : SeerrMediaInfo(status: otherStatus),
          ),
        ],
      );

    testWidgets('can be requested right after Play while a movie is missing', (
      tester,
    ) async {
      await pumpContent(tester, boxSet(null));

      final play = find.byIcon(Icons.play_arrow);
      final collection = find.byIcon(Icons.library_add_outlined);
      expect(play, findsOneWidget);
      expect(collection, findsOneWidget);
      // Play keeps the lead, and the collection opens the row of buttons
      // that follows it.
      expect(
        tester.getCenter(collection).dy,
        greaterThan(tester.getCenter(play).dy),
      );
      final rowY = tester.getCenter(collection).dy;
      final row = [
        for (final element in find.byType(Icon).evaluate())
          if ((tester.getCenter(find.byWidget(element.widget)).dy - rowY)
                  .abs() <
              12)
            (
              x: tester.getCenter(find.byWidget(element.widget)).dx,
              icon: (element.widget as Icon).icon,
            ),
      ]..sort((a, b) => a.x.compareTo(b.x));
      expect(row.length, greaterThan(1));
      expect(row.first.icon, Icons.library_add_outlined);
    });

    testWidgets('stays out of the row once every movie is there', (
      tester,
    ) async {
      await pumpContent(tester, boxSet(SeerrMediaStatus.available));

      expect(find.byIcon(Icons.play_arrow), findsOneWidget);
      expect(find.byIcon(Icons.library_add_outlined), findsNothing);
    });
  });

  testWidgets('a download in progress shows its status once', (tester) async {
    final seerr = _SeerrViewModel();
    when(() => seerr.state).thenReturn(
      const SeerrMediaDetailState(
        movie: SeerrMovieDetails(
          id: 1,
          title: 'Movie title',
          mediaInfo: SeerrMediaInfo(
            status: 3,
            downloadStatus: [
              SeerrDownloadingItem(size: 100, sizeLeft: 40, downloadId: 'dl'),
            ],
          ),
        ),
      ),
    );
    when(() => seerr.relatedLoadComplete).thenReturn(true);
    when(() => seerr.canRequest).thenReturn(false);
    when(() => seerr.canRequest4k).thenReturn(false);
    when(() => seerr.canRequestAdvanced).thenReturn(false);
    when(() => seerr.canManageRequests).thenReturn(false);
    when(() => seerr.canReportIssue).thenReturn(false);
    final vm = viewModel('Movie')..seerrOverride = seerr;
    await pumpContent(tester, vm);

    expect(find.byType(SeerrItemDownloadBars), findsOneWidget);
  });

  testWidgets('a movie with tracks to pick between shows them as chips', (
    tester,
  ) async {
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm);
    await tester.pump();

    expect(find.byType(StageTrackChips), findsOneWidget);
    expect(find.text('English TrueHD 7.1'), findsOneWidget);
  });

  testWidgets('hiding the Audio button hides its chip too', (tester) async {
    for (final hidden in [
      UserPreferences.hiddenDetailButtonsTv,
      UserPreferences.hiddenDetailButtonsMobile,
      UserPreferences.hiddenDetailButtonsDesktop,
    ]) {
      await prefs.set(hidden, 'audio');
    }
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm);
    await tester.pump();

    // The subtitle chip stays, since only Audio was hidden.
    expect(find.text('English TrueHD 7.1'), findsNothing);
    expect(find.text('English SDH'), findsOneWidget);
  });

  testWidgets('a movie with one audio track and no subtitles has no chips', (
    tester,
  ) async {
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump();

    expect(find.byType(StageTrackChips), findsNothing);
  });

  testWidgets('a long overview opens up with Read More', (tester) async {
    final vm = viewModel(
      'Movie',
      data: {
        ...itemData('Movie'),
        'Overview': List.filled(80, 'A long overview runs on.').join(' '),
      },
    );
    await pumpContent(tester, vm);
    await tester.pump();

    expect(find.text('Read More'), findsOneWidget);
    await tester.tap(find.text('Read More'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Show Less'), findsOneWidget);
  });

  testWidgets('a short overview has nothing to open', (tester) async {
    final vm = viewModel('Movie');
    await pumpContent(tester, vm);
    await tester.pump();

    expect(find.text('A useful detail overview'), findsOneWidget);
    expect(find.text('Read More'), findsNothing);
  });

  testWidgets('a collection gets a row of its movies and one of its shows', (
    tester,
  ) async {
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
          {'Id': 'show-1', 'Type': 'Series', 'Name': 'The show'},
        ],
        'TotalRecordCount': 2,
      },
    );
    await pumpContent(tester, viewModel('BoxSet'));

    expect(find.text('Movies'), findsOneWidget);
    expect(find.text('First film'), findsOneWidget);
    expect(find.text('Series'), findsOneWidget);
    expect(find.text('The show'), findsOneWidget);
  });

  group('on a TV', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    testWidgets('a row scrolled past its first card is entered at the card it '
        'was left from, and comes back into view with it', (tester) async {
      final films = [
        for (var i = 0; i < 30; i++)
          {'Id': 'film-$i', 'Type': 'Movie', 'Name': 'Film $i'},
      ];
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
            ...films,
            {'Id': 'show-1', 'Type': 'Series', 'Name': 'The show'},
            {'Id': 'clip-1', 'Type': 'Video', 'Name': 'The clip'},
          ],
          'TotalRecordCount': films.length + 2,
        },
      );
      final play = FocusNode(debugLabel: 'play');
      addTearDown(play.dispose);
      await pumpContent(
        tester,
        viewModel('BoxSet'),
        size: const Size(1920, 600),
        playNode: play,
      );

      Focus.of(tester.element(find.text('Film 0'))).requestFocus();
      await tester.pump();
      for (var i = 0; i < films.length - 1; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      final last = Focus.of(tester.element(find.text('Film 29')));
      expect(last.hasPrimaryFocus, isTrue);
      expect(find.text('Film 0'), findsNothing);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(
        Focus.of(tester.element(find.text('The show'))).hasPrimaryFocus,
        isTrue,
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(last.hasPrimaryFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(play.hasPrimaryFocus, isTrue);

      // Down through the buttons under Play, then into the row.
      for (var i = 0; i < 4 && !last.hasPrimaryFocus; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
      }
      expect(last.hasPrimaryFocus, isTrue);
      final card = tester.getRect(find.text('Film 29'));
      expect(card.top, greaterThan(0));
      expect(card.bottom, lessThan(600));
    });

    testWidgets('track chips that wrap in a narrow cell of a theme tree can '
        'all be reached', (tester) async {
      const streams = [
        {'Type': 'Video', 'Index': 0, 'Codec': 'hevc'},
        {
          'Type': 'Audio',
          'Index': 1,
          'DisplayTitle': 'English Dolby TrueHD Atmos 7.1 theatrical mix',
          'Language': 'eng',
          'IsDefault': true,
        },
        {
          'Type': 'Audio',
          'Index': 2,
          'DisplayTitle': 'Spanish EAC3 5.1',
          'Language': 'spa',
        },
        {
          'Type': 'Subtitle',
          'Index': 3,
          'DisplayTitle': 'English SDH for the hard of hearing',
          'Language': 'eng',
          'IsDefault': true,
        },
      ];
      final data = {
        ...itemData('Movie'),
        'MediaStreams': streams,
        'MediaSources': [
          {
            'Id': 'source-1',
            'Name': 'Ultra HD Blu-ray remux with Dolby Vision',
            'MediaStreams': streams,
          },
          {'Id': 'source-2', 'Name': '1080p', 'MediaStreams': streams},
        ],
      };
      final root = parseScreenLayout({
        'type': 'column',
        'children': [
          'title',
          'actions',
          {
            'type': 'grid',
            'columns': 2,
            'children': ['tracks', 'overview'],
          },
        ],
      }, detailsLayoutBlocks).root!;
      await pumpContent(tester, viewModel('Movie', data: data), root: root);
      await tester.pump();

      final chips = find.descendant(
        of: find.byKey(const ValueKey('stage-track-chips')),
        matching: find.byType(FocusableButton),
      );
      expect(chips, findsNWidgets(3));
      final tops = [
        for (var i = 0; i < 3; i++) tester.getRect(chips.at(i)).top,
      ];
      expect(tops.toSet().length, greaterThan(1), reason: 'they wrap');

      FocusNode node(int i) => Focus.of(
        tester.element(
          find.descendant(of: chips.at(i), matching: find.byType(Text)).first,
        ),
      );
      Future<void> press(LogicalKeyboardKey key) async {
        await tester.sendKeyEvent(key);
        await tester.pumpAndSettle();
      }

      // Down from the first line reaches the chip that wrapped under it, and
      // Up goes back.
      node(0).requestFocus();
      await tester.pump();
      await press(LogicalKeyboardKey.arrowDown);
      expect(node(2).hasPrimaryFocus, isTrue);
      await press(LogicalKeyboardKey.arrowUp);
      expect(node(0).hasPrimaryFocus, isTrue);
      node(1).requestFocus();
      await tester.pump();
      await press(LogicalKeyboardKey.arrowDown);
      expect(node(2).hasPrimaryFocus, isTrue);
    });
  });
}
