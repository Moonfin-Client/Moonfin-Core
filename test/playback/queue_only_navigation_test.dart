import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _CapturingBackend extends Fake implements PlayerBackend {
  Map<String, dynamic>? payload;
  int stops = 0;
  final seeks = <Duration>[];
  Completer<void>? stopGate;
  final completed = StreamController<bool>.broadcast(sync: true);

  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => const Duration(minutes: 4);
  @override
  Duration get buffer => Duration.zero;
  @override
  bool get isPlaying => false;
  @override
  bool get isBuffering => false;
  @override
  double get playbackSpeed => 1.0;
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
  Stream<bool> get completedStream => completed.stream;
  @override
  Stream<Map<String, dynamic>>? get errorStream => null;
  @override
  bool get supportsRuntimeTrackSelection => true;
  @override
  bool get canRenderBitmapSubtitles => true;
  @override
  bool get requiresStartupMediaReadyCheck => false;
  @override
  bool get nativelyHandlesStartPosition => true;
  @override
  bool get demuxesEmbeddedSubtitles => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{};

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    payload = mediaItem as Map<String, dynamic>;
  }

  @override
  Future<void> stop() async {
    stops++;
    await stopGate?.future;
  }

  @override
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
  }

  @override
  Future<void> setSubtitleTrack(
    int trackId, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {}
  @override
  Future<void> disableSubtitleTrack() async {}
  @override
  Future<void> waitForTracksReady() async {}
  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {}
  @override
  Future<void> setAudioTrack(int trackId) async {}
  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {}
  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}
  @override
  void dispose() {}
}

class _StubResolver extends MediaStreamResolver {
  _StubResolver(this.mediaStreams);

  final List<Map<String, dynamic>> mediaStreams;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async => StreamResolutionResult(
    streamUrl: 'http://server.test/stream',
    mediaSourceId: 'source-1',
    playSessionId: 'session-1',
    playMethod: StreamPlayMethod.directPlay,
    mediaStreams: mediaStreams,
    mediaType: MediaStreamResolver.detectMediaType(mediaStreams),
  );
}

