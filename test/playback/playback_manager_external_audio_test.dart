import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

// The issue #1672 file shape: the server numbers an external audio file ahead
// of the two tracks the container holds.
const _mediaStreams = <Map<String, dynamic>>[
  {'Index': 0, 'Type': 'Audio', 'IsExternal': true},
  {'Index': 1, 'Type': 'Video', 'IsExternal': false},
  {'Index': 2, 'Type': 'Audio', 'IsExternal': false, 'Codec': 'eac3'},
  {'Index': 3, 'Type': 'Audio', 'IsExternal': false, 'Codec': 'aac'},
];

// What a profile with AAC sent to the server for conversion looks like.
const _aacHeldBack = <String, dynamic>{
  'DirectPlayProfiles': [
    {'Type': 'Video', 'AudioCodec': 'ac3,eac3'},
    {'Type': 'Audio', 'AudioCodec': 'aac,ac3,eac3'},
  ],
};

class _TestBackend extends Fake implements PlayerBackend {
  final List<Map<String, dynamic>> payloads = <Map<String, dynamic>>[];
  final List<int> audioTracks = <int>[];
  final errors = StreamController<Map<String, dynamic>>.broadcast();
  Map<String, dynamic> profile = <String, dynamic>{};

  @override
  Duration get position => const Duration(seconds: 90);

  @override
  Duration get duration =>
      payloads.isEmpty ? Duration.zero : const Duration(minutes: 30);

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => true;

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
  Stream<Map<String, dynamic>>? get errorStream => errors.stream;

  @override
  bool get supportsRuntimeTrackSelection => false;

  @override
  bool get supportsDirectPlayAudioSwitch => true;

  @override
  bool get canRenderBitmapSubtitles => false;

  @override
  bool get demuxesEmbeddedSubtitles => true;

  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => profile;

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    payloads.add(mediaItem as Map<String, dynamic>);
  }

  @override
  Future<void> setAudioTrack(int index) async => audioTracks.add(index);

  @override
  Future<void> disableSubtitleTrack() async {}

  @override
  Future<void> stop() async {}

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  Future<void> waitForTracksReady() async {}

  @override
  void dispose() => errors.close();
}

