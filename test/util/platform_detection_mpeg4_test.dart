import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  tearDown(() => PlatformDetection.setMediaCodecCapabilities(null));

  test('a codec result saved before the ASP key existed sets no limit', () {
    PlatformDetection.setMediaCodecCapabilities({
      'supportsMpeg4': true,
      'supportsAv1Hardware': false,
    });

    expect(PlatformDetection.supportsMpeg4, isTrue);
    expect(PlatformDetection.mpeg4AspDropsBFrames, isFalse);
  });

  test('a decoder that drops ASP B-frames is reported', () {
    PlatformDetection.setMediaCodecCapabilities({
      'supportsMpeg4': true,
      'mpeg4AspDropsBFrames': true,
    });

    expect(PlatformDetection.mpeg4AspDropsBFrames, isTrue);
  });
}
