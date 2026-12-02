import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _CapturingBackend extends Fake implements PlayerBackend {
  Map<String, dynamic>? payload;
  int stops = 0;
  int playCalls = 0;
  int remainingPlayFailures = 0;
  final seeks = <Duration>[];
  Completer<void>? stopGate;
  int? gatedStopNumber;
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
    playCalls++;
    if (remainingPlayFailures > 0) {
      remainingPlayFailures--;
      throw StateError('fixture preroll failure');
    }
  }

  @override
  Future<void> stop() async {
    stops++;
    if (gatedStopNumber == null || stops == gatedStopNumber) {
      await stopGate?.future;
    }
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
  String? gatedId;
  Completer<void>? resolveGate;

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
  }) async {
    if (mediaItem is Map && mediaItem['Id'] == gatedId) {
      await resolveGate?.future;
    }
    return StreamResolutionResult(
    streamUrl: 'http://server.test/stream',
    mediaSourceId: 'source-1',
    playSessionId: 'session-1',
    playMethod: StreamPlayMethod.directPlay,
    mediaStreams: mediaStreams,
    mediaType: MediaStreamResolver.detectMediaType(mediaStreams),
    );
  }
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

  test('queue result rejects a replacement made while the selected occurrence stops', () async {
    manager.queueService.setQueue([a, b, a]);
    backend.stopGate = Completer<void>();
    final pending = manager.tryPlayFromQueue(2);
    await Future<void>.delayed(Duration.zero);
    manager.queueService.setQueue([c, b, c]);
    backend.stopGate!.complete();
    expect(await pending, isFalse);
    expect(manager.queueService.currentIndex, 0);
    expect(manager.queueService.items, [c, b, c]);
    expect(backend.payload, isNull);
    backend.stopGate = null;
    expect(await manager.tryPlayFromQueue(1), isTrue);
    manager.dispose();
  });

  for (final resolver in [false, true]) {
    test('offline queue actions reject without stopping with resolver=$resolver', () async {
      manager.dispose();
      backend = _CapturingBackend();
      manager = PlaybackManager()..setBackend(backend);
      if (resolver) manager.setResolver(_StubResolver(const []));
      await manager.playOffline('file:///fixture/b.mp4', queueUrls: ['file:///fixture/a.mp4', 'file:///fixture/b.mp4'], startIndex: 1);
      final stops = backend.stops;
      expect(await manager.tryPlayFromQueue(0), isFalse);
      expect(await manager.tryPreviousInQueue(), isFalse);
      expect(await manager.tryNextInQueue(), isFalse);
      expect(backend.stops, stops);
      expect(manager.queueService.currentIndex, 1);
      manager.dispose();
    });
  }

  for (final action in ['select', 'previous', 'next']) {
    for (final mutation in ['reorder', 'insert', 'remove', 'replace', 'clear', 'cursor', 'shuffle', 'append']) {
      test('$action rejects $mutation during stop without resolving a stale occurrence', () async {
        manager.queueService.setQueue([a, b, a], startIndex: 1);
        backend.stopGate = Completer<void>();
        final pending = switch (action) {
          'select' => manager.tryPlayFromQueue(2),
          'previous' => manager.tryPreviousInQueue(),
          _ => manager.tryNextInQueue(),
        };
        await Future<void>.delayed(Duration.zero);
        final queue = manager.queueService;
        switch (mutation) {
          case 'reorder': queue.reorder(0, 3);
          case 'insert': queue.insertNext(c);
          case 'remove': queue.removeAt(2);
          case 'replace': queue.setQueue([a, b, a], startIndex: 1);
          case 'clear': queue.clear();
          case 'cursor': queue.jumpTo(0);
          case 'shuffle': queue.toggleShuffle();
          case 'append': queue.addToQueue(c);
        }
        final items = queue.items;
        final index = queue.currentIndex;
        backend.stopGate!.complete();
        expect(await pending, isFalse);
        expect(queue.items, orderedEquals(items));
        expect(queue.currentIndex, index);
        expect(backend.payload, isNull);
        manager.dispose();
      });
    }
  }

  test('preroll recovery retains navigation guard and abandons replaced queues', () async {
    final preroll = {'Id': 'intro', 'Type': 'Movie', '__moonfinIsPreroll': true};
    manager.queueService.setQueue([preroll, b]);
    backend.remainingPlayFailures = 1;
    backend.stopGate = Completer<void>();
    backend.gatedStopNumber = 2;
    final pending = manager.tryPlayFromQueue(0);
    await Future<void>.delayed(Duration.zero);
    expect(await manager.tryPlayFromQueue(1), isFalse);
    manager.queueService.setQueue([c]);
    backend.stopGate!.complete();
    expect(await pending, isFalse);
    expect(manager.queueService.currentItem, same(c));
    expect(backend.playCalls, 1);
    expect(await manager.tryPlayFromQueue(0), isTrue);
    manager.dispose();
  });

  test('late completion of preempted selection cannot release newer navigation guard', () async {
    final resolver = _StubResolver(const [])
      ..gatedId = 'b'
      ..resolveGate = Completer<void>();
    manager.setResolver(resolver);
    manager.queueService.setQueue([a, b, c]);
    final old = manager.tryPlayFromQueue(1);
    await Future<void>.delayed(Duration.zero);
    await manager.playItems([a, b, c]);
    backend.stopGate = Completer<void>();
    final newer = manager.tryPlayFromQueue(2);
    await Future<void>.delayed(Duration.zero);
    resolver.resolveGate!.complete();
    expect(await old, isFalse);
    try {
      expect(manager.canNavigateQueue, isFalse);
    } finally {
      backend.stopGate!.complete();
      await newer;
    }
    manager.dispose();
  });

  test('guarded selection privately skips consecutive failed prerolls', () async {
    final preroll = {'Id': 'intro', 'Type': 'Movie', '__moonfinIsPreroll': true};
    manager.queueService.setQueue([preroll, preroll, b]);
    manager.setChapterStarts([Duration.zero, const Duration(seconds: 1)]);
    manager.state.setPosition(const Duration(seconds: 2));
    backend.remainingPlayFailures = 2;
    expect(await manager.tryPlayFromQueue(0), isTrue);
    expect(manager.queueService.currentIndex, 2);
    expect(backend.playCalls, 3);
    expect(backend.seeks, isEmpty);
    expect(await manager.tryPlayFromQueue(2), isTrue);
  });

  for (final repeats in [0, 1, 2]) {
    test('all failed prerolls terminate without repeat cycling mode=$repeats', () async {
      final preroll = {'Id': 'intro', 'Type': 'Movie', '__moonfinIsPreroll': true};
      manager.queueService.setQueue([preroll, preroll]);
      for (var i = 0; i < repeats; i++) { manager.queueService.toggleRepeat(); }
      backend.remainingPlayFailures = 10;
      await expectLater(manager.tryPlayFromQueue(0), throwsStateError);
      expect(backend.playCalls, 2);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      backend.remainingPlayFailures = 0;
      expect(await manager.tryPlayFromQueue(1), isTrue);
    });
  }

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
