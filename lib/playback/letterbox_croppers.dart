import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import 'prismatic_backend.dart';

/// Hands the user's crop settings to [cropper].
Future<void> configureLetterboxCropper(
  LetterboxCropper cropper,
  UserPreferences prefs,
) async {
  final seconds = prefs.get(UserPreferences.cropBlackBarsIntervalSeconds);
  await cropper.setRecropInterval(Duration(seconds: seconds));
  await cropper.setEnabled(prefs.get(UserPreferences.cropBlackBars));
}

/// Has [cropper] look for bars in the video that was just opened at [url].
Future<void> startLetterboxCropper(
  LetterboxCropper cropper,
  UserPreferences prefs,
  String url,
) async {
  await configureLetterboxCropper(cropper, prefs);
  await cropper.onSourceOpened(url);
}

/// True where a cropper actually runs: Linux/Windows libmpv, Android Media3
/// (and libmpv if that engine is selected), and the Prismatic Engine on
/// Windows and the web.
///
/// Hidden on iOS, macOS, tvOS, and the web's own player.
bool letterboxCropAvailable() =>
    PlatformDetection.isLinux ||
    PlatformDetection.isWindows ||
    PlatformDetection.isAndroid ||
    PlatformDetection.isWeb &&
        PrismaticBackend.pickedIn(GetIt.instance<UserPreferences>());

/// Settings / search-index gate. The Prismatic Engine only crops on Windows
/// and the web.
bool letterboxCropSettingVisible() =>
    PrismaticBackend.pickedIn(GetIt.instance<UserPreferences>())
    ? PlatformDetection.isWindows || PlatformDetection.isWeb
    : letterboxCropAvailable();

/// iOS/macOS Aether. Sample via AVPlayerItemVideoOutput, crop with
/// AVVideoComposition. HDR / Dolby Vision make a composition path painful.
class AetherLetterboxCropper extends UnsupportedLetterboxCropper {
  const AetherLetterboxCropper()
    : super(
        unimplementedReason:
            'Aether: needs frame sampling + AVVideoComposition crop; '
            'HDR/Dolby Vision blocks a cheap composition path.',
      );
}

/// tvOS Aether. Same as [AetherLetterboxCropper].
class AppleTvLetterboxCropper extends UnsupportedLetterboxCropper {
  const AppleTvLetterboxCropper()
    : super(
        unimplementedReason:
            'tvOS Aether: needs frame sampling + AVVideoComposition crop.',
      );
}

/// Web HTML video / HLS. CSS object-fit cover is not cropdetect.
class HtmlLetterboxCropper extends UnsupportedLetterboxCropper {
  const HtmlLetterboxCropper()
    : super(
        unimplementedReason:
            'HTML video: object-fit cover is not encoded-bar crop.',
      );
}
