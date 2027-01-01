import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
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
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle, OriginalTitleDisplay;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/ui/screens/detail/detail_logo.dart';
import 'package:moonfin/ui/screens/detail/detail_screen_picker.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/kids/kids_detail_content.dart';
import 'package:moonfin/ui/widgets/logo_view.dart';
import 'package:moonfin/ui/widgets/offline_aware_image.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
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

class _Provider extends ImageProvider<_Provider> {
  _Provider(this.completer);

  final ImageStreamCompleter completer;

  @override
  Future<_Provider> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(_Provider key, ImageDecoderCallback decode) =>
      completer;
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

  // Long enough for a second line on a phone held upright.
  const showName = 'The Backyardigans and Their Very Large Garden';
  const names = {
    'Movie': 'The Backyardigans Go to the Moon and Back',
    'Episode': 'Robot Rampage',
    'Season': 'Season 1',
    'BoxSet': 'The Backyardigans Collection',
  };

  Map<String, dynamic> itemData(String type, {int versions = 0}) => {
    'Id': 'item-1',
    'Name': names[type],
    'Type': type,
    'Overview': 'A useful detail overview',
    'ProviderIds': const {},
    'MediaSources': [
      for (var i = 1; i <= versions; i++)
        {'Id': 'source-$i', 'Name': 'Version $i'},
    ],
    if (type == 'Episode' || type == 'Season') ...{
      'SeriesId': 'series-1',
      'SeriesName': showName,
      'ParentLogoItemId': 'series-1',
      'ParentLogoImageTag': 'logo-tag',
    } else
      'ImageTags': {'Logo': 'logo-tag'},
  };

