import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/letterbox_croppers.dart';
import 'package:moonfin/playback/mpv_crop_capabilities.dart';
import 'package:moonfin/preference/preference_constants.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('no scanner or no video-crop leaves cropping unavailable', () {
    final noCrop = MpvCropCapabilities.probe((name, _) => name != 'video-crop');
    final noScanner = MpvCropCapabilities.probe(
      (name, _) => name == 'video-crop',
    );
    expect(noCrop.available, isFalse);
    expect(noScanner.available, isFalse);
  });

  test('hardware download requires both FFmpeg filters', () {
    for (final missing in ['lavfi-hwdownload', 'lavfi-format']) {
      final capabilities = MpvCropCapabilities.probe(
        (name, value) => name != 'vf' || value != missing,
      );
      expect(capabilities.cropdetect, isTrue);
      expect(capabilities.download, isFalse);
    }
    expect(MpvCropCapabilities.probe((_, _) => true).download, isTrue);
  });

  test('screenshot-only mpv offers manual cropping on every mpv platform', () {
    final shots = MpvCropCapabilities.probe((name, _) => name != 'vf');
    for (final platform in [
      TargetPlatform.android,
      TargetPlatform.linux,
      TargetPlatform.windows,
    ]) {
      debugDefaultTargetPlatformOverride = platform;
      bool visible(MpvCropCapabilities caps, {bool continuous = false}) =>
          letterboxCropAvailable(
            engine: PlaybackEnginePreference.mpv,
            capabilities: caps,
            continuous: continuous,
          );
      expect(visible(shots), isTrue);
      expect(visible(shots, continuous: true), isFalse);
      expect(visible(const MpvCropCapabilities()), isFalse);
      expect(
        visible(const MpvCropCapabilities(cropdetect: true), continuous: true),
        isTrue,
      );
    }
  });

  test('Media3 offers both settings without any mpv capabilities', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    for (final continuous in [true, false]) {
      expect(
        letterboxCropAvailable(
          engine: PlaybackEnginePreference.media3,
          capabilities: const MpvCropCapabilities(),
          continuous: continuous,
        ),
        isTrue,
      );
    }
  });
}
