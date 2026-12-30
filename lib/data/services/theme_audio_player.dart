import 'package:flutter/services.dart';
import 'package:media_kit/media_kit.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:server_core/server_core.dart';

import '../../playback/mpv_client_certificate.dart';
import '../../playback/mpv_player_registry.dart';
import '../../playback/prismatic_backend.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';

abstract class ThemeAudioPlayer {
  ThemeAudioPlayer();

  /// [nextUrl] makes a fresh link to the song, for a repeat that has to open it
  /// again.
  factory ThemeAudioPlayer.create(
    UserPreferences prefs, {
    required Future<String?> Function() nextUrl,
  }) => onSystemPlayer(prefs)
      ? AppleTvThemeAudioPlayer()
      : PrismaticBackend.pickedIn(prefs)
      ? PrismaticThemeAudioPlayer(nextUrl)
      : MediaKitThemeAudioPlayer();

  static bool onSystemPlayer(UserPreferences prefs) =>
      PlatformDetection.useApplePreviewPlayer &&
      !PrismaticBackend.pickedIn(prefs);

  // The last volume set. On Web, media_kit only updates state.volume when the
  // volumechange event arrives, so right after setVolume(0) it can still read
  // its default of 100.
  double _volume = 0;

  double get currentVolume => _volume;

  Future<void> setVolume(double volume) {
    _volume = volume;
    return _applyVolume();
  }

  Future<void> _applyVolume();
  Future<void> open(String url, {required bool loop});
  Future<void> pause();
  Future<void> dispose();
}

class PrismaticThemeAudioPlayer extends ThemeAudioPlayer {
  PrismaticThemeAudioPlayer(this._nextUrl, {PrismaticController? engine})
    : _engine = PrismaticBackend.loadEngine(engine);

  final Future<String?> Function() _nextUrl;
  final PrismaticController _engine;

  /// As loud as the player used otherwise. Apple's takes a plain gain, and
  /// libmpv cubes its percent.
  @override
  Future<void> _applyVolume() async {
    if (!_engine.isOpen) return;
    final level = _volume / 100;
    _engine.setVolume(
      PlatformDetection.useApplePreviewPlayer ? level : level * level * level,
    );
  }

  @override
  Future<void> open(String url, {required bool loop}) async {
    if (loop) {
      _engine.events
          .where((event) => event.kind == EngineEventKind.ended)
          .listen((_) => _repeat());
    }
    _start(url);
  }

  /// The engine is done with a song at its end, so a repeat opens it again. The
  /// link it played from can be too old by then.
  Future<void> _repeat() async {
    try {
      final url = await _nextUrl();
      if (url != null && _engine.isOpen) _start(url);
    } catch (_) {}
  }

  void _start(String url) {
    _engine.open(PrismaticBackend.remoteSource(url, serverStreamHeaders));
    _applyVolume();
  }

  @override
  Future<void> pause() async {
    if (_engine.isOpen) _engine.pause();
  }

  @override
  Future<void> dispose() async => _engine.dispose();
}

class MediaKitThemeAudioPlayer extends ThemeAudioPlayer {
  final Player _player = MpvPlayerRegistry.instance.create();

  @override
  Future<void> _applyVolume() => _player.setVolume(_volume);

  @override
  Future<void> open(String url, {required bool loop}) async {
    await applyMpvClientCertificate(_player, url);
    await _player.open(Media(url, httpHeaders: serverStreamHeaders));
    if (loop) await _player.setPlaylistMode(PlaylistMode.loop);
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> dispose() => MpvPlayerRegistry.instance.dispose(_player);
}

class AppleTvThemeAudioPlayer extends ThemeAudioPlayer {
  static const _channel = MethodChannel('moonfin/appletv_theme_music');
  static int _nextToken = 0;

  final int _token = _nextToken++;

  Future<void> _send(String method, [Map<String, dynamic>? extra]) async {
    try {
      await _channel.invokeMethod(method, {'token': _token, ...?extra});
    } catch (_) {}
  }

  @override
  Future<void> _applyVolume() => _send('setVolume', {'volume': _volume});

  @override
  Future<void> open(String url, {required bool loop}) =>
      _send('open', {'url': url, 'loop': loop});

  @override
  Future<void> pause() => _send('stop');

  @override
  Future<void> dispose() => _send('stop');
}
