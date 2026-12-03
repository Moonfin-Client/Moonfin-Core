import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/download_quality.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/util/platform_detection.dart';

void main() {
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    PlatformDetection.setMediaCodecCapabilities(null);
  });

  void onAndroid(Map<String, dynamic> caps) {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setMediaCodecCapabilities(caps);
  }

  group('downloadVideoParams', () {
    test('a browser download asks for 8-bit H.264 only', () {
      expect(downloadVideoParams(isJellyfin: true, isWeb: true), {
        'videoCodec': 'h264',
        'h264-videobitdepth': '8',
      });
    });

    test('desktop lists HEVC then H.264 with no limits', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(downloadVideoParams(isJellyfin: true, isWeb: false), {
        'videoCodec': 'hevc,h264',
      });
    });

    test('a device without an HEVC decoder gets H.264 only', () {
      onAndroid({'supportsAvc': true});
      expect(downloadVideoParams(isJellyfin: true, isWeb: false), {
        'videoCodec': 'h264',
        'h264-videobitdepth': '8',
      });
    });

    test('HEVC limits follow the decoder probe', () {
      onAndroid({'supportsHevc': true});
      expect(downloadVideoParams(isJellyfin: true, isWeb: false), {
        'videoCodec': 'hevc,h264',
        'hevc-videobitdepth': '8',
        'hevc-rangetype': 'SDR',
        'h264-videobitdepth': '8',
      });

      onAndroid({
        'supportsHevc': true,
        'supportsHevcMain10': true,
        'supportsHevcHdr10': true,
        'supportsAvcHigh10': true,
      });
      expect(downloadVideoParams(isJellyfin: true, isWeb: false), {
        'videoCodec': 'hevc,h264',
        'hevc-videobitdepth': '10',
        'hevc-rangetype': 'SDR,HDR10,HLG',
        'h264-videobitdepth': '10',
      });
    });

    test('AV1 leads only on Jellyfin, Android 14 and hardware AV1', () {
      // Every Android 14 device has a software AV1 decoder.
      onAndroid({'supportsHevc': true, 'supportsAv1': true});
      expect(
        downloadVideoParams(
          isJellyfin: true,
          androidSdk: 34,
          isWeb: false,
        )['videoCodec'],
        'hevc,h264',
      );

      onAndroid({
        'supportsHevc': true,
        'supportsAv1': true,
        'supportsAv1Hardware': true,
      });
      final params = downloadVideoParams(
        isJellyfin: true,
        androidSdk: 34,
        isWeb: false,
      );
      expect(params['videoCodec'], 'av1,hevc,h264');
      expect(params['av1-videobitdepth'], '8');
      expect(params['av1-rangetype'], 'SDR');

      // Emby fails the whole request when it can't encode the first codec.
      expect(
        downloadVideoParams(
          isJellyfin: false,
          androidSdk: 34,
          isWeb: false,
        )['videoCodec'],
        'hevc,h264',
      );
      // The transmux muxer re-encodes AV1 on the device before Android 14.
      expect(
        downloadVideoParams(
          isJellyfin: true,
          androidSdk: 33,
          isWeb: false,
        )['videoCodec'],
        'hevc,h264',
      );
    });

    test('AV1 is only offered on Android', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      PlatformDetection.setMediaCodecCapabilities({
        'supportsHevc': true,
        'supportsAv1': true,
        'supportsAv1Hardware': true,
      });
      expect(
        downloadVideoParams(
          isJellyfin: true,
          androidSdk: 34,
          isWeb: false,
        )['videoCodec'],
        'hevc,h264',
      );
    });
  });

  test('labels name the bitrate, not a resolution', () {
    final l10n = AppLocalizationsEn();
    expect(DownloadQuality.original.label(l10n), 'Original');
    expect(DownloadQuality.high1080p.label(l10n), 'High • 4 Mbps');
    expect(DownloadQuality.mobile360p.label(l10n), 'Mobile • 500 kbps');
  });
}
