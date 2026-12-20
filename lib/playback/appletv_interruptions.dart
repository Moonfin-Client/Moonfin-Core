import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';

import 'prismatic_backend.dart';

/// Pauses the Prismatic Engine on Apple TV when the system takes the sound,
/// and resumes it once tvOS allows that. The other players there do it
/// themselves.
class AppleTvInterruptions {
  AppleTvInterruptions(this._manager);

  static const _channel = MethodChannel('moonfin/appletv_audio');

  final PlaybackManager _manager;
  bool _resumeAfter = false;

  void start() {
    _channel.setMethodCallHandler(_onCall);
    // Once playback is going again, the end of an interruption has nothing
    // left to resume.
    _manager.state.playingStream.listen((playing) {
      if (playing) _resumeAfter = false;
    });
  }

  Future<void> _onCall(MethodCall call) async {
    if (_manager.backend is! PrismaticBackend) return;
    switch (call.method) {
      case 'interruptionBegan':
        _resumeAfter = _manager.state.isPlaying;
        if (_resumeAfter) await _manager.pause();
      case 'interruptionEnded':
        final resume = _resumeAfter && call.arguments == true;
        _resumeAfter = false;
        if (!resume) return;
        await _channel.invokeMethod<void>('activateSession');
        await _manager.resume();
    }
  }
}
