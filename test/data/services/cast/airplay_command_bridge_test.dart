import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/cast/airplay_command_bridge.dart';
import 'package:moonfin/data/services/cast/native_airplay_channel.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:playback_core/playback_core.dart';

import '../../../util/media_segment_fakes.dart';

class _FakeChannel extends Fake implements NativeAirPlayChannel {
  final events = StreamController<Map<String, dynamic>>(sync: true);
  final onTv = ValueNotifier(true);

  @override
  Stream<Map<String, dynamic>> airPlayEventStream() => events.stream;

  void connect([String? route = 'tv']) =>
      events.add({'kind': 'airPlay', 'state': 'connected', 'route': ?route});

  void disconnect() =>
      events.add({'kind': 'airPlay', 'state': 'disconnected'});
}

class _FakeEngine extends Fake implements PrismaticBackend {
  _FakeEngine({required this.onAirPlay, this.isPlaying = true});

  @override
  final bool onAirPlay;

  @override
  bool isPlaying;
}

class _FakeManager extends Fake implements PlaybackManager {
  _FakeManager(String mediaType)
    : currentResolution = StreamResolutionResult(
        streamUrl: 'https://example.test/video.mkv',
        mediaSourceId: 'source',
        mediaType: mediaType,
        playMethod: StreamPlayMethod.directPlay,
      );

  @override
  StreamResolutionResult? currentResolution;

  @override
  PlayerBackend? backend = _FakeEngine(onAirPlay: false);

  bool get onAirPlay => (backend! as _FakeEngine).onAirPlay;

  final ready = StreamController<PlaybackBringupState>.broadcast(sync: true);

  @override
  PlaybackBringupState bringupState = const PlaybackBringupState(
    phase: PlaybackBringupPhase.ready,
  );

  @override
  bool viewerPaused = false;

  @override
  Stream<PlaybackBringupState> get bringupStateStream => ready.stream;

  int moves = 0;
  final autoPlays = <bool?>[];
  Completer<void>? holding;

  @override
  Future<void> reselectBackend({required String reason, bool? autoPlay}) async {
    moves++;
    autoPlays.add(autoPlay);
    final toTv = PrismaticBackend.airPlayTakesVideo;
    backend = _FakeEngine(onAirPlay: toTv, isPlaying: toTv);
    await holding?.future;
  }
}

void main() {
  late _FakeChannel channel;
  late UserPreferences prefs;

  setUp(() async {
    channel = _FakeChannel();
    prefs = await testPrefs();
    await prefs.set(
      UserPreferences.playbackEnginePreference,
      PlaybackEnginePreference.prismatic,
    );
    addTearDown(() => PrismaticBackend.airPlayTakesVideo = false);
  });

  _FakeManager start({String mediaType = 'Video'}) {
    final manager = _FakeManager(mediaType);
    final bridge = AirPlayCommandBridge(
      channel,
      manager,
      prefs,
      onTv: channel.onTv,
    )..start();
    addTearDown(bridge.dispose);
    return manager;
  }

  test('a TV takes the video and gives it back', () async {
    final manager = start();
    channel.connect();
    await pumpEventQueue();
    expect(manager.onAirPlay, isTrue);

    channel.disconnect();
    await pumpEventQueue();
    expect(manager.onAirPlay, isFalse);
    expect(manager.moves, 2);
  });

  test('a TV keeps the video', () {
    fakeAsync((async) {
      final manager = start();
      channel.connect();
      async.elapse(const Duration(minutes: 1));
      expect(manager.onAirPlay, isTrue);
      expect(manager.moves, 1);
    });
  });

  test('a speaker gives the video back and is remembered', () {
    fakeAsync((async) {
      final manager = start();
      channel
        ..onTv.value = false
        ..connect('speaker');
      async.elapse(const Duration(seconds: 7));
      expect(manager.onAirPlay, isTrue);
      async.elapse(const Duration(seconds: 2));
      expect(manager.onAirPlay, isFalse);
      expect(manager.moves, 2);

      channel
        ..disconnect()
        ..connect('speaker');
      async.elapse(const Duration(minutes: 1));
      expect(manager.moves, 2);

      channel
        ..onTv.value = true
        ..connect('tv');
      async.elapse(const Duration(minutes: 1));
      expect(manager.onAirPlay, isTrue);
    });
  });

  test('a paused video does not make a speaker of a TV', () {
    fakeAsync((async) {
      final manager = start();
      channel
        ..onTv.value = false
        ..connect();
      async.flushMicrotasks();
      final player = manager.backend! as _FakeEngine..isPlaying = false;
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, player);

      channel.onTv.value = true;
      player.isPlaying = true;
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, player);
    });
  });

  test('a video opened with a speaker already on comes back', () {
    fakeAsync((async) {
      final manager = start();
      final video = manager.currentResolution;
      manager.currentResolution = null;
      channel
        ..onTv.value = false
        ..connect('speaker');
      async.elapse(const Duration(minutes: 1));
      expect(manager.moves, 0);

      manager
        ..currentResolution = video
        ..backend = _FakeEngine(onAirPlay: true)
        ..ready.add(
          const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
        );
      async.elapse(const Duration(seconds: 10));
      expect(manager.onAirPlay, isFalse);
    });
  });

  test('music stays on the engine', () async {
    final manager = start(mediaType: 'Audio');
    channel.connect();
    await pumpEventQueue();
    expect(manager.moves, 0);
  });

  test('the Mac goes by the TV itself', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    channel.onTv.value = false;
    final manager = start();
    channel.onTv.value = true;
    await pumpEventQueue();
    expect(manager.onAirPlay, isTrue);

    manager.bringupState = const PlaybackBringupState(
      phase: PlaybackBringupPhase.resolving,
    );
    channel.onTv.value = false;
    await pumpEventQueue();
    expect(PrismaticBackend.airPlayTakesVideo, isTrue);

    manager.bringupState = const PlaybackBringupState(
      phase: PlaybackBringupPhase.ready,
    );
    channel.onTv
      ..value = true
      ..value = false;
    await pumpEventQueue();
    expect(manager.onAirPlay, isFalse);
    expect(manager.moves, 2);
  });

  test('casting from the details screen leaves the engine alone', () async {
    final manager = start();
    channel.connect(null);
    await pumpEventQueue();
    expect(manager.moves, 0);
  });

  test('a route that ends while the video moves is followed after', () async {
    final manager = start()..holding = Completer<void>();
    channel.connect();
    channel.disconnect();
    await pumpEventQueue();
    expect(manager.moves, 1);

    manager.holding!.complete();
    await pumpEventQueue();
    expect(manager.onAirPlay, isFalse);
    expect(manager.autoPlays, [true, true]);
  });

  test('a route that ends before the TV plays keeps the video going', () async {
    final manager = start();
    channel.connect();
    await pumpEventQueue();
    (manager.backend! as _FakeEngine).isPlaying = false;
    manager.bringupState = const PlaybackBringupState(
      phase: PlaybackBringupPhase.waitingForReady,
    );
    channel.disconnect();
    await pumpEventQueue();
    expect(manager.autoPlays, [true, true]);

    manager.viewerPaused = true;
    channel.connect();
    await pumpEventQueue();
    expect(manager.autoPlays.last, isFalse);
  });

  test('another player is left alone', () async {
    await prefs.set(
      UserPreferences.playbackEnginePreference,
      PlaybackEnginePreference.mpv,
    );
    final manager = start();
    channel.connect();
    channel.disconnect();
    await pumpEventQueue();
    expect(manager.moves, 0);
  });
}
