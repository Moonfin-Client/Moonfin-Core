import 'package:playback_core/playback_core.dart';

import '../preference/preference_constants.dart';
import '../util/platform_detection.dart';
import 'mpv_crop_capabilities.dart';
import 'mpv_frame_sampler.dart';

/// MediaKit is initialized before the playback backends and settings.
final mpvCropCapabilities = probeMpvCropCapabilities();

/// Media3 uses PixelCopy. With screenshots alone mpv can detect once or on
/// demand, but cannot keep inspecting the original picture under video-crop.
bool letterboxCropAvailable({
  PlaybackEnginePreference engine = PlaybackEnginePreference.media3,
  bool continuous = false,
  MpvCropCapabilities? capabilities,
}) {
  if (PlatformDetection.isAndroid &&
      engine == PlaybackEnginePreference.media3) {
    return true;
  }
  if (PlatformDetection.isApple || PlatformDetection.isWeb) return false;
  final mpv = capabilities ?? mpvCropCapabilities;
  return continuous ? mpv.cropdetect : mpv.available;
}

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
