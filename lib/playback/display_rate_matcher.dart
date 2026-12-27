import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';

import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import 'media3_playback_status.dart';

/// Has an Android TV show a video at a refresh rate that suits it, for the
/// player that draws in the Prismatic Engine's own view.
class DisplayRateMatcher {
  DisplayRateMatcher(this._prefs, this._log);

  static const _channel = MethodChannel('moonfin/display_rate');

  final UserPreferences _prefs;
  final void Function(String line) _log;

  /// The rate of the video the TV is switching for, while its start waits.
  final ValueNotifier<double?> matchingFps = ValueNotifier(null);

  /// The setting and the display mode, for the playback information panel.
  final status = Media3PlaybackStatus();

  /// How many places on screen show the video.
  int _views = 0;
  bool _holding = false;
  bool _playing = false;

  /// Switches the TV for the video in [payload] and waits until it's done.
  Future<void> match(MediaPayload payload) async {
    final behavior = _prefs.get(UserPreferences.refreshRateSwitchingBehavior);
    final enabled = behavior != RefreshRateSwitchingBehavior.disabled;
    status
      ..reset()
      ..switchingEnabled = enabled
      ..switchingBehavior = behavior.name.toLowerCase();
    if (!enabled) return release();
    _holding = _playing = true;
    final fps = payload.videoFrameRate;
    try {
      final mode = await _channel.invokeMapMethod<String, Object?>('match', {
        'frameRate': fps,
        'width': payload.videoWidth,
        'height': payload.videoHeight,
        'scaleOnTv': behavior == RefreshRateSwitchingBehavior.scaleOnTv,
      });
      if (mode == null) return;
      status
        ..displayWidth = mode['width'] as int
        ..displayHeight = mode['height'] as int
        ..displayRefreshRate = mode['refreshRate'] as double;
      final at =
          '${status.displayWidth}x${status.displayHeight} at '
          '${status.displayRefreshRate!.toStringAsFixed(3)} Hz';
      final switching = mode['switching'] as bool;
      _log(
        '${switching ? 'switching the display to' : 'the display stays at'} '
        '$at for ${fps == null ? 'an unknown frame rate' : '$fps fps'}',
      );
      final offered = mode['offered'];
      if (offered != null) _log('no display mode suits it out of $offered');
      if (!switching) return;
      matchingFps.value = fps;
      final waited = await _channel.invokeMethod<int>('awaitSwitch', {
        'startDelayMs': _prefs.get(UserPreferences.videoStartDelay),
      });
      _log('the start waited $waited ms for the display');
    } on PlatformException catch (error) {
      _log("the display couldn't be switched: ${error.message}");
    } finally {
      matchingFps.value = null;
    }
  }

  /// The video stopped, or music took over. The next one can follow straight
  /// away while the player is still up, so the display only goes back at once
  /// when it isn't.
  void stopped() {
    _playing = false;
    release(now: _views == 0);
  }

  void viewCame() {
    _views++;
    _log('a video view came up, $_views now');
  }

  void viewLeft() {
    _views--;
    _log('a video view went, $_views left');
    if (_views == 0 && !_playing) release();
  }

  /// Gives the display back to the mode it had before the first video.
  Future<void> release({bool now = true}) async {
    if (!_holding) return;
    if (now) _holding = false;
    _log(
      now
          ? 'the display goes back to its own mode'
          : 'the display goes back to its own mode unless a video follows',
    );
    await _channel.invokeMethod<void>('release', {'now': now});
  }
}