  ItemDetailViewModel viewModel(Map<String, dynamic> data) {
    final vm = ItemDetailViewModel(
      itemId: 'item-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, TmdbRepository(client)),
      tmdbRepository: TmdbRepository(client),
    );
    when(() => itemsApi.getItem('item-1')).thenAnswer((_) async => data);
    when(
      () => itemsApi.getItem(
        'item-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) async => data);
    return vm;
  }

  Future<void> pumpContent(
    WidgetTester tester,
    ItemDetailViewModel vm, {
    required DetailScreenStyle style,
    required Size size,
    bool kids = false,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = size;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(
      size.width > 1000 ? InterfaceLayout.desktop : InterfaceLayout.phone,
    );
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );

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
            body: ListenableBuilder(
              listenable: Listenable.merge([vm, prefs]),
              builder: (context, _) => kids
                  ? KidsDetailContent(
                      viewModel: vm,
                      prefs: prefs,
                      onSelectedMediaSourceChanged: (_) {},
                      initialFocusNode: keepWatching,
                    )
                  : buildDetailContent(
                      pickDetailScreen(type: vm.item?.type, style: style),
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

  /// Puts an image for every logo in the cache ahead of the screen.
  void cacheLogo(Future<ImageInfo> image) {
    final cache = PaintingBinding.instance.imageCache;
    cache.clear();
    cache.clearLiveImages();
    addTearDown(cache.clear);
    cache.putIfAbsent(
      offlineAwareImageProvider('http://test-server/logo'),
      () => OneFrameImageStreamCompleter(image),
    );
  }

  const sizes = {
    'a phone': Size(390, 844),
    'a phone held sideways': Size(844, 390),
    'a desktop': Size(1324, 745),
  };

  // Frost never draws a logo, and Quick Look's full page is Modern's. Classic
  // draws none on an episode or a season, Spotlight draws none on a season,
  // and Marquee opens a season on its show.
  bool drawsLogo(DetailScreenStyle style, String type) => switch (style) {
    DetailScreenStyle.frost || DetailScreenStyle.quickLook => false,
    DetailScreenStyle.classic => type == 'Movie',
    DetailScreenStyle.spotlight ||
    DetailScreenStyle.marquee => type != 'Season',
    _ => true,
  };
  final cases = [
    for (final style in DetailScreenStyle.values)
      for (final type in ['Movie', 'Episode', 'Season'])
        if (drawsLogo(style, type)) (style: style, type: type),
  ];

  final logoImage = find.descendant(
    of: find.byType(LogoView),
    matching: find.byType(Image),
  );

  Future<void> failLogo(
    WidgetTester tester,
    Map<String, dynamic> data, {
    required DetailScreenStyle style,
    required Size size,
    bool kids = false,
  }) async {
    final failure = Completer<ImageInfo>();
    cacheLogo(failure.future);
    await pumpContent(
      tester,
      viewModel(data),
      style: style,
      size: size,
      kids: kids,
    );
    expect(logoImage, findsWidgets);
    failure.completeError(Exception('no logo'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
  }

  for (final (:style, :type) in cases) {
    final title = type == 'Movie' ? names[type]! : showName;
    for (final MapEntry(key: device, value: size) in sizes.entries) {
      testWidgets('${style.name} puts the title in place of a logo that fails '
          'on $device: $type', (tester) async {
        await failLogo(tester, itemData(type), style: style, size: size);
        // Premiere sets its title in capitals.
        final shown = style == DetailScreenStyle.premiere
            ? title.toUpperCase()
            : title;
        expect(find.text(shown), findsOneWidget);
      });
    }
  }

  for (final style in [DetailScreenStyle.modern, DetailScreenStyle.spotlight]) {
    testWidgets('${style.name} fits the title beside the version badge', (
      tester,
    ) async {
      await failLogo(
        tester,
        itemData('Movie', versions: 2),
        style: style,
        size: const Size(600, 1000),
      );
      expect(find.text(names['Movie']!), findsOneWidget);
      expect(find.text('Version 1'), findsOneWidget);
    });
  }

  testWidgets('a long title leaves room for the version badge on a narrow '
      'phone', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: SizedBox(
            width: 280,
            child: LogoWithBadge(
              logo: LogoView(maxWidth: 260, title: Text(showName)),
              badge: [
                SizedBox(width: 16),
                Flexible(child: SizedBox(key: ValueKey('badge'), width: 200)),
              ],
            ),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const ValueKey('badge'))).width, 80);
  });

  for (final mode in [
    OriginalTitleDisplay.replace,
    OriginalTitleDisplay.parentheses,
  ]) {
    testWidgets('a failed logo leaves the original title on its own line in '
        '${mode.name} mode', (tester) async {
      await prefs.set(UserPreferences.detailOriginalTitleMode, mode);
      await failLogo(
        tester,
        itemData('Movie')..['OriginalTitle'] = 'Los Backyardigans',
        style: DetailScreenStyle.stage,
        size: sizes['a desktop']!,
      );
      expect(find.text(names['Movie']!), findsOneWidget);
      expect(find.textContaining('Los Backyardigans'), findsOneWidget);
    });
  }

  testWidgets(
    'a logo that follows a failed one draws no title while it loads',
    (tester) async {
      Widget logo(ImageStreamCompleter completer) => MaterialApp(
        home: LogoView(
          imageProvider: _Provider(completer),
          title: const Text('A title'),
        ),
      );
      final failure = Completer<ImageInfo>();
      await tester.pumpWidget(
        logo(OneFrameImageStreamCompleter(failure.future)),
      );
      failure.completeError(Exception('no logo'));
      await tester.pump();
      await tester.pump();
      expect(find.text('A title'), findsOneWidget);

      await tester.pumpWidget(
        logo(OneFrameImageStreamCompleter(Completer<ImageInfo>().future)),
      );
      expect(find.text('A title'), findsNothing);
    },
  );

  testWidgets('a logo fades in only when it was not in memory', (tester) async {
    final image = (await tester.runAsync(
      () => createTestImage(width: 700, height: 330),
    ))!;
    Widget logo(Future<ImageInfo> loaded) => MaterialApp(
      home: LogoView(
        imageProvider: _Provider(OneFrameImageStreamCompleter(loaded)),
        title: const Text('A title'),
        fadeInDuration: const Duration(milliseconds: 200),
      ),
    );
    final fade = find.descendant(
      of: find.byType(LogoView),
      matching: find.byType(FadeTransition),
    );
    double opacity() => tester.widget<FadeTransition>(fade.last).opacity.value;

    final load = Completer<ImageInfo>();
    await tester.pumpWidget(logo(load.future));
    expect(opacity(), 0);
    expect(find.bySemanticsLabel('A title'), findsOneWidget);

    load.complete(ImageInfo(image: image.clone()));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(opacity(), closeTo(0.5, 0.1));
    await tester.pumpAndSettle();
    expect(opacity(), 1);

    await tester.pumpWidget(
      logo(SynchronousFuture(ImageInfo(image: image.clone()))),
    );
    expect(fade, findsNothing);
  });

  testWidgets('Nouveau fades its logo in', (tester) async {
    for (final type in ['Movie', 'Episode']) {
      cacheLogo(Completer<ImageInfo>().future);
      await pumpContent(
        tester,
        viewModel(itemData(type)),
        style: DetailScreenStyle.nouveau,
        size: sizes['a phone']!,
      );
      final logo = tester.widget<LogoView>(find.byType(LogoView));
      expect(logo.fadeInDuration, greaterThan(Duration.zero));
    }
  });

  testWidgets('Marquee names a collection once when its logo fails', (
    tester,
  ) async {
    await failLogo(
      tester,
      itemData('BoxSet'),
      style: DetailScreenStyle.marquee,
      size: sizes['a desktop']!,
    );
    expect(find.text(names['BoxSet']!), findsOneWidget);
  });

  Future<void> pumpLoadedLogo(
    WidgetTester tester,
    String type,
    DetailScreenStyle style,
  ) async {
    final image = (await tester.runAsync(
      () => createTestImage(width: 700, height: 330),
    ))!;
    cacheLogo(SynchronousFuture(ImageInfo(image: image)));
    await pumpContent(
      tester,
      viewModel(itemData(type)),
      style: style,
      size: sizes['a desktop']!,
    );
    expect(logoImage, findsWidgets);
  }

  Finder spoken(String title) =>
      find.bySemanticsLabel(RegExp(RegExp.escape(title)));

  for (final (:style, :type) in cases) {
    testWidgets('${style.name} gives a screen reader the title behind a logo: '
        '$type', (tester) async {
      await pumpLoadedLogo(tester, type, style);
      expect(spoken(type == 'Movie' ? names[type]! : showName), findsOneWidget);
    });
  }

  testWidgets('Marquee speaks a collection once', (tester) async {
    await pumpLoadedLogo(tester, 'BoxSet', DetailScreenStyle.marquee);
    expect(spoken(names['BoxSet']!), findsOneWidget);
  });

  testWidgets('Kids Mode puts the title in place of a logo that fails', (
    tester,
  ) async {
    await failLogo(
      tester,
      itemData('Movie'),
      style: DetailScreenStyle.modern,
      size: sizes['a desktop']!,
      kids: true,
    );
    expect(find.text(names['Movie']!), findsOneWidget);
  });
}
