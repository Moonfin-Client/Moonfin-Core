import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/playback/hdr_output_controller.dart';
import 'package:moonfin/playback/media_kit_player_backend.dart';
import 'package:moonfin/playback/sleep_timer_controller.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/widgets/video_mini_player.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';

class _TestBackend extends Fake implements PlayerBackend {
  int pauseCalls = 0;

  @override
  Stream<Duration> get positionStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get durationStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get bufferStream => const Stream<Duration>.empty();

  @override
  Stream<bool> get playingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get bufferingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get completedStream => const Stream<bool>.empty();

  @override
  Stream<Map<String, dynamic>>? get errorStream => null;

  @override
  Future<void> pause() async => pauseCalls++;
}

class _TestManager extends PlaybackManager {
  int stopCalls = 0;

  @override
  Future<void> stop({bool userInitiated = true}) async => stopCalls++;
}

class _NativeWindowBackend extends Fake implements MediaKitPlayerBackend {
  @override
  final HdrOutputController hdrOutput = HdrOutputController();
}

Route<dynamic> _route(String name) => PageRouteBuilder<void>(
  settings: RouteSettings(name: name),
  pageBuilder: (_, a, b) => const SizedBox.shrink(),
);

// Needs its own test process: VideoMiniPlayerController.instance only
// listens for player routes when it's first built in a desktop layout.
void main() {
  final linux = TargetPlatformVariant.only(TargetPlatform.linux);
  final observer = PlayerRouteObserver.instance;
  late _TestBackend backend;
  late _TestManager manager;

  setUpAll(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    backend = _TestBackend();
    manager = _TestManager()..setBackend(backend);
    GetIt.instance.registerSingleton<PlaybackManager>(manager);
    GetIt.instance.registerSingleton(SleepTimerController(manager));
  });

  tearDownAll(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    GetIt.instance.reset();
  });

  setUp(() {
    backend.pauseCalls = 0;
    manager.stopCalls = 0;
    manager.state.setPlaying(true);
    manager.setTransportInterceptor(null);
  });

  Future<VideoMiniPlayerController> minimized(WidgetTester tester) async {
    final controller = VideoMiniPlayerController.instance;
    controller.minimize();
    await tester.pump();
    expect(controller.visible.value, isTrue);
    return controller;
  }

  Future<void> reset(WidgetTester tester) async {
    VideoMiniPlayerController.instance.clear();
    await tester.pump();
  }

  testWidgets(
    'a trailer pauses the minimized video and the bar comes back after it',
    (tester) async {
      final controller = await minimized(tester);
      final trailer = _route('/player/trailer');

      observer.didPush(trailer, null);
      await tester.pump();
      expect(backend.pauseCalls, 1);
      expect(controller.isMinimized, isTrue);
      expect(controller.visible.value, isFalse);

      observer.didPop(trailer, null);
      await tester.pump();
      expect(controller.isMinimized, isTrue);
      expect(controller.visible.value, isTrue);

      await reset(tester);
    },
    variant: linux,
  );

  testWidgets(
    'a SyncPlay group keeps playing under a photo',
    (tester) async {
      manager.setTransportInterceptor((_, {position}) async => false);
      final controller = await minimized(tester);
      final photo = _route('/player/photo/item1');

      observer.didPush(photo, null);
      await tester.pump();
      expect(backend.pauseCalls, 0);
      expect(controller.isMinimized, isTrue);

      observer.didPop(photo, null);
      await tester.pump();
      expect(controller.visible.value, isTrue);

      await reset(tester);
    },
    variant: linux,
  );

  testWidgets(
    'the sleep timer running out ends the minimized session',
    (tester) async {
      final controller = await minimized(tester);
      GetIt.instance<SleepTimerController>().startDuration(
        const Duration(seconds: 1),
      );
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(controller.isMinimized, isFalse);
      expect(controller.visible.value, isFalse);
      expect(manager.stopCalls, 1);
    },
    variant: linux,
  );

  testWidgets(
    'ending the minimized session turns the sleep timer off',
    (tester) async {
      final sleep = GetIt.instance<SleepTimerController>()
        ..startDuration(const Duration(minutes: 30));
      final controller = await minimized(tester);
      expect(sleep.isActive, isTrue);
      controller.clear();
      await tester.pump();
      expect(sleep.isActive, isFalse);
    },
    variant: linux,
  );

  // The player opens before a new video replaces the one down here, and its
  // screen can start before or after its route is seen.
  for (final (opened, path, kept) in [
    ('the same video again', '/player/video', true),
    ('another video', '/player/video', false),
    ('live TV', '/live-tv/player', false),
    ('an audiobook', '/player/audio', false),
    ('a trailer', '/player/trailer', true),
  ]) {
    testWidgets(
      'opening $opened ${kept ? 'keeps' : 'stops'} a minimized '
      "video's sleep timer",
      (tester) async {
        final sleep = GetIt.instance<SleepTimerController>();
        for (final screenFirst in [
          if (path == '/player/video') true,
          false,
        ]) {
          sleep.startDuration(const Duration(minutes: 30));
          final controller = await minimized(tester);
          final player = _route(path);
          if (kept && path == '/player/video') controller.reopen();
          if (screenFirst) controller.playerScreenOpened(Object());
          observer.didPush(player, null);
          if (!screenFirst && path == '/player/video') {
            controller.playerScreenOpened(Object());
          }
          await tester.pump();
          expect(sleep.isActive, kept, reason: 'screen first: $screenFirst');

          observer.didPop(player, null);
          sleep.cancel();
          await reset(tester);
        }
      },
      variant: linux,
    );
  }

  testWidgets(
    'the video player takes the session over',
    (tester) async {
      final controller = await minimized(tester);
      final video = _route('/player/video');

      observer.didPush(video, null);
      await tester.pump();
      expect(backend.pauseCalls, 0);
      expect(controller.isMinimized, isFalse);
      expect(controller.visible.value, isFalse);

      observer.didPop(video, null);
      await tester.pump();
      expect(controller.visible.value, isFalse);
    },
    variant: linux,
  );

  testWidgets(
    'live TV started while minimized ends the minimized session',
    (tester) async {
      final controller = await minimized(tester);
      final liveTv = _route('/live-tv/player');

      observer.didPush(liveTv, null);
      await tester.pump();
      expect(controller.isMinimized, isFalse);

      observer.didPop(liveTv, null);
      await tester.pump();
      expect(controller.visible.value, isFalse);
    },
    variant: linux,
  );

  testWidgets(
    'the backdrop paints nothing while the full player has the native window',
    (tester) async {
      final nativeBackend = _NativeWindowBackend();
      GetIt.instance.registerSingleton<MediaKitPlayerBackend>(nativeBackend);
      addTearDown(GetIt.instance.unregister<MediaKitPlayerBackend>);

      await tester.pumpWidget(
        const VideoMiniPlayerHoleClip(child: SizedBox.expand()),
      );
      final clipper = tester
          .widget<ClipPath>(find.byWidgetPredicate((w) => w is ClipPath))
          .clipper!;
      bool paints() => clipper
          .getClip(const Size(800, 600))
          .contains(const Offset(400, 300));
      var reclips = 0;
      clipper.addListener(() => reclips++);

      final window = nativeBackend.hdrOutput.window;
      final miniPlayer = VideoMiniPlayerController.instance;
      final screen = Object();
      expect(paints(), isTrue);

      await window.claim(screen, Rect.zero);
      expect(paints(), isFalse);
      expect(reclips, 1);

      window.transferOwnership(from: screen, to: miniPlayer);
      expect(paints(), isTrue);
      expect(reclips, 2);

      window.transferOwnership(from: miniPlayer, to: screen);
      expect(paints(), isFalse);

      await window.release(screen);
      expect(paints(), isTrue);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.windows),
  );
}
