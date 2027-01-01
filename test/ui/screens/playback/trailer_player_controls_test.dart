import 'dart:async';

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
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

class _Screensaver extends Mock implements ScreensaverController {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _QueueService extends Mock implements QueueService {}

/// The scripts the player page was asked to run, in order.
final _scripts = <String>[];

/// The channel the player page talks back through.
JavaScriptChannelParams? _channel;

class _FakeController extends PlatformWebViewController {
  _FakeController(super.params) : super.implementation();

  @override
  Future<void> setBackgroundColor(Color color) async {}

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async {
    _channel = params;
  }

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {}

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {}

  @override
  Future<void> runJavaScript(String javaScript) async {
    _scripts.add(javaScript);
  }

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
    _scripts.clear();
    _channel = null;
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

  void useTv() {
    PlatformDetection.setTvMode(true);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(() {
      PlatformDetection.setTvMode(false);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    });
  }

  void playerSays(int state) => _channel!.onMessageReceived(
    JavaScriptMessage(
      message: '{"event":"StateChange","data":$state,"videoId":"Way9Dexny3w"}',
    ),
  );

  Future<void> pumpTrailer(
    WidgetTester tester, {
    TrailerPlayerScreen screen = const TrailerPlayerScreen(
      videoId: 'Way9Dexny3w',
    ),
  }) async {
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
            onPressed: () =>
                Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => screen)),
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
    useTv();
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

  testWidgets('a remote plays, pauses and seeks the trailer from the video', (
    tester,
  ) async {
    useTv();
    await pumpTrailer(tester);
    expect(primaryFocus?.debugLabel, 'trailer video');

    // Nothing plays yet, so the keys have nothing to act on.
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(_scripts, isEmpty);
    expect(find.byIcon(Icons.forward_10), findsNothing);

    playerSays(1);
    await tester.pump(const Duration(seconds: 1));
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(_scripts.last, contains('togglePause()'));

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(_scripts.last, contains('seekBy(10.0)'));
    expect(find.byIcon(Icons.forward_10), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(_scripts.last, contains('seekBy(-10.0)'));
    expect(find.byIcon(Icons.replay_10), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byIcon(Icons.replay_10), findsNothing);

    // OK there pauses rather than leaving for YouTube.
    expect(find.byType(TrailerPlayerScreen), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('up reaches the YouTube button, and down comes back', (
    tester,
  ) async {
    useTv();
    await pumpTrailer(tester);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(Focus.of(tester.element(find.text('YouTube'))), primaryFocus);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(primaryFocus?.debugLabel, 'trailer video');
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('a paused trailer shows it on a TV', (tester) async {
    useTv();
    await pumpTrailer(tester);

    playerSays(2);
    await tester.pump();
    expect(find.byIcon(Icons.pause), findsOneWidget);

    playerSays(1);
    await tester.pump();
    expect(find.byIcon(Icons.pause), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('pressing YouTube twice opens it once and leaves one page', (
    tester,
  ) async {
    final launches = <Completer<bool>>[];
    final original = openYouTubeLink;
    openYouTubeLink = (_) {
      launches.add(Completer<bool>());
      return launches.last.future;
    };
    addTearDown(() => openYouTubeLink = original);
    await pumpTrailer(tester);

    await tester.tap(find.text('YouTube'));
    await tester.tap(find.text('YouTube'));
    expect(launches, hasLength(1));

    launches.single.complete(true);
    await tester.pump();
    // The trailer goes silent at once, not when its page is gone.
    expect(_scripts.last, contains('stop()'));

    // The player hands over a link of its own while the page slides away.
    tester
        .widget<WebYouTubeTrailer>(find.byType(WebYouTubeTrailer))
        .onOpenedOutside!();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(TrailerPlayerScreen), findsNothing);
    expect(find.text('Details'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets("a remote pauses Apple's preview player", (tester) async {
    const player = MethodChannel('moonfin/appletv_preview');
    const events = MethodChannel('moonfin/appletv_preview_events');
    final calls = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(events, (_) async => null);
    messenger.setMockMethodCallHandler(player, (call) async {
      calls.add(call.method);
      return call.method == 'open' ? {'textureId': 1} : null;
    });
    addTearDown(() {
      messenger.setMockMethodCallHandler(events, null);
      messenger.setMockMethodCallHandler(player, null);
    });
    await pumpTrailer(
      tester,
      screen: const TrailerPlayerScreen(
        trailerUrl: 'https://example.com/trailer.mp4',
      ),
    );
    expect(primaryFocus?.debugLabel, 'trailer video');
    expect(calls, ['open', 'resume']);

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(calls.last, 'pause');
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pump();
    expect(calls.last, 'resume');
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('a half open folding phone may stand upright', (tester) async {
    addTearDown(() => DeviceHinge.debugStatus = HingeStatus.unknown);
    tester.view.physicalSize = const Size(600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpTrailer(tester);

    DeviceHinge.debugStatus = HingeStatus.partiallyOpen;
    await tester.pump();
    expect(orientations.last, contains('DeviceOrientation.portraitUp'));
    // The trailer keeps clear of the half that lies flat.
    expect(
      tester.getRect(find.byType(WebYouTubeTrailer)).bottom,
      lessThanOrEqualTo(450),
    );

    DeviceHinge.debugStatus = HingeStatus.fullyOpen;
    await tester.pump();
    expect(orientations.last, isNot(contains('DeviceOrientation.portraitUp')));
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
