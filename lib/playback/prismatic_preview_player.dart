import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../data/services/youtube_stream_resolver.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'appletv_preview_player.dart';
import 'prismatic_backend.dart';
import 'subtitle_clearance.dart';
import 'texture_preview_player.dart';

/// Whether previews and trailers play in a [TexturePreviewPlayer].
bool usesTexturePreviewPlayer(UserPreferences prefs) =>
    PlatformDetection.useApplePreviewPlayer || PrismaticBackend.pickedIn(prefs);

/// The player for a preview or trailer where [usesTexturePreviewPlayer]. On the
/// engine a YouTube video plays in a variant no taller than [maxHeight].
TexturePreviewPlayer createTexturePreviewPlayer(
  UserPreferences prefs, {
  int maxHeight = 1080,
}) => PrismaticBackend.pickedIn(prefs)
    ? PrismaticPreviewPlayer(prefs, maxHeight: maxHeight)
    : AppleTvPreviewPlayer();

/// Plays previews on the Prismatic Engine, each in a texture of its own, or in
/// an element of the page in a browser.
class PrismaticPreviewPlayer extends TexturePreviewPlayer {
  PrismaticPreviewPlayer(
    this._prefs, {
    this.maxHeight = 1080,
    this._inBrowser = kIsWeb,
    PrismaticController? engine,
  }) : _engine = PrismaticBackend.loadEngine(engine) {
    // Phones and TVs leave the engine playing behind other apps.
    if (!PlatformDetection.isDesktop) {
      _lifecycle = AppLifecycleListener(
        onHide: () => _hold(true),
        onShow: () => _hold(false),
      );
    }
  }

  /// Makes an HDR10 picture look about right on an SDR screen. It's a straight
  /// line close to the engine's own tone mapping, as Flutter has none for a
  /// texture.
  static const _hdr10AsSdr = ColorFilter.matrix([
    1.9, 0, 0, 0, -71, //
    0, 1.9, 0, 0, -71,
    0, 0, 1.9, 0, -71,
    0, 0, 0, 1, 0,
  ]);

  /// Textures no preview is using. The engine writes to one from a thread of
  /// its own, so they are kept and used again.
  static final _spareTextures = <PrismaticTextureHandle>[];

  static int _browserVideos = 0;

  final UserPreferences _prefs;
  final int maxHeight;
  final bool _inBrowser;
  final PrismaticController _engine;
  PrismaticTextureHandle? _texture;

  /// Android's texture, which the engine draws on through a window, and the
  /// window for the next video.
  // shortcut: a window asked for just as a preview is let go of can be left
  // behind, add a call to give one back once that happens often.
  PrismaticWindowTexture? _windowTexture;
  Future<int>? _window;

  /// The one under it, which the device's decoder draws on.
  PrismaticWindowTexture? _decoderTexture;
  Size _pictureSize = Size.zero;
  Completer<void>? _opening;
  bool _hasSound = false;
  bool _playing = false;
  bool _closed = false;
  AppLifecycleListener? _lifecycle;

  @override
  Size get pictureSize => _pictureSize;

  /// A window texture is always 16:9, with the picture as large as fits.
  @override
  Size get textureSize {
    if (_windowTexture == null) return _pictureSize;
    final Size(:width, :height) = _pictureSize;
    return Size(math.max(width, height * 16 / 9), math.max(height, width * 9 / 16));
  }

  /// A browser has no textures, so there [textureId] only says which video this
  /// is, and each gets a view of its own.
  @override
  Widget buildView({required BoxFit fit}) {
    final id = textureId;
    if (!_inBrowser || id == null) return super.buildView(fit: fit);
    return PrismaticSurfaceView(
      key: ValueKey(id),
      fit: fit,
      onReady: (windows) async {
        final (:window, decoder: _) = await windows();
        if (textureId == id && _engine.isOpen) _engine.showOnWindow(window);
      },
    );
  }

  Duration get position => _engine.position;

  Duration get duration => _engine.duration;

  bool get isPlaying => _playing;

