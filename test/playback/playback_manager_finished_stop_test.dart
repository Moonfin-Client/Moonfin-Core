import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

import 'package:moonfin/data/models/aggregated_item.dart';

/// A backend whose position and duration the test drives.
class _TestBackend extends Fake implements PlayerBackend {
  final positions = StreamController<Duration>.broadcast(sync: true);
  final completions = StreamController<bool>.broadcast(sync: true);
  Completer<void>? holdStop;
  bool playing = false;
  Duration currentPosition = Duration.zero;
  Duration currentDuration = Duration.zero;

  void emitPosition(Duration position) {
    currentPosition = position;
    positions.add(position);
  }

  @override
  Duration get position => currentPosition;

  @override
  Duration get duration => currentDuration;

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => playing;

  @override
  bool get playWhenReady => playing;

  @override
  double get playbackSpeed => 1.0;

  @override
  bool get isBuffering => false;

  @override
  Stream<Duration> get positionStream => positions.stream;

  @override
  Stream<Duration> get durationStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get bufferStream => const Stream<Duration>.empty();

  @override
  Stream<bool> get playingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get bufferingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get completedStream => completions.stream;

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
    currentPosition = startPosition;
    playing = true;
  }

  @override
  Future<void> pause() async => playing = false;

  @override
  Future<void> resume() async => playing = true;

  @override
  Future<void> stop() async {
    playing = false;
    await holdStop?.future;
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  Future<void> waitForTracksReady() async {}

  @override
  void dispose() {}
}

/// Answers every resolve with the item's `source`, its stream cut at
/// [offset].
class _TestResolver extends MediaStreamResolver {
  _TestResolver(this.offset);

  final Duration offset;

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
  }) async => StreamResolutionResult(
    streamUrl: 'https://example.test/stream',
    mediaSourceId: 'source',
    playSessionId: 'session',
    playMethod: StreamPlayMethod.directStream,
    timelineOffset: offset,
  );
}

class _TestService extends Fake implements PlayerService {
  _TestService({this.holdProgress = false});

  /// Keeps each progress report in flight until the test completes it, like
  /// a slow server.
  final bool holdProgress;
  final List<Completer<void>> progressRequests = <Completer<void>>[];
  final List<Duration> stops = <Duration>[];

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
  }) {
    if (!holdProgress) return Future<void>.value();
    final request = Completer<void>();
    progressRequests.add(request);
    return request.future;
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async => stops.add(position);

  @override
  Future<void> closeLiveStream(String liveStreamId) async {}

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {}

  @override
  void dispose() {}
}