class _TestResolver extends MediaStreamResolver {
  final List<int?> requestedAudio = <int?>[];
  final List<String?> requestedSources = <String?>[];
  final List<Map<String, dynamic>?> profiles = <Map<String, dynamic>?>[];
  int? serverDefaultAudio;
  StreamPlayMethod playMethod = StreamPlayMethod.directPlay;
  bool isLocalMedia = false;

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
    requestedAudio.add(audioStreamIndex);
    requestedSources.add(mediaSourceId);
    profiles.add(deviceProfile);
    return StreamResolutionResult(
      streamUrl: 'https://example.test/session-${requestedAudio.length}',
      mediaSourceId: 'movie',
      playSessionId: 'session-${requestedAudio.length}',
      playMethod: playMethod,
      isLocalMedia: isLocalMedia,
      mediaStreams: _mediaStreams,
      selectedAudioStreamIndex: serverDefaultAudio,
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

  Future<void> startPlayback({int? audioStreamIndex}) => manager.playItems(
    <dynamic>[
      <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
    ],
    audioStreamIndex: audioStreamIndex,
    audioSelectionExplicit: audioStreamIndex != null,
  );

  test('the first embedded track opens on the container first track', () async {
    await startPlayback(audioStreamIndex: 2);

    expect(backend.payloads.single['audioTrackOrdinal'], 1);
    expect(backend.audioTracks, everyElement(1));
  });

  test('switching to the second embedded track picks it in place', () async {
    await startPlayback(audioStreamIndex: 2);
    backend.audioTracks.clear();

    await manager.changeAudioTrack(3);

    expect(backend.audioTracks, isNotEmpty);
    expect(backend.audioTracks, everyElement(2));
    expect(resolver.requestedAudio, hasLength(1));
  });

  test('a track in a codec the profile no longer direct plays asks the '
      'server for it', () async {
    backend.profile = _aacHeldBack;
    await startPlayback(audioStreamIndex: 2);
    backend.audioTracks.clear();

    await manager.changeAudioTrack(3);

    expect(resolver.requestedAudio.last, 3);
    expect(backend.payloads, hasLength(2));
  });

  test('an unnamed track in a held back codec is named and '
      'asked again', () async {
    backend.profile = _aacHeldBack;
    resolver.serverDefaultAudio = 3;

    await startPlayback();

    expect(resolver.requestedAudio, <int?>[null, 3]);
    expect(resolver.requestedSources.last, 'movie');
  });

  test('an unnamed track in a codec video still plays is not '
      'asked again', () async {
    backend.profile = _aacHeldBack;
    resolver.serverDefaultAudio = 2;

    await startPlayback();

    expect(resolver.requestedAudio, <int?>[null]);
  });

  test('a named track goes again with its source when the server judged '
      'a held back default', () async {
    backend.profile = _aacHeldBack;
    resolver.serverDefaultAudio = 3;

    await startPlayback(audioStreamIndex: 2);

    expect(resolver.requestedAudio, <int?>[2, 2]);
    expect(resolver.requestedSources, <String?>[null, 'movie']);
  });

  test('switching to the external file asks the server for it', () async {
    await startPlayback(audioStreamIndex: 2);
    backend.audioTracks.clear();

    await manager.changeAudioTrack(0);

    expect(resolver.requestedAudio.last, 0);
    expect(backend.payloads, hasLength(2));
    expect(backend.audioTracks, isNot(contains(1)));
  });

  group('a track the player turns down while it plays on', () {
    late int notices;
    late List<int?> saved;
    late List<PlaybackBringupPhase> phases;

    setUp(() {
      notices = 0;
      manager.audioUnsupportedStream.listen((_) => notices++);
      saved = <int?>[];
      manager.onAudioTrackChanged = (_, index) => saved.add(index);
      phases = <PlaybackBringupPhase>[];
      manager.bringupStateStream.listen((state) => phases.add(state.phase));
    });

    // [track] is the refused one's place in the container, where the video
    // is 0 and the two audio tracks are 1 and 2.
    Future<void> turnDown({int? track}) async {
      backend.errors.add(<String, dynamic>{
        'event': 'playerError',
        'kind': 'unsupported_audio',
        'recoverable': true,
        'playsOn': true,
        'audioContainerIndex': ?track,
      });
      await pumpEventQueue();
    }

    test('is asked for again without its codec, not the one playing', () async {
      backend.profile = <String, dynamic>{
        'DirectPlayProfiles': [
          <String, dynamic>{'Type': 'Video', 'AudioCodec': 'aac,eac3'},
        ],
      };
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      expect(resolver.requestedAudio, hasLength(1));

      await turnDown();

      expect(resolver.requestedAudio, <int?>[2, 3]);
      expect(
        resolver.profiles.last!['DirectPlayProfiles'],
        <Map<String, dynamic>>[
          {'Type': 'Video', 'AudioCodec': 'eac3'},
        ],
      );
      expect(notices, 0);
    });

    test('is said to be unsupported when the file is local', () async {
      resolver.isLocalMedia = true;
      await startPlayback(audioStreamIndex: 2);
      saved.clear();
      await turnDown();

      expect(resolver.requestedAudio, hasLength(1));
      expect(notices, 1);
      expect(manager.audioStreamIndex, 2);
      expect(saved, isEmpty);
      expect(phases, isNot(contains(PlaybackBringupPhase.failed)));
    });

    test('gives the selection back to the one playing in a local '
        'file', () async {
      resolver.isLocalMedia = true;
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      saved.clear();
      await turnDown();

      expect(notices, 1);
      expect(manager.audioStreamIndex, 2);
      expect(manager.audioSelectionExplicit, isTrue);
      expect(saved, <int?>[2]);
    });

    test('changes nothing once the viewer has gone back in a local '
        'file', () async {
      resolver.isLocalMedia = true;
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      await manager.changeAudioTrack(2);
      saved.clear();
      await turnDown(track: 2);

      expect(notices, 0);
      expect(manager.audioStreamIndex, 2);
      expect(saved, isEmpty);
    });

    test("isn't asked for again once the viewer has gone back", () async {
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      await manager.changeAudioTrack(2);
      await turnDown(track: 2);

      expect(resolver.requestedAudio, <int?>[2]);
      expect(notices, 0);
      expect(manager.audioStreamIndex, 2);
    });

    test('gives the selection back when it was picked twice', () async {
      resolver.isLocalMedia = true;
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      await manager.changeAudioTrack(3);
      saved.clear();
      await turnDown(track: 2);

      expect(notices, 1);
      expect(manager.audioStreamIndex, 2);
      expect(saved, <int?>[2]);
    });

    test('saves nothing for a track the viewer never picked', () async {
      resolver
        ..isLocalMedia = true
        ..serverDefaultAudio = 2;
      await startPlayback();
      final playing = manager.audioStreamIndex;
      await manager.changeAudioTrack(3);
      saved.clear();
      await turnDown();

      expect(manager.audioStreamIndex, playing);
      expect(manager.audioSelectionExplicit, isFalse);
      expect(saved, <int?>[null]);
    });

    test('stays selected once the server has been asked for it', () async {
      await startPlayback(audioStreamIndex: 2);
      await manager.changeAudioTrack(3);
      resolver.playMethod = StreamPlayMethod.transcode;
      await turnDown();
      await turnDown();

      expect(resolver.requestedAudio, <int?>[2, 3]);
      expect(notices, 1);
      expect(manager.audioStreamIndex, 3);
    });

    test('is said to be unsupported when playing offline', () async {
      await manager.playOffline('file:///offline/movie.mkv');
      await turnDown();

      expect(resolver.requestedAudio, isEmpty);
      expect(notices, 1);
      expect(phases, isNot(contains(PlaybackBringupPhase.failed)));
    });

    test("is said to be unsupported once converting it hasn't "
        'helped', () async {
      resolver.playMethod = StreamPlayMethod.transcode;
      await startPlayback(audioStreamIndex: 2);
      await turnDown();
      expect(resolver.requestedAudio, hasLength(2));
      expect(notices, 0);

      await turnDown();
      expect(resolver.requestedAudio, hasLength(2));
      expect(notices, 1);
      expect(phases, isNot(contains(PlaybackBringupPhase.failed)));

      // A failure after that is one of its own.
      backend.errors.add(const <String, dynamic>{'event': 'error'});
      await pumpEventQueue();
      expect(phases.last, PlaybackBringupPhase.failed);
    });

    test('leaves a plain error to the one that waits for it', () async {
      resolver.playMethod = StreamPlayMethod.transcode;
      await startPlayback(audioStreamIndex: 2);
      await turnDown();
      backend.errors.add(const <String, dynamic>{
        'event': 'playerError',
        'kind': 'unsupported_audio',
        'recoverable': true,
        'audioOffloadRetryTriggered': true,
      });
      await pumpEventQueue();
      await turnDown();

      backend.errors.add(const <String, dynamic>{'event': 'error'});
      await pumpEventQueue();
      expect(phases, isNot(contains(PlaybackBringupPhase.failed)));
    });
  });
}
