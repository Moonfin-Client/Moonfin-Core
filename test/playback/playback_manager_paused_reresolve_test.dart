import 'dart:async';

import 'package:flutter/foundation.dart'
    show TargetPlatform, debugDefaultTargetPlatformOverride, kIsWeb;
import 'package:flutter/services.dart' show MethodCall;
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/playback/audiobook_player_view.dart';
import 'package:playback_core/playback_core.dart';

import '../util/media3_backend.dart';

class _OnAcquire extends PlaybackArbiter {
  _OnAcquire(this.duringAcquire);

  final Future<void> Function() duringAcquire;

  @override
  Future<void> acquire(AudioProducer who) => duringAcquire();
}

class _TestBackend extends Fake implements PlayerBackend {
  final List<String> playedUrls = <String>[];
  final List<bool> autoPlayValues = <bool>[];
  final subtitleSessions = <int>[];
  final openedSpeeds = <double>[];
  final speedChanges = <double>[];
  double _speed = 1.0;
  Future<void> Function()? onSetSpeed;
  int resumeCalls = 0;
  bool playing = false;
  Duration currentPosition = Duration.zero;

  @override
  Duration get position => currentPosition;

  @override
  Duration get duration =>
      playedUrls.isEmpty ? Duration.zero : const Duration(minutes: 30);

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => playing;

  @override
  double get playbackSpeed => _speed;

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    speedChanges.add(speed);
    _speed = speed;
    await onSetSpeed?.call();
  }

  @override
  bool get isBuffering => false;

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
  bool get supportsRuntimeTrackSelection => false;

  @override
  bool get supportsDirectPlayAudioSwitch => false;

  @override
  bool get canRenderBitmapSubtitles => false;

  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{};

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = mediaItem as Map<String, dynamic>;
    final autoPlay = payload['autoPlay'] != false;
    _speed = payload['initialPlaybackSpeed'] as double? ?? _speed;
    openedSpeeds.add(_speed);
    playedUrls.add(payload['url'] as String);
    autoPlayValues.add(autoPlay);
    subtitleSessions.add(payload['subtitleDelaySessionId'] as int);
    currentPosition = startPosition;
    // The real backends load the source and only start it when asked, which
    // is the behaviour under test.
    playing = autoPlay;
  }

  @override
  Future<void> pause() async {
    playing = false;
  }

  @override
  Future<void> resume() async {
    resumeCalls++;
    playing = true;
  }

  /// Holds the next stop until completed.
  Completer<void>? stopGate;

  @override
  Future<void> stop() async {
    final gate = stopGate;
    stopGate = null;
    await gate?.future;
    playing = false;
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {}

  @override
  Future<void> waitForTracksReady() async {}

  @override
  void dispose() {}
}

class _TestResolver extends MediaStreamResolver {
  int calls = 0;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    calls++;
    return StreamResolutionResult(
      streamUrl: 'https://example.test/session-$calls',
      mediaSourceId: 'source-$calls',
      playSessionId: 'session-$calls',
      playMethod: StreamPlayMethod.directStream,
    );
  }
}

class _TestService extends Fake implements PlayerService {
  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {}

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {}

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {}

  @override
  Future<void> closeLiveStream(String liveStreamId) async {}

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {}

