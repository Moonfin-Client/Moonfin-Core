import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:server_core/server_core.dart';

import '../data/services/cast/receiver_device_profiles.dart';
import '../data/services/log_service.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/auto_hdr_switcher.dart';
import '../util/platform_detection.dart';
import 'browser_picture_in_picture.dart';
import 'buffer_ahead.dart';
import 'display_rate_matcher.dart';
import 'hdr_composition.dart';
import 'hdr_stream_capability.dart';
import 'hdr_video_window.dart';
import 'letterbox_croppers.dart';
import 'media3_letterbox_crop.dart';
import 'playback_network_stats.dart';
import 'prismatic_device_profile.dart';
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
        PlaybackNetworkStatsSource,
        BrowserPictureInPicture {
  PrismaticBackend(
    this._prefs, {
    PrismaticController? controller,
    PrismaticController? airPlayController,
    this._inBrowser = kIsWeb,
    bool? inSurfaceView,
    bool? cropsBars,
    this._runnerWindow,
  }) : _injectedController = controller,
       _airPlay = airPlayController,
       _inSurfaceView = inSurfaceView ?? (_inBrowser || Platform.isAndroid),
       _cropsBars = cropsBars ?? (_inBrowser || Platform.isWindows) {
    _prefs.addListener(_onPreferencesChanged);
  }

  /// Writes the engine's log lines into the diagnostic log on Android, where
  /// the surface view gets them once it's up.
  static StreamSubscription<String>? _engineLog;

  /// Windows only: the runner's window behind the app's own, where the picture
  /// goes. The engine has it for as long as [underlay] is set.
  final HdrVideoWindow? _runnerWindow;

  final UserPreferences _prefs;

  final PrismaticController? _injectedController;

  /// On the web, where the engine plays in an element of the page.
  final bool _inBrowser;

  /// Whether the browser refused an HEVC film. The server would only copy its
  /// picture into what it sends instead, so from then on that isn't HEVC.
  @visibleForTesting
  bool refusesHevc = false;

  /// True on Android and the web, where the picture is in surfaces of the
  /// engine's own that the view from [buildView] holds under the app.
  final bool _inSurfaceView;

  /// Only on Windows and the web for now, where the engine crops the picture
  /// as it's shown.
  final bool _cropsBars;

  /// The engine that has the open item, [_local] or [_airPlay].
  PrismaticController? _controller;
  PrismaticController? _local;

  /// Plays video on an AirPlay TV.
  PrismaticController? _airPlay;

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

  /// The stream's server and headers, which a subtitle file on that server is
  /// asked for with too.
  String? _streamOrigin;
  Map<String, String> _streamHeaders = const {};

  /// A tuner's stream, which never ends. A source with renewed credentials
  /// keeps it.
  bool _streamEndless = false;

  /// The style last asked for, with its text enlarged by `textScale`. Every
  /// stream opens a new engine session, which starts on the engine's own.
  SubtitleStyle Function(double textScale)? _subtitleStyle;
  double _textScale = 1;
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

  /// True while playback holds because the sound device takes no sound.
  final ValueNotifier<bool> awaitsSoundDevice = ValueNotifier(false);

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
    _fitSubtitles();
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

  /// Switches an Android TV to the refresh rate that suits the video.
  late final displayRate = DisplayRateMatcher(_prefs, _log);

  /// Goes up with every play and stop, so a play that waits for the display or
  /// the player's view can tell that another one took over.
  int _turn = 0;

  /// Whether the video plays once it's open, which the viewer can change while
  /// it waits.
  bool _playsOnceOpen = true;

  /// Where a video that isn't open yet is going to start. The engine still
  /// has the last one's position until then.
  Duration? _unopenedAt;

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
    _log("the video view's surfaces came up");
    final waited = _surfaceCame;
    _surfaceCame = null;
    if (waited != null) return waited.complete();
    // The system takes the surfaces while the app is behind, and a video
    // that's still shown goes on in the ones that come back.
    final shown = _shown;
    final engine = _controller;
    if (shown == null || engine == null) return;
    final fresh = await _askSurface();
    if (fresh != null && identical(_shown, shown) && engine.isOpen) {
      engine.showOnWindow(fresh.window, decoderWindow: fresh.decoder);
    }
  }

  /// The view's windows, or null while there's nothing to show a video on.
  // shortcut: windows that end up unused aren't let go of, add a way to
  // release them if that gets more than rare.
  Future<PrismaticWindows?> _askSurface() async {
    final asked = _surface;
    try {
      final windows = await asked?.call();
      // A view replaced while it answered isn't shown on.
      if (windows != null &&
          windows.window != 0 &&
          (windows.decoder != 0 || _inBrowser) &&
          identical(asked, _surface)) {
        return windows;
      }
    } on PlatformException {
      // A view that's gone answers with an error.
    } on MissingPluginException {
      // And one that was taken down doesn't answer at all.
    }
    return null;
  }

  /// Set once a crashed output was opened again, which each play gets once.
  bool _outputReopened = false;

  /// The system takes the surfaces whenever the app goes behind, and the video
  /// goes on in the ones that come back. An output lost with them still there
  /// has crashed.
  Future<void> _onSurfaceOutputLost(int code) async {
    final shown = _shown;
    final engine = _controller;
    if (shown == null || engine == null) return;
    final windows = await _askSurface();
    if (windows == null || !identical(_shown, shown) || !engine.isOpen) return;
    if (_outputReopened) return _reportOutputLost(code);
    _outputReopened = true;
    _log('opening the video output again', level: LogLevel.warning);
    engine.showOnWindow(windows.window, decoderWindow: windows.decoder);
  }

  void _reportOutputLost(int code) => _errors.add({
    'event': 'playerError',
    'message': 'Prismatic Engine lost its video output (code $code).',
    'recoverable': false,
  });

  /// The windows to open a video on, waited for while the player's view
  /// isn't up.
  Future<PrismaticWindows> _windows() async {
    while (true) {
      final asked = _surface;
      final windows = await _askSurface();
      if (windows != null) return windows;
      // Surfaces that came in the meantime are asked without a wait.
      if (identical(asked, _surface)) {
        _log("waiting for the video view's surfaces");
        await _nextSurface();
      }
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
  Future<PrismaticWindowSurface?> _underSurface(MediaPayload payload) async {
    if (_underlayRefused) return null;
    final window = _runnerWindow;
    if (window == null) return PrismaticUnderlay.surface();
    final hdr = isHdrRangeType(payload.videoRangeType);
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
  /// On Android and the web a video only shows once the player shows this.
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

  PrismaticController _engineFor({required bool soundOnly}) {
    final engine = airPlayTakesVideo && !soundOnly
        ? _airPlay ??= PrismaticController(PrismaticAirPlayEngine.instance)
        : _onDevice;
    final last = _controller;
    if (last != null && !identical(last, engine) && last.isOpen) last.stop();
    return _controller = engine;
  }

  PrismaticController get _onDevice =>
      _local ??= loadEngine(_injectedController);

  /// Whether the open video is on an AirPlay TV.
  bool get onAirPlay => _controller != null && identical(_controller, _airPlay);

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

  /// Whether the engine's library is there to play with.
  bool get loads {
    try {
      _onDevice;
      return true;
    } on StateError {
      return false;
    }
  }

  /// Whether the engine shows Dolby Vision through its own data on any screen,
  /// which is up to how it was built.
  bool get _mapsDolbyVision =>
      loads &&
      _onDevice.capabilities.supports(PrismaticCapability.dolbyMapping);

  /// Whether this build of the app carries the engine.
  static bool get offered =>
      PlatformDetection.offersPrismaticEngine || PlatformDetection.isAndroid;

  /// Whether the viewer picked the engine in a build that carries it.
  static bool pickedIn(UserPreferences prefs) =>
      offered &&
      prefs.get(UserPreferences.playbackEnginePreference) ==
          PlaybackEnginePreference.prismatic;

  /// Whether the next video to open goes to an AirPlay TV. The server draws
  /// its subtitles into the picture.
  static bool airPlayTakesVideo = false;

  @override
  bool canOpen(StreamResolutionResult resolution) => true;

  /// The size the engine shows the picture at, which is upright and has
  /// square pixels. The server gives the size it's stored at.
  static Size _shownSize(MediaPayload payload) {
    final width = payload.videoWidth;
    final height = payload.videoHeight;
    if (width == null || height == null || width <= 0 || height <= 0) {
      return const Size(16, 9);
    }
    var size = Size(width.toDouble(), height.toDouble());
    final shape = '${payload.videoAspectRatio}'.split(':');
    if (shape.map(double.tryParse).toList() case [
      final across?,
      final down?,
    ] when across > 0 && down > 0) {
      size = Size(size.height * across / down, size.height);
    }
    final rotation = payload.videoRotation;
    return rotation != null && rotation.abs() % 180 == 90 ? size.flipped : size;
  }

  Size get _pictureSize {
    final part = crop.value;
    return part == null
        ? _fullSize
        : Size(part.w.toDouble(), part.h.toDouble());
  }

  static bool _isRemote(String url) =>
      url.startsWith('http://') || url.startsWith('https://');

  /// The scheme, host and port [url] is on, or null for a file on the device.
  static String? _originOf(String url) {
    final uri = _isRemote(url) ? Uri.tryParse(url) : null;
    return uri == null || uri.host.isEmpty ? null : uri.origin;
  }

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    final payload = MediaPayload.of(mediaItem);
    if (payload.url.isEmpty) return;
    _mark('open');
    final turn = ++_turn;
    _unopenedAt = startPosition;
    try {
      await _play(mediaItem, payload, startPosition, turn);
    } finally {
      // One that failed to open doesn't start anywhere.
      if (turn == _turn) _unopenedAt = null;
    }
  }

  Future<void> _play(
    dynamic mediaItem,
    MediaPayload payload,
    Duration startPosition,
    int turn,
  ) async {
    final url = payload.url;
    final soundOnly = _soundOnly = payload.mediaType == 'audio';
    final engine = _engineFor(soundOnly: soundOnly);
    _playsOnceOpen = payload.autoPlay;
    _resetSession();
    _opened = (item: mediaItem, start: startPosition);
    // The same video opened again keeps its crop.
    if (url != currentUrl) crop.value = null;
    currentUrl = url;
    _fullSize = _shownSize(payload);
    final gainDb = payload.normalizationGainDb;
    // The engine takes up to four times, which covers the boost a quiet song
    // gets.
    _leveling = soundOnly && gainDb != null
        ? math.pow(10, gainDb / 20).toDouble()
        : 1;
    final inView = _inSurfaceView && !soundOnly;
    Future<void>? matched;
    if (inView && !_inBrowser) {
      _engineLog ??= PrismaticSurfaceView.logs.listen(_log);
      // A display that switches can take the surfaces and the sound output
      // away, so nothing opens on them before it's done, and the last video
      // doesn't play on behind it.
      if (engine.isOpen) engine.pause();
      matched = displayRate.match(payload);
    } else {
      displayRate.stopped();
    }
    if (_inSurfaceView) {
      // Until it's loaded, the engine can't check a server's certificate.
      await PrismaticSurfaceView.warmUp();
      await matched;
      if (turn != _turn) return;
    }
    // The engine reads the start of the file while the player's view comes up.
    // An open that fails first leaves nothing waiting for the view, so its
    // timeout isn't reported as uncaught.
    final windowsCame = inView ? (_windows()..ignore()) : null;
    final drawsHere = !soundOnly && !onAirPlay;
    final window = windowsCame == null && drawsHere
        ? await _underSurface(payload)
        : null;
    final handle = windowsCame == null && window == null && drawsHere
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
    _streamOrigin = _originOf(url);
    _streamHeaders = payload.headers;
    _streamEndless = payload.isLive && !MediaStreamResolver.isHlsUrl(url);
    final start = _unopenedAt ?? startPosition;
    engine.open(
      _source(url, _streamHeaders, endless: _streamEndless),
      videoSink: handle == null
          ? null
          : (texture: handle.texture, push: handle.push),
      videoUnder: window,
      // At zero the engine joins a growing playlist at its live edge, and a
      // recording that's still being written is watched from its beginning.
      start: payload.declaredDurationMs != null && start == Duration.zero
          ? const Duration(microseconds: 1)
          : start,
      audioTrack: payload.audioStreamIndex ?? -1,
      allowHardwareDecoding: _prefs.get(
        UserPreferences.prismaticHardwareDecoding,
      ),
    );
    _unopenedAt = null;
    _outputReopened = false;
    _shownCrop = null;
    _writeCrop(engine);
    unawaited(_placeUnder());
    if (!soundOnly) {
      unawaited(startLetterboxCropper(letterboxCropper, _prefs, url));
    }
    updateSubtitleDelaySession(payload.subtitleDelaySessionId);
    _secondDelay = payload.secondarySubtitleDelaySeconds;
    _secondOffset = payload.secondarySubtitleOffset ?? 0;
    _secondFontSize = payload.secondarySubtitleFontSize;
    _secondColor = payload.secondarySubtitleTextColor;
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
    _fitSubtitles();
    await setSecondarySubtitle(
      embeddedTrackId: payload.secondarySubtitleTrackId,
      url: payload.secondarySubtitleUrl,
    );
    final events = _events = engine.events.listen(_onEvent);
    unawaited(_writeBufferAhead(engine, payload));
    _startPump();
    _buffering.add(true);
    if (windowsCame != null) {
      engine.pause();
      final windows = await windowsCame;
      if (turn != _turn) return;
      engine.showOnWindow(
        windows.window,
        decoderWindow: windows.decoder,
        seek: false,
      );
      _shown = events;
    }
    // The engine plays from the moment it opens unless it is told to hold.
    if (_playsOnceOpen) {
      engine.play();
    } else {
      engine.pause();
    }
  }

  /// Has the engine load the open video as far ahead as the viewer picked. Live
  /// TV, music and what the server converts keep the engine's own amount.
  Future<void> _writeBufferAhead(
    PrismaticController engine,
    MediaPayload payload,
  ) async {
    final url = payload.url;
    final seconds = bufferAheadSeconds(_prefs.get(UserPreferences.bufferAhead));
    if (seconds == 0 ||
        _soundOnly ||
        payload.isLive ||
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
    final uri = Uri.tryParse(url) ?? Uri();
    final certificate = clientCertificateFor(uri.host);
    final accepted = acceptedCertificateFor(uri);
    // Addresses in a browser carry their token already, and with a header it
    // asks another server for leave before every request.
    final (plain, sent) = _loginAsHeader(url, kIsWeb ? const {} : headers);
    return HttpMediaSource(
      plain,
      headers: sent,
      allowUntrusted: accepted != null,
      acceptedCertificate: accepted,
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

  /// What the engine was last told to do and when, for the report of a crash.
  static final lastAction = ValueNotifier<String?>(null);

  static void _mark(String action) => lastAction.value =
      '$action@${DateTime.now().toIso8601String().substring(11, 19)}';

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
    awaitsSoundDevice.value = false;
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
        // Only now is it known which decoder plays the video.
        _fitSubtitles();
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
        awaitsSoundDevice.value = false;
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
          // A browser can say that it plays a film and still refuse it. A
          // channel is only tried again.
          MediaFailure.decoder
              when _inBrowser && !isLive => 'video_decoder_failure',
          // The server may still be able to convert it.
          MediaFailure.open ||
          MediaFailure.unsupported ||
          MediaFailure.decoder ||
          MediaFailure.internal => 'unsupported_container',
          _ => null,
        };
        if (_inBrowser &&
            failure == MediaFailure.decoder &&
            item is Map &&
            const {'hevc', 'h265'}.contains(item['videoCodec'])) {
          refusesHevc = true;
        }
        final eventId = kind == 'video_decoder_failure' ? '$_turn' : null;
        _errors.add({
          'event': 'playerError',
          'message': message,
          'kind': kind,
          'recoverable': kind != null,
          'decoderFailureEventId': ?eventId,
        });
        // This one retries a channel or shows the message, unless the first
        // already led to another try.
        _errors.add({
          'event': 'error',
          'message': message,
          'decoderFailureEventId': ?eventId,
        });
      case EngineEventKind.audioUnsupported:
        _errors.add({
          'event': 'playerError',
          'message':
              "Prismatic Engine can't decode audio stream ${event.code}.",
          'kind': 'unsupported_audio',
          'recoverable': true,
          'playsOn': true,
          'audioContainerIndex': event.code,
        });
      case EngineEventKind.outputLost:
        if (_inSurfaceView) {
          unawaited(_onSurfaceOutputLost(event.code));
        } else {
          _reportOutputLost(event.code);
        }
      case EngineEventKind.buffering:
        _stalled = event.code == 1;
        if (_stalled && _firstPresented && !_seeking) _rebuffers++;
        _buffering.add(isBuffering);
      case EngineEventKind.audioWaiting:
        // What the engine still had to say comes in after a stop too.
        awaitsSoundDevice.value =
            event.code == 1 && (_pump?.isActive ?? false);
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
      case EngineEventKind.pictureSized:
        // The server gives the size the picture is stored at, which can
        // include a part its container trims off.
        final size = engine?.pictureSize;
        if (size == null) break;
        _fullSize = Size(size.width.toDouble(), size.height.toDouble());
        _layOut();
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
      inPictureInPicture.value = engine.inPictureInPicture;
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
    _playsOnceOpen = true;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _mark('play');
    engine.play();
  }

  @override
  Future<void> pause() async {
    _playsOnceOpen = false;
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _mark('pause');
    engine.pause();
  }

  @override
  Future<void> stop() async {
    _turn++;
    _unopenedAt = null;
    _cropper?.cancel();
    _leaveUnderlay();
    texture.value = null;
    _shown = null;
    displayRate.stopped();
    _setSubtitleLoading(false);
    awaitsSoundDevice.value = false;
    // The next video would get this one's position from it.
    _pump?.cancel();
    if (!isDisposed) _playing.add(false);
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _mark('stop');
    engine.stop();
  }

  @override
  Future<void> seekTo(Duration position) async {
    if (_unopenedAt != null) {
      _unopenedAt = position;
      return;
    }
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _seeking = true;
    _mark('seek');
    engine.seek(position);
  }

  @override
  Duration get position =>
      _unopenedAt ?? _controller?.position ?? Duration.zero;

  bool get hardwareDecoding => _controller?.hardwareDecoding ?? false;

  /// Whether HDR video reaches the screen as HDR, or null where that isn't
  /// known. The texture is always SDR.
  Future<bool?> showsHdr() async {
    if (_inSurfaceView) return null;
    if (!underlay.value) return false;
    return _runnerWindow == null ? null : AutoHdrSwitcher.displayHdrState();
  }

  @override
  Duration get duration => _controller?.duration ?? Duration.zero;

  @override
  Duration get buffer => _controller?.buffered ?? Duration.zero;

  @override
  bool get isPlaying {
    final engine = _controller;
    return engine != null && engine.isOpen && !engine.isPaused;
  }

  /// Whether the engine paused the video and not the viewer, as it does at the
  /// end of one whose pictures are far behind its sound.
  bool get pausedByItself {
    final engine = _controller;
    return engine != null &&
        engine.isOpen &&
        engine.isPaused &&
        _playsOnceOpen &&
        !_ended;
  }

  @override
  bool get supportsPictureInPicture =>
      _inBrowser && (_controller?.canPictureInPicture ?? false);

  @override
  final ValueNotifier<bool> inPictureInPicture = ValueNotifier(false);

  @override
  Future<void> enterPictureInPicture() async =>
      _controller?.setPictureInPicture(true);

  @override
  Future<void> exitPictureInPicture() async {
    _controller?.setPictureInPicture(false);
    if (!isDisposed) inPictureInPicture.value = false;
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

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    if (airPlayTakesVideo) return airPlayDeviceProfile();
    if (_inBrowser) {
      return prismaticBrowserDeviceProfile(
        _prefs,
        hevcDirectPlayOnly: refusesHevc,
      );
    }
    final mapsDolbyVision = _mapsDolbyVision;
    return PlatformDetection.isWindows || PlatformDetection.isLinux
        ? prismaticDesktopDeviceProfile(
            _prefs,
            mapsDolbyVision: mapsDolbyVision,
          )
        : prismaticHardwareDeviceProfile(
            _prefs,
            mapsDolbyVision: mapsDolbyVision,
          );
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
    if (engine == null || !engine.isOpen || index < 1 || onAirPlay) return;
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
    _originOf(url) == _streamOrigin ? _streamHeaders : const {},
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
  SubtitleStyle _secondSubtitleStyle(SubtitleStyle first) {
    final size = _secondFontSize;
    return SubtitleStyle(
      font: first.font,
      size: size == null
          ? first.size
          : subtitleCanvasFontSize(size) * _textScale,
      bold: first.bold,
      color: _secondColor ?? first.color,
      outlineColor: first.outlineColor,
      outline: first.outline,
      backColor: first.backColor,
      boxed: first.boxed,
      shadow: first.shadow,
      blur: first.blur,
      margin: (secondarySubtitleGap + _secondOffset) * 720,
    );
  }

  void _writeSubtitleStyles(PrismaticController engine) {
    final style = _subtitleStyle?.call(_textScale);
    if (style != null) engine.setSubtitleStyle(style);
    engine.setSubtitleStyle(
      _secondSubtitleStyle(style ?? const SubtitleStyle()),
      second: true,
    );
  }

  /// How much of the player its controls cover, kept because every new video
  /// starts at zero.
  ({double share, double aspectRatio}) _clearance = (
    share: 0,
    aspectRatio: 16 / 9,
  );

  @override
  Future<void> setSubtitleClearance(
    double share, {
    double aspectRatio = 16 / 9,
  }) async {
    _clearance = (share: share, aspectRatio: aspectRatio);
    _fitSubtitles();
  }

  /// Places and sizes the subtitles for the picture as it's shown now.
  void _fitSubtitles() {
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    // Android's own decoder draws on a surface to itself. The subtitles are on
    // another one, and a zoom doesn't cut anything off that.
    final apart = _inSurfaceView && !_inBrowser && engine.hardwareDecoding;
    engine.setSubtitleClearance(
      pictureSubtitleClearance(
        _clearance.share,
        playerAspectRatio: _clearance.aspectRatio,
        pictureAspectRatio: _pictureSize.aspectRatio,
        fit: apart && _clearance.share == 0 ? BoxFit.contain : _underFit,
      ),
    );
    // A zoomed or stretched picture enlarges its text by itself.
    final textScale = apart || _underFit == BoxFit.contain
        ? textSubtitleFrameScale(
            frameAspect: _pictureSize.aspectRatio,
            screenAspect: _clearance.aspectRatio,
          )
        : 1.0;
    if (textScale == _textScale) return;
    _textScale = textScale;
    _writeSubtitleStyles(engine);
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
    // On an Apple TV the engine only passes on the E-AC-3 that carries Atmos.
    if (PlatformDetection.isAppleTV) return const {CodedSound.eac3};
    return {
      for (final codec in _prefs.resolvedPassthroughCodecs())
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
    _subtitleStyle = (textScale) => engineSubtitleStyle(
      textScale: textScale,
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
      // A font that isn't on this device leaves the engine's own. In a browser
      // the engine fetches what it needs from the web app's own folder.
      font: files == null && !_inBrowser ? '' : family,
      fontsDir: _inBrowser
          ? webFontsDir
          : files == null
          ? ''
          : File(files.regular).parent.path,
      scaleScripts: _prefs.get(UserPreferences.assDirectPlay),
    );
    final engine = _controller;
    if (engine == null || !engine.isOpen) return;
    _writeSubtitleStyles(engine);
  }

  /// Where the web app has the fonts for subtitles.
  static const webFontsDir = 'vendor/fonts';

  /// The app's subtitle settings as the engine draws them. The engine
  /// measures on a picture 720 lines tall.
  @visibleForTesting
  static SubtitleStyle engineSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    required double fontSize,
    double textScale = 1,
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
    final size = subtitleCanvasFontSize(fontSize);
    final boxed =
        backgroundColor != null && (backgroundColor >> 24) & 0xff != 0;
    final shadowed = !boxed && shadowColor != 0;
    return SubtitleStyle(
      font: font,
      fontsDir: fontsDir,
      size: size * textScale,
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
  bool get supportsRuntimeTrackSelection => !airPlayTakesVideo;

  @override
  bool get supportsDirectPlayAudioSwitch => true;

  @override
  bool get canRenderBitmapSubtitles => !airPlayTakesVideo;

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
  Future<bool> resumeLiveEdge() async {
    final edge = liveSeekWindow?.edge;
    if (_ended || edge == null) return false;
    await seekTo(edge);
    return true;
  }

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
    final engine = _controller;
    if (engine != null && engine.isOpen) _writeCrop(engine);
    _layOut();
  }

  /// Sizes the texture and fits the subtitles for the picture's size now.
  void _layOut() {
    final next = _nextTexture;
    if (next != null) _nextTexture = (id: next.id, size: _pictureSize);
    if (texture.value != null) texture.value = _nextTexture;
    _fitSubtitles();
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
      LetterboxCrop.fillsWindow(crop.value, width: width, height: height);

  /// Ends the engine's session before the app closes. Its threads draw into
  /// the window's display and decode on the GPU, and neither survives the
  /// process shutting down around them.
  void closeForExit() {
    _pump?.cancel();
    _events?.cancel();
    _local?.dispose();
    _airPlay?.dispose();
    _controller = _local = _airPlay = null;
  }

  @override
  void dispose() {
    isDisposed = true;
    _prefs.removeListener(_onPreferencesChanged);
    closeForExit();
    _leaveUnderlay();
    underlay.dispose();
    underShownBy.dispose();
    inPictureInPicture.dispose();
    awaitsSoundDevice.dispose();
    texture.dispose();
    crop.dispose();
    displayRate.release();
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
