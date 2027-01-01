import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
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
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/premiere/premiere_detail_content.dart';
import 'package:moonfin/ui/screens/detail/stage/stage_track_chips.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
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

  @override
  bool get isSeerrOnly => seerrOnlyOverride || super.isSeerrOnly;

  @override
  SeerrMediaDetailViewModel? get seerr => seerrOverride ?? super.seerr;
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
              builder: (context, _) => PremiereDetailContent(
                viewModel: vm,
                prefs: prefs,
                backdropUrl: ValueNotifier<String?>(null),
                selectedMediaSourceId: null,
                onSelectedMediaSourceChanged: (_) {},
                initialFocusNode: playNode,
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

  testWidgets('a movie centers its title over the backdrop', (tester) async {
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm);

    expect(find.byKey(const ValueKey('premiere-hero')), findsOneWidget);
    expect(find.text('MOVIE TITLE'), findsOneWidget);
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
      // Twice in the wide test font, where the label scrolls.
      final label = find.text('Request Collection');
      expect(label, findsWidgets);
      expect(tester.getSize(label.first).width, greaterThan(80));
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

    testWidgets('fits the scrolling row of a phone that shows every button', (
      tester,
    ) async {
      await prefs.set(UserPreferences.detailButtonsMaxVisible, -1);
      final vm = viewModel('Movie')
        ..seerrOnlyOverride = true
        ..seerrOverride = seerrWith(canRequest4k: false)
        ..collectionOverride = saga(SeerrMediaStatus.available);
      await pumpContent(tester, vm, size: const Size(400, 800));

      expect(tester.takeException(), isNull);
      expect(find.text('The Saga'), findsOneWidget);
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

  testWidgets('the tracks get a section of their own', (tester) async {
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm);
    await tester.pump();

    expect(find.byType(StageTrackChips), findsOneWidget);
    expect(find.text('English TrueHD 7.1'), findsOneWidget);
  });

  testWidgets('down from the buttons enters the first section, up comes back', (
    tester,
  ) async {
    final play = FocusNode(debugLabel: 'play');
    addTearDown(play.dispose);
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm, playNode: play);
    await tester.pump();

    play.requestFocus();
    await tester.pump();
    expect(play.hasPrimaryFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 400));
    final chips = find.byType(StageTrackChips);
    expect(
      Focus.of(
        tester.element(
          find.descendant(of: chips, matching: find.byType(Text)).first,
        ),
      ).hasFocus,
      isTrue,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 400));
    expect(play.hasPrimaryFocus, isTrue);
  });

  testWidgets('a focused section draws its border over the row inside it', (
    tester,
  ) async {
    final play = FocusNode(debugLabel: 'play');
    addTearDown(play.dispose);
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm, playNode: play);
    await tester.pump();
    play.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 200));

    final chips = find.byType(StageTrackChips);
    final frame = find
        .ancestor(of: chips, matching: find.byType(AnimatedContainer))
        .first;
    final borders = tester
        .widgetList<DecoratedBox>(
          find.descendant(of: frame, matching: find.byType(DecoratedBox)),
        )
        .where(
          (box) =>
              box.position == DecorationPosition.foreground &&
              (box.decoration as BoxDecoration).border != null,
        );
    final top = (borders.single.decoration as BoxDecoration).border!.top;
    expect(top.color.a, greaterThan(0));
    expect(tester.getTopLeft(chips).dx - tester.getTopLeft(frame).dx, 20);
  });

  testWidgets('the ratings sit on the first screen over the arrow', (
    tester,
  ) async {
    final vm = viewModel(
      'Movie',
      data: {...movieWithTracks(), 'CommunityRating': 7.8},
    );
    await pumpContent(tester, vm);
    await tester.pump();

    final ratings = find.byType(RatingsRow);
    final arrow = find.byIcon(Icons.keyboard_arrow_down);
    expect(ratings, findsOneWidget);
    expect(
      tester.getBottomLeft(ratings).dy,
      lessThan(tester.getTopLeft(arrow).dy),
    );
    expect(tester.getBottomLeft(arrow).dy, lessThanOrEqualTo(1080));

    final scroll = tester.widget<SingleChildScrollView>(
      find.byType(SingleChildScrollView).first,
    );
    await tester.tap(arrow);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(scroll.controller!.offset, greaterThan(0));
  });

  testWidgets('a TV shows the whole overview unless there is no room', (
    tester,
  ) async {
    final overview = List.filled(12, 'A longer overview runs on.').join(' ');
    await pumpContent(
      tester,
      viewModel('Movie', data: {...itemData('Movie'), 'Overview': overview}),
    );
    expect(
      tester
          .renderObject<RenderParagraph>(find.text(overview))
          .didExceedMaxLines,
      isFalse,
    );

    final endless = List.filled(300, 'An endless overview runs on.').join(' ');
    await pumpContent(
      tester,
      viewModel('Movie', data: {...itemData('Movie'), 'Overview': endless}),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('MOVIE TITLE'), findsOneWidget);
    expect(
      tester
          .renderObject<RenderParagraph>(find.text(endless))
          .didExceedMaxLines,
      isTrue,
    );
  });

  test('a details column gets a share by how much its names say', () {
    expect(detailGroupWeight(['James Cameron']), 20);
    expect(detailGroupWeight(['Rich Moore', 'Phil Johnston']), 23);
    expect(
      detailGroupWeight([
        'Dune Entertainment',
        'Lightstorm Entertainment',
        '20th Century Fox',
        'Ingenious Film Partners',
      ]),
      60,
    );
  });

  testWidgets('a phone stacks the page without overflowing', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    final vm = viewModel('Movie', data: movieWithTracks());
    await pumpContent(tester, vm, size: const Size(390, 844));
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('premiere-hero')), findsOneWidget);
    expect(find.byType(StageTrackChips), findsOneWidget);
  });

  group('on a TV', () {
    setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
    tearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

    testWidgets('down from the buttons goes back to the card a row scrolled '
        'past its first card was left from', (tester) async {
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
      await tester.pump();

      Focus.of(tester.element(find.text('Film 0'))).requestFocus();
      await tester.pump();
      for (var i = 0; i < films.length - 1; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
      }
      final last = Focus.of(tester.element(find.text('Film 29')));
      expect(last.hasPrimaryFocus, isTrue);
      expect(find.text('Film 0'), findsNothing);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(play.hasPrimaryFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(last.hasPrimaryFocus, isTrue);
      final card = tester.getRect(find.text('Film 29'));
      expect(card.top, greaterThan(0));
      expect(card.bottom, lessThan(600));
    });
  });
}
