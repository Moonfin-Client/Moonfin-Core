import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

const _streams = <Map<String, dynamic>>[
  <String, dynamic>{'Type': 'Video', 'Index': 0},
  <String, dynamic>{'Type': 'Audio', 'Index': 1},
  <String, dynamic>{'Type': 'Subtitle', 'Index': 2, 'Codec': 'dvdsub'},
];

const _refusal = 'Neither direct play nor conversion is available.';

class _TestBackend extends Fake implements PlayerBackend {
  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => const Duration(minutes: 45);
  @override
  Duration get buffer => Duration.zero;
  @override
  bool get isPlaying => true;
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
  Stream<bool> get completedStream => const Stream<bool>.empty();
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
  }) async {}

  @override
  Future<void> stop() async {}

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
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  void dispose() {}
}

/// A server that converts the audio but won't re-encode the video, so it
/// turns down a forced conversion and any subtitle it would have to burn in.
class _AudioOnlyServer extends MediaStreamResolver {
  final asked = <({int? subtitle, bool directStream})>[];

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
    asked.add((
      subtitle: subtitleStreamIndex,
      directStream: enableDirectStream,
    ));
    if (!enableDirectStream || (subtitleStreamIndex ?? -1) >= 0) {
      throw StateError(_refusal);
    }
    return const StreamResolutionResult(
      streamUrl: 'http://server.test/stream.m3u8',
      mediaSourceId: 'source-1',
      playSessionId: 'session-1',
      playMethod: StreamPlayMethod.transcode,
      mediaStreams: _streams,
    );
  }
}

const _movie = <String, dynamic>{
  'Id': 'm1',
  'Type': 'Movie',
  'MediaStreams': _streams,
};

// The app's selector keeps whatever the viewer picked.
PlaybackManager _manager(_AudioOnlyServer server) => PlaybackManager()
  ..setBackend(_TestBackend())
  ..setResolver(server)
  ..subtitleTrackSelector = (_, _, explicitIndex) => explicitIndex;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a subtitle the server turns down at the start is left off', () async {
    final server = _AudioOnlyServer();
    final manager = _manager(server);
    addTearDown(manager.dispose);
    final states = <PlaybackBringupState>[];
    manager.bringupStateStream.listen(states.add);

    await manager.playItems(<dynamic>[_movie], subtitleStreamIndex: 2);

    expect(server.asked.map((a) => a.subtitle), [2, -1]);
    expect(manager.subtitleStreamIndex, -1);
    expect(
      states.where((s) => s.phase == PlaybackBringupPhase.failed).single.error,
      _refusal,
    );
  });

  test('a subtitle turned down mid-play leaves the video playing', () async {
    final server = _AudioOnlyServer();
    final saved = <int?>[];
    final manager = _manager(server)
      ..onSubtitleTrackChanged = (_, index) => saved.add(index);
    addTearDown(manager.dispose);
    await manager.playItems(<dynamic>[_movie], subtitleStreamIndex: -1);
    server.asked.clear();

    await manager.changeSubtitleTrack(2);

    expect(server.asked, [
      (subtitle: 2, directStream: false),
      (subtitle: -1, directStream: true),
    ]);
    expect(manager.subtitleStreamIndex, -1);
    expect(saved, [2, null]);
    expect(manager.currentResolution?.playMethod, StreamPlayMethod.transcode);
  });
}
