import 'package:flutter/foundation.dart' show kIsWeb;

import '../../../preference/user_preferences.dart';

/// A Home gesture can come before the first hover and outlive its player.
class HomePreviewAudio {
  bool _unlocked = !kIsWeb;

  void markUserGesture() => _unlocked = true;

  double level(UserPreferences prefs) =>
      _unlocked && prefs.get(UserPreferences.previewAudioEnabled)
      ? prefs.get(UserPreferences.previewVolume).toDouble()
      : 0.0;
}
