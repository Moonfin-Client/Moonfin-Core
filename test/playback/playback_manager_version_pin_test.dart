import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _TestBackend extends Fake implements PlayerBackend {
  _TestBackend({this.hevcFromFileOnly = false});

  final bool hevcFromFileOnly;

  @override
  bool get decodesHevcOnlyFromOriginalFile => hevcFromFileOnly;
  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => const Duration(minutes: 30);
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

/// Records which version each resolve names and whether it pins it. HEVC
/// copied into HLS makes the player ask again for the original file, so a
/// movie is resolved twice.
class _TestResolver extends MediaStreamResolver {
  final List<(String?, bool)> asks = <(String?, bool)>[];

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
    asks.add((mediaSourceId, pinMediaSource));
    final transcode = enableTranscoding && enableDirectStream;
    return StreamResolutionResult(
      streamUrl: transcode
          ? 'https://example.test/master.m3u8'
          : 'https://example.test/stream?Static=true',
      mediaSourceId: mediaSourceId ?? 'default',
      playSessionId: 'session-${asks.length}',
      playMethod: transcode
          ? StreamPlayMethod.transcode
          : StreamPlayMethod.directPlay,
      transcodingReasons: transcode
          ? const ['AudioCodecNotSupported']
          : const [],
      mediaStreams: const <Map<String, dynamic>>[
        <String, dynamic>{'Type': 'Video', 'Index': 0, 'Codec': 'hevc'},
      ],
    );
  }
}

const _movie = <String, dynamic>{'Id': 'movie-1', 'Type': 'Movie'};
const _preroll = <String, dynamic>{'Id': 'preroll-1', 'Type': 'Trailer'};
const _next = <String, dynamic>{'Id': 'movie-2', 'Type': 'Movie'};

void main() {
  late _TestResolver resolver;
  late PlaybackManager manager;

  setUp(() {
    resolver = _TestResolver();
    manager = PlaybackManager()
      ..setBackend(_TestBackend(hevcFromFileOnly: true))
      ..setResolver(resolver);
  });

  testWidgets('a picked version stays pinned when asked again', (
    tester,
  ) async {
    await manager.playItems(
      <dynamic>[_movie],
      mediaSourceId: 'version-1',
      pinMediaSource: true,
    );
    await tester.pump();
    expect(resolver.asks, [('version-1', true), ('version-1', true)]);
    manager.dispose();
  });

  testWidgets('a version named without a pick is not pinned', (tester) async {
    await manager.playItems(<dynamic>[_movie], mediaSourceId: 'version-1');
    await tester.pump();
    expect(resolver.asks, [('version-1', false), ('version-1', false)]);
    manager.dispose();
  });

  testWidgets('an empty version is not pinned', (tester) async {
    await manager.playItems(
      <dynamic>[_movie],
      mediaSourceId: '',
      pinMediaSource: true,
    );
    await tester.pump();
    expect(resolver.asks.map((ask) => ask.$2), everyElement(isFalse));
    manager.dispose();
  });

  testWidgets('the pin stays with its item when the queue moves on', (
    tester,
  ) async {
    await manager.playItems(
      <dynamic>[_movie, _next],
      mediaSourceId: 'version-1',
      pinMediaSource: true,
    );
    await tester.pump();
    resolver.asks.clear();
    await manager.nextInQueue();
    await tester.pump();
    expect(resolver.asks, isNotEmpty);
    expect(resolver.asks.map((ask) => ask.$2), everyElement(isFalse));
    manager.dispose();
  });

  testWidgets('a pick held back for a preroll pins its item', (tester) async {
    final playing = manager.playItems(<dynamic>[_preroll, _movie]);
    manager.setPendingItemOverrides(
      itemId: 'movie-1',
      mediaSourceId: 'version-1',
      pinMediaSource: true,
    );
    await playing;
    await tester.pump();
    resolver.asks.clear();
    await manager.nextInQueue();
    await tester.pump();
    expect(resolver.asks.first, ('version-1', true));
    manager.dispose();
  });
}
