import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:prismatic_texture/prismatic_texture.dart';

import '../data/services/youtube_stream_resolver.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'appletv_preview_player.dart';
import 'prismatic_backend.dart';

/// Whether previews and trailers play on the Prismatic Engine, which they do on
/// Apple devices once the viewer picked it.
bool enginePlaysPreviews(UserPreferences prefs) =>
    PlatformDetection.useApplePreviewPlayer && PrismaticBackend.pickedIn(prefs);

/// The player for a preview or trailer on Apple devices. On the engine a
/// YouTube video plays in a variant no taller than [maxHeight].
AppleTvPreviewPlayer createApplePreviewPlayer(
  UserPreferences prefs, {
  int maxHeight = 1080,
}) => enginePlaysPreviews(prefs)
    ? PrismaticPreviewPlayer(prefs, maxHeight: maxHeight)
    : AppleTvPreviewPlayer();

/// Plays previews on the Prismatic Engine, each in a texture of its own.
class PrismaticPreviewPlayer extends AppleTvPreviewPlayer {
  PrismaticPreviewPlayer(
    this._prefs, {
    this.maxHeight = 1080,
    PrismaticController? engine,
  }) : _engine = PrismaticBackend.loadEngine(engine) {
    // iOS and tvOS leave the engine playing behind other apps.
    if (!PlatformDetection.isMacOS) {
      _lifecycle = AppLifecycleListener(
        onHide: () => _hold(true),
        onShow: () => _hold(false),
      );
    }
  }

  /// Textures no preview is using. The engine writes to one from a thread of
  /// its own, so they are kept and used again.
  static final _spareTextures = <PrismaticTextureHandle>[];

  final UserPreferences _prefs;
  final int maxHeight;
  final PrismaticController _engine;
  PrismaticTextureHandle? _texture;
  Size _pictureSize = Size.zero;
  Completer<void>? _opening;
  bool _hasSound = false;
  bool _playing = false;
  bool _closed = false;
  AppLifecycleListener? _lifecycle;

  @override
  Size get pictureSize => _pictureSize;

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
    bool live = false,
    Duration startPosition = Duration.zero,
    String? audioLanguage,
  }) {
    if (_closed) return Future.value();
    _giveUpOpening();
    textureId = null;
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
    _playing = false;
    _hasSound = volume > 0;
    _engine.open(
      PrismaticBackend.remoteSource(address, headers),
      videoSink: (texture: texture.texture, push: texture.push),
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
    if (picture == null) {
      throw StateError("Prismatic Engine couldn't open the preview");
    }
    _pictureSize = Size(picture.width.toDouble(), picture.height.toDouble());
    textureId = texture.id;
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
    _giveUpOpening();
    _lifecycle?.dispose();
    // Nothing writes to the texture once this returns.
    _engine.dispose();
    final texture = _texture;
    if (texture != null) _spareTextures.add(texture);
    await super.dispose();
  }
}
