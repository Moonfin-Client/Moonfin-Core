import 'package:playback_core/playback_core.dart';

import 'aether_backend.dart';
import 'html_video_backend.dart';
import 'media3_player_backend.dart';
import 'media_kit_player_backend.dart';
import 'native_apple_player_backend.dart';
import 'prismatic_backend.dart';

/// The range [backend] honors for a delay, or null when it cant offset this
/// track at all. Either bound being null means it takes anything.
(double?, double?)? delayLimitsFor(PlayerBackend? backend, {required bool audio}) {
  if (backend is MediaKitPlayerBackend) return (null, null);
  if (backend is Media3PlayerBackend) {
    return audio ? (-2.0, 2.0) : (-5.0, 5.0);
  }
  if (backend is AetherBackend ||
      backend is NativeApplePlayerBackend ||
      backend is PrismaticBackend) {
    return audio ? (-2.0, 2.0) : (null, null);
  }
  if (backend is HtmlVideoBackend) return audio ? null : (-5.0, 5.0);
  return null;
}
