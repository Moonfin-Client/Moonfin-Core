import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:prismatic_texture/prismatic_surface_view.dart';
import 'package:prismatic_texture/prismatic_texture.dart';
import 'package:server_core/server_core.dart';

import '../data/services/log_service.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'buffer_ahead.dart';
import 'hdr_composition.dart';
import 'hdr_stream_capability.dart';
import 'hdr_video_window.dart';
import 'letterbox_croppers.dart';
import 'media3_letterbox_crop.dart';
import 'media_kit_player_backend.dart';
import 'mpv_letterbox_crop.dart';
import 'playback_network_stats.dart';
import 'secondary_subtitle_position.dart';
import 'subtitle_clearance.dart';
import 'subtitle_fonts.dart';

/// The Prismatic Engine backend, for video that plays directly, from a local
/// file or a server, with its subtitles drawn onto the picture, and for music
/// and audiobooks.
class PrismaticBackend
    with SubtitleDelayState
    implements
        PlayerBackend,
        AwaitsStreamCredentials,
        CoordinatedBackend,
        SavedAudioDelay,
        SecondarySubtitleBackend,
        SecondarySubtitleAppearanceBackend,
        SubtitleLoadingBackend,
        Media3LetterboxHost,
        PlaybackNetworkStatsSource {
  PrismaticBackend(
    this._prefs,
    this._profile, {
    PrismaticController? controller,
    bool? inSurfaceView,
    bool? cropsBars,
    this._runnerWindow,
  }) : _injectedController = controller,
       _inSurfaceView = inSurfaceView ?? Platform.isAndroid,
       _cropsBars = cropsBars ?? Platform.isWindows {
    _prefs.addListener(_onPreferencesChanged);
    if (Platform.isAndroid && _androidSdk == null) {
      DeviceInfoPlugin().androidInfo
          .then((info) => _androidSdk = info.version.sdkInt)
          .ignore();
    }
  }

  /// The Android version, once known. From Android 13 on, the engine plays
  /// Dolby Vision profile 5 through the device's plain decoder.
  static int? _androidSdk;

  /// Writes the engine's log lines into the diagnostic log on Android, where
  /// the surface view gets them once it's up.
  static StreamSubscription<String>? _engineLog;

  /// Windows only: the runner's window behind the app's own, where the picture
  /// goes. The engine has it for as long as [underlay] is set.
  final HdrVideoWindow? _runnerWindow;

  final UserPreferences _prefs;

  /// The engine's own device profile, or that of the player that takes what the
  /// engine refuses.
  final Map<String, dynamic> Function({bool useProgressiveTranscode}) _profile;
  final PrismaticController? _injectedController;

  /// True on Android, where the picture is in surfaces of the engine's own
  /// that the view from [buildView] holds under the app.
  final bool _inSurfaceView;

  /// Windows only for now, where the engine's window crops the picture as it
  /// draws it.
  final bool _cropsBars;

  PrismaticController? _controller;
  StreamSubscription<EngineEvent>? _events;
  Timer? _pump;
  bool _coordinated = false;
  Completer<void>? _tracksReady;

  double _rate = 1.0;
  bool _firstPresented = false;
  bool _stalled = false;
  bool _ended = false;

  /// Set from a seek until it settles, buffering included.
  bool _seeking = false;
  int _rebuffers = 0;

  /// What was read from the server by the last sample, how long ago that was,
  /// and the rate since the one before.
  int _sampledBytes = 0;
  final _sinceSample = Stopwatch();
  int? _activityBps;

  /// Whether the open item is music or an audiobook, which has no picture.
  bool _soundOnly = false;

  /// The server's volume leveling for the open item, as a gain.
  double _leveling = 1;

  /// Credentials the engine hasn't asked for yet, and a refusal waiting on
  /// some.
  HttpMediaSource? _freshSource;
  Completer<HttpMediaSource?>? _renewal;
  bool _lastPlaying = false;
  Duration _lastDuration = Duration.zero;

  /// The stream's host and headers, which a subtitle file on that host is
  /// asked for with too.
  String _streamHost = '';
  Map<String, String> _streamHeaders = const {};

  /// A tuner's stream, which never ends. A source with renewed credentials
  /// keeps it.
  bool _streamEndless = false;

  /// The style last asked for. Every stream opens a new engine session, which
  /// starts on the engine's own.
  SubtitleStyle? _subtitleStyle;
  int _styleRequest = 0;
  double _secondDelay = 0;
  double _audioDelaySeconds = 0;
  double _volume = 100;
  double _secondOffset = 0;
  double? _secondFontSize;
  int? _secondColor;

  final _position = StreamController<Duration>.broadcast();
  final _duration = StreamController<Duration>.broadcast();
  final _buffer = StreamController<Duration>.broadcast();
  final _playing = StreamController<bool>.broadcast();
  final _buffering = StreamController<bool>.broadcast();
  final _completed = StreamController<bool>.broadcast();
  final _errors = StreamController<Map<String, dynamic>>.broadcast();
  final _tracksChanged = StreamController<void>.broadcast();
  bool _hasCaptions = false;
  final _subtitleLoading = StreamController<bool>.broadcast();
  bool _isSubtitleLoading = false;

  /// The video texture and the picture size to lay it out at. Every video
  /// reuses the same texture id, so the size is what tells them apart.
  final ValueNotifier<({int id, Size size})?> texture = ValueNotifier(null);
  Size _fullSize = Size.zero;

  /// The part of the picture inside its black bars, while they're cropped.
  final ValueNotifier<LetterboxCropRect?> crop = ValueNotifier(null);

  /// What [texture] becomes once the open video's first picture is in it.
  /// Until then the texture still holds the last video's.
  ({int id, Size size})? _nextTexture;

  /// True while the picture is on a surface of the engine's own under the
  /// Flutter view, which the player then leaves see-through and places with
  /// [placeUnder] instead of building a view.
  final ValueNotifier<bool> underlay = ValueNotifier(false);

  /// Who has that surface on screen, the player or the mini player, or null
  /// while nobody does. The app's backdrop clears for whoever has it.
  final ValueNotifier<Object?> underShownBy = ValueNotifier(null);

  /// Set once the engine couldn't open that surface, so every video after it
  /// goes to the texture.
  bool _underlayRefused = false;

  /// Where the surface was last put and by whom, kept because every video
  /// opens a new one.
  ({Rect rect, double pixelRatio, Object by})? _under;
  BoxFit _underFit = BoxFit.contain;

  /// What the last video was opened with, to open it again on the texture
  /// when the surface is refused.
  ({dynamic item, Duration start})? _opened;

  /// Put the surface at [rect] for [by], in physical pixels from the top left
  /// of the Flutter view, or take it off the screen with null. Taking it off
  /// is ignored once someone else has put it somewhere, since the player and
  /// the mini player hand it over in either order.
  void placeUnder(Rect? rect, {required Object by, double pixelRatio = 1}) {
    final under = _under;
    if (rect == null && under != null && !identical(under.by, by)) return;
    _under = rect == null ? null : (rect: rect, pixelRatio: pixelRatio, by: by);
    underShownBy.value = underlay.value && rect != null ? by : null;
    unawaited(_placeUnder());
  }

  /// How the picture fills the place it's given.
  set underFit(BoxFit fit) {
    if (fit == _underFit) return;
    _underFit = fit;
    unawaited(_placeUnder());
    _writeSubtitleClearance();
  }

  Future<void> _placeUnder() async {
    if (!underlay.value) return;
    final window = _runnerWindow;
    final view = window == null
        ? await PrismaticUnderlay.viewOffset()
        : (x: 0, y: 0);
    final engine = _controller;
    final under = _under;
    if (engine == null || !engine.isOpen) return;
    if (under == null) {
      if (window != null) await window.release(this);
      engine.placeVideo(x: 0, y: 0, width: 0, height: 0);
      return;
    }
    // The runner moves its window, and the engine fills it once it's there.
    if (window != null) await window.claim(this, under.rect);
    // The engine places the video in the window's own points.
    int points(double pixels) => (pixels / under.pixelRatio).round();
    engine.placeVideo(
      x: view.x + points(under.rect.left),
      y: view.y + points(under.rect.top),
      width: points(under.rect.width),
      height: points(under.rect.height),
      scale: under.pixelRatio.ceil(),
      fit: switch (_underFit) {
        BoxFit.cover => VideoFit.cover,
        BoxFit.fill => VideoFit.fill,
        _ => VideoFit.contain,
      },
    );
    _writeCrop(engine);
  }

  /// Asks the view from [buildView] for its windows on Android. Set each
  /// time that view's surfaces can be drawn on.
  Future<PrismaticWindows> Function()? _surface;
  Completer<void>? _surfaceCame;

  /// The session a play put on the view's windows, until it's stopped or
  /// another play starts. Without one, a view that comes up waits for a play
  /// to ask for its windows.
  StreamSubscription<EngineEvent>? _shown;

  Future<void> _onSurface(Future<PrismaticWindows> Function() windows) async {
    _surface = windows;
    final waited = _surfaceCame;
    _surfaceCame = null;
    if (waited != null) return waited.complete();
    // The system takes the surfaces while the app is behind, and a video
    // that's still shown goes on in the ones that come back.
    final shown = _shown;
    final engine = _controller;
    if (shown == null || engine == null) return;
    final fresh = await windows();
    if (identical(_shown, shown) && engine.isOpen) {
      engine.showOnWindow(fresh.window, decoderWindow: fresh.decoder);
    }
  }

  /// The windows to open a video on, waited for while the player's view
  /// isn't up.
  Future<PrismaticWindows> _windows() async {
    while (true) {
      final asked = _surface;
      try {
        final windows = await asked?.call();
        // A view replaced while it answered isn't shown on.
        // shortcut: its windows aren't let go of, add a way to release
        // them if views get replaced mid answer more than rarely.
        if (windows != null &&
            windows.window != 0 &&
            windows.decoder != 0 &&
            identical(asked, _surface)) {
          return windows;
        }
      } on PlatformException {
        // A view that's gone answers with an error.
      } on MissingPluginException {
        // And one that was taken down doesn't answer at all.
      }
      // Surfaces that came in the meantime are asked without a wait.
      if (identical(asked, _surface)) await _nextSurface();
    }
  }

  /// Waits for the view's surfaces, for up to 10 seconds of the app being in
  /// front. None come up while it's behind, as with the screen locked.
  Future<void> _nextSurface() async {
    final came = (_surfaceCame ??= Completer()).future;
    for (var left = 10; ;) {
      try {
        return await came.timeout(const Duration(seconds: 1));
      } on TimeoutException {
        final behind =
            WidgetsBinding.instance.lifecycleState == AppLifecycleState.paused;
        if (!behind && --left == 0) rethrow;
      }
    }
  }

  void _leaveUnderlay() {
    if (!underlay.value) return;
    underlay.value = false;
    underShownBy.value = null;
    final window = _runnerWindow;
    if (window == null) {
      unawaited(PrismaticUnderlay.setSeeThrough(false));
      return;
    }
    // Destroyed first, so nothing that runs before the release lands is
    // handed a window that's about to go.
    unawaited(window.destroy(this));
    unawaited(window.release(this));
  }

  /// What the engine shows the video in under the Flutter view, or null to
  /// keep it on the texture. On Windows that's the runner's window, for the
  /// videos the renderer setting sends there and while no other player has it.
  Future<PrismaticWindowSurface?> _underSurface(Map payload) async {
    if (_underlayRefused) return null;
    final window = _runnerWindow;
    if (window == null) return PrismaticUnderlay.surface();
    final hdr = isHdrRangeType(payload['videoRangeType']?.toString());
    final wanted = _prefs
        .get(UserPreferences.videoRenderer)
        .usesNativeWindow(isHdr: hdr);
    if (!wanted || !HdrComposition.videoBehindFlutter) return null;
    final handle = await window.create(this);
    if (handle == null) return null;
    return (display: 0, surface: handle, redraw: 0, redrawArg: 0);
  }

  /// The picture. A texture has no size of its own, and one laid out without
  /// limits throws on every mouse move, which leaves the app deaf to clicks.
  /// On Android a video only shows once the player shows this.
  Widget buildView({required BoxFit fit}) => _inSurfaceView
      ? UnscaledPlatformView(
          child: PrismaticSurfaceView(fit: fit, onReady: _onSurface),
        )
      : ValueListenableBuilder(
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

  PrismaticController get _engine =>
      _controller ??= loadEngine(_injectedController);

  /// An engine whose log lines go to the diagnostic log, which is [injected]
  /// in tests.
  static PrismaticController loadEngine([PrismaticController? injected]) {
    final PrismaticController controller;
    try {
      controller =
          injected ??
          // iOS and tvOS apps carry their libraries as frameworks.
          PrismaticController.native(
            libraryPath: PlatformDetection.isIOS || PlatformDetection.isAppleTV
                ? 'PrismaticEngine.framework/PrismaticEngine'
                : null,
          );
    } on Object catch (error) {
      throw StateError('Prismatic Engine library unavailable: $error');
    }
    controller.logs.listen(_log);
    return controller;
  }

  /// Whether this build of the app carries the engine.
  static bool get offered =>
      PlatformDetection.offersPrismaticEngine || PlatformDetection.isAndroid;

  /// Whether the viewer picked the engine in a build that carries it.
  static bool pickedIn(UserPreferences prefs) =>
      offered &&
      prefs.get(UserPreferences.playbackEnginePreference) ==
          PlaybackEnginePreference.prismatic;

  /// Whether video goes to an AirPlay TV. It only takes the system player's, so
  /// the engine leaves video to another player for that long.
  static bool airPlayTakesVideo = false;

  /// Whether [resolution] is video the engine can play.
  static bool canPlay(StreamResolutionResult resolution) =>
      refusal(resolution) == null;

  /// Why the engine leaves [resolution] to another player, in words for
  /// playback information. Null when it can play it. On Windows and Apple
  /// devices it takes everything but AirPlay video, and fails with a message
  /// when it can't.
  static String? refusal(StreamResolutionResult resolution) {
    final type = resolution.mediaType.toLowerCase();
    if (type == 'video' && airPlayTakesVideo) return 'AirPlay';
    if (PlatformDetection.isWindows ||
        PlatformDetection.isApple ||
        PlatformDetection.isAppleTV) {
      return null;
    }
    if (type != 'video' && type != 'audio') return 'not video';
    final url = resolution.streamUrl;
    final uri = Uri.tryParse(url);
    // The server makes it as it plays, so only a playlist or the server itself
    // can seek in it. A channel can't be sought in anyway.
    if (resolution.playMethod != StreamPlayMethod.directPlay &&
        !resolution.seeksThroughServer &&
        !MediaStreamResolver.isHlsUrl(url) &&
        !resolution.isLive) {
      return 'not direct play';
    }
    if (_isRemote(url) && uri == null) return 'unreadable address';
    return null;
  }

  @override
  bool canOpen(StreamResolutionResult resolution) => canPlay(resolution);

  /// The size the engine shows the picture at, which is upright and has
  /// square pixels. The server gives the size it's stored at.
  static Size _shownSize(Map payload) {
    final width = payload['videoWidth'];
    final height = payload['videoHeight'];
    if (width is! int || height is! int || width <= 0 || height <= 0) {
      return const Size(16, 9);
    }
    var size = Size(width.toDouble(), height.toDouble());
    final shape = '${payload['videoAspectRatio']}'.split(':');
    if (shape.map(double.tryParse).toList() case [
      final across?,
      final down?,
    ] when across > 0 && down > 0) {
      size = Size(size.height * across / down, size.height);
    }
    final rotation = payload['videoRotation'];
    return rotation is int && rotation.abs() % 180 == 90 ? size.flipped : size;
  }

  Size get _pictureSize {
    final part = crop.value;
    return part == null
        ? _fullSize
        : Size(part.w.toDouble(), part.h.toDouble());
  }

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
    final engine = _engine;
    _resetSession();
    _opened = (item: mediaItem, start: startPosition);
    // The same video opened again keeps its crop.
    if (url != currentUrl) crop.value = null;
    currentUrl = url;
    _fullSize = _shownSize(payload);
    final soundOnly = _soundOnly = payload['mediaType'] == 'audio';
    final gainDb = payload['normalizationGainDb'];
    // The engine takes up to four times, which covers the boost a quiet song
    // gets.
    _leveling = soundOnly && gainDb is num
        ? math.pow(10, gainDb / 20).toDouble()
        : 1;
    // On Android the engine reads the start of the file while the player's
    // view comes up. An open that fails first leaves nothing waiting for the
    // view, so its timeout isn't reported as uncaught.
    final windowsCame = _inSurfaceView && !soundOnly
        ? (_windows()..ignore())
        : null;
    if (windowsCame != null) {
      _engineLog ??= PrismaticSurfaceView.logs.listen(_log);
      await PrismaticSurfaceView.warmUp();
    }
    final window = windowsCame == null && !soundOnly
        ? await _underSurface(payload)
        : null;
    final handle = windowsCame == null && window == null && !soundOnly
        ? await PrismaticTexture.register()
        : null;
    _nextTexture = handle == null
        ? null
        : (id: handle.id, size: _pictureSize);
    if (window == null) {
      _leaveUnderlay();
    } else {
      underlay.value = true;
      underShownBy.value = _under?.by;
    }
    final headers = payload['headers'];
    final track = payload['audioStreamIndex'];
    _streamHost = _isRemote(url) ? Uri.tryParse(url)?.host ?? '' : '';
    _streamHeaders = headers is Map
        ? Map<String, String>.from(headers)
        : const {};
    _streamEndless =
        payload['isLive'] == true && !MediaStreamResolver.isHlsUrl(url);
    engine.open(
      _source(url, _streamHeaders, endless: _streamEndless),
      videoSink: handle == null
          ? null
          : (texture: handle.texture, push: handle.push),
      videoUnder: window,
      // At zero the engine joins a growing playlist at its live edge, and a
      // recording that's still being written is watched from its beginning.
      start:
          payload['declaredDurationMs'] != null &&
              startPosition == Duration.zero
          ? const Duration(microseconds: 1)
          : startPosition,
      audioTrack: track is int ? track : -1,
      allowHardwareDecoding: _prefs.get(
        UserPreferences.prismaticHardwareDecoding,
      ),
    );
    _shownCrop = null;
    _writeCrop(engine);
    unawaited(_placeUnder());
    if (!soundOnly) {
      unawaited(startLetterboxCropper(letterboxCropper, _prefs, url));
    }
    updateSubtitleDelaySession(payload['subtitleDelaySessionId'] as int?);
    _secondDelay = ((payload['secondarySubtitleDelayMs'] as num?) ?? 0) / 1000;
    _secondOffset =
        (payload['secondarySubtitleOffset'] as num?)?.toDouble() ?? 0;
    _secondFontSize = (payload['secondarySubtitleFontSize'] as num?)
        ?.toDouble();
    _secondColor = payload['secondarySubtitleTextColor'] as int?;
    _writeSubtitleDelay(engine);
    _passingThrough = false;
    _writeAudioDelay(engine);
    _writeVolume(engine);
    engine.setRate(_rate);
    // A stereo mix wins over the channel limit, and a limit of 0 means none.
    engine.setAudioChannels(
      _prefs.get(UserPreferences.downmixToStereo)
          ? 2
          : _prefs.get(UserPreferences.maxAudioChannels),
    );
    engine.setNightMode(_prefs.get(UserPreferences.audioNightMode));
    engine.setPassthrough(_passthrough);
    _writeSubtitleStyles(engine);
    _writeSubtitleClearance();
    await setSecondarySubtitle(
      embeddedTrackId: payload['secondarySubtitleTrackId'] as int?,
      url: payload['secondarySubtitleUrl'] as String?,
    );
    final events = _events = engine.events.listen(_onEvent);
    unawaited(_writeBufferAhead(engine, payload, url));
    _startPump();
    _buffering.add(true);
    if (windowsCame != null) {
      engine.pause();
      final windows = await windowsCame;
      // Another play took over while the view came up.
      if (!identical(_events, events)) return;
      engine.showOnWindow(
        windows.window,
        decoderWindow: windows.decoder,
        seek: false,
      );
      _shown = events;
    }
    // The engine plays from the moment it opens unless it is told to hold.
    if (payload['autoPlay'] == false) {
      engine.pause();
    } else {
      engine.play();
    }
  }

  /// Has the engine load the open video as far ahead as the viewer picked. Live
  /// TV, music and what the server converts keep the engine's own amount.
  Future<void> _writeBufferAhead(
    PrismaticController engine,
    Map payload,
    String url,
  ) async {
    final seconds = bufferAheadSeconds(_prefs.get(UserPreferences.bufferAhead));
    if (seconds == 0 ||
        _soundOnly ||
        payload['isLive'] == true ||
        !_isRemote(url) ||
        MediaStreamResolver.isHlsUrl(url)) {
      return;
    }
    final events = _events;
    final storage = await bufferAheadStorage('prismatic-buffer-ahead');
    if (!identical(_events, events) || !engine.isOpen) return;
    engine.setReadAhead(
      seconds == bufferAheadWhole ? null : Duration(seconds: seconds),
      folder: storage?.path ?? '',
      maxBytes: (storage?.freeBytes ?? 0) ~/ 4,
    );
  }

  String _localPath(String url) {
    if (!url.startsWith('file://')) return url;
    return Uri.parse(url).toFilePath();
  }

  MediaSource _source(
    String url,
    Map<String, String> headers, {
    bool endless = false,
  }) => _isRemote(url)
      ? _httpSource(url, headers, endless: endless)
      : LocalMediaSource(_localPath(url));

  HttpMediaSource _httpSource(
    String url,
    Map<String, String> headers, {
    required bool endless,
  }) => remoteSource(url, headers, endless: endless, onExpired: _renewSource);

  /// What the engine opens for [url], on the terms the viewer set for its host.
  static HttpMediaSource remoteSource(
    String url,
    Map<String, String> headers, {
    bool endless = false,
    Future<HttpMediaSource?> Function()? onExpired,
  }) {
    final host = Uri.tryParse(url)?.host ?? '';
    final certificate = clientCertificateFor(host);
    final (plain, sent) = _loginAsHeader(url, headers);
    return HttpMediaSource(
      plain,
      headers: sent,
      allowUntrusted: acceptsUntrustedCertificate(host),
      clientCertificate: certificate == null
          ? null
          : (chain: certificate.chainPem, key: certificate.keyPem),
      endless: endless,
      onExpired: onExpired,
    );
  }

  /// The engine refuses a login in an address, as some .strm files have, so it
  /// goes in a header instead, which the engine only sends to that host. A
  /// server's own login header is kept, since it carries the server's token.
  static (String, Map<String, String>) _loginAsHeader(
    String url,
    Map<String, String> headers,
  ) {
    final login = Uri.tryParse(url)?.userInfo ?? '';
    if (login.isEmpty ||
        headers.keys.any((key) => key.toLowerCase() == 'authorization')) {
      return (url, headers);
    }
    final start = url.indexOf('//') + 2;
    final credentials = utf8.encode(Uri.decodeComponent(login));
    return (
      url.replaceRange(start, url.indexOf('@', start) + 1, ''),
      {...headers, 'Authorization': 'Basic ${base64.encode(credentials)}'},
    );
  }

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

  static void _log(String line, {LogLevel level = LogLevel.debug}) {
    if (GetIt.instance.isRegistered<LogService>()) {
      GetIt.instance<LogService>().media('Prismatic: $line', level: level);
    }
  }

  void _resetSession() {
    _events?.cancel();
    _events = null;
    _shown = null;
    // Whoever still waits for the last open is told by the next one.
    if (_tracksReady?.isCompleted ?? true) _tracksReady = Completer<void>();
    _setSubtitleLoading(false);
    _firstPresented = false;
    texture.value = null;
    _stalled = false;
    _ended = false;
    _seeking = false;
    _rebuffers = 0;
    _sampledBytes = 0;
    _sinceSample
      ..reset()
      ..start();
    _activityBps = null;
    _freshSource = null;
    _renewal = null;
    _lastPlaying = false;
    _lastDuration = Duration.zero;
    _hasCaptions = false;
  }

  void _onEvent(EngineEvent event) {
    final engine = _controller;
    switch (event.kind) {
      case EngineEventKind.opened:
        _duration.add(_lastDuration = engine?.duration ?? Duration.zero);
        _buffer.add(Duration.zero);
        final ready = _tracksReady;
        if (ready != null && !ready.isCompleted) ready.complete();
        // Sound alone has no picture to wait for.
        if (_soundOnly) {
          _firstPresented = true;
          _buffering.add(isBuffering);
        }
      case EngineEventKind.firstPresented:
        _firstPresented = true;
        texture.value = _nextTexture;
        // The view stays opaque until the surface under it has a picture.
        // The runner's window clears the app's own when it's claimed.
        if (underlay.value && _runnerWindow == null) {
          unawaited(PrismaticUnderlay.setSeeThrough(true));
        }
        _buffering.add(false);
      case EngineEventKind.ended:
        _ended = true;
        _playing.add(false);
        _completed.add(true);
      case EngineEventKind.failed:
        final failure = MediaFailure.fromWire(event.code);
        final opened = _opened;
        if (failure == MediaFailure.output &&
            underlay.value &&
            !_firstPresented &&
            opened != null) {
          // The surface didn't open, so the video starts over on the texture.
          _underlayRefused = true;
          unawaited(play(opened.item, startPosition: opened.start));
          return;
        }
        _ended = true;
        _setSubtitleLoading(false);
        _playing.add(false);
        _buffering.add(false);
        final item = opened?.item;
        final isLive = item is Map && item['isLive'] == true;
        final message = failure == MediaFailure.untrusted
            ? "Prismatic Engine doesn't trust the server's certificate."
            : 'Prismatic Engine failed while playing (code ${event.code}).';
        final kind = switch (failure) {
          // The app opens the same stream again for these. A channel that
          // doesn't open often only needs a moment.
          MediaFailure.network => 'network',
          MediaFailure.open when isLive => 'network',
          MediaFailure.expired => 'source_refused',
          // The server may still be able to convert it.
          MediaFailure.open ||
          MediaFailure.unsupported ||
          MediaFailure.decoder ||
          MediaFailure.internal => 'unsupported_container',
          _ => null,
        };
        _errors.add({
          'event': 'playerError',
          'message': message,
          'kind': kind,
          'recoverable': kind != null,
        });
        // This one retries a channel or shows the message, unless the first
        // already led to another try.
        _errors.add({'event': 'error', 'message': message});
      case EngineEventKind.outputLost:
        // Android takes the surfaces whenever the app goes behind.
        if (_inSurfaceView) break;
        _errors.add({
          'event': 'playerError',
          'message':
              'Prismatic Engine lost its video output (code ${event.code}).',
          'recoverable': false,
        });
      case EngineEventKind.buffering:
        _stalled = event.code == 1;
        if (_stalled && _firstPresented && !_seeking) _rebuffers++;
        _buffering.add(isBuffering);
      case EngineEventKind.captionsFound:
        _hasCaptions = true;
        _tracksChanged.add(null);
      case EngineEventKind.subtitleLoaded:
        // The second track's codes are 2 and 3, and the even ones are failures.
        if (event.code < 2) _setSubtitleLoading(false);
        if (event.code.isEven) {
          _log("a subtitle file couldn't be read", level: LogLevel.warning);
        }
      case EngineEventKind.seekSettled:
        _seeking = false;
      case EngineEventKind.created ||
          EngineEventKind.cancelled ||
          EngineEventKind.expired ||
          EngineEventKind.barsChecked ||
          null:
        break;
    }
  }

  void _startPump() {
    _pump?.cancel();
    final every = Duration(milliseconds: _coordinated ? 50 : 250);
    _pump = Timer.periodic(every, (_) {
      final engine = _controller;
      if (engine == null || !engine.isOpen) return;
      _position.add(engine.position);
      _buffer.add(engine.buffered);
      // A recording that's still being written gets longer as it plays.
      final duration = engine.duration;
      if (duration != _lastDuration) _duration.add(_lastDuration = duration);
      _sampleActivity(engine);
      if (engine.passingThrough != _passingThrough) {
        _passingThrough = !_passingThrough;
        _writeAudioDelay(engine);
      }
      final playing = !engine.isPaused;
      if (playing != _lastPlaying) {
        _lastPlaying = playing;
        _playing.add(playing);
      }
    });
  }

  void _sampleActivity(PrismaticController engine) {
    final elapsedMs = _sinceSample.elapsedMilliseconds;
    if (elapsedMs < 1000) return;
    final bytes = engine.receivedBytes;
    _activityBps = (bytes - _sampledBytes) * 8000 ~/ elapsedMs;
    _sampledBytes = bytes;
    _sinceSample.reset();
  }

  @override
  PlaybackNetworkStats? get networkStats {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return null;
    final ahead = engine.buffered - engine.position;
    return PlaybackNetworkStats(
      bufferAhead: ahead.isNegative ? Duration.zero : ahead,
      activityBitsPerSecond: _isRemote(currentUrl ?? '') ? _activityBps : null,
      rebuffers: _rebuffers,
    );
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
    _cropper?.cancel();
    _leaveUnderlay();
    texture.value = null;
    _shown = null;
    _setSubtitleLoading(false);
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.stop();
    // The next video would get this one's position from it.
    _pump?.cancel();
    _playing.add(false);
  }

  @override
  Future<void> seekTo(Duration position) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _seeking = true;
    engine.seek(position);
  }

  @override
  Duration get position => _controller?.position ?? Duration.zero;

  bool get hardwareDecoding => _controller?.hardwareDecoding ?? false;

  @override
  Duration get duration => _controller?.duration ?? Duration.zero;

  @override
  Duration get buffer => _controller?.buffered ?? Duration.zero;

  @override
  bool get isPlaying {
    final engine = _controller;
    return engine != null && engine.isOpen && !engine.isPaused;
  }

  /// Whether the open video's first picture is up.
  bool get hasPicture => _firstPresented;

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

  /// Dolby Vision profile 5 is added on Android, where Media3's profile leaves
  /// it out.
  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    final profile = withoutRefFrameLimit(
      _profile(useProgressiveTranscode: useProgressiveTranscode),
    );
    return (_androidSdk ?? 0) >= 33 ? withDolbyVisionProfile5(profile) : profile;
  }

  /// [profile] without the limit on H.264 reference frames. The engine has
  /// none, and a live channel, whose reference frames the server doesn't know,
  /// would never be within it.
  @visibleForTesting
  static Map<String, dynamic> withoutRefFrameLimit(
    Map<String, dynamic> profile,
  ) => {
    ...profile,
    if (profile['CodecProfiles'] case final List codecProfiles)
      'CodecProfiles': [
        for (final codecProfile in codecProfiles.cast<Map<String, dynamic>>())
          if (!(codecProfile['Conditions'] as List? ?? const []).any(
            (condition) => condition['Property'] == 'RefFrames',
          ))
            codecProfile,
      ],
  };

  /// [profile] with HEVC that's Dolby Vision and nothing else, which is
  /// profile 5, played as it is.
  @visibleForTesting
  static Map<String, dynamic> withDolbyVisionProfile5(
    Map<String, dynamic> profile,
  ) {
    final codecProfiles = <Map<String, dynamic>>[];
    for (final codecProfile
        in (profile['CodecProfiles'] as List? ?? const []).cast<Map<String, dynamic>>()) {
      if (codecProfile['Codec'] != 'hevc') {
        codecProfiles.add(codecProfile);
        continue;
      }
      var emptied = false;
      List<Map<String, dynamic>>? lifted(Object? conditions) =>
          (conditions as List?)?.cast<Map<String, dynamic>>().map((condition) {
            if (condition['Property'] != 'VideoRangeType') return condition;
            final kept = (condition['Value'] as String)
                .split('|')
                .where((range) => range != 'DOVI')
                .join('|');
            emptied |= kept.isEmpty;
            return {...condition, 'Value': kept};
          }).toList();
      final conditions = lifted(codecProfile['Conditions']);
      final applyConditions = lifted(codecProfile['ApplyConditions']);
      // A profile that only held Dolby Vision back holds nothing back now.
      if (emptied) continue;
      codecProfiles.add({
        ...codecProfile,
        'Conditions': ?conditions,
        'ApplyConditions': ?applyConditions,
      });
    }
    return {...profile, 'CodecProfiles': codecProfiles};
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    _rate = speed <= 0 ? 1.0 : speed;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.setRate(_rate);
  }

  @override
  Future<void> setAudioTrack(int index) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen || index < 1) return;
    // The engine counts the stream's audio tracks from 0.
    engine.selectAudioTrackNumber(index - 1);
  }

  @override
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen || index < 1) return;
    _setSubtitleLoading(isExternalSubtitle && externalSubtitleUrl != null);
    if (!isExternalSubtitle) {
      // The engine counts the stream's own subtitle tracks from 0.
      engine.selectSubtitleTrack(index - 1);
    } else if (externalSubtitleUrl == null) {
      engine.selectSubtitleTrack(-1);
    } else {
      engine.openSubtitle(_subtitleSource(externalSubtitleUrl));
    }
  }

  @override
  bool get isSubtitleLoading => _isSubtitleLoading;

  @override
  Stream<bool> get subtitleLoadingStream => _subtitleLoading.stream;

  void _setSubtitleLoading(bool loading) {
    if (isDisposed || _isSubtitleLoading == loading) return;
    _isSubtitleLoading = loading;
    _subtitleLoading.add(loading);
  }

  /// A subtitle file on the stream's own server is asked for as the stream
  /// is.
  MediaSource _subtitleSource(String url) => _source(
    url,
    Uri.tryParse(url)?.host == _streamHost ? _streamHeaders : const {},
  );

  @override
  Future<void> disableSubtitleTrack() async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _setSubtitleLoading(false);
    engine.selectSubtitleTrack(-1);
  }

  @override
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    if (embeddedTrackId != null && embeddedTrackId > 0) {
      engine.selectSubtitleTrack(embeddedTrackId - 1, second: true);
    } else if (url != null && url.isNotEmpty) {
      engine.openSubtitle(_subtitleSource(url), second: true);
    } else {
      engine.selectSubtitleTrack(-1, second: true);
    }
  }

  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {
    _secondDelay = seconds;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeSubtitleDelay(engine);
  }

  @override
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {
    _secondFontSize = fontSize;
    _secondOffset = verticalOffset ?? 0;
    _secondColor = textColor;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeSubtitleStyles(engine);
  }

  @override
  bool get supportsSecondarySubtitleDelay => true;

  @override
  bool get supportsSecondarySubtitlePosition => true;

  @override
  bool get supportsSecondarySubtitleStyle => true;

  @override
  bool get supportsSecondarySubtitleSize => true;

  @override
  bool get supportsSecondarySubtitleColor => true;

  /// The second track looks like the first apart from its own size and
  /// color, and its margin is the gap it keeps from the first.
  SubtitleStyle _secondSubtitleStyle() {
    final first = _subtitleStyle ?? const SubtitleStyle();
    final size = _secondFontSize;
    return SubtitleStyle(
      font: first.font,
      size: size == null ? first.size : mpvSubtitleFontSize(size),
      bold: first.bold,
      color: _secondColor ?? first.color,
      outlineColor: first.outlineColor,
      outline: first.outline,
      backColor: first.backColor,
      boxed: first.boxed,
      shadow: first.shadow,
      blur: first.blur,
      margin: (mpvSecondarySubtitleGap + _secondOffset) * 720,
    );
  }

  void _writeSubtitleStyles(PrismaticController engine) {
    final style = _subtitleStyle;
    if (style != null) engine.setSubtitleStyle(style);
    engine.setSubtitleStyle(_secondSubtitleStyle(), second: true);
  }

  /// How much of the player its controls cover, kept because every new video
  /// starts at zero.
  ({double share, double aspectRatio}) _clearance = (share: 0, aspectRatio: 1);

  @override
  Future<void> setSubtitleClearance(
    double share, {
    double aspectRatio = 16 / 9,
  }) async {
    _clearance = (share: share, aspectRatio: aspectRatio);
    _writeSubtitleClearance();
  }

  void _writeSubtitleClearance() {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    engine.setSubtitleClearance(
      pictureSubtitleClearance(
        _clearance.share,
        playerAspectRatio: _clearance.aspectRatio,
        pictureAspectRatio: _pictureSize.aspectRatio,
        fit: _underFit,
      ),
    );
  }

  @override
  int? get activeSubtitleTrackIndex => null;

  @override
  Future<int?> getActiveSubtitleTrackIndexAsync() async => null;

  @override
  Future<void> waitForTracksReady() async => _tracksReady?.future;

  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {
    // The engine finds a track by its number when it is picked.
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeVolume(engine);
  }

  /// The engine takes a gain, so the app's percent is cubed to make equal
  /// steps of the slider sound like equal steps of loudness. The server's
  /// leveling goes on top.
  void _writeVolume(PrismaticController engine) {
    final level = _volume / 100;
    engine.setVolume(level * level * level * _leveling);
  }

  /// The codecs a receiver is left to decode. A stereo mix needs them decoded
  /// here.
  Set<CodedSound> get _passthrough {
    if (_prefs.get(UserPreferences.downmixToStereo)) return const {};
    return {
      for (final codec in MediaKitPlayerBackend.passthroughCodecsFor(_prefs))
        switch (codec) {
          PassthroughCodec.ac3 => CodedSound.ac3,
          PassthroughCodec.eac3 => CodedSound.eac3,
          PassthroughCodec.dtsCore => CodedSound.dts,
          PassthroughCodec.dtsHd => CodedSound.dtsHd,
          PassthroughCodec.trueHd => CodedSound.trueHd,
        },
    };
  }

  /// Whether a receiver decodes the current track, which picks the passthrough
  /// saved delay over the decoded one.
  bool _passingThrough = false;

  @override
  double get audioDelayBaseSeconds =>
      _prefs.get(
        _passingThrough
            ? UserPreferences.audioDelayPassthrough
            : UserPreferences.audioDelayDecoded,
      ) /
      1000.0;

  @override
  Future<void> setAudioDelay(double seconds) async {
    _audioDelaySeconds = seconds;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeAudioDelay(engine);
  }

  void _writeAudioDelay(PrismaticController engine) => engine.setAudioDelay(
    Duration(
      microseconds: ((_audioDelaySeconds + audioDelayBaseSeconds) * 1e6)
          .round(),
    ),
  );

  @override
  Future<void> setSubtitleDelay(double seconds) async {
    subtitleDelaySeconds = seconds;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeSubtitleDelay(engine);
  }

  /// The second track's delay is counted from the first's.
  void _writeSubtitleDelay(PrismaticController engine) {
    Duration delay(double seconds) =>
        Duration(microseconds: (seconds * 1e6).round());
    engine
      ..setSubtitleDelay(delay(subtitleDelaySeconds))
      ..setSubtitleDelay(
        delay(subtitleDelaySeconds + _secondDelay),
        second: true,
      );
  }

  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {
    // The engine reads a subtitle file when it is picked.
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
    final request = ++_styleRequest;
    final family = fontFamily ?? '';
    final files = await SubtitleFonts.instance.files(family);
    // A later call that finished first keeps its style.
    if (request != _styleRequest) return;
    _subtitleStyle = engineSubtitleStyle(
      textColor: textColor,
      backgroundColor: backgroundColor,
      strokeColor: strokeColor,
      fontSize: fontSize ?? UserPreferences.subtitlesTextSize.defaultValue,
      fontWeight: fontWeight,
      verticalOffset: verticalOffset,
      strokeScale: strokeScale ?? 1,
      shadowColor: shadowColor ?? 0,
      shadowOffset: shadowOffset ?? 0,
      shadowBlur: shadowBlur ?? 0,
      // A font that isn't on this device leaves the engine's own.
      font: files == null ? '' : family,
      fontsDir: files == null ? '' : File(files.regular).parent.path,
      scaleScripts: _prefs.get(UserPreferences.assDirectPlay),
    );
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeSubtitleStyles(engine);
  }

  /// The app's subtitle settings as the engine draws them. The engine
  /// measures on a picture 720 lines tall.
  @visibleForTesting
  static SubtitleStyle engineSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    required double fontSize,
    int? fontWeight,
    double? verticalOffset,
    double strokeScale = 1,
    int shadowColor = 0,
    double shadowOffset = 0,
    double shadowBlur = 0,
    String font = '',
    String fontsDir = '',
    bool scaleScripts = true,
  }) {
    const base = SubtitleStyle();
    final size = mpvSubtitleFontSize(fontSize);
    final boxed =
        backgroundColor != null && (backgroundColor >> 24) & 0xff != 0;
    final shadowed = !boxed && shadowColor != 0;
    return SubtitleStyle(
      font: font,
      fontsDir: fontsDir,
      size: size,
      bold: (fontWeight ?? 0) >= 700,
      color: textColor ?? base.color,
      outlineColor: strokeColor ?? base.outlineColor,
      outline: strokeColor == null
          ? base.outline
          : (2 * strokeScale).roundToDouble(),
      backColor: boxed ? backgroundColor : shadowColor,
      boxed: boxed,
      shadow: boxed
          ? 4
          : shadowed
          ? shadowOffset * size
          : 0,
      blur: shadowed ? shadowBlur * size : 0,
      margin: verticalOffset == null ? base.margin : verticalOffset * 720,
      scriptScale: scaleScripts ? fontSize / 20 : 1,
      plainScripts: !scaleScripts,
    );
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  bool get supportsRuntimeTrackSelection => true;

  @override
  bool get supportsDirectPlayAudioSwitch => true;

  @override
  bool get canRenderBitmapSubtitles => true;

  @override
  bool get demuxesEmbeddedSubtitles => true;

  @override
  bool get requiresStartupMediaReadyCheck => true;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  bool get managesAudioFocus => false;

  @override
  bool get decodesHevcOnlyFromOriginalFile => false;

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => _hasCaptions
      ? const [EmbeddedCaptionTrack(id: 1, label: 'CC1')]
      : const [];

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {
    final engine = _controller;
    if (engine == null || !engine.isOpen || id != 1) return;
    engine.selectSubtitleTrack(kCaptionsTrack);
  }

  @override
  Future<bool> resumeLiveEdge() async => false;

  @override
  Future<bool> updateStreamCredentials(StreamCredentials credentials) async {
    final source = _httpSource(
      credentials.streamUrl,
      credentials.requestHeaders,
      endless: _streamEndless,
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
  LiveSeekWindow? get liveSeekWindow {
    final edge = _controller?.liveEdge ?? Duration.zero;
    return edge > Duration.zero
        ? LiveSeekWindow(start: Duration.zero, edge: edge)
        : null;
  }

  @override
  Stream<void> get tracksChangedStream => _tracksChanged.stream;

  @override
  Duration get typicalSeekLatency => const Duration(milliseconds: 1500);

  @override
  Duration get maxSeekLatency => const Duration(seconds: 8);

  @override
  bool get supportsSmoothRateChange => true;

  @override
  void setCoordinated(bool coordinated) {
    if (coordinated == _coordinated) return;
    _coordinated = coordinated;
    if (_pump?.isActive ?? false) _startPump();
  }

  late final _cropper = _cropsBars
      ? Media3LetterboxCropper(this, supported: true, pacesReads: false)
      : null;

  @override
  LetterboxCropper get letterboxCropper =>
      _cropper ?? const UnsupportedLetterboxCropper();

  @override
  bool get supportsLetterboxCrop => letterboxCropper.isSupported;

  void _onPreferencesChanged() =>
      unawaited(configureLetterboxCropper(letterboxCropper, _prefs));

  @override
  String? currentUrl;

  @override
  bool isDisposed = false;

  @override
  Future<Map<String, int>?> detectLetterbox() async {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return null;
    final checked = await engine.checkBars();
    if (checked == null || checked.inside.width == 0) return null;
    return {
      'w': checked.inside.width,
      'h': checked.inside.height,
      'x': checked.inside.x,
      'y': checked.inside.y,
      'sourceWidth': checked.width,
      'sourceHeight': checked.height,
    };
  }

  @override
  Future<void> setLetterboxCrop(LetterboxCropRect? rect) async {
    if (rect == crop.value) return;
    crop.value = rect;
    final next = _nextTexture;
    if (next != null) _nextTexture = (id: next.id, size: _pictureSize);
    if (texture.value != null) texture.value = _nextTexture;
    final engine = _controller;
    if (engine != null && engine.isOpen) _writeCrop(engine);
    _writeSubtitleClearance();
  }

  /// The crop the open video has.
  PictureArea? _shownCrop;

  void _writeCrop(PrismaticController engine) {
    final shown = _cropToShow();
    if (shown == _shownCrop) return;
    _shownCrop = shown;
    engine.setCrop(shown);
  }

  /// The crop without the sides that a surface covered by it cuts off, since
  /// the engine lays subtitles out on all it's told to show.
  // shortcut: the texture keeps its sides, so a long line can lose its ends
  // there. Hand this the size of the view if that ever shows.
  PictureArea? _cropToShow() {
    final part = crop.value;
    if (part == null) return null;
    final rect = _under?.rect ?? Rect.zero;
    final covers =
        underlay.value && _underFit == BoxFit.cover && !rect.isEmpty;
    final width = covers
        ? math.min(part.w, (part.h * rect.size.aspectRatio).round())
        : part.w;
    return (
      x: part.x + (part.w - width) ~/ 2,
      y: part.y,
      width: width,
      height: part.h,
    );
  }

  bool cropFillsWindow({required double width, required double height}) =>
      MpvLetterboxCrop.fillsWindow(crop.value, width: width, height: height);

  /// Ends the engine's session before the app closes. Its threads draw into
  /// the window's display and decode on the GPU, and neither survives the
  /// process shutting down around them.
  void closeForExit() {
    _pump?.cancel();
    _events?.cancel();
    _controller?.dispose();
    _controller = null;
  }

  @override
  void dispose() {
    isDisposed = true;
    _prefs.removeListener(_onPreferencesChanged);
    closeForExit();
    _leaveUnderlay();
    underlay.dispose();
    underShownBy.dispose();
    texture.dispose();
    crop.dispose();
    for (final stream in [
      _position,
      _duration,
      _buffer,
      _playing,
      _buffering,
      _completed,
      _errors,
      _tracksChanged,
      _subtitleLoading,
    ]) {
      stream.close();
    }
  }
}
