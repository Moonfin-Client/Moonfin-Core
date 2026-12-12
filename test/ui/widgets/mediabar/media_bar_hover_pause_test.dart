import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/media_bar.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Backdrops extends Mock implements BackgroundService {}

class _ViewModel extends ChangeNotifier implements MediaBarViewModel {
  static const _items = [
    MediaBarSlideItem(itemId: 'first', serverId: 'server', title: 'First'),
    MediaBarSlideItem(itemId: 'second', serverId: 'server', title: 'Second'),
    MediaBarSlideItem(itemId: 'third', serverId: 'server', title: 'Third'),
  ];

  List<MediaBarSlideItem> slides = _items;

  @override
  List<MediaBarSlideItem> get items => slides;

  @override
  MediaBarState get state => MediaBarReady(slides);

  @override
  Map<String, double> ratingsFor(String itemId) => const {};

  @override
  Future<void> ensureRatings(String itemId) async {}

  void loaded() => notifyListeners();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.mediaBarAutoAdvance, true);
    await prefs.set(UserPreferences.mediaBarIntervalMs, 5000);
    await prefs.set(UserPreferences.mediaBarTrailerPreview, false);
    // Its default depends on the layout when it's first read, so it's set.
    await prefs.set(
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarModeMoonfin,
    );
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    appRouter.routerDelegate.currentConfiguration = appRouter.configuration
        .findMatch(Uri.parse(Destinations.home));
    final manager = PlaybackManager();
    GetIt.instance
      ..registerSingleton<BackgroundService>(_Backdrops())
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<PlaybackArbiter>(PlaybackArbiter())
      ..registerSingleton<ScreensaverController>(
        ScreensaverController(prefs, manager),
      );
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    appRouter.routerDelegate.currentConfiguration = RouteMatchList.empty;
    MediaBar.featuredSlide.value = null;
    GetIt.instance<ScreensaverController>().dispose();
    GetIt.instance<PlaybackManager>().dispose();
    await GetIt.instance.reset();
  });

  testWidgets('a parked pointer only holds the bar for a while', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final viewModel = _ViewModel();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(viewModel: viewModel, prefs: prefs, height: 1080),
        ),
      ),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(960, 540));
    viewModel.loaded();

    await tester.pump(const Duration(seconds: 10));
    expect(MediaBar.featuredSlide.value?.itemId, 'first');

    await tester.pump(const Duration(seconds: 12));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    await mouse.removePointer();
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('ratings landing do not push the first advance back', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final viewModel = _ViewModel();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(viewModel: viewModel, prefs: prefs, height: 1080),
        ),
      ),
    );
    viewModel.loaded();
    await tester.pump(const Duration(seconds: 4));
    viewModel.loaded();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a new set starts from its first slide on a fresh interval', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final viewModel = _ViewModel();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(viewModel: viewModel, prefs: prefs, height: 1080),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    await tester.pump(const Duration(seconds: 1));
    viewModel
      ..slides = const [
        MediaBarSlideItem(itemId: 'fourth', serverId: 'server', title: '4'),
        MediaBarSlideItem(itemId: 'fifth', serverId: 'server', title: '5'),
      ]
      ..loaded();
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'fourth');

    // Past where the old interval would have turned the slide.
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'fourth');

    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'fifth');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a TV bar built after its slides loaded still advances', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(viewModel: _ViewModel(), prefs: prefs, height: 1080),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 5));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('on TV the slides only turn while the bar has focus', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    final rows = FocusNode();
    final bar = FocusNode();
    addTearDown(rows.dispose);
    addTearDown(bar.dispose);
    final viewModel = _ViewModel();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: Column(
            children: [
              Focus(focusNode: rows, child: const SizedBox(height: 10)),
              MediaBar(
                viewModel: viewModel,
                prefs: prefs,
                height: 1000,
                focusNode: bar,
              ),
            ],
          ),
        ),
      ),
    );
    rows.requestFocus();
    viewModel.loaded();
    await tester.pump(const Duration(seconds: 6));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'first');

    // Coming back starts a full interval rather than finishing the old one.
    bar.requestFocus();
    await tester.pump(const Duration(seconds: 4));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'first');
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    rows.requestFocus();
    await tester.pump(const Duration(seconds: 6));
    await tester.pump();
    expect(MediaBar.featuredSlide.value?.itemId, 'second');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a long slideshow keeps its dots on a phone screen', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await prefs.set(
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarModeMoonfin,
    );
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final viewModel = _ViewModel()
      ..slides = [
        for (var i = 0; i < 30; i++)
          MediaBarSlideItem(itemId: '$i', serverId: 'server', title: '$i'),
      ];
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: MediaBar(viewModel: viewModel, prefs: prefs, height: 400),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}
