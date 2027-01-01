import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:playback_core/playback_core.dart';

class _TestBackend extends Fake implements PlayerBackend {
  final _errors = StreamController<Map<String, dynamic>>.broadcast();
  final positions = StreamController<Duration>.broadcast();
  final completions = StreamController<bool>.broadcast(sync: true);
  Completer<void>? playGate;
  Completer<void>? pauseGate;
  Completer<void>? stopGate;
  Completer<void>? stopEntered;
  Completer<void>? pauseStarted;
  Completer<void>? resumeGate;
  Completer<void>? resumeStarted;
  bool applyCapturedAutoPlayAfterOpen = false;
  Completer<bool>? liveEdgeGate;
  int resumeLiveEdgeCalls = 0;
  final List<String> playedUrls = <String>[];
  final List<Duration> startPositions = <Duration>[];
  final List<Map<String, dynamic>> playedPayloads = <Map<String, dynamic>>[];
  int stopCalls = 0;
  bool playing = false;
  Duration currentPosition = Duration.zero;
  void Function(int playCount)? onPlay;
  int? throwOnPlayCount;

  @override
  Future<void> pause() async {
    playing = false;
    pauseStarted?.complete();
    final gate = pauseGate;
    if (gate != null) {
      pauseGate = null;
      await gate.future;
    }
  }

  @override
  Future<void> resume() async {
    final gate = resumeGate;
    if (gate != null) {
      resumeGate = null;
      resumeStarted?.complete();
      await gate.future;
    }
    playing = true;
  }

  @override
  Future<void> seekTo(Duration position) async => currentPosition = position;

  @override
  Duration get position => currentPosition;

  @override
  Duration get duration =>
      playing ? const Duration(minutes: 30) : Duration.zero;

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => playing;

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

  void emitCompleted([bool value = true]) => completions.add(value);

  @override
  Stream<Map<String, dynamic>>? get errorStream => _errors.stream;

  void emitError(Map<String, dynamic> event) => _errors.add(event);

  @override
  bool get supportsRuntimeTrackSelection => false;

  @override
  bool get canRenderBitmapSubtitles => false;

  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{
    'TranscodingProfiles': <Map<String, dynamic>>[
      <String, dynamic>{'Type': 'Video', 'VideoCodec': 'hevc,h264'},
    ],
  };

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = mediaItem as Map<String, dynamic>;
    playedUrls.add(payload['url'] as String);
    playedPayloads.add(Map<String, dynamic>.from(payload));
    onPlay?.call(playedUrls.length);
    if (throwOnPlayCount == playedUrls.length) {
      throw StateError('test backend play failure');
    }
    startPositions.add(startPosition);
    currentPosition = startPosition;
    playing = payload['autoPlay'] as bool? ?? true;
    // Holds the first play open so a test can land an error while the manager
    // is still waiting for media. Later plays run straight through.
    final gate = playGate;
    if (gate != null) {
      playGate = null;
      await gate.future;
      if (applyCapturedAutoPlayAfterOpen) {
        playing = payload['autoPlay'] as bool? ?? true;
      }
    }
  }

  // Runs inside stop(), standing in for a dying player's late events.
  void Function()? onStop;

  @override
  Future<void> stop() async {
    stopCalls++;
    playing = false;
    onStop?.call();
    final gate = stopGate;
    if (gate != null) {
      stopGate = null;
      stopEntered?.complete();
      await gate.future;
    }
  }

  @override
  Future<bool> resumeLiveEdge() async {
    resumeLiveEdgeCalls++;
    final gate = liveEdgeGate;
    if (gate != null) {
      liveEdgeGate = null;
      return gate.future;
    }
    return false;
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  Future<void> setRepeatMode(RepeatMode mode) async {}

  @override
  void dispose() {
    _errors.close();
    positions.close();
    completions.close();
  }
}

/// Media of a chosen length. [finish] ends it the way Media3 does with its
/// own repeat off: the clock reaches the duration, playback stops, then the
/// completion arrives.
class _ClipBackend extends _TestBackend {
  _ClipBackend(this.clip);

  final Duration clip;

  @override
  Duration get duration => clip;

  void finish({Duration? at}) {
    currentPosition = at ?? clip;
    playing = false;
    emitCompleted();
  }
}

class _TestResolver extends MediaStreamResolver {
  int calls = 0;
  Completer<void>? resolveGate;
  final List<String?> requestedMediaSourceIds = <String?>[];
  final List<int?> requestedStartTicks = <int?>[];
  final List<bool> requestedDirectPlay = <bool>[];
  final List<bool> requestedDirectStream = <bool>[];
  final List<Object?> offeredVideoCodecs = <Object?>[];
  StreamPlayMethod playMethod = StreamPlayMethod.directStream;
  bool isLocalMedia = false;
  List<Map<String, dynamic>> mediaStreams = const [];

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
    final gate = resolveGate;
    if (gate != null) {
      resolveGate = null;
      await gate.future;
    }
    requestedMediaSourceIds.add(mediaSourceId);
    requestedStartTicks.add(startTimeTicks);
    requestedDirectPlay.add(enableDirectPlay);
    requestedDirectStream.add(enableDirectStream);
    offeredVideoCodecs.add(
      deviceProfile!['TranscodingProfiles'].first['VideoCodec'],
    );
    final type = mediaItem is AggregatedItem
        ? mediaItem.type
        : (mediaItem as Map<String, dynamic>)['Type'];
    final isLive = type == 'TvChannel' || type == 'LiveTvChannel';
    return StreamResolutionResult(
      streamUrl: 'https://example.test/session-$calls',
      mediaSourceId: 'source-$calls',
      liveStreamId: isLive ? 'live-$calls' : null,
      playSessionId: 'session-$calls',
      playMethod: playMethod,
      isLocalMedia: isLocalMedia,
      mediaStreams: mediaStreams,
    );
  }
}

/// Answers each failure with the next of [playMethods].
class _ReplanningResolver extends _TestResolver implements StreamReplanner {
  _ReplanningResolver(this.playMethods);

  final List<StreamPlayMethod> playMethods;
  int replans = 0;

  @override
  bool canReplan(StreamResolutionResult current) => true;

  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) async => StreamResolutionResult(
    streamUrl: 'https://example.test/replan-$replans',
    mediaSourceId: 'source',
    playMethod: playMethods[replans++],
  );
}

class _ProgressRequest {
  _ProgressRequest(this.index, this.sessionId, this.events);

  final int index;
  final String? sessionId;
  final List<String> events;
  final Completer<void> completer = Completer<void>();

  Future<void> get future => completer.future.then((_) {
    events.add('progress:$sessionId:$index');
  });
}

class _BlockingAudioOwner extends AudioOwnable {
  final Completer<void> gate = Completer<void>();
  int calls = 0;

  @override
  AudioProducer get audioProducerId => AudioProducer.game;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    calls++;
    if (calls == 2) await gate.future;
  }
}

class _TestService implements PlayerService {
  _TestService({this.stallProgress = false});

  final bool stallProgress;
  Duration? lastStopPosition;
  final List<String> events = <String>[];
  final List<_ProgressRequest> progressRequests = <_ProgressRequest>[];
  final reportedVolumes = <(int?, bool?)>[];
  final List<StreamResolutionResult> stoppedResolutions =
      <StreamResolutionResult>[];
  final List<Duration> stoppedPositions = <Duration>[];
  final List<Duration> progressPositions = <Duration>[];
  final List<StreamResolutionResult> transcodingStops =
      <StreamResolutionResult>[];

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    events.add('start:${resolution.playSessionId}');
  }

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
    reportedVolumes.add((volumeLevel, isMuted));
    progressPositions.add(position);
    if (!stallProgress) {
      events.add('progress:${resolution.playSessionId}:immediate');
      return Future<void>.value();
    }
    final request = _ProgressRequest(
      progressRequests.length,
      resolution.playSessionId,
      events,
    );
    progressRequests.add(request);
    return request.future;
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    events.add('stop:${resolution.playSessionId}');
    lastStopPosition = position;
    stoppedResolutions.add(resolution);
    stoppedPositions.add(position);
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) async {}

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    transcodingStops.add(resolution);
  }

  @override
  void dispose() {}
}

PlaybackManager _manager(
  _TestBackend backend,
  _TestResolver resolver,
  _TestService service,
) => PlaybackManager()
  ..setBackend(backend)
  ..setResolver(resolver)
  ..setPlayerService(service);

/// Fails the way a player does, with the fault named and then a plain error.
void _failWith(_TestBackend backend, String kind) => backend
  ..emitError(<String, dynamic>{
    'event': 'playerError',
    'recoverable': true,
    'kind': kind,
    'message': 'The player gave up',
  })
  ..emitError(<String, dynamic>{
    'event': 'error',
    'message': 'The player gave up',
  });