void main() {
  late _CapturingBackend backend;
  late PlaybackManager manager;
  final a = <String, dynamic>{'Id': 'a', 'Type': 'Movie'};
  final b = <String, dynamic>{'Id': 'b', 'Type': 'Movie'};
  final c = <String, dynamic>{'Id': 'c', 'Type': 'Movie'};
  setUp(() {
    backend = _CapturingBackend();
    manager = PlaybackManager()
      ..setBackend(backend)
      ..setResolver(_StubResolver(const []));
  });

  test('explicit source propagates atomically and ordinary replacement clears it', () async {
    const source = QueueSource.playlist();
    await manager.playItems([a, b, a], source: source, startIndex: 2);
    expect(manager.queueService.source, same(source));
    await manager.playFromQueue(1);
    expect(manager.queueService.source, same(source));
    await manager.playItems([c]);
    expect(manager.queueService.source, isNull);
    await manager.stop();
    manager.dispose();
  });

  test('abandoned playlist launch cannot stamp a queue after a pending stop', () async {
    await manager.playItems([a]);
    backend.stopGate = Completer<void>();
    var active = true;
    final pending = manager.playItems([b], source: const QueueSource.playlist(),
      isRequestActive: () => active);
    await Future<void>.delayed(Duration.zero);
    active = false;
    final stopping = manager.stop(userInitiated: false);
    backend.stopGate!.complete();
    await Future.wait([pending, stopping]);
    expect(manager.queueService.items, isEmpty);
    expect(manager.queueService.source, isNull);
    manager.dispose();
  });

  test('existing index selection preserves mixed duplicate queue and chapters do not interfere', () async {
    final episode = <String, dynamic>{'Id': 'episode', 'Type': 'Episode'};
    final original = [a, episode, a, b];
    manager.queueService.setQueue(original);
    manager.setChapterStarts([Duration.zero, const Duration(minutes: 1)]);
    manager.state.setPosition(const Duration(minutes: 2));
    await manager.playFromQueue(2);
    expect(manager.queueService.currentIndex, 2);
    expect(manager.queueService.currentItem, same(a));
    expect(manager.queueService.items, orderedEquals(original));
    expect(backend.seeks, isEmpty);
  });

  test('previousInQueue bypasses late movie chapters and preserves duplicate occurrences', () async {
    manager.queueService.setQueue([a, b, a, c], startIndex: 2);
    manager.setChapterStarts([Duration.zero, const Duration(minutes: 5)]);
    manager.state.setPosition(const Duration(minutes: 7));
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 1);
    expect(manager.queueService.currentItem, same(b));
    expect(manager.queueService.items, [a, b, a, c]);
    expect(backend.stops, 1);
    expect(backend.payload, isNotNull);
    expect(backend.seeks, isEmpty);
  });

  for (final empty in [true, false]) {
    test(
      'previousInQueue is a no-op at ${empty ? 'empty queue' : 'first item'}',
      () async {
        manager.queueService.setQueue(empty ? [] : [a, b]);
        final index = manager.queueService.currentIndex;
        manager.state.setPosition(const Duration(minutes: 7));
        await manager.previousInQueue();
        expect(manager.queueService.currentIndex, index);
        expect(backend.stops, 0);
        expect(backend.seeks, isEmpty);
        expect(backend.payload, isNull);
      },
    );
  }

  test('repeatAll wraps to the last occurrence without reordering', () async {
    manager.queueService.setQueue([a, b, a]);
    manager.queueService.toggleRepeat();
    expect(manager.queueService.repeatMode, RepeatMode.repeatAll);
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 2);
    expect(manager.queueService.items, [a, b, a]);
    expect(backend.stops, 1);
    expect(backend.payload, isNotNull);
  });

  test('repeatOne retains existing previous index semantics', () async {
    manager.queueService.setQueue([a, b], startIndex: 1);
    manager.queueService.toggleRepeat();
    manager.queueService.toggleRepeat();
    expect(manager.queueService.repeatMode, RepeatMode.repeatOne);
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 0);
  });

  test(
    'transport coordinator can consume previous without local changes',
    () async {
      manager.queueService.setQueue([a, b], startIndex: 1);
      final actions = <TransportAction>[];
      manager.setTransportInterceptor((action, {position}) async {
        actions.add(action);
        return true;
      });
      await manager.previousInQueue();
      expect(actions, [TransportAction.previous]);
      expect(manager.queueService.currentIndex, 1);
      expect(backend.stops, 0);
      expect(backend.seeks, isEmpty);
    },
  );

  test('transport coordinator can allow local previous', () async {
    manager.queueService.setQueue([a, b], startIndex: 1);
    manager.setTransportInterceptor((action, {position}) async => false);
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 0);
    expect(backend.stops, 1);
  });

  test(
    'rapid previous and next plus completion cannot race an in-flight stop',
    () async {
      manager.queueService.setQueue([a, b, c], startIndex: 1);
      backend.stopGate = Completer<void>();
      final first = manager.previousInQueue();
      await Future<void>.delayed(Duration.zero);
      expect(backend.stops, 1);
      await manager.previousInQueue();
      await manager.nextInQueue();
      backend.completed.add(true);
      expect(backend.stops, 1);
      expect(manager.queueService.currentIndex, 1);
      backend.stopGate!.complete();
      await first;
      expect(manager.queueService.currentIndex, 0);
      expect(backend.stops, 1);
      backend.stopGate = null;
      await manager.nextInQueue();
      expect(manager.queueService.currentIndex, 1);
      expect(backend.stops, 2);
    },
  );

  test('queue selection cannot overlap an automatic stop', () async {
    manager.queueService.setQueue([a, b, c]);
    manager.autoAdvanceEnabled = true;
    manager.state.setDuration(const Duration(minutes: 4));
    manager.state.setPosition(const Duration(minutes: 4));
    backend.stopGate = Completer<void>();
    backend.completed.add(true);
    await Future<void>.delayed(Duration.zero);
    expect(backend.stops, 1);
    final selection = manager.playFromQueue(2);
    await Future<void>.delayed(Duration.zero);
    try {
      expect(backend.stops, 1);
    } finally {
      backend.stopGate!.complete();
      await selection;
      await Future<void>.delayed(Duration.zero);
    }
    expect(manager.queueService.currentIndex, 1);
  });
  test(
    'reopened-panel selection cannot overlap an in-flight selection',
    () async {
      manager.queueService.setQueue([a, b, c]);
      backend.stopGate = Completer<void>();
      final first = manager.playFromQueue(1);
      await Future<void>.delayed(Duration.zero);
      final second = manager.playFromQueue(2);
      await Future<void>.delayed(Duration.zero);
      try {
        expect(backend.stops, 1);
      } finally {
        backend.stopGate!.complete();
        await Future.wait([first, second]);
      }
      expect(manager.queueService.currentIndex, 1);
    },
  );

  test('audio selection and same-index restart keep queue order', () async {
    final tracks = [
      <String, dynamic>{'Id': 'audio-a', 'Type': 'Audio'},
      <String, dynamic>{'Id': 'audio-b', 'Type': 'Audio'},
    ];
    manager.queueService.setQueue(tracks);
    await manager.playFromQueue(1);
    expect(manager.queueService.currentIndex, 1);
    expect(backend.payload, isNotNull);
    await manager.playFromQueue(1);
    expect(backend.stops, 2);
    expect(manager.queueService.items, orderedEquals(tracks));
  });
  test('audio selection rejects invalid indices without stopping', () async {
    manager.queueService.setQueue([
      <String, dynamic>{'Id': 'audio', 'Type': 'Audio'},
    ]);
    await manager.playFromQueue(-1);
    await manager.playFromQueue(1);
    expect(backend.stops, 0);
    expect(manager.queueService.currentIndex, 0);
  });
  test(
    'audio selection can retry after a stop failure releases its guard',
    () async {
      manager.queueService.setQueue([
        <String, dynamic>{'Id': 'audio-a', 'Type': 'Audio'},
        <String, dynamic>{'Id': 'audio-b', 'Type': 'Audio'},
      ]);
      backend.stopGate = Completer<void>();
      final first = manager.playFromQueue(1);
      await Future<void>.delayed(Duration.zero);
      backend.stopGate!.completeError(StateError('fixture stop failure'));
      try {
        await first;
      } on StateError {
        /* The existing manager may surface the failure. */
      }
      backend.stopGate = null;
      await manager.playFromQueue(1);
      expect(backend.stops, 2);
      expect(backend.payload, isNotNull);
      expect(manager.queueService.currentIndex, 1);
    },
  );

  test('previous stands down while an automatic stop is in flight', () async {
    manager.queueService.setQueue([a, b], startIndex: 1);
    manager.autoAdvanceEnabled = false;
    backend.stopGate = Completer<void>();
    backend.completed.add(true);
    await Future<void>.delayed(Duration.zero);
    expect(backend.stops, 1);
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 1);
    expect(backend.stops, 1);
    backend.stopGate!.complete();
    await Future<void>.delayed(Duration.zero);
    backend.stopGate = null;
    await manager.previousInQueue();
    expect(manager.queueService.currentIndex, 0);
    expect(backend.stops, 2);
  });
}
