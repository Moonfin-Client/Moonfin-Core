import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/trailer_player_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/web_youtube_trailer.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

class _Screensaver extends Mock implements ScreensaverController {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _QueueService extends Mock implements QueueService {}

class _FakeController extends PlatformWebViewController {
  _FakeController(super.params) : super.implementation();

  @override
  Future<void> setBackgroundColor(Color color) async {}

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async {}

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {}

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {}

  @override
  Future<void> runJavaScript(String javaScript) async {}

  @override
  Future<void> loadRequest(LoadRequestParams params) async {}
}

class _FakeNavigationDelegate extends PlatformNavigationDelegate {
  _FakeNavigationDelegate(super.params) : super.implementation();

  @override
  Future<void> setOnNavigationRequest(
    NavigationRequestCallback callback,
  ) async {}
}

class _FakeWebViewWidget extends PlatformWebViewWidget {
  _FakeWebViewWidget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

class _FakeWebViewPlatform extends WebViewPlatform {
  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => _FakeController(params);

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) => _FakeNavigationDelegate(params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _FakeWebViewWidget(params);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// The orientations the screen asked for, in order.
  late List<List<String>> orientations;

  setUp(() async {
    await GetIt.instance.reset();
    WebViewPlatform.instance = _FakeWebViewPlatform();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    GetIt.instance.registerSingleton<ScreensaverController>(_Screensaver());
    final playback = _PlaybackManager();
    final queue = _QueueService();
    when(() => queue.currentItem).thenReturn(null);
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpTrailer(WidgetTester tester) async {
    orientations = [];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemChrome.setPreferredOrientations') {
          orientations.add([...(call.arguments as List).cast<String>()]);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) =>
                    const TrailerPlayerScreen(videoId: 'Way9Dexny3w'),
              ),
            ),
            child: const Text('Details'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Details'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('a phone plays the trailer sideways, with its controls', (
    tester,
  ) async {
    await pumpTrailer(tester);

    expect(orientations, [
      ['DeviceOrientation.landscapeLeft', 'DeviceOrientation.landscapeRight'],
    ]);
    expect(
      tester
          .widget<WebYouTubeTrailer>(find.byType(WebYouTubeTrailer))
          .showControls,
      isTrue,
    );

    // Leaving gives the phone its orientations back.
    await tester.pumpWidget(const SizedBox.shrink());
    expect(orientations.last, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a TV keeps its orientation, and the remote no controls', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpTrailer(tester);

    expect(
      tester
          .widget<WebYouTubeTrailer>(find.byType(WebYouTubeTrailer))
          .showControls,
      isFalse,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    expect(orientations, isEmpty);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('the YouTube button hands the trailer over and leaves', (
    tester,
  ) async {
    final opened = <Uri>[];
    final original = openYouTubeLink;
    openYouTubeLink = (link) async {
      opened.add(link);
      return true;
    };
    addTearDown(() => openYouTubeLink = original);
    await pumpTrailer(tester);

    await tester.tap(find.text('YouTube'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(opened, [Uri.parse('https://www.youtube.com/watch?v=Way9Dexny3w')]);
    expect(find.byType(TrailerPlayerScreen), findsNothing);
    expect(find.text('Details'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a remote starts on the YouTube button', (tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpTrailer(tester);

    expect(
      Focus.of(tester.element(find.text('YouTube'))),
      primaryFocus,
    );
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
