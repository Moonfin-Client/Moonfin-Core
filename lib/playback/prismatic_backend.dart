import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:prismatic_texture/prismatic_texture.dart';
import 'package:server_core/server_core.dart';

import '../preference/user_preferences.dart';
import 'device_profile_builder.dart';

/// The Prismatic Engine backend, scoped to Linux SDR video that plays
/// directly, from a local file or a server.
class PrismaticBackend implements PlayerBackend, AwaitsStreamCredentials {
  PrismaticBackend(this._prefs, {PrismaticController? controller})
    : _injectedController = controller;

  final UserPreferences _prefs;
  final PrismaticController? _injectedController;

  PrismaticController? _controller;
  StreamSubscription<EngineEvent>? _events;
  Timer? _pump;
  Completer<void>? _tracksReady;

  double _rate = 1.0;
  bool _firstPresented = false;
  bool _stalled = false;
  bool _ended = false;

  /// Credentials the engine hasn't asked for yet, and a refusal waiting on
  /// some.
  HttpMediaSource? _freshSource;
  Completer<HttpMediaSource?>? _renewal;
  bool _lastPlaying = false;

  final _position = StreamController<Duration>.broadcast();
  final _duration = StreamController<Duration>.broadcast();
  final _buffer = StreamController<Duration>.broadcast();
  final _playing = StreamController<bool>.broadcast();
  final _buffering = StreamController<bool>.broadcast();
  final _completed = StreamController<bool>.broadcast();
  final _errors = StreamController<Map<String, dynamic>>.broadcast();

  /// The video texture and the picture size to lay it out at. Every video
  /// reuses the same texture id, so the size is what tells them apart.
  final ValueNotifier<({int id, Size size})?> texture = ValueNotifier(null);

  /// The picture. A texture has no size of its own, and one laid out without
  /// limits throws on every mouse move, which leaves the app deaf to clicks.
  Widget buildView({required BoxFit fit}) => ValueListenableBuilder(
    valueListenable: texture,
    builder: (context, texture, _) => texture == null
        ? const SizedBox.shrink()
        : FittedBox(
            fit: fit,
            child: SizedBox.fromSize(
              size: texture.size,
              child: Texture(textureId: texture.id),
            ),
          ),
  );

  PrismaticController get _engine {
    final controller = _controller ??= _injectedController ?? _loadNative();
    return controller;
  }

  PrismaticController _loadNative() {
    try {
      return PrismaticController.native();
    } on Object catch (error) {
      throw StateError('Prismatic Engine library unavailable: $error');
    }
  }

  /// Whether [resolution] is an SDR video file the engine can direct play.
  static bool canPlay(StreamResolutionResult resolution) =>
      refusal(resolution) == null;

  /// Why the engine leaves [resolution] to another player, in words for
  /// playback information. Null when it can play it.
  static String? refusal(StreamResolutionResult resolution) {
    if (resolution.mediaType.toLowerCase() != 'video') return 'not video';
    if (resolution.playMethod != StreamPlayMethod.directPlay) {
      return 'not direct play';
    }
    if (resolution.liveStreamId != null) return 'live stream';
    final range = resolution.videoRangeType?.toUpperCase();
    if (range != null && range != 'SDR') return 'HDR video';
    if (resolution.externalSubtitles.isNotEmpty ||
        resolution.embeddedTextSubtitles.isNotEmpty ||
        resolution.mediaStreams.any((s) => s['Type'] == 'Subtitle')) {
      return 'subtitles';
    }
    final url = resolution.streamUrl;
    if (!_isRemote(url)) return null;
    final uri = Uri.tryParse(url);
    if (uri == null) return 'unreadable address';
    if (uri.path.toLowerCase().endsWith('.m3u8')) return 'HLS stream';
    if (clientCertificateFor(uri.host) != null) return 'client certificate';
    return null;
  }

  @override
  bool canOpen(StreamResolutionResult resolution) => canPlay(resolution);

