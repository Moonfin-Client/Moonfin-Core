import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

/// A backend whose position and duration the test drives.
class _TestBackend extends Fake implements PlayerBackend {
  final errors = StreamController<Map<String, dynamic>>.broadcast();
  final payloads = <Map<String, dynamic>>[];
  final positions = StreamController<Duration>.broadcast(sync: true);
  final durations = StreamController<Duration>.broadcast(sync: true);
  final List<Duration> playStarts = <Duration>[];
  final List<Duration> seeks = <Duration>[];
  bool playing = false;
  bool opensTranscodes = true;
  Duration currentPosition = Duration.zero;
  Duration currentDuration = Duration.zero;
  Completer<void>? playGate;
  Completer<void>? stopGate;

  @override
  bool canOpen(StreamResolutionResult resolution) =>
      opensTranscodes || resolution.playMethod != StreamPlayMethod.transcode;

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
  Stream<Duration> get durationStream => durations.stream;

  @override
  Stream<Duration> get bufferStream => const Stream<Duration>.empty();

  @override
  Stream<bool> get playingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get bufferingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get completedStream => const Stream<bool>.empty();

  @override
  Stream<Map<String, dynamic>>? get errorStream => errors.stream;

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
  }) => <String, dynamic>{
    'DirectPlayProfiles': [
      {'Type': 'Video', 'Container': 'mkv', 'VideoCodec': 'h264,hevc'},
    ],
    'TranscodingProfiles': [
      {'Type': 'Video', 'Container': 'ts', 'VideoCodec': 'h264,hevc'},
    ],
  };

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    payloads.add(Map<String, dynamic>.from(mediaItem as Map));
    playStarts.add(startPosition);
    currentPosition = startPosition;
    playing = payloads.last['autoPlay'] as bool? ?? true;
    final gate = playGate;
    if (gate != null) {
      playGate = null;
      await gate.future;
    }
  }

  @override
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
    currentPosition = position;
  }

  @override
  Future<void> pause() async => playing = false;

  @override
  Future<void> resume() async => playing = true;

  @override
  Future<void> stop() async {
    playing = false;
    final gate = stopGate;
    stopGate = null;
    await gate?.future;
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  Future<void> waitForTracksReady() async {}

  @override
  void dispose() => unawaited(errors.close());
}

/// Resolves session-1, session-2 and so on, and replans when [replans]
/// allows it.
class _ReplanningResolver extends MediaStreamResolver
    implements StreamReplanner {
  Completer<void>? replanGate;
  bool replans = true;
  StreamPlayMethod replannedMethod = StreamPlayMethod.transcode;
  bool refuse = false;
  // A local Silo extra has no streams, only the codec the plan names.
  bool knowsStreams = true;
  int resolves = 0;
  final List<ReplanRequest> requests = <ReplanRequest>[];
  final List<String?> replannedFrom = <String?>[];
  final List<Map<String, dynamic>?> resolveProfiles =
      <Map<String, dynamic>?>[];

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
    resolves++;
    resolveProfiles.add(deviceProfile);
    return StreamResolutionResult(
      streamUrl: 'https://example.test/session-$resolves/plan-1',
      mediaSourceId: 'source',
      playSessionId: 'session-$resolves',
      playMethod: StreamPlayMethod.directStream,
      mediaStreams: [
        if (knowsStreams) const {'Type': 'Video', 'Index': 0, 'Codec': 'hevc'},
      ],
      videoCodec: 'hevc',
    );
  }

  @override
  bool canReplan(StreamResolutionResult current) => replans;

  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) async {
    requests.add(request);
    replannedFrom.add(current.streamUrl);
    final gate = replanGate;
    replanGate = null;
    if (gate != null) await gate.future;
    if (refuse) throw StateError('session gone');
    return StreamResolutionResult(
      streamUrl: '${current.streamUrl}+${requests.length}',
      mediaSourceId: current.mediaSourceId,
      playSessionId: current.playSessionId,
      playMethod: replannedMethod,
    );
  }
}

class _TestService extends Fake implements PlayerService {
  final List<String?> stops = <String?>[];
  final List<String?> killed = <String?>[];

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
  }) async => stops.add(resolution.streamUrl);

  @override
  Future<void> closeLiveStream(String liveStreamId) async {}

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async =>
      killed.add(resolution.streamUrl);

  @override
  void dispose() {}
}