void main() {
  // An episode of 23:50 whose credits start at 20:29: a stop there is a
  // resume point to the server, which keeps one between 5% and 90%.
  const credits = Duration(minutes: 20, seconds: 29);
  const end = Duration(minutes: 23, seconds: 50);

  late _TestBackend backend;
  late _TestService service;
  late PlaybackManager manager;

  PlaybackManager managerWith({
    Duration offset = Duration.zero,
    bool holdProgress = false,
  }) {
    backend = _TestBackend();
    service = _TestService(holdProgress: holdProgress);
    return PlaybackManager()
      ..setBackend(backend)
      ..setResolver(_TestResolver(offset))
      ..setPlayerService(service);
  }

  tearDown(() => manager.dispose());

  Future<void> playEpisode() => manager.playItems(<dynamic>[
    <String, dynamic>{'Id': 'episode', 'Type': 'Episode'},
  ]);

  group('natural completion', () {
    final first = <String, dynamic>{'Id': 'episode1', 'Type': 'Episode'};
    final second = <String, dynamic>{'Id': 'episode2', 'Type': 'Episode'};
    late List<dynamic> finished;

    Future<void> start({bool auto = true, bool queued = false}) async {
      manager = managerWith()..autoAdvanceEnabled = auto;
      var now = DateTime.utc(2026);
      manager.clock = () => now;
      finished = [];
      final sub = manager.finishedItemStopStream.listen(finished.add);
      addTearDown(sub.cancel);
      await manager.playItems([first, if (queued) second]);
      now = now.add(end);
      backend.currentDuration = end;
      backend.emitPosition(end - const Duration(seconds: 1));
    }

    for (final auto in [true, false]) {
      test('finishes once at session end (auto advance: $auto)', () async {
        await start(auto: auto, queued: !auto);
        final ended = manager.sessionEndedStream.first;
        backend.completions.add(true);
        backend.completions.add(true);
        await ended;
        // Some backends send another end event after stop completes.
        backend.completions.add(true);
        await Future<void>.delayed(Duration.zero);
        expect(finished, [first]);
        expect(service.stops, [end]);
      });
    }

    test('finishes only the outgoing episode before auto advance', () async {
      await start(queued: true);
      // The backend can reach EOF before its final position update arrives.
      backend.emitPosition(credits);
      backend.currentPosition = end;
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(finished, [first]);
      expect(service.stops, [end]);
      expect(manager.queueService.currentItem, same(second));
      expect(backend.playing, isTrue);
    });

    test('an early end with auto advance off keeps the resume point', () async {
      await start(auto: false);
      backend.emitPosition(credits);
      final ended = manager.sessionEndedStream.first;
      backend.completions.add(true);
      await ended;
      expect(finished, isEmpty);
      expect(service.stops, [credits]);
    });

    test('manual next and exit leave resume points', () async {
      await start(queued: true);
      backend.emitPosition(credits);
      await manager.nextInQueue();
      backend.emitPosition(const Duration(minutes: 1));
      await manager.stop(userInitiated: false);
      expect(finished, isEmpty);
      expect(service.stops, [credits, const Duration(minutes: 1)]);
    });

    test('a manual stop ignores a late completion', () async {
      await start(auto: false);
      backend.emitPosition(credits);
      await manager.stop();
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(finished, isEmpty);
      expect(service.stops, [credits]);
    });

    test('a suppressed completion does not finish or advance', () async {
      await start(queued: true);
      manager.suppressAutoNext = true;
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(finished, isEmpty);
      expect(service.stops, isEmpty);
      expect(manager.queueService.currentItem, same(first));
    });

    test('group EOF finishes once without moving the room', () async {
      await start(queued: true);
      final actions = <TransportAction>[];
      manager.setTransportInterceptor((action, {position}) async {
        actions.add(action);
        return true;
      });
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(actions, [TransportAction.nextAsFinished]);
      expect(finished, [first]);
      expect(service.stops, isEmpty);
      expect(manager.queueService.currentItem, same(first));

      // A later SyncPlay queue update commits the same finish.
      await manager.playItems([second], stopCurrentAsFinished: true);
      expect(finished, [first]);
      expect(service.stops, [end]);
    });

    for (final auto in [true, false]) {
      test('a short clip needs real progress (auto: $auto)', () async {
        await start(auto: auto);
        await manager.playItems([second]);
        backend.currentDuration = const Duration(seconds: 3);
        backend.completions.add(true);
        await Future<void>.delayed(Duration.zero);
        expect(finished, isEmpty);
        expect(backend.playing, isTrue);

        final ended = manager.sessionEndedStream.first;
        backend.emitPosition(backend.currentDuration);
        backend.completions.add(true);
        await ended;
        expect(finished, [second]);
      });
    }

    // Either duration can overstate the real length. The player can even
    // report enough time left to trigger a stalled-stream recovery.
    for (final (seconds, listed, player) in [
      (3, 4, 3),
      (20, 24, 20),
      (3, 3, 4),
      (20, 20, 24),
      (20, 20, 60),
      (3, 90, 3),
    ]) {
      for (final auto in [true, false]) {
        final label = 'EOF at ${seconds}s, library ${listed}s, player ${player}s';
        test('$label (auto: $auto)', () async {
          manager = managerWith()..autoAdvanceEnabled = auto;
          var now = DateTime.utc(2026);
          manager.clock = () => now;
          final runtime = Duration(seconds: listed);
          final clip = AggregatedItem(
            id: 'clip',
            serverId: 'server',
            rawData: {
              'Type': 'Episode',
              'RunTimeTicks': runtime.inMicroseconds * 10,
            },
          );
          final events = <dynamic>[];
          final sub = manager.finishedItemStopStream.listen(events.add);
          addTearDown(sub.cancel);
          var ended = false;
          final endSub = manager.sessionEndedStream.listen((_) => ended = true);
          addTearDown(endSub.cancel);
          await manager.playItems([clip, second]);
          backend.currentDuration = Duration(seconds: player);
          final position = Duration(seconds: seconds);
          now = now.add(position);
          backend.emitPosition(position);
          backend.completions.add(true);
          await Future<void>.delayed(Duration.zero);

          // A badly truncated stream must not mark the whole episode played.
          final truncated = listed == 90;
          expect(ended, !auto);
          if (truncated) {
            expect(manager.queueService.currentItem, same(clip));
            expect(events, isEmpty);
            expect(service.stops, [if (!auto) position]);
          } else {
            expect(manager.queueService.currentItem, same(auto ? second : clip));
            expect(events, [clip]);
            expect(service.stops, [runtime]);
          }
        });
      }
    }

    test('an early EOF after startup progress stops without autoplay', () async {
      await start(auto: false);
      await manager.playItems([second]);
      service.stops.clear();
      var ended = false;
      final sub = manager.sessionEndedStream.listen((_) => ended = true);
      addTearDown(sub.cancel);
      backend.emitPosition(const Duration(seconds: 2));
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(ended, isTrue);
      expect(finished, isEmpty);
      expect(service.stops, [const Duration(seconds: 2)]);
    });

    test('resuming at the end ignores stale EOF but accepts real EOF', () async {
      await start();
      final resume = end - const Duration(seconds: 2);
      await manager.playItems([second], startPosition: resume);
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(finished, isEmpty);
      expect(backend.playing, isTrue);

      final ended = manager.sessionEndedStream.first;
      backend.emitPosition(end);
      backend.completions.add(true);
      await ended;
      expect(finished, [second]);
    });

    test('an old interception cannot unlock the next advance', () async {
      await start(queued: true);
      final decisions = <Completer<bool>>[];
      manager.setTransportInterceptor((action, {position}) {
        final decision = Completer<bool>();
        decisions.add(decision);
        return decision.future;
      });
      backend.completions.add(true);
      await manager.playItems([second]);
      backend.emitPosition(end);
      backend.completions.add(true);
      decisions.first.complete(true);
      await Future<void>.delayed(Duration.zero);
      backend.completions.add(true);
      expect(decisions, hasLength(2));
      decisions.last.complete(true);
      await Future<void>.delayed(Duration.zero);
      expect(finished, [second]);
    });

    test('a queue edit while intercepting cannot finish another row', () async {
      await start(queued: true);
      final decision = Completer<bool>();
      manager.setTransportInterceptor((action, {position}) => decision.future);
      backend.completions.add(true);
      manager.queueService.next();
      decision.complete(false);
      await Future<void>.delayed(Duration.zero);
      expect(finished, isEmpty);
      expect(service.stops, isEmpty);
    });

    for (final (hasNext, checking) in [
      (true, false),
      (false, false),
      (true, true),
      (false, true),
    ]) {
      final scenario = 'next: $hasNext, checking: $checking';
      test('replay cancels a season lookup ($scenario)', () async {
        await start();
        final lookup = Completer<List<dynamic>>();
        manager.setNextSeasonItemsProvider((_, _, _) => lookup.future);
        var ended = false;
        final sub = manager.sessionEndedStream.listen((_) => ended = true);
        addTearDown(sub.cancel);
        backend.completions.add(true);
        await Future<void>.delayed(Duration.zero);
        expect(service.stops, [end]);
        expect(backend.playing, isFalse);

        // Restart the same queue row without requesting another prefetch.
        manager.setNextSeasonItemsProvider(null);
        final refusal = Completer<bool>();
        if (checking) {
          manager.setContentRefusal(playRefusal: (_) => refusal.future);
        }
        final restart = manager.startQueuedPlayback();
        if (!checking) await restart;
        lookup.complete([if (hasNext) second]);
        await Future<void>.delayed(Duration.zero);
        refusal.complete(false);
        await restart;
        expect(manager.queueService.items, [first]);
        expect(manager.queueService.currentItem, same(first));
        expect(ended, isFalse);
        expect(backend.playing, isTrue);
        expect(finished, [first]);
      });
    }

    test('a late refusal cannot clear a newer queue', () async {
      await start();
      final refusal = Completer<bool>();
      manager.setContentRefusal(playRefusal: (_) => refusal.future);
      final restart = manager.startQueuedPlayback();
      manager.setContentRefusal();
      await manager.playItems([second]);
      refusal.complete(true);
      await restart;
      expect(manager.queueService.currentItem, same(second));
      expect(manager.suppressAutoNext, isFalse);
      expect(backend.playing, isTrue);
    });

    test('a stale season prefetch cannot change a restarted queue', () async {
      await start();
      final lookup = Completer<List<dynamic>>();
      manager.setNextSeasonItemsProvider((_, _, _) => lookup.future);
      await manager.startQueuedPlayback();
      manager.setNextSeasonItemsProvider(null);
      await manager.startQueuedPlayback();
      lookup.complete([second]);
      await Future<void>.delayed(Duration.zero);
      expect(manager.queueService.items, [first]);
    });

    test('a current season lookup can still advance the queue', () async {
      await start();
      manager.setNextSeasonItemsProvider((_, _, _) async => [second]);
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(manager.queueService.currentItem, same(second));
      expect(backend.playing, isTrue);
      expect(finished, [first]);
    });

    test('a replacement during stop owns its queue', () async {
      await start(queued: true);
      final gate = backend.holdStop = Completer<void>();
      backend.completions.add(true);
      await Future<void>.delayed(Duration.zero);
      expect(manager.pendingStop, isNotNull);
      final replacement = manager.playItems([second, first]);
      gate.complete();
      await replacement;
      await Future<void>.delayed(Duration.zero);
      expect(manager.queueService.currentItem, same(second));
      expect(manager.queueService.currentIndex, 0);
      expect(finished, [first]);
      expect(service.stops, [end]);
    });

    test('offline EOF reports the metadata instead of a file URL', () async {
      const url = 'file:///downloads/episode.mkv';
      manager = managerWith()..setOfflineMetadataByUrl({url: first});
      final events = <dynamic>[];
      final sub = manager.finishedItemStopStream.listen(events.add);
      addTearDown(sub.cancel);
      await manager.playOffline(url, itemDuration: end);
      final ended = manager.sessionEndedStream.first;
      backend.emitPosition(end);
      backend.completions.add(true);
      await ended;
      expect(events, [first]);
    });

    test('a delayed advance cannot finish a replacement session', () async {
      await start(queued: true);
      final decision = Completer<bool>();
      manager.setTransportInterceptor((action, {position}) => decision.future);
      backend.completions.add(true);
      await manager.playItems([second]);
      decision.complete(false);
      await Future<void>.delayed(Duration.zero);
      expect(finished, isEmpty);
      expect(service.stops, hasLength(1));
      expect(backend.playing, isTrue);
    });
  });

  test('a finished stop reports the end of the item', () async {
    manager = managerWith();
    await playEpisode();
    backend.currentDuration = end;
    backend.emitPosition(credits);
    await manager.stopAsFinished();
    expect(service.stops, [end]);
  });

  test('the runtime the server knows wins over the player duration', () async {
    manager = managerWith();
    await manager.playItems(<dynamic>[
      AggregatedItem(
        id: 'episode',
        serverId: 'server',
        rawData: {
          'Id': 'episode',
          'Type': 'Episode',
          'MediaSources': [
            {'Id': 'source', 'RunTimeTicks': end.inMicroseconds * 10},
          ],
        },
      ),
    ]);
    backend.currentDuration = end - const Duration(seconds: 1);
    backend.emitPosition(credits);
    await manager.stopAsFinished();
    expect(service.stops, [end]);
  });

  test('a stream cut at 10 minutes ends on the media timeline', () async {
    manager = managerWith(offset: const Duration(minutes: 10));
    await playEpisode();
    backend.currentDuration = const Duration(minutes: 110);
    backend.emitPosition(const Duration(minutes: 90));
    await manager.stopAsFinished();
    expect(service.stops, [const Duration(minutes: 120)]);
  });

  test('with no duration known the stop stays where playback is', () async {
    manager = managerWith();
    await playEpisode();
    backend.emitPosition(credits);
    await manager.stopAsFinished();
    expect(service.stops, [credits]);
  });

  testWidgets('a stop sent again after a late progress keeps the end', (
    tester,
  ) async {
    manager = managerWith(holdProgress: true);
    await playEpisode();
    backend.currentDuration = end;
    backend.emitPosition(credits);
    await tester.pump(const Duration(seconds: 5));
    expect(service.progressRequests, hasLength(1));

    await manager.stopAsFinished();
    service.progressRequests.single.complete();
    await tester.pump();

    // The progress may reach the server after the stop, so the stop goes
    // again, and it too says the item was played to the end.
    expect(service.stops, [end, end]);
  });

  test('nextInQueueAsFinished reports the end of the current item', () async {
    manager = managerWith();
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'episode1', 'Type': 'Episode'},
      <String, dynamic>{'Id': 'episode2', 'Type': 'Episode'},
    ]);
    backend.currentDuration = end;
    backend.emitPosition(credits);

    await manager.nextInQueueAsFinished();

    expect(service.stops, [end]);
    expect(manager.queueService.currentIndex, 1);
  });

  test(
    'nextInQueueAsFinished dispatches TransportAction.nextAsFinished and leaves unrelated playItems unfinished',
    () async {
      manager = managerWith();
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'episode1', 'Type': 'Episode'},
        <String, dynamic>{'Id': 'episode2', 'Type': 'Episode'},
      ]);
      backend.currentDuration = end;
      backend.emitPosition(credits);

      final seenActions = <TransportAction>[];
      manager.setTransportInterceptor((action, {position}) async {
        seenActions.add(action);
        // Simulate a coordinator (Watch Party / Cast) that swallows next.
        return action == TransportAction.nextAsFinished;
      });

      await manager.nextInQueueAsFinished();
      expect(seenActions, [TransportAction.nextAsFinished]);
      expect(service.stops, isEmpty);

      // An unrelated item switch afterwards must still report the outgoing
      // position rather than consuming a stale finished flag.
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'episode3', 'Type': 'Episode'},
      ]);
      expect(service.stops, [credits]);
    },
  );

  test(
    'playItems with stopCurrentAsFinished reports the end of the outgoing item',
    () async {
      manager = managerWith();
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'episode1', 'Type': 'Episode'},
      ]);
      backend.currentDuration = end;
      backend.emitPosition(credits);

      final finishedItems = <dynamic>[];
      final sub = manager.finishedItemStopStream.listen(finishedItems.add);
      addTearDown(sub.cancel);

      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'episode2', 'Type': 'Episode'},
      ], stopCurrentAsFinished: true);
      expect(service.stops, [end]);
      expect(finishedItems.map((e) => e['Id']), ['episode1']);
    },
  );

  test(
    'finishedItemStopStream emits on committed finish and stays silent when intercepted',
    () async {
      manager = managerWith();
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'episode1', 'Type': 'Episode'},
        <String, dynamic>{'Id': 'episode2', 'Type': 'Episode'},
      ]);
      backend.currentDuration = end;
      backend.emitPosition(credits);

      final finishedItems = <dynamic>[];
      final sub = manager.finishedItemStopStream.listen(finishedItems.add);
      addTearDown(sub.cancel);

      manager.setTransportInterceptor((action, {position}) async {
        return action == TransportAction.nextAsFinished;
      });
      await manager.nextInQueueAsFinished();
      expect(finishedItems, isEmpty);

      manager.setTransportInterceptor(null);
      await manager.nextInQueueAsFinished();
      expect(finishedItems.map((e) => e['Id']), ['episode1']);
    },
  );
}
