import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../../../playback/prismatic_backend.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import 'native_airplay_channel.dart';

class AirPlayCommandBridge {
  final NativeAirPlayChannel _native;
  final PlaybackManager _manager;
  final UserPreferences _prefs;

  /// Whether a TV shows the engine's video.
  final ValueListenable<bool> _onTv;

  StreamSubscription<Map<String, dynamic>>? _sub;
  StreamSubscription<PlaybackBringupState>? _readySub;
  bool _started = false;
  bool _moving = false;

  /// The AirPlay output the open video can go to, null without one.
  String? _route;

  /// Outputs that turned out to have no screen.
  final _speakers = <String>{};
  int _checks = 0;

  AirPlayCommandBridge(
    this._native,
    this._manager,
    this._prefs, {
    ValueListenable<bool>? onTv,
  }) : _onTv = onTv ?? PrismaticAirPlayEngine.instance.onTv;

  void start() {
    if (_started) return;
    _started = true;
    _sub = _native.airPlayEventStream().listen(
      _handleEvent,
      onError: (_) {},
    );
    _readySub = _manager.bringupStateStream
        .where((state) => state.phase == PlaybackBringupPhase.ready)
        .listen((_) => _checkForTv());
    if (PlatformDetection.isMacOS) _onTv.addListener(_followTv);
  }

  Future<void> dispose() async {
    _onTv.removeListener(_followTv);
    await _sub?.cancel();
    await _readySub?.cancel();
    _sub = null;
    _readySub = null;
    _route = null;
    _started = false;
  }

  void _handleEvent(Map<String, dynamic> event) {
    final kind = event['kind'] as String?;
    if (kind != 'airPlay') return;

    switch (event['state'] as String?) {
      case 'connected' || 'disconnected':
        final route = _route = event['route'] as String?;
        _moveVideo(toAirPlay: route != null && !_speakers.contains(route));
      case 'command':
        _handleCommand(event);
    }
  }

  /// The Mac picks a TV for one player instead of the whole app, so there's no
  /// route to go by.
  void _followTv() {
    final onTv = _onTv.value;
    // Between two videos a TV shows none and is still picked.
    if (!onTv && _manager.bringupState.phase != PlaybackBringupPhase.ready) {
      return;
    }
    _route = onTv ? 'tv' : null;
    _moveVideo(toAirPlay: onTv);
  }

  void _handleCommand(Map<String, dynamic> event) {
    switch (event['command'] as String?) {
      case 'play':
        _manager.resume();
      case 'pause':
        _manager.pause();
      case 'seek':
        final ticks = event['positionTicks'] as int?;
        if (ticks != null) {
          _manager.seekTo(Duration(microseconds: ticks ~/ 10));
        }
    }
  }

  /// Moves the open video to the TV or back. A route that changes while that
  /// runs is looked at again after.
  Future<void> _moveVideo({required bool toAirPlay}) async {
    PrismaticBackend.airPlayTakesVideo = toAirPlay;
    if (_moving || !PrismaticBackend.pickedIn(_prefs)) return;
    _moving = true;
    // A video that only just moved doesn't play yet, so until it's ready the
    // viewer's last pause or play decides.
    final playing = _manager.bringupState.phase == PlaybackBringupPhase.ready
        ? _manager.backend?.isPlaying
        : !_manager.viewerPaused;
    try {
      bool settledFor;
      do {
        settledFor = PrismaticBackend.airPlayTakesVideo;
        if (_hasVideo && _onAirPlay != settledFor) {
          await _manager.reselectBackend(reason: 'AirPlay', autoPlay: playing);
        }
      } while (settledFor != PrismaticBackend.airPlayTakesVideo);
    } finally {
      _moving = false;
    }
    unawaited(_checkForTv());
  }

  bool get _hasVideo =>
      _manager.currentResolution?.mediaType.toLowerCase() == 'video';

  bool get _onAirPlay {
    final backend = _manager.backend;
    return backend is PrismaticBackend && backend.onAirPlay;
  }

  /// A TV looks the same as a speaker until a video plays on it. When nothing
  /// shows the picture it's a speaker, and the video comes back.
  Future<void> _checkForTv() async {
    final route = _route;
    if (route == null || !PrismaticBackend.pickedIn(_prefs)) return;
    final check = ++_checks;
    for (var secondsPlayed = 0; secondsPlayed < 8;) {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (check != _checks || route != _route) return;
      if (!_hasVideo || !_onAirPlay || _onTv.value) return;
      if (_manager.backend?.isPlaying ?? false) secondsPlayed++;
    }
    _speakers.add(route);
    await _moveVideo(toAirPlay: false);
  }
}
