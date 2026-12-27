import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _TestBackend extends Fake implements PlayerBackend {
  final List<String> playedUrls = <String>[];
  final List<bool> autoPlayValues = <bool>[];
  final subtitleSessions = <int>[];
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
  double get playbackSpeed => 1.0;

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
  bool canOpen(StreamResolutionResult resolution) => true;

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
  Future<void> seekTo(Duration position) async => currentPosition = position;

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

  group('a resumed start', () {
    const start = Duration(minutes: 5);
    const back = Duration(minutes: 4, seconds: 30);

    // The start position is put back once the picked tracks are applied, so
    // this waits until that's over.
    Future<Duration> after(Future<void> Function() act) async {
      await manager.playItems(
        <dynamic>[
          <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
        ],
        startPosition: start,
        audioStreamIndex: 1,
      );
      await act();
      await Future<void>.delayed(const Duration(milliseconds: 250));
      return backend.currentPosition;
    }

    test('goes back to its position when the player lost it', () async {
      expect(
        await after(() async => backend.currentPosition = Duration.zero),
        start,
      );
    });

    test('keeps a jump back made right away', () async {
      expect(await after(() => manager.seekTo(back)), back);
    });

    test("keeps a jump back made in the player's own controls", () async {
      expect(
        await after(() async {
          backend.currentPosition = back;
          await manager.notifyExternalSeek(back);
        }),
        back,
      );
    });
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

  test('picking the backend again moves the item over where it is', () async {
    final other = _TestBackend();
    var pick = backend;
    manager.setBackendSelector((_, _) => pick);
    await startPlayback();
    pick = other;
    await manager.changeAudioTrack(3);
    expect(manager.backend, same(backend));

    await manager.reselectBackend(reason: 'test');
    expect(manager.backend, same(other));
    expect(other.currentPosition, const Duration(seconds: 90));
    expect(backend.isPlaying, isFalse);
    expect(other.isPlaying, isTrue);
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
