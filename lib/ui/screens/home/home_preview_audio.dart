import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart';

import '../../../preference/user_preferences.dart';

/// A Home gesture can come before the first hover and outlive its player.
class HomePreviewAudio {
  bool _unlocked = !kIsWeb;

  void markUserGesture([PointerEvent? event]) {
    if (event == null ||
        (event is PointerDownEvent && event.kind == PointerDeviceKind.mouse) ||
        (event is PointerUpEvent && event.kind != PointerDeviceKind.mouse)) {
      _unlocked = true;
    }
  }

  void blockAudio() => _unlocked = false;

  double level(UserPreferences prefs) =>
      _unlocked && prefs.get(UserPreferences.previewAudioEnabled)
      ? prefs.get(UserPreferences.previewVolume).toDouble()
      : 0.0;
}
