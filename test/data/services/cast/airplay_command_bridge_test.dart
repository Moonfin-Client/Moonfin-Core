import 'dart:async';

import 'package:fake_async/fake_async.dart';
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
  bool showingVideo = true;

  @override
  Stream<Map<String, dynamic>> airPlayEventStream() => events.stream;

  @override
  Future<bool> isShowingVideo() async => showingVideo;

  void connect([String? route = 'tv']) =>
      events.add({'kind': 'airPlay', 'state': 'connected', 'route': ?route});

  void disconnect() =>
      events.add({'kind': 'airPlay', 'state': 'disconnected'});
}

class _FakeEngine extends Fake implements PrismaticBackend {
  _FakeEngine({this.isPlaying = false});

  @override
  final bool isPlaying;
}

class _FakeSystemPlayer extends Fake implements PlayerBackend {
  @override
  bool isPlaying = true;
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
  PlayerBackend? backend = _FakeEngine(isPlaying: true);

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
    backend = PrismaticBackend.canPlay(currentResolution!)
        ? _FakeEngine()
        : _FakeSystemPlayer();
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
    final bridge = AirPlayCommandBridge(channel, manager, prefs)..start();
    addTearDown(bridge.dispose);
    return manager;
  }

  test('a TV takes the video from the engine and gives it back', () async {
    final manager = start();
    channel.connect();
    await pumpEventQueue();
    expect(manager.backend, isA<_FakeSystemPlayer>());

    channel.disconnect();
    await pumpEventQueue();
    expect(manager.backend, isA<PrismaticBackend>());
    expect(manager.moves, 2);
  });

  test('a TV keeps the video', () {
    fakeAsync((async) {
      final manager = start();
      channel.connect();
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, isA<_FakeSystemPlayer>());
      expect(manager.moves, 1);
    });
  });

  test('a speaker gives the video back and is remembered', () {
    fakeAsync((async) {
      final manager = start();
      channel
        ..showingVideo = false
        ..connect('speaker');
      async.elapse(const Duration(seconds: 7));
      expect(manager.backend, isA<_FakeSystemPlayer>());
      async.elapse(const Duration(seconds: 2));
      expect(manager.backend, isA<PrismaticBackend>());
      expect(manager.moves, 2);

      channel
        ..disconnect()
        ..connect('speaker');
      async.elapse(const Duration(minutes: 1));
      expect(manager.moves, 2);

      channel
        ..showingVideo = true
        ..connect('tv');
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, isA<_FakeSystemPlayer>());
    });
  });

  test('a paused video does not make a speaker of a TV', () {
    fakeAsync((async) {
      final manager = start();
      channel
        ..showingVideo = false
        ..connect();
      async.flushMicrotasks();
      final player = manager.backend! as _FakeSystemPlayer..isPlaying = false;
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, player);

      channel.showingVideo = true;
      player.isPlaying = true;
      async.elapse(const Duration(minutes: 1));
      expect(manager.backend, player);
    });
  });

  test('a video opened with a speaker already on goes to the engine', () {
    fakeAsync((async) {
      final manager = start();
      final video = manager.currentResolution;
      manager.currentResolution = null;
      channel
        ..showingVideo = false
        ..connect('speaker');
      async.elapse(const Duration(minutes: 1));
      expect(manager.moves, 0);

      manager
        ..currentResolution = video
        ..backend = _FakeSystemPlayer()
        ..ready.add(
          const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
        );
      async.elapse(const Duration(seconds: 10));
      expect(manager.backend, isA<PrismaticBackend>());
    });
  });

  test('music stays on the engine', () async {
    final manager = start(mediaType: 'Audio');
    channel.connect();
    await pumpEventQueue();
    expect(manager.moves, 0);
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
    expect(manager.backend, isA<PrismaticBackend>());
    expect(manager.autoPlays, [true, true]);
  });

  test('a route that ends before the TV plays keeps the video going', () async {
    final manager = start();
    channel.connect();
    await pumpEventQueue();
    (manager.backend! as _FakeSystemPlayer).isPlaying = false;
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
    final manager = start()..backend = _FakeSystemPlayer();
    channel.connect();
    channel.disconnect();
    await pumpEventQueue();
    expect(manager.moves, 0);
  });
}
