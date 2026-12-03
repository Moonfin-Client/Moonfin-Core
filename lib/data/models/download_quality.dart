import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';

/// Quality presets for downloading media with server-side transcoding.
///
/// When [isTranscoded] is true, the server uses ffmpeg to re-encode the media
/// to the specified bitrate/resolution. The download streams in real-time at
/// encoding speed. Transcoded downloads cannot be resumed if interrupted.
///
/// A preset is a size budget. The server picks the codec (see
/// [downloadVideoParams]), and Jellyfin may pick a smaller picture than
/// [maxWidth] for the bitrate, so the labels name the bitrate. The names stay
/// as they are because they are stored and synced.
enum DownloadQuality {
  original,
  high1080p,
  medium720p,
  low480p,
  mobile360p;

  String label(AppLocalizations l10n) {
    final name = switch (this) {
      original => l10n.original,
      high1080p => l10n.downloadQualityHigh,
      medium720p => l10n.downloadQualityMedium,
      low480p => l10n.downloadQualityLow,
      mobile360p => l10n.downloadQualityMobile,
    };
    final bitRate = videoBitRate;
    if (bitRate == null) return name;
    final rate = bitRate >= 1000000
        ? l10n.bitrateValueMbps(bitRate ~/ 1000000)
        : l10n.bitrateValueKbps(bitRate ~/ 1000);
    return '$name • $rate';
  }

  int? get videoBitRate => switch (this) {
        original => null,
        high1080p => 4000000,
        medium720p => 2000000,
        low480p => 1000000,
        mobile360p => 500000,
      };

  int? get maxWidth => switch (this) {
        original => null,
        high1080p => 1920,
        medium720p => 1280,
        low480p => 854,
        mobile360p => 640,
      };

  int? get audioBitRate => switch (this) {
        original => null,
        high1080p => 192000,
        medium720p => 128000,
        low480p => 96000,
        mobile360p => 64000,
      };

  int? get totalBitRate {
    if (!isTranscoded) return null;
    return (videoBitRate ?? 0) + (audioBitRate ?? 0);
  }

  String get estimatedSizePerHour {
    if (!isTranscoded) return 'Varies';
    final bitRate = totalBitRate;
    if (bitRate == null) return 'Varies';
    final bytesPerHour = bitRate * 3600 ~/ 8;
    if (bytesPerHour >= 1024 * 1024 * 1024) {
      return '~${(bytesPerHour / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB/hr';
    }
    return '~${(bytesPerHour / (1024 * 1024)).round()} MB/hr';
  }

  String get audioCodec => 'aac';
  String get container => 'mp4';
  int? get audioChannels => this == original ? null : 2;

  bool get isTranscoded => this != original;

  /// The preset stored under [name], or [original] for anything unknown so
  /// a renamed or removed preset degrades to the safest choice.
  static DownloadQuality fromName(String? name) =>
      values.firstWhere((q) => q.name == name, orElse: () => original);
}

/// The 8-bit H.264 profiles a High decoder plays, High first because the
/// server encodes to the first one. Matches the playback profile's list.
const _h264Profiles =
    'high,main,baseline,constrained baseline,progressive high,constrained high';

/// The video query parameters of a transcoded download: the codecs it may
/// come back as, most efficient first, and per-codec limits on what the
/// server may copy from the source untouched.
///
/// The server encodes the first codec its admin allows (Jellyfin moves
/// disabled HEVC and AV1 to the back, Emby uses the first codec only), and
/// copies a source already under the bitrate when its codec is listed and it
/// meets the limits, so a download never holds video this device can't play.
/// AV1 needs [skipsDisabledAv1Encoding] from the server and [androidSdk] 34,
/// since the Android transmux muxer stores AV1 as is only from Android 14.
Map<String, String> downloadVideoParams({
  required bool skipsDisabledAv1Encoding,
  int androidSdk = 0,
  bool isWeb = kIsWeb,
}) {
  // A browser saves the file for whatever player opens it later.
  if (isWeb) {
    return const {
      'videoCodec': 'h264',
      'h264-videobitdepth': '8',
      'h264-profile': _h264Profiles,
    };
  }
  // Only Android and the Apple players probe their decoders. libmpv plays
  // every codec, bit depth and range.
  if (!PlatformDetection.isAndroid &&
      !PlatformDetection.isIOS &&
      !PlatformDetection.isAppleTV &&
      !PlatformDetection.isMacOS) {
    return const {'videoCodec': 'hevc,h264'};
  }
  // Only the Android probe tells hardware AV1 apart from software.
  final av1 =
      skipsDisabledAv1Encoding &&
      PlatformDetection.isAndroid &&
      androidSdk >= 34 &&
      PlatformDetection.supportsAv1Hardware;
  final hevc = PlatformDetection.supportsHevc;
  final avcLevel = PlatformDetection.avcMainLevel;
  Map<String, String> limits(
    String codec, {
    required bool tenBit,
    required bool hdr10,
  }) => {
    '$codec-videobitdepth': tenBit ? '10' : '8',
    '$codec-rangetype': hdr10 ? 'SDR,HDR10,HLG' : 'SDR',
  };
  return {
    'videoCodec': [if (av1) 'av1', if (hevc) 'hevc', 'h264'].join(','),
    if (av1)
      ...limits(
        'av1',
        tenBit: PlatformDetection.supportsAv1Main10,
        hdr10: PlatformDetection.supportsAv1Hdr10,
      ),
    if (hevc)
      ...limits(
        'hevc',
        tenBit: PlatformDetection.supportsHevcMain10,
        hdr10: PlatformDetection.supportsHevcHdr10,
      ),
    'h264-videobitdepth': PlatformDetection.supportsAvcHigh10 ? '10' : '8',
    'h264-profile': PlatformDetection.supportsAvcHigh10
        ? '$_h264Profiles,high 10'
        : _h264Profiles,
    if (avcLevel > 0) 'h264-level': '$avcLevel',
  };
}