  @override
  Stream<Duration> get positionStream => Stream.periodic(
    const Duration(milliseconds: 250),
    (_) => _engine.position,
  );

  /// A trailer that breaks off counts as over, so whoever waits for its end
  /// moves on.
  @override
  Stream<void> get completedStream => _engine.events.where(
    (event) =>
        event.kind == EngineEventKind.ended ||
        event.kind == EngineEventKind.failed && textureId != null,
  );

  /// Done once the first picture is up, held there until [resume], or as soon
  /// as [stop] or another open gives up on it.
  @override
  Future<void> open(
    String url, {
    Map<String, String>? headers,
    double volume = 0,
    Duration startPosition = Duration.zero,
    String? audioLanguage,
  }) {
    if (_closed) return Future.value();
    _giveUpOpening();
    textureId = underTextureId = null;
    final opening = _opening = Completer<void>();
    _open(
      opening,
      url,
      headers ?? const {},
      volume,
      startPosition,
      audioLanguage,
    ).then(
      (_) {
        if (!opening.isCompleted) opening.complete();
      },
      onError: (Object error, StackTrace stack) {
        if (!opening.isCompleted) opening.completeError(error, stack);
      },
    );
    return opening.future;
  }

  Future<void> _open(
    Completer<void> opening,
    String url,
    Map<String, String> headers,
    double volume,
    Duration start,
    String? audioLanguage,
  ) async {
    final address = await YouTubeStreamResolver.singleVariantAddress(
      url,
      maxHeight: maxHeight,
      audioLanguage: audioLanguage,
    );
    if (opening.isCompleted) return;
    final int id;
    int? window;
    if (_inBrowser) {
      id = ++_browserVideos;
    } else if (PlatformDetection.isAndroid) {
      var texture = _windowTexture;
      if (texture == null) {
        texture = await PrismaticWindowTexture.create(
          width: maxHeight * 16 ~/ 9,
          height: maxHeight,
        );
        if (opening.isCompleted) {
          await texture.release();
          return;
        }
        _windowTexture = texture;
      }
      window = await (_window ??= texture.window());
      if (opening.isCompleted) return;
      _window = null;
      id = texture.id;
    } else {
      var texture = _texture;
      if (texture == null) {
        texture = _spareTextures.isEmpty
            ? await PrismaticTexture.create()
            : _spareTextures.removeLast();
        if (opening.isCompleted) {
          _spareTextures.add(texture);
          return;
        }
        _texture = texture;
      }
      id = texture.id;
    }
    final sink = _texture;
    _playing = false;
    _hasSound = volume > 0;
    _engine.open(
      PrismaticBackend.remoteSource(address, headers),
      videoSink: sink == null ? null : (texture: sink.texture, push: sink.push),
      videoWindow: window,
      start: start,
      allowHardwareDecoding: _prefs.get(
        UserPreferences.prismaticHardwareDecoding,
      ),
      sound: _hasSound,
    );
    _engine.pause();
    unawaited(setVolume(volume));
    final picture = await _engine.checkBars();
    if (opening.isCompleted) return;
    if (picture == null) _couldNotOpen();
    _pictureSize = Size(picture.width.toDouble(), picture.height.toDouble());
    final unused = _decoderTexture;
    _decoderTexture = null;
    await unused?.release();
    final windowTexture = _windowTexture;
    // Impeller on Vulkan showed the decoder's texture black.
    if (windowTexture != null &&
        !ImageFilter.isShaderFilterSupported &&
        picture.hdr != PictureHdr.other &&
        (picture.width * picture.height > 1920 * 1080 ||
            PlatformDetection.hasAmlogicDecoder && _engine.hardwareDecoding)) {
      underFilter = picture.hdr == PictureHdr.pq ? _hdr10AsSdr : null;
      await _leaveToDecoder(opening, windowTexture);
      // The decoder shows all of a picture, with what its container trims off.
      final whole = opening.isCompleted ? null : _engine.pictureSize;
      if (whole != null) {
        _pictureSize = Size(whole.width.toDouble(), whole.height.toDouble());
      }
    }
    if (!opening.isCompleted) textureId = id;
  }

