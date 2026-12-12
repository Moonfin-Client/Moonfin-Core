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

  @override
  List<MediaBarSlideItem> get items => _items;

  @override
  MediaBarState get state => MediaBarReady(_items);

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
}