void main() {
  late _TestBackend backend;
  late _ReplanningResolver resolver;
  late _TestService service;
  late PlaybackManager manager;
  final played = <String>[];

  setUp(() {
    played.clear();
    backend = _TestBackend();
    resolver = _ReplanningResolver();
    service = _TestService();
    manager = PlaybackManager()
      ..setBackend(backend)
      ..setResolver(resolver)
      ..setPlayerService(service);
  });

  tearDown(() => manager.dispose());

  void failDecoder() => backend.errors.add(<String, dynamic>{
    'event': 'playerError',
    'recoverable': true,
    'kind': 'video_decoder_failure',
  });

  Future<void> start() async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ]);
    backend.emitPosition(const Duration(minutes: 20));
  }

  test("a replan the session backend can't open moves to one that can",
      () async {
    final other = _TestBackend();
    backend.opensTranscodes = false;
    manager.setBackendSelector(
      (resolution, current) => current.canOpen(resolution) ? current : other,
    );
    await start();
    expect(manager.backend, same(backend));

    await manager.changeBitrate(1);
    await pumpEventQueue(times: 10);

    expect(manager.backend, same(other));
    expect(other.payloads.single['url'], endsWith('+1'));
    expect(other.playStarts.single, const Duration(minutes: 20));
    expect(backend.payloads, hasLength(1));
    expect(backend.playing, isFalse);
  });

  test('decoder recovery replans as a failure and preserves a later pause',
      () async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ]);
    final gate = Completer<void>();
    resolver.replanGate = gate;
    try {
      failDecoder();
      await pumpEventQueue(times: 5);
      expect(resolver.requests, hasLength(1));
      expect(resolver.requests.single.reason, ReplanReason.failure);
      expect(resolver.requests.single.enableDirectPlay, isFalse);
      expect(resolver.requests.single.enableDirectStream, isFalse);
      expect(_directVideo(resolver.requests.single.deviceProfile), 'h264');
      await manager.pause();
      gate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.resolves, 1);
      expect(service.stops, isEmpty);
      expect(service.killed, isEmpty);
      expect(backend.payloads.last['autoPlay'], isFalse);
      expect(backend.playing, isFalse);
      expect(manager.viewerPaused, isTrue);

      // A later track change of the same item still avoids the failed codec.
      await manager.changeAudioTrack(3);
      expect(resolver.requests.last.reason, ReplanReason.trackChange);
      expect(_directVideo(resolver.requests.last.deviceProfile), 'h264');
    } finally {
      if (!gate.isCompleted) gate.complete();
    }
  });

  test('a decoder replan cannot replace a newly selected source', () async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ]);
    final gate = Completer<void>();
    resolver.replanGate = gate;
    try {
      failDecoder();
      await pumpEventQueue(times: 5);
      expect(resolver.requests, hasLength(1));
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'new-movie', 'Type': 'Movie'},
      ]);
      gate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.resolves, 2);
      expect(backend.payloads, hasLength(2));
      expect(manager.currentResolution?.streamUrl,
          'https://example.test/session-2/plan-1');
      expect(backend.playing, isTrue);
    } finally {
      if (!gate.isCompleted) gate.complete();
    }
  });

  test('a failed decoder replan cannot open the retired source', () async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ]);
    final gate = Completer<void>();
    resolver.replanGate = gate;
    try {
      failDecoder();
      await pumpEventQueue(times: 5);
      expect(resolver.requests, hasLength(1));
      await manager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'new-movie', 'Type': 'Movie'},
      ]);
      resolver.refuse = true;
      gate.complete();
      await pumpEventQueue(times: 10);

      expect(resolver.resolves, 2);
      expect(backend.payloads, hasLength(2));
      expect(manager.currentResolution?.streamUrl,
          'https://example.test/session-2/plan-1');
      expect(backend.playing, isTrue);
    } finally {
      if (!gate.isCompleted) gate.complete();
    }
  });

  test('a track change moves the session instead of ending it', () async {
    await start();
    await manager.changeAudioTrack(3);

    expect(resolver.resolves, 1);
    expect(resolver.requests.single.reason, ReplanReason.trackChange);
    expect(resolver.requests.single.audioStreamIndex, 3);
    expect(_directVideo(resolver.requests.single.deviceProfile), 'h264,hevc');
    expect(resolver.requests.single.position, const Duration(minutes: 20));
    expect(resolver.replannedFrom, ['https://example.test/session-1/plan-1']);
    expect(service.stops, isEmpty);
    expect(service.killed, isEmpty);
    expect(
      manager.currentResolution?.streamUrl,
      'https://example.test/session-1/plan-1+1',
    );
  });

  test('a second change replans from the stream the first one gave', () async {
    await start();
    await manager.changeAudioTrack(3);
    await manager.changeSubtitleTrack(5);
    expect(
      resolver.replannedFrom.last,
      'https://example.test/session-1/plan-1+1',
    );
    expect(resolver.requests.last.subtitleStreamIndex, 5);
    expect(service.stops, isEmpty);
  });

  test('a bitrate change is a quality change', () async {
    await start();
    await manager.changeBitrate(8);
    expect(resolver.requests.single.reason, ReplanReason.qualityChange);
    expect(resolver.requests.single.maxStreamingBitrate, 8000000);
    expect(service.stops, isEmpty);
  });

  test('a refused replan ends the session and resolves afresh', () async {
    await start();
    resolver.refuse = true;
    await manager.changeAudioTrack(3);
    expect(resolver.requests, hasLength(1));
    expect(resolver.resolves, 2);
    expect(service.stops, ['https://example.test/session-1/plan-1']);
    expect(
      manager.currentResolution?.streamUrl,
      'https://example.test/session-2/plan-1',
    );
  });

  test('a refused decoder-recovery replan resolves afresh without the codec',
      () async {
    await start();
    expect(_directVideo(resolver.resolveProfiles.single), 'h264,hevc');
    resolver.refuse = true;
    failDecoder();
    await pumpEventQueue(times: 10);
    expect(resolver.requests, hasLength(1));
    expect(resolver.resolves, 2);
    expect(_directVideo(resolver.resolveProfiles.last), 'h264');
    final transcoding =
        resolver.resolveProfiles.last!['TranscodingProfiles'] as List;
    expect((transcoding.single as Map)['VideoCodec'], 'h264');
  });

  test('decoder recovery drops the codec of a file with unknown streams',
      () async {
    resolver.knowsStreams = false;
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'extra', 'Type': 'Video'},
    ]);
    failDecoder();
    await pumpEventQueue(times: 10);
    expect(_directVideo(resolver.requests.single.deviceProfile), 'h264');
  });

  test('the next item offers the codec the last one vetoed again', () async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'one', 'Type': 'Episode'},
      <String, dynamic>{'Id': 'two', 'Type': 'Episode'},
    ]);
    failDecoder();
    await pumpEventQueue(times: 10);
    expect(_directVideo(resolver.requests.single.deviceProfile), 'h264');

    await manager.nextInQueue();
    await pumpEventQueue(times: 10);
    expect(_directVideo(resolver.resolveProfiles.last), 'h264,hevc');
  });

  test(
    'decoder recovery during startup does not stop the replanned session',
    () async {
      final firstPlayGate = Completer<void>();
      backend.playGate = firstPlayGate;
      final replanGate = Completer<void>();
      resolver.replanGate = replanGate;
      try {
        final initialPlay = manager.playItems(<dynamic>[
          <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
        ]);
        await pumpEventQueue(times: 5);
        expect(backend.payloads, hasLength(1));

        failDecoder();
        await pumpEventQueue(times: 5);
        expect(resolver.requests, hasLength(1));

        // The first start returns preempted while the replan is on its way.
        firstPlayGate.complete();
        await initialPlay;
        expect(service.stops, isEmpty);

        replanGate.complete();
        await pumpEventQueue(times: 10);

        expect(resolver.resolves, 1);
        expect(service.stops, isEmpty);
        expect(
          manager.currentResolution?.streamUrl,
          'https://example.test/session-1/plan-1+1',
        );
        expect(backend.playing, isTrue);
      } finally {
        if (!firstPlayGate.isCompleted) firstPlayGate.complete();
        if (!replanGate.isCompleted) replanGate.complete();
      }
    },
  );

  test(
    'a late video_decoder_failure during replan does not stop the session',
    () async {
      await start();
      final replanGate = Completer<void>();
      resolver.replanGate = replanGate;
      try {
        failDecoder();
        await pumpEventQueue(times: 5);
        expect(resolver.requests, hasLength(1));

        // The old player reports again while the replan is on its way.
        failDecoder();
        await pumpEventQueue(times: 5);
        expect(service.stops, isEmpty);

        replanGate.complete();
        await pumpEventQueue(times: 10);

        expect(service.stops, isEmpty);
        expect(
          manager.currentResolution?.streamUrl,
          'https://example.test/session-1/plan-1+1',
        );
        expect(backend.playing, isTrue);
      } finally {
        if (!replanGate.isCompleted) replanGate.complete();
      }
    },
  );

  test('a track change during startup keeps the session', () async {
    final playGate = Completer<void>();
    backend.playGate = playGate;
    final replanGate = Completer<void>();
    resolver.replanGate = replanGate;
    final started = start();
    await pumpEventQueue(times: 5);
    final change = manager.changeAudioTrack(3);
    await pumpEventQueue(times: 5);
    expect(resolver.requests.single.reason, ReplanReason.trackChange);
    playGate.complete();
    await started;
    replanGate.complete();
    await change;
    expect(service.stops, isEmpty);
    expect(resolver.resolves, 1);
  });

  test('a decoder failure while a track change opens keeps the session',
      () async {
    await start();
    resolver.replannedMethod = StreamPlayMethod.directStream;
    final playGate = Completer<void>();
    backend.playGate = playGate;
    final change = manager.changeAudioTrack(3);
    await pumpEventQueue(times: 10);
    expect(backend.payloads, hasLength(2));
    failDecoder();
    await pumpEventQueue(times: 10);
    playGate.complete();
    await change;
    await pumpEventQueue(times: 10);
    expect(resolver.requests.last.reason, ReplanReason.failure);
    expect(service.stops, isEmpty);
    expect(resolver.resolves, 1);
  });

  test('stopping before the recovery replans still stops the session',
      () async {
    await start();
    final gate = Completer<void>();
    backend.stopGate = gate;
    failDecoder();
    await pumpEventQueue(times: 5);
    final stopped = manager.stop();
    await pumpEventQueue(times: 5);
    gate.complete();
    await stopped;
    await pumpEventQueue(times: 10);
    expect(resolver.requests, isEmpty);
    expect(service.stops, ['https://example.test/session-1/plan-1']);
  });

  test('a decoder failure of the reopened source is not dropped as the old '
      'player\'s', () async {
    await start();
    final playGate = Completer<void>();
    backend.playGate = playGate;
    final change = manager.changeAudioTrack(3);
    await pumpEventQueue(times: 10);
    expect(backend.payloads, hasLength(2));
    failDecoder();
    await pumpEventQueue(times: 10);
    playGate.complete();
    await change;
    await pumpEventQueue(times: 10);
    expect(
      service.stops,
      contains('https://example.test/session-1/plan-1+1'),
    );
  });

  test('a decoder failure on a session the resolver can\'t replan drops the '
      'codec from the recovery', () async {
    resolver.replans = false;
    await start();
    failDecoder();
    await pumpEventQueue(times: 10);
    expect(resolver.requests, isEmpty);
    expect(resolver.resolves, 2);
    final profile = resolver.resolveProfiles.last!;
    expect(_directVideo(profile), 'h264');
    final transcoding = profile['TranscodingProfiles'] as List;
    expect((transcoding.single as Map)['VideoCodec'], 'h264');
  });

  test(
    'a session the resolver can\'t replan is stopped and resolved',
    () async {
      await start();
      resolver.replans = false;
      await manager.changeAudioTrack(3);
      expect(resolver.requests, isEmpty);
      expect(resolver.resolves, 2);
      expect(service.stops, ['https://example.test/session-1/plan-1']);
    },
  );
}

/// The first direct play entry's video codecs in [profile].
String? _directVideo(Map<String, dynamic>? profile) =>
    ((profile?['DirectPlayProfiles'] as List?)?.first as Map?)?['VideoCodec']
        as String?;