  Never _couldNotOpen() =>
      throw StateError("Prismatic Engine couldn't open the preview");

  /// Has the device's decoder draw the open video on a texture under [top].
  /// A TV stick can't copy pictures above 1080p to the engine as fast as they
  /// play, and an Amlogic box can't even at 720p.
  Future<void> _leaveToDecoder(
    Completer<void> opening,
    PrismaticWindowTexture top,
  ) async {
    if (opening.isCompleted) return;
    final under = await PrismaticWindowTexture.forDecoder();
    if (opening.isCompleted) return under.release();
    _decoderTexture = under;
    final window = await (_window ??= top.window());
    if (opening.isCompleted) return;
    final decoder = await under.window();
    if (opening.isCompleted) return;
    _window = null;
    final shown = _engine.events.firstWhere(
      (event) =>
          event.kind == EngineEventKind.seekSettled ||
          event.kind == EngineEventKind.failed,
    );
    _engine.showOnWindow(window, decoderWindow: decoder);
    final event = await Future.any<EngineEvent?>([
      shown,
      opening.future.then((_) => null),
    ]);
    if (event?.kind == EngineEventKind.failed) _couldNotOpen();
    if (!opening.isCompleted) underTextureId = under.id;
  }

  void _giveUpOpening() {
    final opening = _opening;
    _opening = null;
    if (opening != null && !opening.isCompleted) opening.complete();
  }

  void _hold(bool hold) {
    if (!_playing || !_engine.isOpen) return;
    hold ? _engine.pause() : _engine.play();
  }

  @override
  Future<void> resume() async {
    if (!_engine.isOpen) return;
    _playing = true;
    _engine.play();
    // Browsers only let a page start sound after a click, but silence is fine.
    if (_inBrowser && _engine.isPaused) {
      _engine.setVolume(0);
      _engine.play();
    }
  }

  @override
  Future<void> pause() async {
    if (!_engine.isOpen) return;
    _playing = false;
    _engine.pause();
  }

  @override
  Future<void> stop() async {
    _giveUpOpening();
    if (!_engine.isOpen) return;
    _playing = false;
    _engine.stop();
  }

  @override
  Future<void> seek(Duration position) async {
    if (_engine.isOpen) _engine.seek(position);
  }

  /// Shows the subtitle file at [url] over the video that is open.
  void showSubtitles(String url, Map<String, String> headers) {
    if (_engine.isOpen) {
      _engine.openSubtitle(PrismaticBackend.remoteSource(url, headers));
    }
  }

  /// As [PrismaticBackend.setSubtitleClearance], for a view that shows the whole
  /// picture.
  Future<void> setSubtitleClearance(
    double share, {
    double aspectRatio = 16 / 9,
  }) async {
    if (!_engine.isOpen) return;
    _engine.setSubtitleClearance(
      pictureSubtitleClearance(
        share,
        playerAspectRatio: aspectRatio,
        pictureAspectRatio: _pictureSize.aspectRatio,
        fit: BoxFit.contain,
      ),
    );
  }

  /// A silent preview has no sound output, since opening one stops what other
  /// apps play on a phone.
  @override
  Future<void> setVolume(double volume) async {
    if (!_engine.isOpen) return;
    if (volume > 0 && !_hasSound) {
      _hasSound = true;
      _engine.openSound();
    }
    _engine.setVolume(volume.clamp(0, 100) / 100);
  }

  @override
  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    _lifecycle?.dispose();
    await stop();
    // The decoder can take half a second to close on a TV stick, and the app
    // would freeze for that long.
    if (_engine.isOpen) await Future<void>.delayed(const Duration(seconds: 1));
    // Nothing writes to the texture once this returns.
    _engine.dispose();
    final texture = _texture;
    if (texture != null) _spareTextures.add(texture);
    await _windowTexture?.release();
    await _decoderTexture?.release();
  }
}