  @override
  void dispose() {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _TestBackend backend;
  late _TestResolver resolver;
  late PlaybackManager manager;

  setUp(() {
    backend = _TestBackend();
    resolver = _TestResolver();
    manager = PlaybackManager()
      ..setBackend(backend)
      ..setResolver(resolver)
      ..setPlayerService(_TestService());
  });

  tearDown(() => manager.dispose());

  Future<void> startPlayback() async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ]);
    backend.currentPosition = const Duration(seconds: 90);
  }

  test('unconfigured playback leaves the backend rate alone', () async {
    await startPlayback();
    expect(backend.openedSpeeds, [1.0]);
    expect(backend.speedChanges, isEmpty);
  });

  test('starts at the default and keeps an explicit rate through reloads',
      () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    expect(backend.openedSpeeds, [2.0]);
    await manager.setPlaybackSpeed(1.25);
    await manager.changeAudioTrack(3);
    await manager.stopForBackground(manager.queueService.currentItem);
    await manager.startQueuedPlayback(freshResolution: true);
    expect(backend.openedSpeeds, [2.0, 1.25, 1.25]);
    expect(backend.speedChanges, [1.25]);
  });

  test('a video default restores the previous audio rate', () async {
    await manager.setPlaybackSpeed(1.25);
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    await manager.playItems([{'Id': 'audio', 'Type': 'Audio'}]);
    expect(backend.openedSpeeds, [2.0, 1.25]);
  });

  test('opening a source does not wait for a separate rate command', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    expect(backend.openedSpeeds, [2.0]);
    expect(backend.speedChanges, isEmpty);
  });

  test('reload keeps the manual rate and a new player gets the saved rate', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    await manager.setPlaybackSpeed(1.5);
    final replacement = _TestBackend();
    manager.setBackendSelector((resolution, current) => replacement);
    await manager.changeAudioTrack(3);
    // Selection is locked to the current player until the next item.
    expect(backend.openedSpeeds, [2.0, 1.5]);
    expect(replacement.openedSpeeds, isEmpty);
    await startPlayback();
    expect(replacement.openedSpeeds, [2.0]);
  });

  test('a cast handoff preserves the paused local movie rate', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    await manager.setPlaybackSpeed(1.5);
    await manager.pause();
    manager.setTransportInterceptor((action, {position}) async => true);
    manager.setTransportInterceptor(null);
    expect(backend.playbackSpeed, 1.5);
    expect(backend.isPlaying, isFalse);
    await manager.changeAudioTrack(3);
    expect(backend.openedSpeeds, [2.0, 1.5]);
  });

  test('changing the preference affects the next video, not a reload', () async {
    double? preferred = 2.0;
    manager.initialVideoSpeedProvider = () => preferred;
    await startPlayback();
    await manager.setPlaybackSpeed(1.5);
    preferred = null;
    await manager.changeAudioTrack(3);
    await startPlayback();
    expect(backend.openedSpeeds, [2.0, 1.5, 1.0]);
  });

  test('Default keeps the backend rate after a manual change and reload', () async {
    manager.initialVideoSpeedProvider = () => null;
    await startPlayback();
    await manager.setPlaybackSpeed(1.5);
    await manager.changeAudioTrack(3);
    await manager.setPlaybackSpeed(1.75);
    await startPlayback();
    expect(backend.openedSpeeds, [1.0, 1.5, 1.75]);
  });

  test('opting in during a movie changes only the next start', () async {
    double? preferred;
    manager.initialVideoSpeedProvider = () => preferred;
    await startPlayback();
    preferred = 2.0;
    await manager.changeAudioTrack(3);
    await startPlayback();
    expect(backend.openedSpeeds, [1.0, 1.0, 2.0]);
  });

  test('a speed change during audio acquisition wins on reload', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    manager.setAudioArbiter(_OnAcquire(() => manager.setPlaybackSpeed(1.5)));
    await manager.changeAudioTrack(3);
    expect(backend.openedSpeeds, [2.0, 1.5]);
  });

  test('a manual rate wins when returning to Default during acquisition', () async {
    double? preferred = 2.0;
    manager.initialVideoSpeedProvider = () => preferred;
    await startPlayback();
    preferred = null;
    manager.setAudioArbiter(_OnAcquire(() => manager.setPlaybackSpeed(1.5)));
    await startPlayback();
    expect(backend.openedSpeeds, [2.0, 1.5]);
    manager.setAudioArbiter(_OnAcquire(() async {}));
    await manager.setPlaybackSpeed(1.75);
    await startPlayback();
    expect(backend.openedSpeeds.last, 1.75);
  });

  void joinGroup() {
    manager.setTransportInterceptor(
      (action, {position}) async => false,
      sharedPlayback: true,
    );
  }

  test('a failed speed reset can be retried on group takeover', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    backend.onSetSpeed = () async => throw StateError('player unavailable');
    joinGroup();
    await pumpEventQueue();
    backend.onSetSpeed = null;
    joinGroup();
    await pumpEventQueue();
    expect(backend.speedChanges, [1.0, 1.0]);
    joinGroup();
    await pumpEventQueue();
    expect(backend.speedChanges, hasLength(2));
  });

  test('a late speed reset cannot clear the restore point for the next movie', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    final pending = Completer<void>();
    backend.onSetSpeed = () => pending.future;
    joinGroup();
    manager.setTransportInterceptor(null);
    backend.onSetSpeed = null;
    await startPlayback();
    pending.complete();
    await pumpEventQueue();
    joinGroup();
    await pumpEventQueue();
    expect(backend.playbackSpeed, 1.0);
    expect(backend.speedChanges, [1.0, 1.0]);
  });

  test(
    'SyncPlay restores 1× after Media3 drops a pending audio open',
    () async {
      final entered = Completer<void>();
      final release = Completer<void>();
      final calls = <MethodCall>[];
      var holdNextOpen = false;
      final media3 = await media3Backend(
        calls,
        onCall: (call) async {
          if (holdNextOpen && call.method == 'setDecoderPreferences') {
            holdNextOpen = false;
            entered.complete();
            await release.future;
          }
        },
      );
      manager.setBackend(media3);
      manager.initialVideoSpeedProvider = () => 2.0;
      await startPlayback();
      expect(media3.playbackSpeed, 2.0);

      holdNextOpen = true;
      final audio = manager.playItems([
        {'Id': 'music', 'Type': 'Audio'},
      ]);
      try {
        await entered.future.timeout(const Duration(seconds: 5));
        await startPlayback();
      } finally {
        release.complete();
      }
      await audio;
      expect(calls.where((call) => call.method == 'setSource'), hasLength(2));
      expect(media3.playbackSpeed, 2.0);
      joinGroup();
      await pumpEventQueue();
      expect(media3.playbackSpeed, 1.0);
      final reset = calls.lastWhere((call) => call.method == 'setSpeed');
      expect(reset.arguments, containsPair('speed', 1.0));
    },
  );

  test('a group taking over a paused movie clears its solo rate', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    await manager.pause();
    joinGroup();
    await pumpEventQueue();
    expect(backend.playbackSpeed, 1.0);
    expect(backend.isPlaying, isFalse);
    expect(backend.resumeCalls, 0);
  });

  test('external audiobook commands update intent during buffering', () async {
    await manager.playItems([
      {'Id': 'book', 'Type': 'AudioBook'},
    ]);
    manager.state.setBuffering(true);
    final changes = <bool>[];
    final sub = manager.viewerPausedStream.listen(changes.add);
    addTearDown(sub.cancel);
    await manager.pause();
    await manager.pause();
    await pumpEventQueue();
    expect(changes, [true]);
    expect(manager.state.isBuffering, isTrue);
    expect(manager.state.isPlaying, isFalse);
    await manager.resume();
    await pumpEventQueue();
    expect(changes, [true, false]);
    expect(manager.state.isBuffering, isTrue);
    expect(manager.state.isPlaying, isFalse);
  });

  for (final platform in [TargetPlatform.iOS, TargetPlatform.macOS]) {
    final behavior = kIsWeb
        ? 'web waits for audiobook playback on $platform'
        : 'a second tap cancels a pending audiobook start on $platform';
    test(behavior, () async {
      final original = debugDefaultTargetPlatformOverride;
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = original);

      await manager.playItems([
        {'Id': 'book', 'Type': 'AudioBook'},
      ], autoPlay: false);
      manager.state.setBuffering(true);
      bool showsPause() => AudiobookPlayerView.showsPause(manager);
      Future<void> toggle() => showsPause() ? manager.pause() : manager.resume();
      await toggle();
      expect(manager.state.isPlaying, isFalse);
      if (kIsWeb) {
        expect(showsPause(), isFalse);
        manager.state.setPlaying(true);
        expect(showsPause(), isTrue);
        return;
      }
      expect(showsPause(), isTrue);
      await toggle();
      expect(showsPause(), isFalse);
      expect(backend.resumeCalls, 1);
      expect(backend.isPlaying, isFalse);
      manager.state.setBuffering(false);
      expect(showsPause(), isFalse);
    });
  }

  test('a paused solo load starts at the default when resumed', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await manager.playItems([
      {'Id': 'movie', 'Type': 'Movie'},
    ], autoPlay: false);
    expect(backend.isPlaying, isFalse);
    await manager.resume();
    expect(backend.playbackSpeed, 2.0);
  });

  test('a paused group load skips the video default', () async {
    joinGroup();
    manager.initialVideoSpeedProvider = () => 2.0;
    await manager.playItems([
      {'Id': 'movie', 'Type': 'Movie'},
    ], autoPlay: false);
    expect(backend.speedChanges, isEmpty);
    expect(backend.openedSpeeds, [1.0]);
  });

  test('only eligible videos get the default rate', () async {
    manager.initialVideoSpeedProvider = () => 2.0;
    await startPlayback();
    for (final item in [
      {'Id': 'audio', 'Type': 'Audio'},
      {'Id': 'audiobook', 'Type': 'AudioBook'},
      {'Id': 'channel', 'Type': 'TvChannel'},
      {'Id': 'intro', 'Type': 'Movie', '__moonfinIsPreroll': true},
      {'Id': 'episode', 'Type': 'Episode'},
    ]) {
      await manager.playItems([item]);
    }
    joinGroup();
    await startPlayback();
    manager.setTransportInterceptor(null);
    manager.initialVideoSpeedProvider = () => null;
    await startPlayback();

    expect(backend.openedSpeeds, [2.0, 1.0, 1.0, 1.0, 1.0, 2.0, 1.0, 1.0]);
    expect(backend.speedChanges, [1.0]);
  });

  test('a paused session stays paused across a re-resolve', () async {
    await startPlayback();
    await manager.pause();
    expect(backend.isPlaying, isFalse);

    await manager.changeAudioTrack(3);

    expect(resolver.calls, 2);
    expect(backend.autoPlayValues, [true, false]);
    expect(backend.resumeCalls, 0);
    expect(backend.isPlaying, isFalse);
  });

  test('a playing session keeps playing across a re-resolve', () async {
    await startPlayback();
    expect(backend.isPlaying, isTrue);

    await manager.changeAudioTrack(3);

    expect(resolver.calls, 2);
    expect(backend.autoPlayValues, [true, true]);
    expect(backend.isPlaying, isTrue);
  });

  test('subtitle session survives track, quality and background reloads', () async {
    await startPlayback();
    await manager.setSecondarySubtitleDelay(0.75);
    final first = backend.subtitleSessions.last;
    await manager.changeAudioTrack(3);
    await manager.changeBitrate(8);
    await manager.stopForBackground(manager.queueService.currentItem);
    await manager.startQueuedPlayback(freshResolution: true);
    expect(backend.subtitleSessions, everyElement(first));
    expect(manager.secondarySubtitleDelaySeconds, 0.75);

    // Explicitly starting the same item again is a new session too.
    await manager.playFromQueue(0);
    expect(backend.subtitleSessions.last, isNot(first));
    expect(manager.secondarySubtitleDelaySeconds, 0);

    await manager.playItems([
      {'Id': 'episode-1', 'Type': 'Episode'},
      {'Id': 'episode-2', 'Type': 'Episode'},
    ]);
    final next = backend.subtitleSessions.last;
    expect(next, isNot(first));
    await manager.nextInQueue();
    expect(backend.subtitleSessions.last, isNot(next));
  });

  test('a background stop comes back paused only when asked to', () async {
    await startPlayback();
    // Leaving the app pauses it, which isn't the viewer's choice.
    await manager.pause();
    await manager.stopForBackground(manager.queueService.currentItem);
    await manager.startQueuedPlayback(freshResolution: true);
    expect(backend.autoPlayValues.last, isTrue);
    expect(manager.viewerPaused, isFalse);

    await manager.stopForBackground(manager.queueService.currentItem);
    await manager.startQueuedPlayback(freshResolution: true, autoPlay: false);
    expect(backend.autoPlayValues.last, isFalse);
    expect(manager.viewerPaused, isTrue);

    // The app's own switch to a transcode starts the item a second time.
    manager.setTranscodeSelector((_) => 'test');
    await manager.stopForBackground(manager.queueService.currentItem);
    await manager.startQueuedPlayback(freshResolution: true, autoPlay: false);
    expect(backend.autoPlayValues.last, isFalse);
  });

  test('a stream change keeps its spot and whether it plays while the old '
      'stream closes', () async {
    await startPlayback();
    for (final playing in [true, false]) {
      if (!playing) await manager.pause();
      final gate = backend.stopGate = Completer<void>();
      final change = manager.changeBitrate(playing ? 8 : 4);
      await pumpEventQueue();
      expect(manager.isStarting, isTrue);
      expect(manager.lastStartAutoPlay, playing);
      expect(manager.lastStartPosition, const Duration(seconds: 90));
      gate.complete();
      await change;
      expect(manager.isStarting, isFalse);
    }
  });

  test('a background stop drops the stream changes made before it', () async {
    await startPlayback();
    final gate = backend.stopGate = Completer<void>();
    final running = manager.changeAudioTrack(3);
    final queued = manager.changeBitrate(8);
    await pumpEventQueue();
    final stopped = manager.stopForBackground(manager.queueService.currentItem);
    await pumpEventQueue();
    gate.complete();
    await Future.wait([stopped, running, queued]);
    expect(resolver.calls, 1);

    await manager.startQueuedPlayback(freshResolution: true);
    expect(resolver.calls, 2);
  });

  test('Next from a paused item counts as playing while it starts', () async {
    await manager.playItems([
      {'Id': 'episode-1', 'Type': 'Episode'},
      {'Id': 'episode-2', 'Type': 'Episode'},
    ]);
    await manager.pause();
    final gate = backend.stopGate = Completer<void>();
    final next = manager.nextInQueue();
    await pumpEventQueue();
    expect(manager.viewerPaused, isFalse);
    gate.complete();
    await next;
  });
}
