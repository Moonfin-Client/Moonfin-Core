import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/download_quality.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/util/platform_detection.dart';

const _h264Profiles =
    'high,main,baseline,constrained baseline,progressive high,constrained high';

void main() {
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    PlatformDetection.setMediaCodecCapabilities(null);
  });

  void onAndroid(Map<String, dynamic> caps) {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setMediaCodecCapabilities(caps);
  }

  Map<String, String> params({bool av1Fallback = true, int androidSdk = 0}) =>
      downloadVideoParams(
        skipsDisabledAv1Encoding: av1Fallback,
        androidSdk: androidSdk,
        isWeb: false,
      );

  group('downloadVideoParams', () {
    test('a browser download asks for 8-bit H.264 only', () {
      expect(downloadVideoParams(skipsDisabledAv1Encoding: true, isWeb: true), {
        'videoCodec': 'h264',
        'h264-videobitdepth': '8',
        'h264-profile': _h264Profiles,
      });
    });

    test('desktop lists HEVC then H.264 with no limits', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(params(), {'videoCodec': 'hevc,h264'});
    });

    test('a device without an HEVC decoder gets H.264 only', () {
      onAndroid({'supportsAvc': true});
      expect(params(), {
        'videoCodec': 'h264',
        'h264-videobitdepth': '8',
        'h264-profile': _h264Profiles,
      });
    });

    test('HEVC limits follow the decoder probe', () {
      onAndroid({'supportsHevc': true});
      expect(params(), {
        'videoCodec': 'hevc,h264',
        'hevc-videobitdepth': '8',
        'hevc-rangetype': 'SDR',
        'h264-videobitdepth': '8',
        'h264-profile': _h264Profiles,
      });

      onAndroid({
        'supportsHevc': true,
        'supportsHevcMain10': true,
        'supportsHevcHdr10': true,
      });
      expect(params()['hevc-videobitdepth'], '10');
      expect(params()['hevc-rangetype'], 'SDR,HDR10,HLG');
    });

    test('H.264 copies stay within the profiles and level it decodes', () {
      onAndroid({'avcMainLevel': 41});
      expect(params()['h264-profile'], _h264Profiles);
      expect(params()['h264-level'], '41');

      onAndroid({'supportsAvcHigh10': true, 'avcMainLevel': 51});
      expect(params()['h264-videobitdepth'], '10');
      expect(params()['h264-profile'], '$_h264Profiles,high 10');
      expect(params()['h264-level'], '51');
    });

    test('AV1 leads only with a server that skips it, Android 14 and '
        'hardware AV1', () {
      // Every Android 14 device has a software AV1 decoder.
      onAndroid({'supportsHevc': true, 'supportsAv1': true});
      expect(params(androidSdk: 34)['videoCodec'], 'hevc,h264');

      onAndroid({
        'supportsHevc': true,
        'supportsAv1': true,
        'supportsAv1Hardware': true,
      });
      final av1 = params(androidSdk: 34);
      expect(av1['videoCodec'], 'av1,hevc,h264');
      expect(av1['av1-videobitdepth'], '8');
      expect(av1['av1-rangetype'], 'SDR');

      // Emby and Jellyfin before 10.9 fail the request when they can't
      // encode the first codec.
      expect(
        params(av1Fallback: false, androidSdk: 34)['videoCodec'],
        'hevc,h264',
      );
      // The transmux muxer re-encodes AV1 on the device before Android 14.
      expect(params(androidSdk: 33)['videoCodec'], 'hevc,h264');
    });

    test('AV1 is only offered on Android', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      PlatformDetection.setMediaCodecCapabilities({
        'supportsHevc': true,
        'supportsAv1': true,
        'supportsAv1Hardware': true,
      });
      expect(params(androidSdk: 34)['videoCodec'], 'hevc,h264');
    });
  });

  test('labels name the bitrate, not a resolution', () {
    final l10n = AppLocalizationsEn();
    expect(DownloadQuality.original.label(l10n), 'Original');
    expect(DownloadQuality.high1080p.label(l10n), 'High • 4 Mbps');
    expect(DownloadQuality.low480p.label(l10n), 'Low • 1 Mbps');
    expect(DownloadQuality.mobile360p.label(l10n), 'Mobile • 500 kbps');
  });
}