  static bool _isRemote(String url) =>
      url.startsWith('http://') || url.startsWith('https://');

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = mediaItem is Map ? mediaItem : const <String, dynamic>{};
    final url = mediaItem is String
        ? mediaItem
        : payload['url']?.toString() ?? '';
    if (url.isEmpty) return;
    _rejectUnsupportedPayload(payload);
    final engine = _engine;
    _resetSession();
    final handle = await PrismaticTexture.register();
    final width = payload['videoWidth'];
    final height = payload['videoHeight'];
    texture.value = (
      id: handle.id,
      size: width is int && height is int && width > 0 && height > 0
          ? Size(width.toDouble(), height.toDouble())
          : const Size(16, 9),
    );
    final headers = payload['headers'];
    final track = payload['audioStreamIndex'];
    engine.open(
      _isRemote(url)
          ? _httpSource(
              url,
              headers is Map ? Map<String, String>.from(headers) : const {},
            )
          : LocalMediaSource(_localPath(url)),
      videoSink: (texture: handle.texture, push: handle.push),
      start: startPosition,
      audioTrack: track is int ? track : -1,
    );
    _events = engine.events.listen(_onEvent);
    _startPump();
    _buffering.add(true);
    // The engine plays from the moment it opens unless it is told to hold.
    if (payload['autoPlay'] == false) {
      engine.pause();
    } else {
      engine.play();
    }
  }

  void _rejectUnsupportedPayload(Map<dynamic, dynamic> payload) {
    if (payload['selectedExternalSubtitleUrl'] != null) {
      throw UnsupportedError(
        "Prismatic Engine (Beta) can't play a source with an external subtitle selected.",
      );
    }
    final external = payload['externalSubtitles'];
    if (external is List && external.isNotEmpty) {
      throw UnsupportedError(
        "Prismatic Engine (Beta) can't play a source with external subtitles.",
      );
    }
    if (payload['secondarySubtitleUrl'] != null ||
        payload['secondarySubtitleTrackId'] != null) {
      throw UnsupportedError(
        "Prismatic Engine (Beta) can't play a source with a secondary subtitle.",
      );
    }
    if (payload['isLive'] == true) {
      throw UnsupportedError(
        "Prismatic Engine (Beta) can't play live streams.",
      );
    }
  }

  String _localPath(String url) {
    if (!url.startsWith('file://')) return url;
    return Uri.parse(url).toFilePath();
  }

  HttpMediaSource _httpSource(String url, Map<String, String> headers) =>
      HttpMediaSource(
        url,
        headers: headers,
        allowUntrusted: acceptsUntrustedCertificate(
          Uri.tryParse(url)?.host ?? '',
        ),
        onExpired: _renewSource,
      );

  /// Answers the engine when the server refuses the stream. The app is asked
  /// to renew the credentials unless it already handed over newer ones.
  Future<HttpMediaSource?> _renewSource() {
    final fresh = _freshSource;
    if (fresh != null) {
      _freshSource = null;
      return Future.value(fresh);
    }
    final renewal = _renewal = Completer();
    _errors.add({'event': 'credentialsRefused'});
    // The app answers either way. If it never does, this gives up well
    // before the engine's own 30 seconds.
    return renewal.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        if (identical(_renewal, renewal)) _renewal = null;
        return null;
      },
    );
  }

  void _resetSession() {
    _events?.cancel();
    _events = null;
    _tracksReady = Completer<void>();
    _firstPresented = false;
    _stalled = false;
    _ended = false;
    _freshSource = null;
    _renewal = null;
    _lastPlaying = false;
    _rate = 1.0;
  }

  void _onEvent(EngineEvent event) {
    final engine = _controller;
    switch (event.kind) {
      case EngineEventKind.opened:
        _duration.add(engine?.duration ?? Duration.zero);
        _buffer.add(Duration.zero);
        final ready = _tracksReady;
        if (ready != null && !ready.isCompleted) ready.complete();
      case EngineEventKind.firstPresented:
        _firstPresented = true;
        _buffering.add(false);
      case EngineEventKind.ended:
        _ended = true;
        _playing.add(false);
        _completed.add(true);
      case EngineEventKind.failed:
        _playing.add(false);
        final failure = MediaFailure.fromWire(event.code);
        _errors.add({
          'event': 'playerError',
          'message': failure == MediaFailure.untrusted
              ? "Prismatic Engine doesn't trust the server's certificate."
              : 'Prismatic Engine failed while playing (code ${event.code}).',
          // These two are what the app reconnects on.
          'kind': switch (failure) {
            MediaFailure.network => 'network',
            MediaFailure.expired => 'source_refused',
            _ => null,
          },
          'recoverable': false,
        });
      case EngineEventKind.outputLost:
        _errors.add({
          'event': 'playerError',
          'message':
              'Prismatic Engine lost its video output (code ${event.code}).',
          'recoverable': false,
        });
      case EngineEventKind.buffering:
        _stalled = event.code == 1;
        _buffering.add(isBuffering);
      case EngineEventKind.created ||
          EngineEventKind.cancelled ||
          EngineEventKind.seekSettled ||
          EngineEventKind.expired ||
          null:
        break;
    }
  }

  void _startPump() {
    _pump?.cancel();
    _pump = Timer.periodic(const Duration(milliseconds: 250), (_) {
      final engine = _controller;
      if (engine == null || !engine.isOpen) return;
      _position.add(engine.position);
      final playing = !engine.isPaused;
      if (playing != _lastPlaying) {
        _lastPlaying = playing;
        _playing.add(playing);
      }
    });
  }

  @override
  Future<void> resume() async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.play();
  }

  @override
  Future<void> pause() async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.pause();
  }

  @override
  Future<void> stop() async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.stop();
  }

  @override
  Future<void> seekTo(Duration position) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.seek(position);
  }

  @override
  Duration get position => _controller?.position ?? Duration.zero;

  @override
  Duration get duration => _controller?.duration ?? Duration.zero;

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying {
    final engine = _controller;
    return engine != null && engine.isOpen && !engine.isPaused;
  }

  @override
  bool get isBuffering {
    final engine = _controller;
    return engine != null &&
        engine.isOpen &&
        !_ended &&
        (!_firstPresented || _stalled);
  }

  @override
  double get playbackSpeed => _rate;

  @override
  Stream<Duration> get positionStream => _position.stream;

  @override
  Stream<Duration> get durationStream => _duration.stream;

  @override
  Stream<Duration> get bufferStream => _buffer.stream;

  @override
  Stream<bool> get playingStream => _playing.stream;

  @override
  Stream<bool> get bufferingStream => _buffering.stream;

  @override
  Stream<bool> get completedStream => _completed.stream;

  @override
  Stream<Map<String, dynamic>>? get errorStream => _errors.stream;

  @override
  bool? get playWhenReady => null;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    return DeviceProfileBuilder.build(
      maxBitrateMbps: int.tryParse(_prefs.get(UserPreferences.maxBitrate)),
      audioCapabilityProfile: _prefs.detectedAudioCapabilities,
      audioFallbackCodec: _prefs.resolveAudioFallbackCodec(),
      transcodeAudioCodecs: _prefs.resolveTranscodeAudioCodecs(),
      downmixToStereo: _prefs.get(UserPreferences.downmixToStereo),
      appliesDownmixToStereo: true,
      maxResolution: _prefs.get(UserPreferences.maxVideoResolution),
      pgsDirectPlay: false,
      assDirectPlay: false,
      supportsEmbeddedSubtitles: false,
      supportsExternalTextSubtitles: false,
      supportsExternalPgsSubtitles: false,
      supportsTtmlSubtitles: false,
      // The engine's FFmpeg build decodes AVC and HEVC from the file itself.
      supportsAvc: true,
      supportsHevc: true,
    );
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.setRate(speed);
    _rate = speed <= 0 ? 1.0 : speed;
  }

  @override
  Future<void> setAudioTrack(int index) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.selectAudioTrack(index);
  }

  @override
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {
    throw UnsupportedError(
      "Prismatic Engine (Beta) doesn't support subtitles.",
    );
  }

  @override
  Future<void> disableSubtitleTrack() async {
    // Nothing to turn off, the engine renders no subtitles.
  }

  @override
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {}

  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {}

  @override
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {}

  @override
  int? get activeSubtitleTrackIndex => null;

  @override
  Future<int?> getActiveSubtitleTrackIndexAsync() async => null;

  @override
  Future<void> waitForTracksReady() async {
    final ready = _tracksReady;
    if (ready == null) return;
    await ready.future.timeout(const Duration(seconds: 20));
  }

  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {
    if (count <= 0) return;
    throw UnsupportedError(
      "Prismatic Engine (Beta) can't surface embedded subtitle tracks.",
    );
  }

  @override
  Future<void> setVolume(double volume) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.setVolume(volume);
  }

  @override
  Future<void> setAudioDelay(double seconds) async {
    // The engine has no audio delay to apply.
  }

  @override
  double get subtitleDelaySeconds => 0;

  @override
  Future<void> setSubtitleDelay(double seconds) async {}

  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {
    throw UnsupportedError(
      "Prismatic Engine (Beta) doesn't support external subtitles.",
    );
  }

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    double? strokeScale,
    int? shadowColor,
    double? shadowOffset,
    double? shadowBlur,
    String? fontFamily,
  }) async {
    // Nothing renders subtitles to style.
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  bool get supportsRuntimeTrackSelection => true;

  @override
  bool get supportsDirectPlayAudioSwitch => true;

  @override
  bool get canRenderBitmapSubtitles => false;

  @override
  bool get demuxesEmbeddedSubtitles => false;

  @override
  bool get requiresStartupMediaReadyCheck => true;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  bool get managesAudioFocus => false;

  @override
  bool get decodesHevcOnlyFromOriginalFile => false;

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => const [];

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {}

  @override
  Future<bool> resumeLiveEdge() async => false;

  @override
  Future<bool> updateStreamCredentials(StreamCredentials credentials) async {
    final source = _httpSource(
      credentials.streamUrl,
      credentials.requestHeaders,
    );
    final renewal = _renewal;
    _renewal = null;
    if (renewal != null) {
      renewal.complete(source);
    } else {
      _freshSource = source;
    }
    return true;
  }

  @override
  void streamCredentialsUnchanged() {
    final renewal = _renewal;
    _renewal = null;
    renewal?.complete(null);
  }

  @override
  LiveSeekWindow? get liveSeekWindow => null;

  @override
  Stream<void> get tracksChangedStream => const Stream.empty();

  @override
  Duration get typicalSeekLatency => const Duration(milliseconds: 1500);

  @override
  Duration get maxSeekLatency => const Duration(seconds: 8);

  // The engine rebuilds its audio converter on every rate write.
  @override
  bool get supportsSmoothRateChange => false;

  @override
  LetterboxCropper get letterboxCropper => const UnsupportedLetterboxCropper();

  @override
  bool get supportsLetterboxCrop => letterboxCropper.isSupported;

  @override
  void dispose() {
    _pump?.cancel();
    _events?.cancel();
    _controller?.dispose();
    texture.dispose();
    for (final stream in [
      _position,
      _duration,
      _buffer,
      _playing,
      _buffering,
      _completed,
      _errors,
    ]) {
      stream.close();
    }
  }
}