void main() {
  for (final type in <String>['Movie', 'Episode']) {
    test(
      '$type background stop preserves queue and fresh-resolves position',
      () async {
        final backend = _TestBackend();
        final resolver = _TestResolver();
        final service = _TestService();
        final manager = _manager(backend, resolver, service);
        final item = <String, dynamic>{'Id': type, 'Type': type};

        try {
          await manager.playItems(<dynamic>[item]);
          backend.currentPosition = const Duration(seconds: 90);

          expect(await manager.stopForBackground(item), isTrue);
          expect(manager.queueService.currentItem, same(item));
          expect(service.stoppedResolutions, hasLength(1));
          expect(service.stoppedResolutions.single.playSessionId, 'session-1');

          await manager.startQueuedPlayback(
            startPosition: const Duration(seconds: 90),
            freshResolution: true,
          );

          expect(resolver.calls, 2);
          expect(resolver.requestedMediaSourceIds, <String?>[null, null]);
          expect(resolver.requestedStartTicks, <int?>[
            null,
            const Duration(seconds: 90).inMicroseconds * 10,
          ]);
          expect(backend.playedUrls, <String>[
            'https://example.test/session-1',
            'https://example.test/session-2',
          ]);
          expect(backend.startPositions.last, const Duration(seconds: 90));
        } finally {
          manager.dispose();
        }
      },
    );
  }

  test(
    'live TV cleanup targets old live/transcode ownership and starts fresh',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final service = _TestService();
      final manager = _manager(backend, resolver, service);
      final item = <String, dynamic>{
        'Id': 'live-channel',
        'Type': 'LiveTvChannel',
      };

      try {
        await manager.playItems(<dynamic>[item]);
        backend.currentPosition = const Duration(minutes: 20);
        expect(await manager.stopForBackground(item), isTrue);

        expect(service.stoppedResolutions.single.liveStreamId, 'live-1');
        expect(service.transcodingStops.single.playSessionId, 'session-1');

        await manager.startQueuedPlayback(freshResolution: true);
        expect(backend.startPositions.last, Duration.zero);
        expect(backend.playedUrls.last, 'https://example.test/session-2');
        expect(service.events, contains('start:session-2'));
      } finally {
        manager.dispose();
      }
    },
  );

  test('background ownership check cannot stop a replacement item', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final oldItem = <String, dynamic>{'Id': 'old', 'Type': 'Movie'};
    final replacement = <String, dynamic>{
      'Id': 'replacement',
      'Type': 'Episode',
    };

    try {
      await manager.playItems(<dynamic>[oldItem]);
      manager.queueService.setQueue(<dynamic>[replacement]);

      expect(await manager.stopForBackground(oldItem), isFalse);
      expect(manager.queueService.currentItem, same(replacement));
      expect(service.stoppedResolutions, isEmpty);
      expect(backend.stopCalls, isZero);
    } finally {
      manager.dispose();
    }
  });

  testWidgets(
    'pending progress is discarded on stop and late progress is followed by stop',
    (tester) async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final service = _TestService(stallProgress: true);
      final manager = _manager(backend, resolver, service);
      final item = <String, dynamic>{'Id': 'overlap', 'Type': 'Movie'};

      await manager.playItems(<dynamic>[item]);
      await tester.pump(const Duration(seconds: 10));
      expect(service.progressRequests, hasLength(1));
      manager.reportVolumeState(
        volume: 60,
        isMuted: false,
        reportImmediately: true,
      );

      expect(await manager.stopForBackground(item), isTrue);
      expect(service.events.last, 'stop:session-1');

      service.progressRequests[0].completer.complete();
      await tester.pump();
      expect(service.events.takeLast(2), <String>[
        'progress:session-1:0',
        'stop:session-1',
      ]);

      await tester.pump(const Duration(seconds: 15));
      expect(service.progressRequests, hasLength(1));
      manager.dispose();
    },
  );

  testWidgets(
    'stalled progress cannot block teardown or fresh foreground resume',
    (tester) async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final service = _TestService(stallProgress: true);
      final manager = _manager(backend, resolver, service);
      final item = <String, dynamic>{'Id': 'stalled', 'Type': 'Movie'};

      await manager.playItems(<dynamic>[item]);
      await tester.pump(const Duration(seconds: 10));
      expect(service.progressRequests, hasLength(1));

      await tester.runAsync(() async {
        expect(
          await manager
              .stopForBackground(item)
              .timeout(const Duration(milliseconds: 100)),
          isTrue,
          reason: 'teardown does not await progress',
        );

        await manager
            .startQueuedPlayback(
              startPosition: const Duration(seconds: 30),
              freshResolution: true,
            )
            .timeout(const Duration(milliseconds: 100));
      });
      expect(service.events, contains('start:session-2'));
      manager.reportVolumeState(
        volume: 60,
        isMuted: false,
        reportImmediately: true,
      );
      expect(service.progressRequests, hasLength(2));
      expect(service.progressRequests.last.sessionId, 'session-2');

      service.progressRequests[0].completer.complete();
      await tester.pump();
      expect(service.events.last, 'stop:session-1');
      expect(service.stoppedResolutions.last.playSessionId, isNot('session-2'));

      // The new session's request intentionally never completes. It neither
      // blocks local work nor produces a report requiring compensation.
      manager.dispose();
    },
  );

  testWidgets('only explicit volume changes request prompt reporting', (
    tester,
  ) async {
    final service = _TestService();
    final manager = _manager(_TestBackend(), _TestResolver(), service);
    manager.reportVolumeState(
      volume: 40,
      isMuted: false,
      reportImmediately: true,
    );
    expect(service.reportedVolumes, isEmpty);
    await manager.playItems(<dynamic>[
      {'Id': 'volume', 'Type': 'Movie'},
    ]);
    manager.reportVolumeState(volume: 41, isMuted: false);
    expect(service.reportedVolumes, isEmpty);
    manager.reportVolumeState(
      volume: 42,
      isMuted: false,
      reportImmediately: true,
    );
    expect(service.reportedVolumes, [(42, false)]);
    await tester.pump();
    await tester.pump(const Duration(seconds: 5));
    expect(service.reportedVolumes, [(42, false), (42, false)]);
    manager.dispose();
  });

  testWidgets('a boosted level reaches the server as full volume', (
    tester,
  ) async {
    final service = _TestService();
    final manager = _manager(_TestBackend(), _TestResolver(), service);
    await manager.playItems(<dynamic>[
      {'Id': 'volume', 'Type': 'Movie'},
    ]);
    manager.reportVolumeState(
      volume: 150,
      isMuted: false,
      reportImmediately: true,
    );
    expect(manager.volume, 150);
    expect(service.reportedVolumes, [(100, false)]);
    manager.dispose();
  });

  for (final fail in [false, true]) {
    testWidgets(
      'volume reports coalesce behind ${fail ? 'failed' : 'delayed'} progress',
      (tester) async {
        final service = _TestService(stallProgress: true);
        final manager = _manager(_TestBackend(), _TestResolver(), service);
        await manager.playItems(<dynamic>[
          {'Id': 'volume', 'Type': 'Movie'},
        ]);
        manager.reportVolumeState(volume: 40, isMuted: false);
        await tester.pump(const Duration(seconds: 5));
        manager.reportVolumeState(
          volume: 50,
          isMuted: false,
          reportImmediately: true,
        );
        manager.reportVolumeState(
          volume: 60,
          isMuted: false,
          reportImmediately: true,
        );
        await tester.pump(const Duration(seconds: 5));
        expect(service.reportedVolumes, [(40, false)]);
        if (fail) {
          service.progressRequests.single.completer.completeError(
            StateError('offline'),
          );
        } else {
          service.progressRequests.single.completer.complete();
        }
        await tester.pump();
        expect(service.reportedVolumes, [(40, false), (60, false)]);
        manager.reportVolumeState(
          volume: 0,
          isMuted: true,
          reportImmediately: true,
        );
        service.progressRequests.last.completer.complete();
        await tester.pump();
        expect(service.reportedVolumes, [(40, false), (60, false), (0, true)]);
        service.progressRequests.last.completer.complete();
        await tester.pump();
        expect(service.progressRequests, hasLength(3));
        expect(tester.takeException(), isNull);
        manager.dispose();
      },
    );
  }

  testWidgets('disposal discards a queued volume report', (tester) async {
    final service = _TestService(stallProgress: true);
    final manager = _manager(_TestBackend(), _TestResolver(), service);
    await manager.playItems(<dynamic>[
      {'Id': 'volume', 'Type': 'Movie'},
    ]);
    manager.reportVolumeState(
      volume: 40,
      isMuted: false,
      reportImmediately: true,
    );
    manager.reportVolumeState(
      volume: 60,
      isMuted: false,
      reportImmediately: true,
    );
    manager.dispose();
    service.progressRequests.single.completer.complete();
    await tester.pump();
    expect(service.reportedVolumes, [(40, false)]);
    expect(tester.takeException(), isNull);
  });

  test('canonical user stop still clears queue and playback state', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final item = <String, dynamic>{'Id': 'canonical', 'Type': 'Movie'};

    try {
      await manager.playItems(<dynamic>[item]);
      manager.state.setPosition(const Duration(seconds: 15));
      await manager.stop();

      expect(manager.queueService.currentItem, isNull);
      expect(manager.state.position, Duration.zero);
      expect(backend.stopCalls, 1);
      expect(service.stoppedResolutions.single.playSessionId, 'session-1');
    } finally {
      manager.dispose();
    }
  });

  test(
    'a second failure with nothing new to veto does not resolve again',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final service = _TestService();
      final manager = _manager(backend, resolver, service);
      final item = <String, dynamic>{'Id': 'audio', 'Type': 'Movie'};

      try {
        await manager.playItems(<dynamic>[item]);
        // The recovery asks for a transcode, so that is what comes back.
        resolver.playMethod = StreamPlayMethod.transcode;
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'unsupported_audio',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
        expect(resolver.requestedDirectPlay, <bool>[true, false]);

        // No codec on the stream means nothing to veto, so there is no new
        // information a third resolve could act on.
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'unsupported_audio',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
      } finally {
        manager.dispose();
      }
    },
  );

  test('unsupported audio recovers when it lands during startup', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);

    final gate = Completer<void>();
    backend.playGate = gate;

    try {
      final started = manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'startup', 'Type': 'Movie'},
      ]);
      await pumpEventQueue(times: 5);

      // An audio failure can land before the first play returns, a format the
      // decoder turns down on sight for one, so the recovery has to fire in
      // this window rather than wait on a startup that never finishes.
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_audio',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(resolver.requestedDirectPlay, <bool>[true, false]);

      // Lets the preempted startup unwind so the handoff runs too.
      gate.complete();
      await started;
      await pumpEventQueue(times: 10);
    } finally {
      if (!gate.isCompleted) {
        gate.complete();
      }
      manager.dispose();
    }
  });

  test('a container error during startup recovers once', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);

    final gate = Completer<void>();
    backend.playGate = gate;

    try {
      final started = manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'padded', 'Type': 'Movie'},
      ]);
      await pumpEventQueue(times: 5);

      // A malformed container fails in the extractor, before the first play
      // has returned, so the recovery has to fire inside that window.
      resolver.playMethod = StreamPlayMethod.transcode;
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_container',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(resolver.requestedDirectPlay, <bool>[true, false]);

      // Already transcoding, so a repeat has nowhere further to go.
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_container',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);

      gate.complete();
      await started;
      await pumpEventQueue(times: 10);
    } finally {
      if (!gate.isCompleted) {
        gate.complete();
      }
      manager.dispose();
    }
  });

  test('the veto chain runs after a transcode recovery', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()
      ..mediaStreams = <Map<String, dynamic>>[
        <String, dynamic>{'Type': 'Audio', 'Codec': 'eac3', 'IsDefault': true},
      ];
    final service = _TestService();
    final manager = _manager(backend, resolver, service);

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'chain', 'Type': 'Movie'},
      ]);

      // The server answers the transcode request with a different codec the
      // device turns out not to decode either.
      resolver
        ..playMethod = StreamPlayMethod.transcode
        ..mediaStreams = <Map<String, dynamic>>[
          <String, dynamic>{'Type': 'Audio', 'Codec': 'ac3', 'IsDefault': true},
        ];
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_audio',
      });
      await pumpEventQueue(times: 10);
      expect(resolver.calls, 2);
      expect(resolver.requestedDirectPlay, <bool>[true, false]);

      // A second codec vetoed is new information, so it earns one more
      // resolve rather than a dead stop.
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_audio',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 3);
    } finally {
      manager.dispose();
    }
  });

  test('audio offload retry does not trigger server recovery', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final item = <String, dynamic>{'Id': 'offload', 'Type': 'Movie'};

    try {
      await manager.playItems(<dynamic>[item]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_audio',
        'audioOffloadRetryTriggered': true,
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 1);
      expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));
    } finally {
      manager.dispose();
    }
  });

  test('local media audio failure is surfaced without re-resolving', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..isLocalMedia = true;
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final item = <String, dynamic>{'Id': 'local', 'Type': 'Movie'};

    try {
      await manager.playItems(<dynamic>[item]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_audio',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 1);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    } finally {
      manager.dispose();
    }
  });

  test(
    'video decoder startup failure immediately forces one server transcode',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'decoder-failure', 'Type': 'Movie'},
        ]);
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
          'decoderFailureEventId': 'initial-pair',
        });
        // The backend contract pairs the typed event with one generic event.
        backend.emitError(<String, dynamic>{
          'event': 'error',
          'decoderFailureEventId': 'initial-pair',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
        expect(resolver.requestedDirectPlay, <bool>[true, false]);
        expect(resolver.requestedDirectStream, <bool>[true, false]);
        expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));

        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
          'decoderFailureEventId': 'repeated-after-fallback',
        });
        backend.emitError(<String, dynamic>{
          'event': 'error',
          'decoderFailureEventId': 'repeated-after-fallback',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
        expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      } finally {
        manager.dispose();
      }
    },
  );

  test('direct-played decoder failure goes straight to a transcode', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..playMethod = StreamPlayMethod.directPlay;
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'direct-decoder-failure', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'direct-pair',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(resolver.requestedDirectPlay, <bool>[true, false]);
      expect(resolver.requestedDirectStream, <bool>[true, false]);
    } finally {
      manager.dispose();
    }
  });

  test('old player decoder failure during a re-resolve stop is dropped',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'bitrate-switch', 'Type': 'Movie'},
      ]);
      backend.onStop = () {
        backend.onStop = null;
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
          'decoderFailureEventId': 'dying-player',
        });
      };
      await manager.changeBitrate(null);
      await pumpEventQueue(times: 10);

      // The bitrate change's own resolve only; no decoder fallback after it.
      expect(resolver.calls, 2);
      expect(resolver.requestedDirectPlay, <bool>[true, true]);
      expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));
    } finally {
      manager.dispose();
    }
  });

  test('decoder failure does not loop an existing transcode', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..playMethod = StreamPlayMethod.transcode;
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'already-transcoded', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'transcode-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'transcode-pair',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 1);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    } finally {
      manager.dispose();
    }
  });

  test('typed-only decoder event does not suppress a later generic error',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'typed-only', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'typed-only-id',
      });
      await pumpEventQueue(times: 10);
      expect(resolver.calls, 2);

      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'unrelated-error-id',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    } finally {
      manager.dispose();
    }
  });

  test('replacement decoder failure is surfaced without a second fallback',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());
    final replacementPlayGate = Completer<void>();
    backend.onPlay = (playCount) {
      if (playCount != 2) return;
      backend.playGate = replacementPlayGate;
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'next-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'next-pair',
      });
    };

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'replacement-fails', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'replacement-initial-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'replacement-initial-pair',
      });
      await pumpEventQueue(times: 10);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      replacementPlayGate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    } finally {
      if (!replacementPlayGate.isCompleted) replacementPlayGate.complete();
      manager.dispose();
    }
  });

  test('a failed replacement play does not recursively request another route',
      () async {
    final backend = _TestBackend()..throwOnPlayCount = 2;
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'replacement-play-throws', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'throwing-replacement-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'throwing-replacement-pair',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    } finally {
      manager.dispose();
    }
  });

  test('next item keeps its initial direct-play route after decoder fallback',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'first', 'Type': 'Movie'},
        <String, dynamic>{'Id': 'healthy-next', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'replacement-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'replacement-pair',
      });
      await pumpEventQueue(times: 10);

      await manager.next();

      expect(resolver.calls, 3);
      expect(resolver.requestedDirectPlay, <bool>[true, false, true]);
      expect(resolver.requestedDirectStream, <bool>[true, false, true]);

      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'healthy-next-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'healthy-next-pair',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 4);
      expect(resolver.requestedDirectPlay, <bool>[true, false, true, false]);
      expect(resolver.requestedDirectStream, <bool>[true, false, true, false]);
    } finally {
      manager.dispose();
    }
  });

  test(
    'decoder failure on local media is surfaced without re-resolving',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver()..isLocalMedia = true;
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'local-decoder-failure', 'Type': 'Movie'},
        ]);
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
          'decoderFailureEventId': 'live-pair',
        });
        backend.emitError(<String, dynamic>{
          'event': 'error',
          'decoderFailureEventId': 'live-pair',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 1);
        expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      } finally {
        manager.dispose();
      }
    },
  );

  test(
    'decoder failure on offline media is surfaced without server resolve',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playOffline('file:///offline/movie.mkv');
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        backend.emitError(<String, dynamic>{'event': 'error'});
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 0);
        expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      } finally {
        manager.dispose();
      }
    },
  );

  test('source change while decoder fallback resolves cannot retune old item',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());
    final resolveGate = Completer<void>();

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'failed-source', 'Type': 'Movie'},
      ]);
      resolver.resolveGate = resolveGate;
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
      });
      await pumpEventQueue(times: 4);
      expect(resolver.calls, 2);

      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'new-source', 'Type': 'Movie'},
      ]);
      resolveGate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 3);
      expect(backend.playedUrls, <String>[
        'https://example.test/session-1',
        'https://example.test/session-3',
      ]);
    } finally {
      if (!resolveGate.isCompleted) resolveGate.complete();
      manager.dispose();
    }
  });

  test('a start overtaken while resolving stops at its resume point', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final resolveGate = Completer<void>();
    const resumeAt = Duration(minutes: 21, seconds: 30);

    try {
      resolver.resolveGate = resolveGate;
      final starting = manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'part-watched', 'Type': 'Episode'},
      ], startPosition: resumeAt);
      await pumpEventQueue(times: 4);
      expect(resolver.calls, 1);

      await manager.stop();
      resolveGate.complete();
      await starting;
      await pumpEventQueue(times: 10);

      expect(backend.playedUrls, isEmpty);
      expect(service.events, <String>['stop:session-1']);
      expect(service.stoppedPositions, <Duration>[resumeAt]);
    } finally {
      if (!resolveGate.isCompleted) resolveGate.complete();
      manager.dispose();
    }
  });

  group('a restart', () {
    const savedAt = Duration(minutes: 47, seconds: 12);
    const playedTo = Duration(minutes: 3);
    late Map<String, dynamic> movie;
    late _TestBackend backend;
    late _TestResolver resolver;
    late _TestService service;
    late PlaybackManager manager;

    setUp(() {
      movie = <String, dynamic>{
        'Id': 'part-watched',
        'Type': 'Movie',
        'UserData': <String, dynamic>{
          'PlaybackPositionTicks': savedAt.inMicroseconds * 10,
        },
      };
      backend = _TestBackend();
      resolver = _TestResolver();
      service = _TestService();
      manager = _manager(backend, resolver, service);
    });
    tearDown(() => manager.dispose());

    Future<void> moveTo(Duration position) async {
      backend.currentPosition = position;
      backend.positions.add(position);
      await pumpEventQueue(times: 4);
    }

    /// Stops while the stream is still being found, then lets it be found.
    Future<void> stopWhileResolving(Future<void> Function() start) async {
      final gate = resolver.resolveGate = Completer<void>();
      final starting = start();
      await pumpEventQueue(times: 10);
      backend.currentPosition = Duration.zero;
      await manager.stop();
      gate.complete();
      await starting;
      await pumpEventQueue(times: 10);
    }

    /// Stops while the player is still opening the stream.
    Future<void> stopWhileOpening({Duration? seekTo}) async {
      final gate = backend.playGate = Completer<void>();
      final starting = manager.playItems(<dynamic>[movie]);
      await pumpEventQueue(times: 10);
      expect(backend.playedUrls, hasLength(1));
      if (seekTo != null) await manager.seekTo(seekTo);
      await manager.stop();
      gate.complete();
      await starting;
      await pumpEventQueue(times: 10);
    }

    test('stopped while resolving keeps the resume point', () async {
      await stopWhileResolving(() => manager.playItems(<dynamic>[movie]));

      expect(backend.playedUrls, isEmpty);
      expect(service.stoppedPositions, <Duration>[savedAt]);
    });

    test('stopped while opening keeps the resume point', () async {
      await stopWhileOpening();

      // The stop and the overtaken start each report one.
      expect(service.stoppedPositions, isNotEmpty);
      expect(service.stoppedPositions, everyElement(savedAt));
    });

    test('stopped after a seek while opening stops at the seek', () async {
      await stopWhileOpening(seekTo: playedTo);

      expect(service.stoppedPositions, isNotEmpty);
      expect(service.stoppedPositions, everyElement(playedTo));
    });

    test('native seeks update intent and clear stale progress', () async {
      await manager.playItems(<dynamic>[movie]);
      final before = manager.playbackIntent;
      // The native transport can seek twice before the first position event.
      await manager.notifyExternalSeek(playedTo);
      expect(manager.playbackIntent.seekTarget, playedTo);
      await manager.notifyExternalSeek(Duration.zero);
      expect(manager.playbackIntent.seek, before.seek + 2);
      expect(manager.playbackIntent.seekTarget, Duration.zero);
      await manager.stop();

      expect(service.stoppedPositions, <Duration>[Duration.zero]);
    });

    test('that has played stops where it got to', () async {
      await manager.playItems(<dynamic>[movie]);
      await moveTo(playedTo);
      await manager.stop();

      expect(service.stoppedPositions, <Duration>[playedTo]);
    });

    test('that just began moving stops where the player is', () async {
      await manager.playItems(<dynamic>[movie]);
      backend.currentPosition = playedTo;
      await manager.stop();

      expect(service.stoppedPositions, <Duration>[playedTo]);
    });

    test('taken back to the start after playing stops there', () async {
      await manager.playItems(<dynamic>[movie]);
      await moveTo(playedTo);
      await manager.seekTo(Duration.zero);
      await moveTo(Duration.zero);
      await manager.stop();

      expect(service.stoppedPositions, <Duration>[Duration.zero]);
    });

    testWidgets('reports the resume point as progress until it plays', (
      tester,
    ) async {
      await manager.playItems(<dynamic>[movie]);
      await tester.pump(const Duration(seconds: 6));
      backend.currentPosition = playedTo;
      backend.positions.add(playedTo);
      await tester.pump(const Duration(seconds: 5));
      await manager.stop();

      expect(service.progressPositions, <Duration>[savedAt, playedTo]);
    });

    test('reopened before it plays keeps the resume point', () async {
      await manager.playItems(<dynamic>[movie]);
      await manager.changeBitrate(4);
      await pumpEventQueue(times: 10);
      await manager.stop();

      expect(backend.startPositions, <Duration>[Duration.zero, Duration.zero]);
      expect(service.stoppedPositions, <Duration>[savedAt, savedAt]);
    });

    test('reopened after it played stops where it got to', () async {
      await manager.playItems(<dynamic>[movie]);
      await moveTo(playedTo);
      await stopWhileResolving(() => manager.changeBitrate(4));

      expect(service.stoppedPositions, isNotEmpty);
      expect(service.stoppedPositions, everyElement(playedTo));
    });

    test('reopened at the start after it played stops there', () async {
      await manager.playItems(<dynamic>[movie]);
      await moveTo(playedTo);
      await manager.seekTo(Duration.zero);
      await moveTo(Duration.zero);
      await stopWhileResolving(() => manager.changeBitrate(4));

      expect(service.stoppedPositions, isNotEmpty);
      expect(service.stoppedPositions, everyElement(Duration.zero));
    });

    test('of a movie already played goes back to where that stopped', () async {
      await manager.playItems(<dynamic>[movie]);
      await moveTo(playedTo);
      await stopWhileResolving(() => manager.playFromQueue(0));

      expect(service.stoppedPositions, isNotEmpty);
      expect(service.stoppedPositions, everyElement(playedTo));
    });

    test('of a download leaves its own resume point alone', () async {
      resolver.isLocalMedia = true;
      await stopWhileOpening();

      expect(service.stoppedPositions, <Duration>[Duration.zero]);
    });
  });

  group('an item left and skipped again before it opens', () {
    const start = Duration.zero;
    const early = Duration(minutes: 3);
    const halfway = Duration(minutes: 15);
    const credits = Duration(minutes: 28);
    const end = Duration(minutes: 29, seconds: 58);
    const length = Duration(minutes: 30);
    const unknown = Duration.zero;
    const bookLength = Duration(hours: 5);
    const late = Duration(hours: 4, minutes: 45);

    for (final (type, saved, runtime, left, at, expected)
        in <(String, Duration, Duration, String, Duration, Duration)>[
          ('Audio', start, length, 'skipped', early, start),
          ('Audio', start, length, 'finished', early, start),
          ('Audio', start, length, 'ended', end, start),
          ('Movie', early, length, 'finished', early, start),
          ('Movie', early, unknown, 'finished', early, start),
          ('Movie', early, length, 'ended', end, start),
          ('Movie', early, length, 'skipped', credits, start),
          ('Movie', halfway, length, 'skipped', early, early),
          ('Movie', halfway, length, 'failed', early, early),
          ('Movie', start, length, 'skipped', early, early),
          ('AudioBook', early, bookLength, 'skipped', late, late),
          ('AudioBook', early, length, 'ended', end, start),
        ]) {
      test('$type of $runtime saved at $saved, $left at $at', () async {
        Map<String, dynamic> queued(String id) => <String, dynamic>{
          'Id': id,
          'Type': type,
          'RunTimeTicks': runtime.inMicroseconds * 10,
          'UserData': <String, dynamic>{
            'PlaybackPositionTicks': saved.inMicroseconds * 10,
          },
        };
        var now = DateTime(2026);
        final backend = _TestBackend();
        final resolver = _TestResolver();
        final service = _TestService();
        final manager = _manager(backend, resolver, service)
          ..clock = (() => now);
        addTearDown(manager.dispose);
        await manager.playItems(<dynamic>[queued('a'), queued('b')]);
        now = now.add(const Duration(minutes: 1));
        backend.currentPosition = at;
        backend.positions.add(at);
        await pumpEventQueue(times: 6);
        switch (left) {
          case 'finished':
            await manager.nextInQueueAsFinished();
          case 'ended':
            backend.completions.add(true);
          case 'failed':
            _failWith(backend, 'unsupported_video');
            await pumpEventQueue(times: 20);
            _failWith(backend, 'unsupported_video');
          default:
            await manager.next();
        }
        await pumpEventQueue(times: 20);
        expect(service.stoppedPositions, isNotEmpty);
        service.stoppedPositions.clear();

        final gate = resolver.resolveGate = Completer<void>();
        final back = manager.playFromQueue(0);
        await pumpEventQueue(times: 10);
        backend.currentPosition = Duration.zero;
        final on = manager.next();
        await pumpEventQueue(times: 10);
        gate.complete();
        await back;
        await on;
        await pumpEventQueue(times: 10);
        expect(service.stoppedPositions.last, expected);
      });
    }
  });

  test('a download overtaken while resolving reports no stop', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..isLocalMedia = true;
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final resolveGate = Completer<void>();

    try {
      resolver.resolveGate = resolveGate;
      final starting = manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'downloaded', 'Type': 'Movie'},
      ], startPosition: const Duration(minutes: 92));
      await pumpEventQueue(times: 4);

      await manager.stop();
      resolveGate.complete();
      await starting;
      await pumpEventQueue(times: 10);

      expect(backend.playedUrls, isEmpty);
      expect(service.events, isEmpty);
    } finally {
      if (!resolveGate.isCompleted) resolveGate.complete();
      manager.dispose();
    }
  });

  test('a resumed download stopped before it plays stops at its resume point',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..isLocalMedia = true;
    final service = _TestService();
    final manager = _manager(backend, resolver, service);
    final playGate = Completer<void>();
    const resumeAt = Duration(minutes: 30);

    try {
      backend.playGate = playGate;
      backend.onPlay = (_) => backend.currentPosition = Duration.zero;
      final starting = manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'downloaded', 'Type': 'Movie'},
      ], startPosition: resumeAt);
      await pumpEventQueue(times: 10);
      expect(backend.playedUrls, hasLength(1));
      backend.currentPosition = Duration.zero;

      await manager.stop();
      playGate.complete();
      await starting;
      await pumpEventQueue(times: 10);

      expect(service.stoppedPositions, <Duration>[resumeAt]);
    } finally {
      if (!playGate.isCompleted) playGate.complete();
      manager.dispose();
    }
  });

  test('queued decoder fallback is canceled when manual next advances source',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());
    final resolveGate = Completer<void>();

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'queued-fallback-source', 'Type': 'Movie'},
        <String, dynamic>{'Id': 'manual-next-source', 'Type': 'Movie'},
      ]);
      resolver.resolveGate = resolveGate;
      final existingReResolve = manager.changeBitrate(8);
      await pumpEventQueue(times: 4);
      expect(resolver.calls, 2);

      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'queued-decoder-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'queued-decoder-pair',
      });
      await pumpEventQueue(times: 4);

      await manager.nextInQueue();
      resolveGate.complete();
      await existingReResolve;
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 3);
      expect(backend.playedUrls, <String>[
        'https://example.test/session-1',
        'https://example.test/session-3',
      ]);
    } finally {
      if (!resolveGate.isCompleted) resolveGate.complete();
      manager.dispose();
    }
  });

  test('viewer pause during decoder fallback is preserved after resolve',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());
    final resolveGate = Completer<void>();

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'paused-source', 'Type': 'Movie'},
      ]);
      resolver.resolveGate = resolveGate;
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
      });
      await pumpEventQueue(times: 4);
      await manager.pause();
      resolveGate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 2);
      expect(backend.playing, isFalse);
      expect(manager.viewerPaused, isTrue);
    } finally {
      if (!resolveGate.isCompleted) resolveGate.complete();
      manager.dispose();
    }
  });

  test(
    'paused initial start remains paused through pre-ready decoder recovery',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final initialOpenGate = Completer<void>();
      final replacementResolveGate = Completer<void>();
      final replacementOpenGate = Completer<void>();
      final initialPlayStarted = Completer<void>();
      final replacementPlayStarted = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 1) {
          backend.playGate = initialOpenGate;
          initialPlayStarted.complete();
        } else if (playCount == 2) {
          backend.playGate = replacementOpenGate;
          replacementPlayStarted.complete();
        }
      };

      try {
        final initialStart = manager.playItems(
          <dynamic>[<String, dynamic>{'Id': 'paused-start', 'Type': 'Movie'}],
          autoPlay: false,
        );
        await initialPlayStarted.future;

        resolver.resolveGate = replacementResolveGate;
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        expect(resolver.calls, 2);

        // Let the retired initial open finish while replacement resolution is
        // still held, then release and hold the replacement backend open.
        initialOpenGate.complete();
        await initialStart;
        replacementResolveGate.complete();
        await replacementPlayStarted.future;
        expect(backend.playedPayloads.last['autoPlay'], isFalse);

        replacementOpenGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isFalse);
        expect(manager.viewerPaused, isTrue);
      } finally {
        if (!initialOpenGate.isCompleted) initialOpenGate.complete();
        if (!replacementResolveGate.isCompleted) {
          replacementResolveGate.complete();
        }
        if (!replacementOpenGate.isCompleted) replacementOpenGate.complete();
        await pumpEventQueue(times: 12);
        manager.dispose();
      }
    },
  );

  test(
    'viewer resume during paused initial recovery updates replacement intent',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final initialOpenGate = Completer<void>();
      final replacementResolveGate = Completer<void>();
      final replacementOpenGate = Completer<void>();
      final initialPlayStarted = Completer<void>();
      final replacementPlayStarted = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 1) {
          backend.playGate = initialOpenGate;
          initialPlayStarted.complete();
        } else if (playCount == 2) {
          backend.playGate = replacementOpenGate;
          replacementPlayStarted.complete();
        }
      };

      try {
        final initialStart = manager.playItems(
          <dynamic>[
            <String, dynamic>{'Id': 'resume-paused-start', 'Type': 'Movie'},
          ],
          autoPlay: false,
        );
        await initialPlayStarted.future;
        resolver.resolveGate = replacementResolveGate;
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        expect(resolver.calls, 2);

        initialOpenGate.complete();
        await initialStart;
        await manager.resume();
        replacementResolveGate.complete();
        await replacementPlayStarted.future;
        expect(backend.playedPayloads.last['autoPlay'], isTrue);

        replacementOpenGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isTrue);
        expect(manager.viewerPaused, isFalse);
      } finally {
        if (!initialOpenGate.isCompleted) initialOpenGate.complete();
        if (!replacementResolveGate.isCompleted) {
          replacementResolveGate.complete();
        }
        if (!replacementOpenGate.isCompleted) replacementOpenGate.complete();
        await pumpEventQueue(times: 12);
        manager.dispose();
      }
    },
  );

  test(
    'pause after resuming paused initial recovery wins during replacement open',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final initialOpenGate = Completer<void>();
      final replacementResolveGate = Completer<void>();
      final replacementOpenGate = Completer<void>();
      final initialPlayStarted = Completer<void>();
      final replacementPlayStarted = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 1) {
          backend.playGate = initialOpenGate;
          initialPlayStarted.complete();
        } else if (playCount == 2) {
          backend.playGate = replacementOpenGate;
          replacementPlayStarted.complete();
        }
      };

      try {
        final initialStart = manager.playItems(
          <dynamic>[
            <String, dynamic>{'Id': 'resume-pause-start', 'Type': 'Movie'},
          ],
          autoPlay: false,
        );
        await initialPlayStarted.future;
        resolver.resolveGate = replacementResolveGate;
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        expect(resolver.calls, 2);

        initialOpenGate.complete();
        await initialStart;
        await manager.resume();
        replacementResolveGate.complete();
        await replacementPlayStarted.future;
        expect(backend.playedPayloads.last['autoPlay'], isTrue);

        await manager.pause();
        replacementOpenGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isFalse);
        expect(manager.viewerPaused, isTrue);
      } finally {
        if (!initialOpenGate.isCompleted) initialOpenGate.complete();
        if (!replacementResolveGate.isCompleted) {
          replacementResolveGate.complete();
        }
        if (!replacementOpenGate.isCompleted) replacementOpenGate.complete();
        await pumpEventQueue(times: 12);
        manager.dispose();
      }
    },
  );

  test(
    'viewer pause during replacement opening is reconciled after open',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final openGate = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 2) backend.playGate = openGate;
      };

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'pause-while-opening', 'Type': 'Movie'},
        ]);
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        expect(backend.playedPayloads, hasLength(2));

        await manager.pause();
        expect(manager.viewerPaused, isTrue);
        openGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isFalse);
        expect(manager.viewerPaused, isTrue);
      } finally {
        if (!openGate.isCompleted) openGate.complete();
        manager.dispose();
      }
    },
  );

  test(
    'resume during paused decoder replacement survives captured autoplay',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final openGate = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 2) backend.playGate = openGate;
      };

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'resume-while-opening', 'Type': 'Movie'},
        ]);
        await manager.pause();
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        expect(backend.playedPayloads.last['autoPlay'], isFalse);

        await manager.resume();
        expect(manager.viewerPaused, isFalse);
        openGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isTrue);
        expect(manager.viewerPaused, isFalse);
      } finally {
        if (!openGate.isCompleted) openGate.complete();
        manager.dispose();
      }
    },
  );

  test(
    'pause during awaited resume reconciliation remains the final intent',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final openGate = Completer<void>();
      final resumeGate = Completer<void>();
      final resumeStarted = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 2) backend.playGate = openGate;
      };

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'pause-during-reconcile', 'Type': 'Movie'},
        ]);
        await manager.pause();
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        await manager.resume();
        backend
          ..resumeGate = resumeGate
          ..resumeStarted = resumeStarted;
        openGate.complete();
        await resumeStarted.future;

        await manager.pause();
        resumeGate.complete();
        await pumpEventQueue(times: 12);

        expect(backend.playing, isFalse);
        expect(manager.viewerPaused, isTrue);
      } finally {
        if (!openGate.isCompleted) openGate.complete();
        if (!resumeGate.isCompleted) resumeGate.complete();
        manager.dispose();
      }
    },
  );

  test(
    'source replacement during intent reconciliation retires old startup',
    () async {
      final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());
      final openGate = Completer<void>();
      final reconcileGate = Completer<void>();
      final reconcileStarted = Completer<void>();
      backend.onPlay = (playCount) {
        if (playCount == 2) backend.playGate = openGate;
      };

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'replaced-during-reconcile', 'Type': 'Movie'},
        ]);
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        await pumpEventQueue(times: 8);
        await manager.pause();

        backend
          ..pauseGate = reconcileGate
          ..pauseStarted = reconcileStarted;
        openGate.complete();
        await pumpEventQueue(times: 8);
        expect(reconcileStarted.isCompleted, isTrue);
        await reconcileStarted.future;

        final replacement = manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'replacement-source', 'Type': 'Movie'},
        ]);
        reconcileGate.complete();
        await replacement;
        await pumpEventQueue(times: 10);

        expect(
          backend.playedPayloads.last['url'],
          'https://example.test/session-3',
        );
        expect(manager.viewerPaused, isFalse);
        expect(backend.playing, isTrue);
      } finally {
        if (!openGate.isCompleted) openGate.complete();
        if (!reconcileGate.isCompleted) reconcileGate.complete();
        manager.dispose();
      }
    },
  );

  test('pause during audio ownership wait reaches the new backend payload',
      () async {
    final backend = _TestBackend();
    final resolver = _TestResolver();
    final manager = _manager(backend, resolver, _TestService());
    final arbiter = PlaybackArbiter();
    final blocker = _BlockingAudioOwner();
    manager.setAudioArbiter(arbiter);
    arbiter.register(blocker);

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'arbiter-pause', 'Type': 'Movie'},
      ]);
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'video_decoder_failure',
        'decoderFailureEventId': 'arbiter-pair',
      });
      backend.emitError(<String, dynamic>{
        'event': 'error',
        'decoderFailureEventId': 'arbiter-pair',
      });
      await pumpEventQueue(times: 5);
      expect(blocker.calls, 2);

      await manager.pause();
      blocker.gate.complete();
      await pumpEventQueue(times: 10);

      expect(backend.playedPayloads.last['autoPlay'], isFalse);
      expect(backend.playing, isFalse);
      expect(manager.viewerPaused, isTrue);
    } finally {
      if (!blocker.gate.isCompleted) blocker.gate.complete();
      manager.dispose();
    }
  });

  test(
    'typed decoder failure retires an in-flight generic live resume',
    () async {
      final backend = _TestBackend();
      final resumeGate = Completer<bool>();
      backend.liveEdgeGate = resumeGate;
      final resolver = _TestResolver();
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'live-decoder-failure', 'Type': 'TvChannel'},
        ]);
        backend.emitError(<String, dynamic>{'event': 'error'});
        await pumpEventQueue(times: 3);
        expect(backend.resumeLiveEdgeCalls, 1);

        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'video_decoder_failure',
        });
        backend.emitError(<String, dynamic>{'event': 'error'});
        await pumpEventQueue(times: 10);
        resumeGate.complete(true);
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
        expect(resolver.requestedDirectPlay, <bool>[true, false]);
        expect(backend.resumeLiveEdgeCalls, 1);
      } finally {
        if (!resumeGate.isCompleted) resumeGate.complete(false);
        manager.dispose();
      }
    },
  );

  test('a transcode that can\'t show the video stops', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..playMethod = StreamPlayMethod.transcode;
    final service = _TestService();
    final manager = _manager(backend, resolver, service);

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'vc1', 'Type': 'Movie'},
      ]);
      final stopsBefore = backend.stopCalls;
      backend.emitError(<String, dynamic>{
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_video',
        'message': 'The stream has no video track the player can read',
      });
      await pumpEventQueue(times: 10);

      expect(resolver.calls, 1);
      expect(backend.stopCalls, greaterThan(stopsBefore));
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
      expect(manager.bringupState.error, unsupportedVideoError);
    } finally {
      manager.dispose();
    }
  });

  for (final (kind, error) in const [
    ('unsupported_video', unsupportedVideoError),
    ('unsupported_container', 'The player gave up'),
    ('unsupported_audio', 'The player gave up'),
  ]) {
    test('$kind stops when the server hands back a direct play', () async {
      final backend = _TestBackend();
      final resolver = _TestResolver()
        ..playMethod = StreamPlayMethod.directPlay;
      final log = <String>[];
      final manager = _manager(backend, resolver, _TestService())
        ..setDiagnosticLogger(log.add);
      final failures = <String?>[];
      final states = manager.bringupStateStream.listen((state) {
        if (state.phase == PlaybackBringupPhase.failed) {
          failures.add(state.error);
        }
      });

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'no-transcode', 'Type': 'Movie'},
        ]);
        _failWith(backend, kind);
        await pumpEventQueue(times: 10);
        expect(resolver.requestedDirectPlay, <bool>[true, false]);
        expect(resolver.requestedDirectStream, <bool>[true, false]);
        expect(failures, isEmpty);

        _failWith(backend, kind);
        await pumpEventQueue(times: 10);
        expect(resolver.calls, 2);
        expect(failures, <String>[error]);
        expect(
          log.where((line) => line.startsWith('Re-resolving for ')).single,
          contains('${kind.replaceAll('_', '-')}-recovery'),
        );
      } finally {
        await states.cancel();
        manager.dispose();
      }
    });

    test('$kind gets a new try once the viewer changes quality', () async {
      final backend = _TestBackend();
      final resolver = _TestResolver()
        ..playMethod = StreamPlayMethod.directPlay;
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'quality', 'Type': 'Movie'},
        ]);
        _failWith(backend, kind);
        await pumpEventQueue(times: 10);
        await manager.changeBitrate(null);
        await pumpEventQueue(times: 10);
        _failWith(backend, kind);
        await pumpEventQueue(times: 10);

        expect(resolver.requestedDirectPlay, <bool>[true, false, true, false]);
      } finally {
        manager.dispose();
      }
    });

    test('$kind keeps going while the server can replan', () async {
      final backend = _TestBackend();
      final resolver = _ReplanningResolver([
        StreamPlayMethod.directStream,
        StreamPlayMethod.transcode,
      ])..playMethod = StreamPlayMethod.directPlay;
      final manager = _manager(backend, resolver, _TestService());

      try {
        await manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'replanned', 'Type': 'Movie'},
        ]);
        _failWith(backend, kind);
        await pumpEventQueue(times: 10);
        _failWith(backend, kind);
        await pumpEventQueue(times: 10);

        expect(resolver.replans, 2);
        expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));
      } finally {
        manager.dispose();
      }
    });
  }

  test('a channel that failed twice is tuned afresh', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()..playMethod = StreamPlayMethod.directPlay;
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'channel', 'Type': 'TvChannel'},
      ]);
      _failWith(backend, 'unsupported_container');
      await pumpEventQueue(times: 10);
      _failWith(backend, 'unsupported_container');
      await pumpEventQueue(times: 10);
      expect(resolver.requestedDirectPlay, <bool>[true, false, true]);

      _failWith(backend, 'unsupported_container');
      await pumpEventQueue(times: 10);
      expect(resolver.requestedDirectPlay, <bool>[true, false, true, false]);
    } finally {
      manager.dispose();
    }
  });

  test('an unsupported video takes its codec off the next request', () async {
    final backend = _TestBackend();
    final resolver = _TestResolver()
      ..mediaStreams = <Map<String, dynamic>>[
        <String, dynamic>{'Type': 'Video', 'Codec': 'hevc'},
      ];
    final manager = _manager(backend, resolver, _TestService());

    try {
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'hevc', 'Type': 'Movie'},
      ]);
      _failWith(backend, 'unsupported_video');
      await pumpEventQueue(times: 10);

      expect(resolver.offeredVideoCodecs, <String>['hevc,h264', 'h264']);
    } finally {
      manager.dispose();
    }
  });

  test(
    'already-transcoded audio is retried after vetoing its selected codec',
    () async {
      final backend = _TestBackend();
      final resolver = _TestResolver()
        ..playMethod = StreamPlayMethod.transcode
        ..mediaStreams = <Map<String, dynamic>>[
          <String, dynamic>{
            'Type': 'Audio',
            'Codec': 'eac3',
            'IsDefault': true,
          },
        ];
      final service = _TestService();
      final manager = _manager(backend, resolver, service);
      final item = <String, dynamic>{'Id': 'transcoded', 'Type': 'Movie'};

      try {
        await manager.playItems(<dynamic>[item]);
        backend.emitError(<String, dynamic>{
          'event': 'playerError',
          'recoverable': true,
          'kind': 'unsupported_audio',
        });
        await pumpEventQueue(times: 10);

        expect(resolver.calls, 2);
        expect(resolver.requestedDirectPlay, <bool>[true, false]);
      } finally {
        manager.dispose();
      }
    },
  );

  group('completion shortly after playback starts', () {
    Future<(PlaybackManager, _ClipBackend, List<void>)> start(
      Duration clip,
      RepeatMode repeat, {
      int startIndex = 0,
      Duration startedAgo = const Duration(seconds: 4),
      _TestService? service,
    }) async {
      final backend = _ClipBackend(clip);
      final manager = _manager(
        backend,
        _TestResolver(),
        service ?? _TestService(),
      );
      addTearDown(manager.dispose);
      var now = DateTime.utc(2026, 12, 9);
      manager.clock = () => now;
      await manager.playItems([
        {'Id': 'a', 'Type': 'Episode'},
        {'Id': 'b', 'Type': 'Episode'},
      ], startIndex: startIndex);
      while (manager.queueService.repeatMode != repeat) {
        manager.toggleRepeat();
      }
      manager.autoAdvanceEnabled = false;
      final ended = <void>[];
      final subscription = manager.sessionEndedStream.listen(ended.add);
      addTearDown(subscription.cancel);
      manager.state.setDuration(clip);
      now = now.add(startedAgo);
      return (manager, backend, ended);
    }

    const short = Duration(seconds: 4);

    test(
      'the real end of a short video restarts it under repeat one',
      () async {
        final (manager, backend, ended) = await start(
          short,
          RepeatMode.repeatOne,
        );
        final occurrence = manager.queueService.currentOccurrenceIdentity;

        backend.finish();
        await pumpEventQueue();

        expect(backend.playedUrls, hasLength(2));
        expect(backend.startPositions.last, Duration.zero);
        expect(
          manager.queueService.currentOccurrenceIdentity,
          same(occurrence),
        );
        expect(ended, isEmpty);
      },
    );

    for (final (from, to) in [(0, 1), (1, 0)]) {
      test(
        'the real end of a short video moves repeat all $from to $to',
        () async {
          final (manager, backend, ended) = await start(
            short,
            RepeatMode.repeatAll,
            startIndex: from,
          );

          backend.finish();
          await pumpEventQueue();

          expect(backend.playedUrls, hasLength(2));
          expect(manager.queueService.currentIndex, to);
          expect(ended, isEmpty);
        },
      );
    }

    for (final mode in [RepeatMode.none, RepeatMode.repeatOne]) {
      test('held startup pulse cannot become EOF on release ($mode)', () async {
        final (manager, backend, ended) = await start(short, mode);
        final stops = backend.stopCalls;
        final cleared = <String>[];
        manager.onSubtitleTrackChanged = (id, index) {
          if (index == null) cleared.add(id);
        };
        manager.suppressAutoNext = true;
        backend.finish(at: const Duration(seconds: 1));
        // The playhead moves, but the backend hasn't sent another completion.
        backend.currentPosition = short;
        manager.state.setPosition(short);
        final held = manager.hasHeldPlaybackEnd;
        manager.releaseAutoNextSuppression();
        await pumpEventQueue();

        expect(backend.stopCalls, stops);
        expect(backend.playedUrls, hasLength(1));
        expect(ended, isEmpty);
        expect(held, isFalse);
        expect(cleared, isEmpty);

        // A new, genuine completion still works, even on this short clip.
        manager.suppressAutoNext = true;
        backend.finish();
        expect(manager.hasHeldPlaybackEnd, isTrue);
        manager.releaseAutoNextSuppression();
        await pumpEventQueue();
        expect(cleared, ['a']);
        expect(backend.playedUrls, hasLength(mode == RepeatMode.none ? 1 : 2));
        expect(ended, hasLength(mode == RepeatMode.none ? 1 : 0));
      });
    }

    for (final held in [false, true]) {
      test(
        'video repeat trusts EOF ahead of the position stream (held=$held)',
        () async {
          const length = Duration(minutes: 30);
          final service = _TestService();
          final (manager, backend, ended) = await start(
            length,
            RepeatMode.repeatAll,
            startedAgo: const Duration(seconds: 10),
            service: service,
          );
          manager.state.setPosition(length - const Duration(seconds: 10));
          manager.suppressAutoNext = held;
          backend.finish();
          if (held) {
            expect(manager.hasHeldPlaybackEnd, isTrue);
            expect(backend.playedUrls, hasLength(1));
            // The player clock can reset while the card is still up.
            backend.currentPosition = Duration.zero;
            manager.releaseAutoNextSuppression();
            manager.releaseAutoNextSuppression();
          }
          await pumpEventQueue();
          expect(backend.playedUrls, hasLength(2));
          expect(service.lastStopPosition, length);
          expect(manager.queueService.currentIndex, 1);
          expect(backend.startPositions.last, Duration.zero);
          expect(ended, isEmpty);
        },
      );
    }

    test('the real end of a short video closes it under repeat off', () async {
      final (manager, backend, ended) = await start(short, RepeatMode.none);

      backend.finish();
      await pumpEventQueue();

      expect(backend.playedUrls, hasLength(1));
      expect(manager.queueService.currentIndex, 0);
      expect(ended, hasLength(1));
    });

    // Within the startup window a completion counts only with at most one
    // second left and more played than left. The second rule decides for clips
    // under two seconds, where one second is most of the clip.
    for (final (clipMs, atMs, accepted) in [
      (4000, 3000, true),
      (4000, 2999, false),
      (1500, 751, true),
      (1500, 750, false),
      (800, 800, true),
      (800, 0, false),
    ]) {
      test('a ${clipMs}ms clip completing at ${atMs}ms is '
          '${accepted ? 'its end' : 'premature'}', () async {
        final (_, backend, _) = await start(
          Duration(milliseconds: clipMs),
          RepeatMode.repeatOne,
        );

        backend.finish(at: Duration(milliseconds: atMs));
        await pumpEventQueue();

        expect(backend.playedUrls, hasLength(accepted ? 2 : 1));
      });
    }

    for (final (name, clip, at) in [
      ('a long video', Duration(minutes: 30), Duration(seconds: 2)),
      ('a short video at zero', short, Duration.zero),
      ('a short video part way', short, Duration(seconds: 2)),
      (
        'a one second video barely begun',
        Duration(seconds: 1),
        Duration(milliseconds: 100),
      ),
      ('a video of unknown length', Duration.zero, Duration.zero),
    ]) {
      for (final repeat in [RepeatMode.repeatOne, RepeatMode.repeatAll]) {
        test('a premature completion of $name is ignored ($repeat)', () async {
          final (manager, backend, ended) = await start(clip, repeat);
          final stops = backend.stopCalls;

          backend.finish(at: at);
          await pumpEventQueue();

          expect(backend.playedUrls, hasLength(1));
          expect(backend.stopCalls, stops);
          expect(manager.queueService.currentIndex, 0);
          expect(ended, isEmpty);
        });
      }
    }

    test(
      'after the startup window the five second margin still applies',
      () async {
        const clip = Duration(minutes: 30);
        final (manager, backend, ended) = await start(
          clip,
          RepeatMode.repeatAll,
          startedAgo: const Duration(seconds: 10),
        );
        final position = clip - const Duration(seconds: 3);
        manager.state.setPosition(position);

        backend.finish(at: position);
        await pumpEventQueue();

        expect(backend.playedUrls, hasLength(2));
        expect(manager.queueService.currentIndex, 1);
        expect(ended, isEmpty);
      },
    );
  });

  group('video queue modes and held completion', () {
    test(
      'held EOF after restore trusts the file over a longer listing',
      () async {
        const length = Duration(minutes: 30);
        final backend = _ClipBackend(length);
        final service = _TestService();
        final manager = _manager(backend, _TestResolver(), service);
        addTearDown(manager.dispose);
        final episode = AggregatedItem(
          id: 'b',
          serverId: 'server',
          rawData: {
            'Id': 'b',
            'Type': 'Episode',
            'RunTimeTicks':
                (length + const Duration(seconds: 15)).inMicroseconds * 10,
          },
        );
        final first = {'Id': 'a', 'Type': 'Episode'};
        final last = {'Id': 'c', 'Type': 'Episode'};
        await manager.playItems([first, episode, last], startIndex: 1);
        manager.toggleShuffle();
        if (manager.queueService.peekNext != first) {
          manager.queueService.reorder(2, 1);
        }
        manager.state.setPosition(length - const Duration(seconds: 1));
        manager.suppressAutoNext = true;
        backend.finish();
        expect(manager.hasHeldPlaybackEnd, isTrue);
        backend.currentPosition = Duration.zero;
        manager.toggleShuffle();
        expect(manager.queueService.peekNext, same(last));
        manager.releaseAutoNextSuppression();
        await pumpEventQueue();
        expect(manager.queueService.currentItem, same(last));
        expect(backend.playedUrls, hasLength(2));
        expect(backend.isPlaying, isTrue);
        expect(service.lastStopPosition, length);
      },
    );

    group('held EOF after Play Next', () {
      const length = Duration(minutes: 30);
      final first = {'Id': 'a', 'Type': 'Episode'};
      final inserted = {'Id': 'c', 'Type': 'Episode'};
      late _ClipBackend backend;
      late PlaybackManager manager;

      setUp(() async {
        backend = _ClipBackend(length);
        manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        await manager.playItems([
          first,
          {'Id': 'b', 'Type': 'Episode'},
        ]);
        manager.state.setPosition(length);
        manager.suppressAutoNext = true;
        backend.finish();
      });

      void insertNext() {
        manager.queueService.insertNext(inserted);
        manager.releaseAutoNextSuppression();
      }

      for (final latePause in [false, true]) {
        test('waits for Play (late Pause: $latePause)', () async {
          if (!latePause) await manager.pause();
          insertNext();
          if (latePause) await manager.pause();
          await pumpEventQueue();
          backend.emitCompleted();
          await pumpEventQueue();
          expect(manager.viewerPaused, isTrue);
          expect(backend.isPlaying, isFalse);
          expect(backend.playedUrls, hasLength(1));
          expect(manager.queueService.currentItem, same(first));

          await manager.resume();
          await pumpEventQueue();
          expect(manager.queueService.currentItem, same(inserted));
          expect(backend.playedUrls, hasLength(2));
          expect(backend.isPlaying, isTrue);
          expect(manager.bringupState.unattendedEpisodeTransition, isFalse);
        });
      }

      test('Still Watching can release its own pause', () async {
        expect(await manager.pauseForPrompt(), isTrue);
        insertNext();
        await pumpEventQueue();
        expect(manager.queueService.currentItem, same(inserted));
        expect(backend.isPlaying, isTrue);
      });

      test('intercepted Next stays with the coordinator', () async {
        manager.setTransportInterceptor(
          (action, {position}) async => action == TransportAction.next,
        );
        insertNext();
        await pumpEventQueue();
        expect(manager.hasHeldPlaybackEnd, isFalse);
        expect(manager.queueService.currentItem, same(first));
        expect(backend.playedUrls, hasLength(1));
      });

      for (final action in ['seek', 'stop', 'replace']) {
        test('a later $action cancels the paused end', () async {
          await manager.pause();
          insertNext();
          await pumpEventQueue();
          expect(manager.hasHeldPlaybackEnd, isTrue);
          switch (action) {
            case 'seek':
              await manager.seekTo(Duration.zero);
            case 'stop':
              await manager.stop();
            case 'replace':
              await manager.playItems([first, inserted], autoPlay: false);
          }
          expect(manager.hasHeldPlaybackEnd, isFalse);
          if (action == 'stop') {
            expect(manager.queueService.items, isEmpty);
            return;
          }
          await manager.resume();
          await pumpEventQueue();
          expect(manager.queueService.currentItem, same(first));
          expect(backend.playedUrls, hasLength(action == 'seek' ? 1 : 2));
          expect(backend.isPlaying, isTrue);
        });
      }
    });

    test('queue modes keep backend progress and repeated occurrences', () async {
      final backend = _TestBackend();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      final a = {'Id': 'a', 'Type': 'Movie'};
      final b = {'Id': 'b', 'Type': 'Movie'};
      manager.queueService.setQueue([a, b, a], startIndex: 2);
      await manager.startQueuedPlayback();
      backend.currentPosition = const Duration(seconds: 13);
      manager.state.setPosition(const Duration(seconds: 13));
      final stops = backend.stopCalls;
      final opens = backend.playedUrls.length;
      final occurrence = manager.queueService.currentOccurrenceIdentity;
      expect(manager.tryToggleQueueShuffle(), isTrue);
      expect(manager.queueService.currentItem, same(a));
      expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
      expect(manager.tryToggleQueueShuffle(), isTrue);
      expect(manager.queueService.currentIndex, 2);
      for (final mode in [
        RepeatMode.repeatAll,
        RepeatMode.repeatOne,
        RepeatMode.none,
      ]) {
        expect(manager.tryToggleQueueRepeat(), isTrue);
        expect(manager.queueService.repeatMode, mode);
        expect(manager.state.repeatMode, mode);
      }
      expect(manager.state.position, const Duration(seconds: 13));
      expect(backend.stopCalls, stops);
      expect(backend.playedUrls, hasLength(opens));
    });

    test('queue modes are refused while a start or a stop owns the queue', () async {
      final backend = _TestBackend()..playGate = Completer<void>();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      final gate = backend.playGate!;
      final opened = Completer<void>();
      backend.onPlay = (_) {
        if (!opened.isCompleted) opened.complete();
      };
      final a = {'Id': 'a', 'Type': 'Movie'};
      manager.queueService.setQueue([a, {'Id': 'b', 'Type': 'Movie'}]);
      final starting = manager.startQueuedPlayback();
      await opened.future;
      expect(manager.tryToggleQueueShuffle(), isFalse);
      expect(manager.tryToggleQueueRepeat(), isFalse);
      gate.complete();
      await starting;
      final stopGate = Completer<void>();
      backend
        ..stopGate = stopGate
        ..stopEntered = Completer<void>();
      final stopping = manager.stopForBackground(a);
      await backend.stopEntered!.future;
      expect(manager.tryToggleQueueShuffle(), isFalse);
      expect(manager.tryToggleQueueRepeat(), isFalse);
      stopGate.complete();
      await stopping;
      manager.queueService.setQueue([]);
      expect(manager.tryToggleQueueRepeat(), isFalse);
      manager.queueService.setQueue([a]);
      expect(manager.tryToggleQueueShuffle(), isFalse);
    });

    test('a populated queue without a selection cannot toggle modes', () {
      final manager = _manager(_TestBackend(), _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      manager.queueService.addItems(['a', 'b']);
      expect(manager.queueService.currentOccurrenceIdentity, isNull);
      expect(manager.tryToggleQueueShuffle(), isFalse);
      expect(manager.tryToggleQueueRepeat(), isFalse);
      expect(manager.queueService.isShuffled, isFalse);
    });

    test(
      'mode changes are refused while next-season lookup is pending',
      () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 3);
        manager.clock = () => now;
        await manager.playItems([
          {'Id': 'e1', 'Type': 'Episode'},
          {'Id': 'e2', 'Type': 'Episode'},
        ], startIndex: 1);
        final next = {'Id': 'next-season', 'Type': 'Episode'};
        final entered = Completer<void>();
        final result = Completer<List<dynamic>>();
        manager.setNextSeasonItemsProvider((_, _, _) {
          entered.complete();
          return result.future;
        });
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(const Duration(minutes: 30));
        backend.emitCompleted();
        await entered.future.timeout(const Duration(seconds: 3));
        final shuffleChanged = manager.tryToggleQueueShuffle();
        final repeatChanged = manager.tryToggleQueueRepeat();
        result.complete([next]);
        await pumpEventQueue();
        expect(shuffleChanged, isFalse);
        expect(repeatChanged, isFalse);
        expect(manager.queueService.currentItem, same(next));
        expect(backend.playedUrls, hasLength(2));
      },
    );

    test(
      'a completion held for a preview is handled once when released',
      () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 3);
        manager.clock = () => now;
        await manager.playItems([
          {'Id': 'a', 'Type': 'Episode'},
          {'Id': 'b', 'Type': 'Episode'},
        ]);
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(const Duration(minutes: 30));
        manager.suppressAutoNext = true;
        backend.emitCompleted();
        await Future<void>.delayed(Duration.zero);
        expect(backend.playedUrls, hasLength(1));
        // A mode change while held leaves the entry itself unchanged.
        expect(manager.tryToggleQueueRepeat(), isTrue);
        manager.releaseAutoNextSuppression();
        manager.releaseAutoNextSuppression();
        await Future<void>.delayed(Duration.zero);
        expect(backend.playedUrls, hasLength(2));
        expect(manager.queueService.currentIndex, 1);
        manager.toggleShuffle();
        manager.releaseAutoNextSuppression();
        await pumpEventQueue();
        expect(backend.playedUrls, hasLength(2));
      },
    );

    test('a held completion keeps its too-soon classification after a late duplicate', () async {
      final backend = _TestBackend();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      var now = DateTime.utc(2026, 12, 3);
      manager.clock = () => now;
      await manager.playItems([
        {'Id': 'a'},
        {'Id': 'b'},
      ]);
      now = now.add(const Duration(seconds: 1));
      // Near enough the end to advance once the startup window has passed, but
      // not at it, so only the first event's time keeps it too soon.
      const position = Duration(minutes: 29, seconds: 57);
      manager.state.setPosition(position);
      backend.currentPosition = position;
      manager.suppressAutoNext = true;
      backend.emitCompleted();
      now = now.add(const Duration(seconds: 10));
      backend.emitCompleted();
      manager.releaseAutoNextSuppression();
      await Future<void>.delayed(Duration.zero);
      expect(backend.playedUrls, hasLength(1));
    });

    for (final invalidation in [
      'none', // positive control: nothing invalidated, so it must replay
      'cursor',
      'replacement',
      'seek',
      'native-seek',
      'reset',
      'backend',
    ]) {
      test('a held completion cannot act after $invalidation', () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 3);
        manager.clock = () => now;
        final a = {'Id': 'a', 'Type': 'Episode'};
        await manager.playItems([a, a]);
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(const Duration(minutes: 30));
        manager.suppressAutoNext = true;
        backend.emitCompleted();
        final newBackend = _TestBackend();
        int opens() => backend.playedUrls.length + newBackend.playedUrls.length;
        final before = opens();
        switch (invalidation) {
          case 'none':
            break;
          case 'cursor':
            manager.queueService.jumpTo(1);
          case 'replacement':
            manager.queueService.setQueue([a, a]);
          case 'seek':
            await manager.seekTo(Duration.zero);
          case 'native-seek':
            backend.currentPosition = Duration.zero;
            await manager.notifyExternalSeek(Duration.zero);
          case 'reset':
            backend.emitCompleted(false);
          case 'backend':
            manager.setBackend(newBackend);
        }
        expect(opens(), before, reason: 'invalidation itself must not reopen');
        manager.releaseAutoNextSuppression();
        manager.releaseAutoNextSuppression();
        if (invalidation != 'none') {
          expect(
            opens(),
            before,
            reason: 'releasing an invalid hold must not reopen',
          );
        }
        // Let any follow-up work run to completion before judging.
        for (var i = 0; i < 5; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(opens(), invalidation == 'none' ? before + 1 : before);
      });
    }

    for (final edit in [
      'insert',
      'reorder',
      'remove',
      'replace',
      'duplicate',
      'supersede',
    ]) {
      test(
        'queue selection keeps occurrence ownership during stop ($edit)',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          final a = {'Id': 'a', 'Type': 'Episode'};
          final b = {'Id': 'b', 'Type': 'Episode'};
          final c = {'Id': 'c', 'Type': 'Episode'};
          final x = {'Id': 'x', 'Type': 'Episode'};
          await manager.playItems([a, b, if (edit == 'duplicate') b else c]);
          var ended = 0;
          final subscription = manager.sessionEndedStream.listen(
            (_) => ended++,
          );
          addTearDown(subscription.cancel);
          final queue = manager.queueService;
          final expected = queue.occurrenceIdentityAt(
            edit == 'duplicate' ? 2 : 1,
          );
          final gate = Completer<void>();
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          final old = manager.playFromQueue(edit == 'duplicate' ? 2 : 1);
          await backend.stopEntered!.future;
          Future<void>? newer;
          switch (edit) {
            case 'insert':
              queue.insertNext(x);
            case 'reorder':
              queue.reorder(2, 1);
            case 'remove':
              queue.removeAt(1);
            case 'replace':
              queue.setQueue([a, b, c]);
            case 'duplicate':
              queue.reorder(2, 1);
            case 'supersede':
              newer = manager.playFromQueue(2);
          }
          gate.complete();
          await old;
          if (newer != null) await newer;
          await pumpEventQueue();
          final abandoned = edit == 'remove' || edit == 'replace';
          expect(backend.playedUrls, hasLength(abandoned ? 1 : 2));
          expect(ended, abandoned ? 1 : 0);
          if (edit == 'supersede') {
            expect(queue.currentItem, same(c));
          } else if (abandoned) {
            expect(queue.currentItem, same(a));
          } else {
            expect(queue.currentOccurrenceIdentity, same(expected));
          }
        },
      );
    }

    for (final edit in [
      'none',
      'insert',
      'reorder',
      'remove',
      'supersede',
      'seek',
      'pause',
    ]) {
      test(
        'finished advance validates its preview after stop ($edit)',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          final a = {'Id': 'a', 'Type': 'Episode'};
          final b = {'Id': 'b', 'Type': 'Episode'};
          final c = {'Id': 'c', 'Type': 'Episode'};
          await manager.playItems([a, b, c]);
          var ended = 0;
          final subscription = manager.sessionEndedStream.listen((_) => ended++);
          addTearDown(subscription.cancel);
          final queue = manager.queueService;
          final gate = Completer<void>();
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          final advance = manager.nextInQueueAsFinished(
            expectedSuccessor: queue.occurrenceIdentityAt(1),
          );
          await backend.stopEntered!.future;
          Future<void>? selection;
          switch (edit) {
            case 'insert':
              // The incoming remote Play Next handler uses this same mutation.
              queue.insertNext({'Id': 'x', 'Type': 'Episode'});
            case 'reorder':
              queue.reorder(2, 1);
            case 'remove':
              queue.removeAt(1);
            case 'supersede':
              selection = manager.playFromQueue(2);
            case 'seek':
              await manager.seekTo(Duration.zero);
            case 'pause':
              await manager.pause();
          }
          gate.complete();
          await advance;
          if (selection != null) await selection;
          await pumpEventQueue();
          final replaced = edit == 'none' || edit == 'supersede';
          expect(queue.currentItem, same(edit == 'none' ? b : replaced ? c : a));
          expect(backend.playedUrls, hasLength(replaced ? 2 : 1));
          expect(ended, replaced ? 0 : 1);
        },
      );
    }

    test(
      'an invalid queue selection does not stop or reopen playback',
      () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        await manager.playItems([
          {'Id': 'a', 'Type': 'Episode'},
        ]);
        final stops = backend.stopCalls;
        await manager.playFromQueue(-1);
        await manager.playFromQueue(1);
        expect(backend.stopCalls, stops);
        expect(backend.playedUrls, hasLength(1));
      },
    );

    test('repeat all advances and wraps with autoplay disabled', () async {
      final backend = _TestBackend();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      var now = DateTime.utc(2026, 12, 3);
      manager.clock = () => now;
      final first = {'Id': 'e1', 'Type': 'Episode'};
      final second = {'Id': 'e2', 'Type': 'Episode'};
      await manager.playItems([first, second]);
      manager.autoAdvanceEnabled = false;
      manager.toggleRepeat();
      for (final expected in [second, first]) {
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(const Duration(minutes: 30));
        backend.emitCompleted();
        await pumpEventQueue();
        expect(manager.queueService.currentItem, same(expected));
        expect(manager.queueService.repeatMode, RepeatMode.repeatAll);
        expect(backend.startPositions.last, Duration.zero);
      }
      expect(backend.playedUrls, hasLength(3));
    });

    for (final command in ['veto', 'replace', 'stop']) {
      test('pending start keeps ownership across a veto: $command', () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        final a = {'Id': 'a', 'Type': 'Episode'};
        final b = {'Id': 'b', 'Type': 'Episode'};
        final c = {'Id': 'c', 'Type': 'Episode'};
        final blocked = {'Id': 'blocked', 'Type': 'Episode'};
        manager.setContentRefusal(
          queueFilter: (item) => identical(item, blocked),
        );
        await manager.playItems([a]);
        final gate = Completer<void>();
        backend
          ..stopGate = gate
          ..stopEntered = Completer<void>();
        final starting = manager.playItems([b, blocked]);
        await backend.stopEntered!.future;
        final source = manager.playbackIntent.source;
        final entry = manager.queueService.currentOccurrenceIdentity;
        await manager.playItems([blocked], autoPlay: false);
        final retained =
            manager.playbackIntent.source == source &&
            identical(manager.queueService.currentOccurrenceIdentity, entry) &&
            !manager.viewerPaused;
        final later = switch (command) {
          'replace' => manager.playItems([c]),
          'stop' => manager.stop(userInitiated: false),
          _ => Future<void>.value(),
        };
        gate.complete();
        await Future.wait([starting, later]);
        expect(retained, isTrue);
        expect(manager.pendingStop, isNull);
        final stopped = command == 'stop';
        expect(backend.playedUrls, hasLength(stopped ? 1 : 2));
        expect(backend.isPlaying, !stopped);
        expect(manager.queueService.items, [
          if (!stopped) command == 'replace' ? c : b,
        ]);
      });
    }

    for (final (boundary, command) in [
      ('resolve', 'pause'),
      ('open', 'pause'),
      ('movie', 'pause'),
      ('resolve', 'resume'),
      ('resolve', 'stop'),
      ('resolve', 'replace'),
    ]) {
      test('unattended replay during $boundary honors $command', () async {
        final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
        final resolver = _TestResolver();
        final manager = _manager(backend, resolver, _TestService());
        addTearDown(manager.dispose);
        final episode = {
          'Id': 'a',
          'Type': boundary == 'movie' ? 'Movie' : 'Episode',
        };
        final other = {'Id': 'b', 'Type': 'Episode'};
        await manager.playItems([episode]);
        manager.toggleRepeat();
        manager.toggleRepeat();
        final entry = manager.queueService.currentOccurrenceIdentity;
        final gate = Completer<void>();
        if (boundary == 'resolve') {
          resolver.resolveGate = gate;
        } else {
          backend.playGate = gate;
        }
        final replay = manager.nextInQueueAsFinished(unattended: true);
        await pumpEventQueue();
        expect(resolver.resolveGate, isNull);
        expect(backend.playGate, isNull);
        await manager.pause();
        if (command == 'resume') await manager.resume();
        if (command == 'stop') await manager.stop(userInitiated: false);
        if (command == 'replace') await manager.playItems([other]);
        gate.complete();
        await replay;
        expect(backend.playedUrls, hasLength(command == 'stop' ? 1 : 2));
        expect(backend.isPlaying, command == 'resume' || command == 'replace');
        expect(manager.bringupState.unattendedEpisodeTransition, isFalse);
        if (command == 'stop') {
          expect(manager.queueService.items, isEmpty);
        } else if (command == 'replace') {
          expect(manager.queueService.currentItem, same(other));
        } else {
          expect(manager.queueService.currentOccurrenceIdentity, same(entry));
          expect(manager.viewerPaused, command == 'pause');
          if (command == 'pause') {
            await manager.resume();
            expect(backend.isPlaying, isTrue);
            expect(manager.viewerPaused, isFalse);
            expect(backend.playedUrls, hasLength(2));
          }
        }
      });
    }

    for (final offline in [false, true]) {
      test(
        'Stop cancels a replacement waiting on teardown (offline=$offline)',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          await manager.playItems([
            {'Id': 'a', 'Type': 'Episode'},
          ]);
          final gate = Completer<void>();
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          final starting = offline
              ? manager.playOffline('file:///offline/b')
              : manager.playItems([
                  {'Id': 'b', 'Type': 'Episode'},
                ]);
          await backend.stopEntered!.future;
          final stop = manager.stop(userInitiated: false);
          gate.complete();
          await Future.wait([starting, stop]);
          expect(backend.playedUrls, hasLength(1));
          expect(backend.isPlaying, isFalse);
          expect(manager.queueService.items, isEmpty);
          expect(manager.isOfflinePlayback, isFalse);
          expect(manager.pendingStop, isNull);
        },
      );
    }

    for (final (throws, replace) in [
      (false, true),
      (true, false),
      (true, true),
    ]) {
      test(
        'joined offline Stop settles cleanup (throws=$throws, replace=$replace)',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          var now = DateTime.utc(2026, 12, 3);
          manager.clock = () => now;
          final callbackEntered = Completer<void>();
          final callbackGate = Completer<void>();
          var cleanupCalls = 0;
          var offlineAdvances = 0;
          final failure = StateError('offline cleanup failed');
          await manager.playOffline(
            'file:///offline/a',
            queueUrls: ['file:///offline/a', 'file:///offline/b'],
            itemDuration: const Duration(minutes: 30),
            onStop: () async {
              if (++cleanupCalls == 1) callbackEntered.complete();
              await callbackGate.future;
              if (throws) throw failure;
            },
            onAutoNext: (_) async {
              offlineAdvances++;
            },
          );
          final backendGate = Completer<void>();
          backend
            ..stopGate = backendGate
            ..stopEntered = Completer<void>();
          now = now.add(const Duration(seconds: 10));
          backend.currentPosition = const Duration(minutes: 30);
          manager.state.setPosition(backend.currentPosition);
          backend.emitCompleted();
          await backend.stopEntered!.future;
          final stop = manager.stop(userInitiated: false);
          final error = stop.then<Object?>(
            (_) => null,
            onError: (Object e) => e,
          );
          backendGate.complete();
          await callbackEntered.future;
          final pending = manager.pendingStop;
          final replacement = {'Id': 'replacement', 'Type': 'Episode'};
          final start = replace ? manager.playItems([replacement]) : null;
          await pumpEventQueue();
          final callsDuringCleanup = cleanupCalls;
          final opensDuringCleanup = backend.playedUrls.length;
          callbackGate.complete();
          expect(await error, throws ? same(failure) : isNull);
          expect(pending, isNotNull);
          expect(callsDuringCleanup, 1);
          expect(opensDuringCleanup, 1);
          expect(cleanupCalls, 1);
          expect(offlineAdvances, 0);
          if (start == null) {
            expect(manager.queueService.currentItem, isNull);
            expect(backend.isPlaying, isFalse);
            return;
          }
          await start;
          expect(manager.queueService.currentItem, same(replacement));
          expect(backend.isPlaying, isTrue);
          expect(manager.viewerPaused, isFalse);
          expect(manager.isOfflinePlayback, isFalse);
          expect(backend.playedUrls, hasLength(2));
        },
      );
    }

    for (final (naturalEof, command) in [
      for (final eof in [false, true])
        for (final action in ['Stop', 'Pause', 'Seek']) (eof, action),
    ]) {
      test(
        '$command owns a blocked final Repeat One restart (EOF: $naturalEof)',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          var now = DateTime.utc(2026, 12, 3);
          manager.clock = () => now;
          await manager.playItems([
            {'Id': 'a', 'Type': 'Episode'},
            {'Id': 'b', 'Type': 'Episode'},
          ], startIndex: 1);
          manager.toggleRepeat();
          manager.toggleRepeat();
          now = now.add(const Duration(seconds: 10));
          final gate = Completer<void>();
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          Future<void>? restart;
          if (naturalEof) {
            backend.currentPosition = const Duration(minutes: 30);
            manager.state.setPosition(backend.currentPosition);
            backend.emitCompleted();
          } else {
            restart = manager.nextInQueueAsFinished();
          }
          await backend.stopEntered!.future;
          final action = switch (command) {
            'Stop' => manager.stop(),
            'Pause' => manager.pause(),
            _ => manager.seekTo(Duration.zero),
          };
          await pumpEventQueue();
          gate.complete();
          await action;
          await restart;
          await pumpEventQueue();
          expect(backend.playedUrls, hasLength(1));
          expect(backend.isPlaying, isFalse);
          if (command == 'Stop') expect(manager.queueService.items, isEmpty);
        },
      );
    }

    for (final cancel in ['seek', 'disconnect']) {
      test('coordinated Next holds EOF until $cancel', () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        await manager.playItems([
          {'Id': 'a', 'Type': 'Episode'},
          {'Id': 'b', 'Type': 'Episode'},
        ]);
        final actions = <TransportAction>[];
        manager.setTransportInterceptor((action, {position}) async {
          actions.add(action);
          return true;
        });
        manager.suppressAutoNext = true;
        await manager.nextInQueueAsFinished(
          expectedSuccessor: manager.queueService.occurrenceIdentityAt(1),
        );
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(backend.currentPosition);
        backend.emitCompleted();
        await pumpEventQueue();
        expect(actions, [TransportAction.nextAsFinished]);
        expect(manager.hasHeldPlaybackEnd, isTrue);
        if (cancel == 'disconnect') {
          manager.setTransportInterceptor(null);
        } else {
          await manager.seekTo(const Duration(minutes: 5));
        }
        expect(manager.suppressAutoNext, isFalse);
        expect(manager.hasHeldPlaybackEnd, isFalse);
        expect(backend.playedUrls, hasLength(1));
      });
    }

    for (final fromQueue in [false, true]) {
      test(
        '${fromQueue ? 'Queue pick' : 'Play Now'} supersedes a pending autoplay-off exit',
        () async {
          final backend = _TestBackend();
          final manager = _manager(backend, _TestResolver(), _TestService());
          addTearDown(manager.dispose);
          manager.autoAdvanceEnabled = false;
          final incoming = {'Id': 'b', 'Type': 'Episode'};
          await manager.playItems([
            {'Id': 'a', 'Type': 'Episode'},
            if (fromQueue) incoming,
          ]);
          var exits = 0;
          final sub = manager.sessionEndedStream.listen((_) => exits++);
          addTearDown(sub.cancel);
          final gate = Completer<void>();
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          backend.currentPosition = const Duration(minutes: 30);
          manager.state.setPosition(backend.currentPosition);
          backend.emitCompleted();
          await backend.stopEntered!.future;
          final start = fromQueue
              ? manager.playFromQueue(1)
              : manager.playItems([incoming]);
          gate.complete();
          await start;
          await pumpEventQueue();
          expect(manager.queueService.currentItem, same(incoming));
          expect(exits, 0);
          expect(backend.isPlaying, isTrue);
          expect(manager.canChangeQueueModes, isTrue);
          backend.currentPosition = const Duration(minutes: 30);
          manager.state.setPosition(backend.currentPosition);
          backend.emitCompleted();
          await pumpEventQueue();
          expect(
            exits,
            1,
            reason: 'the newly selected item must still handle EOF',
          );
        },
      );
    }

    test('Pause while Play Now joins a repeat stop survives open', () async {
      final backend = _TestBackend();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      await manager.playItems([
        {'Id': 'a', 'Type': 'Episode'},
      ]);
      manager.toggleRepeat();
      manager.toggleRepeat();
      final gate = Completer<void>();
      backend
        ..stopGate = gate
        ..stopEntered = Completer<void>();
      final replay = manager.nextInQueueAsFinished();
      await backend.stopEntered!.future;
      final incoming = {'Id': 'b', 'Type': 'Episode'};
      final start = manager.playItems([incoming]);
      await manager.pause();
      gate.complete();
      await replay;
      await start;
      expect(manager.queueService.currentItem, same(incoming));
      expect(backend.isPlaying, isFalse);
      expect(manager.viewerPaused, isTrue);
      expect(manager.bringupState.unattendedEpisodeTransition, isFalse);
    });

    for (final overlap in [false, true]) {
      test('Play Now resets queue modes (joining repeat: $overlap)', () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 17);
        manager.clock = () => now;
        manager.autoAdvanceEnabled = false;
        await manager.playItems([
          {'Id': 'a', 'Type': 'Episode'},
          {'Id': 'b', 'Type': 'Episode'},
        ]);
        manager.toggleShuffle();
        manager.toggleRepeat();
        manager.toggleRepeat();
        final gate = Completer<void>();
        if (overlap) {
          backend
            ..stopGate = gate
            ..stopEntered = Completer<void>();
          now = now.add(const Duration(seconds: 10));
          backend.currentPosition = const Duration(minutes: 30);
          manager.state.setPosition(backend.currentPosition);
          backend.emitCompleted();
          await backend.stopEntered!.future;
        }
        final incoming = {'Id': 'new', 'Type': 'Episode'};
        final start = manager.playItems([incoming]);
        gate.complete();
        await start;
        expect(manager.queueService.currentItem, same(incoming));
        expect(manager.queueService.repeatMode, RepeatMode.none);
        expect(manager.queueService.isShuffled, isFalse);
        expect(manager.state.repeatMode, RepeatMode.none);
        expect(manager.state.isShuffled, isFalse);
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(backend.currentPosition);
        backend.emitCompleted();
        await pumpEventQueue();
        expect(backend.playedUrls, hasLength(2));
        expect(backend.isPlaying, isFalse);
      });
    }

    for (final (preview, boundary, command) in [
      for (final nextUp in [false, true])
        for (final phase in ['resolve', 'open']) (nextUp, phase, 'pause'),
      (true, 'resolve', 'play'),
      (false, 'resolve', 'stop'),
      (true, 'resolve', 'replace'),
      (true, 'open', 'none'),
    ]) {
      test('manual finished start (Next Up: $preview) during $boundary '
          'honors $command', () async {
        final backend = _TestBackend()..applyCapturedAutoPlayAfterOpen = true;
        final resolver = _TestResolver();
        final manager = _manager(backend, resolver, _TestService());
        addTearDown(manager.dispose);
        final a = {'Id': 'a', 'Type': 'Episode'};
        final b = {'Id': 'b', 'Type': 'Episode'};
        final c = {'Id': 'c', 'Type': 'Episode'};
        await manager.playItems([a, if (preview) b]);
        if (!preview) {
          manager.toggleRepeat();
          manager.toggleRepeat();
        }
        final gate = Completer<void>();
        if (boundary == 'resolve') {
          resolver.resolveGate = gate;
        } else {
          backend.playGate = gate;
        }
        final start = manager.nextInQueueAsFinished(
          expectedSuccessor: manager.queueService.occurrenceIdentityAt(1),
        );
        await pumpEventQueue();
        expect(resolver.resolveGate, isNull);
        expect(backend.playGate, isNull);
        if (command != 'none') await manager.pause();
        if (command == 'play') await manager.resume();
        if (command == 'stop') await manager.stop(userInitiated: false);
        if (command == 'replace') await manager.playItems([c]);
        gate.complete();
        await start;
        expect(manager.bringupState.unattendedEpisodeTransition, isFalse);
        expect(backend.playedUrls, hasLength(command == 'stop' ? 1 : 2));
        if (command == 'stop') {
          expect(manager.queueService.items, isEmpty);
          return;
        }
        final expected = command == 'replace' ? c : (preview ? b : a);
        expect(manager.queueService.currentItem, same(expected));
        expect(backend.isPlaying, command != 'pause');
        expect(manager.viewerPaused, command == 'pause');
        if (command == 'pause') {
          await manager.resume();
          expect(backend.isPlaying, isTrue);
        }
      });
    }

    test('repeat one restarts the same entry with autoplay disabled', () async {
      final backend = _TestBackend();
      final manager = _manager(backend, _TestResolver(), _TestService());
      addTearDown(manager.dispose);
      var now = DateTime.utc(2026, 12, 3);
      manager.clock = () => now;
      await manager.playItems([
        {'Id': 'a', 'Type': 'Episode'},
        {'Id': 'b', 'Type': 'Episode'},
      ]);
      manager.toggleRepeat();
      manager.toggleRepeat();
      manager.autoAdvanceEnabled = false;
      final occurrence = manager.queueService.currentOccurrenceIdentity;
      now = now.add(const Duration(seconds: 10));
      backend.currentPosition = const Duration(minutes: 30);
      manager.state.setPosition(const Duration(minutes: 30));
      backend.emitCompleted();
      await pumpEventQueue();
      expect(backend.playedUrls, hasLength(2));
      expect(backend.startPositions.last, Duration.zero);
      expect(manager.queueService.currentIndex, 0);
      expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
      expect(manager.queueService.repeatMode, RepeatMode.repeatOne);
    });

    test(
      'finished advance on the last entry restarts it under repeat one '
      'with autoplay disabled',
      () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 3);
        manager.clock = () => now;
        await manager.playItems([
          {'Id': 'a', 'Type': 'Episode'},
          {'Id': 'b', 'Type': 'Episode'},
        ], startIndex: 1);
        manager.toggleRepeat();
        manager.toggleRepeat();
        manager.autoAdvanceEnabled = false;
        final occurrence = manager.queueService.currentOccurrenceIdentity;
        var ended = 0;
        final subscription = manager.sessionEndedStream.listen((_) => ended++);
        addTearDown(subscription.cancel);
        const duration = Duration(minutes: 30);
        manager.state.setDuration(duration);
        manager.state.setPosition(const Duration(minutes: 28));
        now = now.add(const Duration(seconds: 10));

        // The terminal outro asks for a finished advance, which restarts the
        // entry itself rather than waiting for the player to report an end.
        await manager.nextInQueueAsFinished();
        await pumpEventQueue();

        expect(ended, 0);
        expect(backend.playedUrls, hasLength(2));
        expect(backend.startPositions.last, Duration.zero);
        expect(manager.queueService.currentIndex, 1);
        expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
        expect(manager.queueService.repeatMode, RepeatMode.repeatOne);
      },
    );

    for (final repeatAll in [true, false]) {
      test('one-episode EOF without autoplay, repeat all=$repeatAll', () async {
        final backend = _TestBackend();
        final manager = _manager(backend, _TestResolver(), _TestService());
        addTearDown(manager.dispose);
        var now = DateTime.utc(2026, 12, 3);
        manager.clock = () => now;
        await manager.playItems([{'Id': 'a', 'Type': 'Episode'}]);
        final occurrence = manager.queueService.currentOccurrenceIdentity;
        manager.autoAdvanceEnabled = false;
        if (repeatAll) manager.toggleRepeat();
        var ended = 0;
        final sub = manager.sessionEndedStream.listen((_) => ended++);
        addTearDown(sub.cancel);
        now = now.add(const Duration(seconds: 10));
        backend.currentPosition = const Duration(minutes: 30);
        manager.state.setPosition(backend.currentPosition);
        backend.emitCompleted();
        await pumpEventQueue();
        expect(ended, repeatAll ? 0 : 1);
        expect(backend.playedUrls, hasLength(repeatAll ? 2 : 1));
        expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
      });
    }
  });
}

extension<T> on Iterable<T> {
  Iterable<T> takeLast(int count) => skip(length - count);
}
