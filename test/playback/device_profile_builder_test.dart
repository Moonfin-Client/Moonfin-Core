import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/audio_capability_profile.dart';
import 'package:moonfin/playback/device_profile_builder.dart';
import 'package:moonfin/playback/device_profile_settings.dart';
import 'package:moonfin/playback/known_defects.dart';
import 'package:moonfin/preference/preference_constants.dart';

List<Map<String, dynamic>> _subtitleProfiles(Map<String, dynamic> profile) {
  final profiles = profile['SubtitleProfiles'] as List<dynamic>? ?? const [];
  return profiles.cast<Map<String, dynamic>>();
}

Set<String> _subtitleMethodsFor(Map<String, dynamic> profile, String format) {
  return _subtitleProfiles(profile)
      .where((entry) => entry['Format'] == format)
      .map((entry) => entry['Method'] as String)
      .toSet();
}

// A codec is marked unsupported by asking for a VideoProfile no stream carries, so the
// condition fails and the server transcodes.
String? _videoProfileCondition(Map<String, dynamic> profile, String codec) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'Video' || codecProfile['Codec'] != codec) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'VideoProfile') {
        return condition['Condition'] as String?;
      }
    }
  }

  return null;
}

// An excluded profile shows up as a condition asking that the stream not
// carry it.
bool _excludesVideoProfile(
  Map<String, dynamic> profile,
  String codec,
  String videoProfile,
) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'Video' || codecProfile['Codec'] != codec) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] != 'VideoProfile') {
        continue;
      }

      // Both spellings exclude the profile. Only the allow-list form survives
      // into the transcode URL, which is why the builder prefers it, but the
      // negated form is still in use for other codecs.
      if (condition['Condition'] == 'NotEquals' &&
          condition['Value'] == videoProfile) {
        return true;
      }

      if (condition['Condition'] == 'EqualsAny') {
        final allowed = (condition['Value'] as String)
            .split('|')
            .map((value) => value.trim().toLowerCase())
            .toSet();
        if (!allowed.contains(videoProfile.toLowerCase())) {
          return true;
        }
      }
    }
  }

  return false;
}

/// The allow-list a codec's VideoProfile condition carries, in order, or empty
/// when it carries none. The server encodes against the first entry, so the
/// order is load bearing.
List<String> _allowedVideoProfiles(Map<String, dynamic> profile, String codec) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'Video' || codecProfile['Codec'] != codec) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'VideoProfile' &&
          condition['Condition'] == 'EqualsAny') {
        return (condition['Value'] as String).split('|');
      }
    }
  }

  return const [];
}

/// The server only serialises positive VideoProfile conditions into the
/// transcode URL, so a negated veto is silently dropped and the stream gets
/// copied instead of re-encoded.
bool _vetoSurvivesToTranscodeUrl(Map<String, dynamic> profile, String codec) =>
    _allowedVideoProfiles(profile, codec).isNotEmpty;

Set<String> _codecUnsupportedRangeTypes(
  Map<String, dynamic> profile,
  String codec,
) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'Video' ||
        codecProfile['Codec'] != codec ||
        codecProfile['Container'] != null) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] != 'VideoRangeType') {
        continue;
      }

      final value = condition['Value']?.toString() ?? '';
      return value
          .split('|')
          .map((token) => token.trim())
          .where((token) => token.isNotEmpty)
          .toSet();
    }
  }

  return <String>{};
}

Map<dynamic, dynamic>? _hlsHevcCodecProfile(
  Map<String, dynamic> profile,
  String property,
) {
  final codecProfiles = (profile['CodecProfiles'] as List<dynamic>)
      .cast<Map<dynamic, dynamic>>();
  for (final entry in codecProfiles) {
    if (entry['Container'] == 'hls' &&
        entry['Codec'] == 'hevc' &&
        (entry['Conditions'] as List<dynamic>).any(
          (condition) => condition['Property'] == property,
        )) {
      return entry;
    }
  }
  return null;
}

Set<String> _hlsHevcRangeTypes(Map<String, dynamic> profile) {
  final entry = _hlsHevcCodecProfile(profile, 'VideoRangeType');
  if (entry == null) return <String>{};
  final condition = (entry['Conditions'] as List<dynamic>).single as Map;
  return (condition['Value'] as String).split('|').toSet();
}

// The stereo-safe codecs a downmixing profile direct plays. The general
// channel cap always names more (FLAC at least), so this tells them apart.
const _stereoSafeCodecs = {'aac', 'mp2', 'mp3', 'vorbis'};

bool _isStereoCap(Map<dynamic, dynamic> codecProfile) {
  final codecs = (codecProfile['Codec'] as String?)?.split(',').toSet();
  return codecs != null &&
      codecs.contains('aac') &&
      codecs.every(_stereoSafeCodecs.contains);
}

// The cap a stereo-only player gets on every codec it direct plays.
Map<dynamic, dynamic>? _stereoCapProfile(Map<String, dynamic> profile) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'VideoAudio' || !_isStereoCap(codecProfile)) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    final hasStereoCondition = conditions.any((rawCondition) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      return condition['Property'] == 'AudioChannels' &&
          condition['Condition'] == 'LessThanEqual' &&
          condition['Value'] == '2';
    });

    if (hasStereoCondition) {
      return codecProfile;
    }
  }

  return null;
}

String? _videoAudioChannelsConditionValue(Map<String, dynamic> profile) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'VideoAudio' || codecProfile['Codec'] != null) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'AudioChannels' &&
          condition['Condition'] == 'LessThanEqual') {
        return condition['Value']?.toString();
      }
    }
  }

  return null;
}

// The codec scope of the general channel cap, or null when it applies to every
// audio codec. The stereo cap carries its own limit and is skipped.
String? _videoAudioChannelsConditionCodec(Map<String, dynamic> profile) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'VideoAudio' || _isStereoCap(codecProfile)) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'AudioChannels' &&
          condition['Condition'] == 'LessThanEqual') {
        return codecProfile['Codec']?.toString();
      }
    }
  }

  return null;
}

List<String> _transcodingMaxAudioChannels(Map<String, dynamic> profile) {
  final transcodingProfiles =
      profile['TranscodingProfiles'] as List<dynamic>? ?? const [];

  return transcodingProfiles
      .map(
        (rawProfile) =>
            (rawProfile as Map<dynamic, dynamic>)['MaxAudioChannels']
                ?.toString(),
      )
      .whereType<String>()
      .toList(growable: false);
}

Set<String> _videoDirectPlayAudioCodecs(Map<String, dynamic> profile) {
  final directPlayProfiles =
      profile['DirectPlayProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in directPlayProfiles) {
    final directPlay = rawProfile as Map<dynamic, dynamic>;
    if (directPlay['Type'] != 'Video') {
      continue;
    }

    final value = directPlay['AudioCodec']?.toString() ?? '';
    return value
        .split(',')
        .map((token) => token.trim())
        .where((token) => token.isNotEmpty)
        .toSet();
  }

  return <String>{};
}

List<Map<dynamic, dynamic>> _hlsVideoTranscodingProfiles(
  Map<String, dynamic> profile,
) {
  final transcodingProfiles =
      profile['TranscodingProfiles'] as List<dynamic>? ?? const [];

  return transcodingProfiles
      .cast<Map<dynamic, dynamic>>()
      .where((raw) => raw['Type'] == 'Video' && raw['Protocol'] == 'hls')
      .toList(growable: false);
}

List<String> _videoTranscodingVideoCodecs(Map<String, dynamic> profile) {
  final transcodingProfiles =
      profile['TranscodingProfiles'] as List<dynamic>? ?? const [];

  return transcodingProfiles
      .where((raw) => (raw as Map<dynamic, dynamic>)['Type'] == 'Video')
      .map(
        (raw) => (raw as Map<dynamic, dynamic>)['VideoCodec']?.toString() ?? '',
      )
      .toList(growable: false);
}

({String width, String height})? _resolutionCap(
  Map<String, dynamic> profile,
  String codec,
) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];
  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    final codecs = codecProfile['Codec']?.toString().split(',') ?? const [];
    if (codecProfile['Type'] != 'Video' || !codecs.contains(codec)) {
      continue;
    }

    String? width;
    String? height;
    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Condition'] != 'LessThanEqual') {
        continue;
      }
      if (condition['Property'] == 'Width') {
        width = condition['Value']?.toString();
      }
      if (condition['Property'] == 'Height') {
        height = condition['Value']?.toString();
      }
    }
    if (width != null && height != null) {
      return (width: width, height: height);
    }
  }
  return null;
}

Set<String> _videoDirectPlayVideoCodecs(Map<String, dynamic> profile) {
  final directPlayProfiles =
      profile['DirectPlayProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in directPlayProfiles) {
    final directPlay = rawProfile as Map<dynamic, dynamic>;
    if (directPlay['Type'] != 'Video') {
      continue;
    }

    final value = directPlay['VideoCodec']?.toString() ?? '';
    return value
        .split(',')
        .map((token) => token.trim())
        .where((token) => token.isNotEmpty)
        .toSet();
  }

  return <String>{};
}

List<String> _transcodingAudioCodecList(
  Map<String, dynamic> profile,
  String container,
) {
  final transcodingProfiles =
      profile['TranscodingProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in transcodingProfiles) {
    final transcoding = rawProfile as Map<dynamic, dynamic>;
    if (transcoding['Type'] != 'Video' ||
        transcoding['Container'] != container ||
        transcoding['Protocol'] != 'hls') {
      continue;
    }

    return (transcoding['AudioCodec']?.toString() ?? '')
        .split(',')
        .map((token) => token.trim())
        .where((token) => token.isNotEmpty)
        .toList(growable: false);
  }

  return const <String>[];
}

AudioCapabilityProfile _capabilityProfile({
  bool canDecodeAc3 = true,
  bool canDecodeEac3 = true,
  bool canDecodeDts = true,
  bool canDecodeDtsHd = true,
  bool canDecodeTrueHd = true,
  bool canDecodeFlac = true,
  bool canPassthroughAc3 = false,
  bool canPassthroughEac3 = false,
  bool canPassthroughDts = false,
  bool canPassthroughDtsHd = false,
  bool canPassthroughTrueHd = false,
  int maxPcmChannels = 8,
  AudioRouteType activeRouteType = AudioRouteType.other,
  bool routeSupportsHdAudio = false,
}) {
  return AudioCapabilityProfile(
    canDecodeAc3: canDecodeAc3,
    canDecodeEac3: canDecodeEac3,
    canDecodeDts: canDecodeDts,
    canDecodeDtsHd: canDecodeDtsHd,
    canDecodeTrueHd: canDecodeTrueHd,
    canDecodeFlac: canDecodeFlac,
    canPassthroughAc3: canPassthroughAc3,
    canPassthroughEac3: canPassthroughEac3,
    canPassthroughDts: canPassthroughDts,
    canPassthroughDtsHd: canPassthroughDtsHd,
    canPassthroughTrueHd: canPassthroughTrueHd,
    maxPcmChannels: maxPcmChannels,
    activeRouteType: activeRouteType,
    routeSupportsHdAudio: routeSupportsHdAudio,
  );
}

// The sample-rate cap as the server reads it, flattened for the assertions.
Map<String, dynamic>? _sampleRateCap(Map<String, dynamic> profile) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];
  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'AudioSampleRate') {
        return <String, dynamic>{
          'type': codecProfile['Type'],
          'codecs': (codecProfile['Codec'] as String).split(','),
          'condition': condition['Condition'],
          'value': condition['Value'],
        };
      }
    }
  }
  return null;
}

// The fewest channels a codec may carry and still direct play, or null when
// the profile sets no floor for it.
String? _videoAudioChannelFloor(Map<String, dynamic> profile, String codec) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'VideoAudio' ||
        codecProfile['Codec'] != codec) {
      continue;
    }

    final conditions = codecProfile['Conditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in conditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'AudioChannels' &&
          condition['Condition'] == 'GreaterThanEqual') {
        return condition['Value']?.toString();
      }
    }
  }

  return null;
}

void main() {
  group('DeviceProfileBuilder transcode target audio codecs', () {
    List<String> targets({
      AudioFallbackCodec fallbackCodec = AudioFallbackCodec.auto,
      bool forAvFoundation = false,
    }) => DeviceProfileBuilder.transcodeTargetAudioCodecs(
      fallbackCodec: fallbackCodec,
      forAvFoundation: forAvFoundation,
    );

    test("never offers a codec the server can't encode to", () {
      for (final forAvFoundation in [false, true]) {
        final codecs = targets(forAvFoundation: forAvFoundation);
        for (final codec in ['truehd', 'mlp', 'dca']) {
          expect(codecs, isNot(contains(codec)), reason: codec);
        }
      }
    });

    test("AVFoundation drops the codecs it can't play out of HLS", () {
      expect(targets(), containsAll(<String>['dts', 'mp2', 'mp3']));
      final apple = targets(forAvFoundation: true);
      for (final codec in ['dts', 'mp2', 'mp3']) {
        expect(apple, isNot(contains(codec)), reason: codec);
      }
    });

    test('the fallback preference leads the list', () {
      expect(targets(fallbackCodec: AudioFallbackCodec.flac).first, 'flac');
      expect(targets().first, 'aac');
    });

    test('lists each codec once', () {
      final codecs = targets(fallbackCodec: AudioFallbackCodec.eac3);
      expect(codecs.toSet().length, codecs.length);
    });

    test('matches what the device profile offers the server', () {
      for (final forAvFoundation in [false, true]) {
        final profile = DeviceProfileBuilder.build(
          universalAudioDecode: true,
          hlsAudioForAvFoundation: forAvFoundation,
        );
        final offered = <String>{
          for (final entry
              in (profile['TranscodingProfiles'] as List<dynamic>)
                  .cast<Map<String, dynamic>>())
            ...(entry['AudioCodec'] as String).split(','),
        };
        expect(
          targets(forAvFoundation: forAvFoundation).toSet(),
          offered,
          reason: 'forAvFoundation=$forAvFoundation',
        );
      }
    });
  });

  group('DeviceProfileBuilder transcode audio codecs', () {
    Set<String> audioDirectPlayCodecs(Map<String, dynamic> profile) {
      final audio = (profile['DirectPlayProfiles'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .firstWhere((entry) => entry['Type'] == 'Audio');
      return (audio['AudioCodec'] as String).split(',').toSet();
    }

    List<String> hlsAudioCodecs(
      Map<String, dynamic> profile,
      String container,
    ) =>
        (_hlsVideoTranscodingProfiles(profile).firstWhere(
                  (entry) => entry['Container'] == container,
                )['AudioCodec']
                as String)
            .split(',');

    test('a picked codec leaves video direct play under every label', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          transcodeAudioCodecs: {'aac', 'dts', 'pcm'},
        ),
        universalAudioDecode: true,
      );
      final video = _videoDirectPlayAudioCodecs(profile);
      for (final codec in [
        'aac',
        'aac_latm',
        'dts',
        'dca',
        'pcm_s16le',
        'pcm_s24le',
        'pcm_alaw',
      ]) {
        expect(video, isNot(contains(codec)), reason: codec);
      }
      expect(video, containsAll(<String>['ac3', 'eac3', 'opus', 'flac']));
      expect(
        audioDirectPlayCodecs(profile),
        containsAll(<String>['aac', 'dts']),
      );
    });

    test('the transcode re-encodes it to the fallback instead of copying', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioFallbackCodec: AudioFallbackCodec.eac3,
          transcodeAudioCodecs: {'aac', 'opus'},
        ),
        universalAudioDecode: true,
      );
      for (final container in ['ts', 'mp4']) {
        final codecs = hlsAudioCodecs(profile, container);
        expect(codecs.first, 'eac3', reason: container);
        expect(codecs, isNot(contains('aac')), reason: container);
        expect(codecs, isNot(contains('opus')), reason: container);
      }
    });

    test('picking everything never leaves an empty list, which means any', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          transcodeAudioCodecs: DeviceProfileBuilder
              .transcodableAudioCodecs
              .keys
              .toSet(),
        ),
        universalAudioDecode: true,
      );
      final directPlay = (profile['DirectPlayProfiles'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      expect(directPlay.where((entry) => entry['Type'] == 'Video'), isEmpty);
      for (final entry
          in (profile['TranscodingProfiles'] as List<dynamic>)
              .cast<Map<String, dynamic>>()) {
        expect(
          entry['AudioCodec'],
          isNotEmpty,
          reason: '${entry['Container']}',
        );
      }
    });

    test('the settings readout drops the picks too', () {
      final targets = DeviceProfileBuilder.transcodeTargetAudioCodecs(
        fallbackCodec: AudioFallbackCodec.auto,
        forAvFoundation: false,
        transcodeAudioCodecs: {'aac'},
      );
      expect(targets, isNot(contains('aac')));
      expect(targets, contains('ac3'));
    });
  });

  group('DeviceProfileBuilder bridged audio sample rate', () {
    test('a player that bridges audio caps the codecs it has to re-encode', () {
      final cap = _sampleRateCap(
        DeviceProfileBuilder.build(bridgesAudioToEac3: true),
      );

      expect(cap, isNotNull);
      expect(cap!['type'], 'VideoAudio');
      expect(cap['condition'], 'LessThanEqual');
      expect(cap['value'], '48000');
      expect(cap['codecs'], contains('truehd'));
      expect(cap['codecs'], contains('mlp'));
    });

    test('codecs the container carries untouched are left alone', () {
      final cap = _sampleRateCap(
        DeviceProfileBuilder.build(bridgesAudioToEac3: true),
      );

      // These are stream copied, so their rate never reaches an encoder and
      // capping them would transcode for nothing.
      for (final codec in ['aac', 'ac3', 'eac3', 'flac', 'alac', 'opus']) {
        expect(cap!['codecs'], isNot(contains(codec)), reason: codec);
      }
    });

    test('a player that decodes every codec itself gets no cap', () {
      expect(
        _sampleRateCap(DeviceProfileBuilder.build(universalAudioDecode: true)),
        isNull,
      );
    });
  });

  group('DeviceProfileBuilder E-AC-3 in MPEG-TS', () {
    List<dynamic>? tsEac3Conditions(Map<String, dynamic> profile) {
      for (final codecProfile in profile['CodecProfiles'] as List<dynamic>) {
        if (codecProfile['Container'] == 'ts' &&
            codecProfile['Codec'] == 'eac3') {
          return codecProfile['Conditions'] as List<dynamic>;
        }
      }
      return null;
    }

    test('a player that splits the substreams keeps 7.1 out of TS', () {
      final conditions = tsEac3Conditions(
        DeviceProfileBuilder.build(mpegTsSplitsEac3Substreams: true),
      );

      expect(conditions, hasLength(1));
      expect(conditions!.single['Property'], 'AudioChannels');
      expect(conditions.single['Condition'], 'LessThanEqual');
      expect(conditions.single['Value'], '6');
    });

    test('other players are left alone', () {
      expect(tsEac3Conditions(DeviceProfileBuilder.build()), isNull);
    });
  });

  group('DeviceProfileBuilder stereo TrueHD', () {
    test('a player whose decoder stalls on it asks for surround only', () {
      expect(
        _videoAudioChannelFloor(
          DeviceProfileBuilder.build(playerDecodesStereoTrueHd: false),
          'truehd',
        ),
        '3',
      );
    });

    test('a bitstreamed route never decodes, so it keeps stereo', () {
      expect(
        _videoAudioChannelFloor(
          DeviceProfileBuilder.build(
            settings: DeviceProfileSettings(
              trueHdPassthroughEnabled: true,
              audioCapabilityProfile: _capabilityProfile(
                canPassthroughTrueHd: true,
              ),
            ),
            playerDecodesStereoTrueHd: false,
          ),
          'truehd',
        ),
        isNull,
      );
    });

    test('a player that decodes it is left alone', () {
      expect(
        _videoAudioChannelFloor(DeviceProfileBuilder.build(), 'truehd'),
        isNull,
      );
    });

    test('surround TrueHD still direct plays either way', () {
      final profile = DeviceProfileBuilder.build(
        playerDecodesStereoTrueHd: false,
      );

      expect(_videoDirectPlayAudioCodecs(profile), contains('truehd'));
    });
  });

  group('DeviceProfileBuilder AVC High 10', () {
    test('a device without a 10 bit AVC decoder transcodes Hi10p, since the '
        'decoder rejects the format once playback has already started', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      expect(_excludesVideoProfile(profile, 'h264', 'high 10'), isTrue);
    });

    test('a device with one keeps Hi10p direct playable', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
        supportsAvcHigh10: true,
        avcHigh10Level: 51,
      );

      expect(_excludesVideoProfile(profile, 'h264', 'high 10'), isFalse);
    });

    test('states the Hi10p veto positively so the server cannot stream copy '
        'the 10 bit bitstream', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      expect(_vetoSurvivesToTranscodeUrl(profile, 'h264'), isTrue);
    });

    test('the 8 bit profiles a High decoder handles stay direct playable', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      for (final videoProfile in <String>[
        'high',
        'main',
        'baseline',
        'constrained baseline',
        'progressive high',
        'constrained high',
      ]) {
        expect(
          _excludesVideoProfile(profile, 'h264', videoProfile),
          isFalse,
          reason: videoProfile,
        );
      }
    });

    test('the 10 bit and high chroma profiles stay vetoed', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      for (final videoProfile in <String>[
        'high 10',
        'high 10 intra',
        'high 4:2:2',
        'high 4:4:4 predictive',
      ]) {
        expect(
          _excludesVideoProfile(profile, 'h264', videoProfile),
          isTrue,
          reason: videoProfile,
        );
      }
    });

    test('high leads the allow list, since the server encodes against the '
        'first entry and ffmpeg has no two word profiles', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      expect(_allowedVideoProfiles(profile, 'h264').first, 'high');
    });
  });

  group('DeviceProfileBuilder AVC reference frames', () {
    List<(String, {bool required})> refFrameCaps(
      Map<String, dynamic> profile,
    ) => [
      for (final codecProfile
          in (profile['CodecProfiles'] as List<dynamic>)
              .cast<Map<String, dynamic>>())
        if (codecProfile['Codec'] == 'h264')
          for (final condition
              in (codecProfile['Conditions'] as List<dynamic>)
                  .cast<Map<String, dynamic>>())
            if (condition['Property'] == 'RefFrames')
              (
                condition['Value'] as String,
                required: condition['IsRequired'] as bool,
              ),
    ];

    test('players keep the width based caps by default, which let through a '
        "video whose count the server doesn't know", () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
      );

      expect(refFrameCaps(profile), [
        ('12', required: false),
        ('4', required: false),
      ]);
    });

    test('a player without the limit sends no cap, so a 1080p encode with '
        'more than four reference frames direct plays', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 51,
        capsAvcRefFrames: false,
      );

      expect(refFrameCaps(profile), isEmpty);
    });
  });

  group('DeviceProfileBuilder HEVC Main 10', () {
    test('a device without a 10 bit HEVC decoder transcodes Main 10', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        hevcMainLevel: 120,
      );

      expect(_excludesVideoProfile(profile, 'hevc', 'main 10'), isTrue);
      expect(_vetoSurvivesToTranscodeUrl(profile, 'hevc'), isTrue);
    });

    test('a device with one keeps Main 10 direct playable', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        hevcMainLevel: 120,
        supportsHevcMain10: true,
      );

      expect(_excludesVideoProfile(profile, 'hevc', 'main 10'), isFalse);
    });

    test('hevcRequiresFmp4Hls holds HLS copies to Main and Main 10 and leaves '
        'direct play alone', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        hevcRequiresFmp4Hls: true,
      );

      final hevcAllowLists = (profile['CodecProfiles'] as List<dynamic>)
          .cast<Map<dynamic, dynamic>>()
          .where(
            (entry) =>
                entry['Codec'] == 'hevc' &&
                (entry['Conditions'] as List<dynamic>).any(
                  (c) =>
                      c['Property'] == 'VideoProfile' &&
                      c['Condition'] == 'EqualsAny',
                ),
          )
          .toList();
      expect(hevcAllowLists, hasLength(1));
      expect(hevcAllowLists.single['Container'], 'hls');
      expect(
        (hevcAllowLists.single['Conditions'] as List<dynamic>).single['Value'],
        'main|main 10',
      );
    });

    test('hevcDirectPlayOnly keeps HEVC direct playable but out of HLS', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        transcodeHevcAllowed: true,
        hevcRequiresFmp4Hls: true,
        hevcDirectPlayOnly: true,
      );

      final directPlayVideo = (profile['DirectPlayProfiles'] as List<dynamic>)
          .cast<Map<dynamic, dynamic>>()
          .singleWhere((entry) => entry['Type'] == 'Video');
      expect(
        (directPlayVideo['VideoCodec'] as String).split(','),
        contains('hevc'),
      );
      for (final entry
          in (profile['TranscodingProfiles'] as List<dynamic>)
              .cast<Map<dynamic, dynamic>>()
              .where((entry) => entry['Type'] == 'Video')) {
        expect(
          (entry['VideoCodec'] as String).split(','),
          isNot(contains('hevc')),
        );
      }
    });

    test('without hevcRequiresFmp4Hls no HLS HEVC allow-list is sent', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
      );

      expect(_hlsHevcCodecProfile(profile, 'VideoProfile'), isNull);
    });
  });

  group('DeviceProfileBuilder HEVC range filtering', () {
    test(
      'does not exclude the profile 8 range types only because profile 8 is '
      'unsupported',
      () {
        final profile = DeviceProfileBuilder.build(
          supportsHevc: true,
          supportsHevcMain10: true,
          supportsHevcDolbyVision: true,
          supportsHevcDolbyVisionEl: true,
          supportsHevcHdr10: true,
          supportsHevcHdr10Plus: false,
          supportsDvProfile5: true,
          supportsDvProfile7: true,
          supportsDvProfile8: false,
          knownHevcDoviHdr10PlusBug: false,
        );

        final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

        expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10')));
        expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
      },
    );

    test('an HDR10 device without any DoVi decoder direct plays profile 8.1 '
        'via the base layer', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10')));
    });

    test('a device with neither DoVi nor HDR10 excludes both profile 8 range '
        'types, since their base layers render as HDR10', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, contains('DOVI_WITH_HDR10'));
      expect(unsupportedRanges, contains('DOVI_WITH_HDR10_PLUS'));
    });

    test('an HDR10 device without DoVi keeps DoVi HDR10+ direct-playable via '
        'the base layer', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
    });

    test('excludes DoVi HDR10+ on a known buggy model without a profile 8 '
        'decoder', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcDolbyVisionEl: true,
        supportsHevcHdr10: true,
        supportsHevcHdr10Plus: true,
        supportsDvProfile5: true,
        supportsDvProfile7: true,
        supportsDvProfile8: false,
        knownHevcDoviHdr10PlusBug: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, contains('DOVI_WITH_HDR10_PLUS'));
      expect(unsupportedRanges, contains('DOVI_WITH_ELHDR10_PLUS'));
    });

    test('a profile 8 decoder lifts the buggy model exclusion, since the '
        'Dolby Vision route sidesteps the broken HDR10+ handling', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcDolbyVisionEl: true,
        supportsHevcHdr10: true,
        supportsHevcHdr10Plus: true,
        supportsDvProfile5: true,
        supportsDvProfile7: true,
        supportsDvProfile8: true,
        knownHevcDoviHdr10PlusBug: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
      expect(unsupportedRanges, isNot(contains('DOVI_WITH_ELHDR10_PLUS')));
    });

    test('skipping device defects keeps DoVi HDR10+ direct-playable on a buggy '
        'model (external players decode with their own pipeline)', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcDolbyVisionEl: true,
        supportsHevcHdr10: true,
        supportsHevcHdr10Plus: true,
        supportsDvProfile5: true,
        supportsDvProfile7: true,
        supportsDvProfile8: true,
        knownHevcDoviHdr10PlusBug: true,
        applyKnownDeviceDefects: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
      expect(unsupportedRanges, isNot(contains('DOVI_WITH_ELHDR10_PLUS')));
    });

    test('hevcRequiresFmp4Hls asks for Dolby Vision on HLS copies but '
        'refuses profile 7, which still direct plays', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcDolbyVisionEl: true,
        supportsHevcHdr10: true,
        supportsHevcHdr10Plus: true,
        supportsDvProfile5: true,
        supportsDvProfile7: true,
        supportsDvProfile8: true,
        hevcRequiresFmp4Hls: true,
      );

      final directPlay = _codecUnsupportedRangeTypes(profile, 'hevc');
      expect(directPlay, isNot(contains('DOVIWithEL')));
      expect(directPlay, isNot(contains('DOVIWithELHDR10Plus')));

      final entry = _hlsHevcCodecProfile(profile, 'VideoRangeType')!;
      final condition = (entry['Conditions'] as List<dynamic>).single as Map;
      expect(condition['Condition'], 'EqualsAny');

      final hls = _hlsHevcRangeTypes(profile);
      expect(
        hls,
        containsAll(<String>[
          'SDR',
          'HDR10',
          'DOVI',
          'DOVIWithHDR10',
          'DOVIWithHDR10Plus',
          'DOVIInvalid',
        ]),
      );
      expect(hls, isNot(contains('DOVIWithEL')));
      expect(hls, isNot(contains('DOVIWithELHDR10Plus')));
    });

    test('profile 5 can be played without HDR, whole or as an HLS copy', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsDvProfile5: true,
        hevcRequiresFmp4Hls: true,
      );

      final directPlay = _codecUnsupportedRangeTypes(profile, 'hevc');
      expect(directPlay, isNot(contains('DOVI')));
      expect(directPlay, containsAll(<String>['HDR10', 'DOVI_WITH_HDR10']));

      final hls = _hlsHevcRangeTypes(profile);
      expect(hls, contains('DOVI'));
      expect(hls, isNot(contains('HDR10')));
    });

    test('the HLS entry skips only profiles 8.4 and 8.2, one value per '
        'condition since the server parses no list there', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcHdr10: true,
        hevcRequiresFmp4Hls: true,
      );

      final entry = _hlsHevcCodecProfile(profile, 'VideoRangeType')!;
      final apply = (entry['ApplyConditions'] as List<dynamic>)
          .cast<Map<dynamic, dynamic>>();
      expect(apply.map((c) => c['Condition']).toSet(), <String>{'NotEquals'});
      expect(apply.map((c) => c['Value']), <String>[
        'DOVIWithHLG',
        'DOVIWithSDR',
      ]);
    });

    test('the HLS entry leaves out every direct play exclusion and comes '
        'first, since the server lets the first matching entry win', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        hevcRequiresFmp4Hls: true,
      );

      final directPlay = _codecUnsupportedRangeTypes(profile, 'hevc');
      expect(directPlay, contains('HDR10'));
      // A lone SDR is what makes the server refuse to copy an HDR source.
      expect(_hlsHevcRangeTypes(profile), <String>{'SDR'});

      final codecProfiles = (profile['CodecProfiles'] as List<dynamic>)
          .cast<Map<dynamic, dynamic>>();
      bool isHevcRange(Map<dynamic, dynamic> entry) =>
          entry['Codec'] == 'hevc' &&
          (entry['Conditions'] as List<dynamic>).any(
            (condition) => condition['Property'] == 'VideoRangeType',
          );
      final hlsIndex = codecProfiles.indexWhere(
        (entry) => isHevcRange(entry) && entry['Container'] == 'hls',
      );
      final generalIndex = codecProfiles.indexWhere(
        (entry) => isHevcRange(entry) && entry['Container'] == null,
      );
      expect(hlsIndex, isNonNegative);
      expect(hlsIndex, lessThan(generalIndex));
    });

    test('without hevcRequiresFmp4Hls no HLS-scoped range entry is sent', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcDolbyVisionEl: true,
        supportsHevcHdr10: true,
        supportsDvProfile7: true,
      );

      expect(_hlsHevcCodecProfile(profile, 'VideoRangeType'), isNull);
    });

    test('a player that reads HLS copies as plain HEVC gets profile 5 '
        'encoded on HLS and still direct plays it', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcDolbyVision: true,
        supportsHevcHdr10: true,
        supportsDvProfile5: true,
        hlsCopyPlaysAsPlainHevc: true,
      );

      final hls = _hlsHevcRangeTypes(profile);
      expect(hls, isNot(contains('DOVI')));
      expect(hls, containsAll(<String>['SDR', 'HDR10', 'DOVIWithHDR10']));
      expect(
        _hlsHevcCodecProfile(profile, 'VideoRangeType'),
        isNot(contains('ApplyConditions')),
      );
      expect(
        _codecUnsupportedRangeTypes(profile, 'hevc'),
        isNot(contains('DOVI')),
      );
    });
  });

  group('DeviceProfileBuilder DOVIInvalid range filtering', () {
    test('allows AV1 DOVIInvalid direct play when the client supports AV1 '
        'HDR10', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: true,
        supportsAv1DolbyVision: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, isNot(contains('DOVI_INVALID')));
    });

    test("blocks AV1 DOVIInvalid when the client can't render AV1 HDR10", () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: false,
        supportsAv1DolbyVision: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, contains('DOVI_INVALID'));
    });

    test('allows HEVC DOVIInvalid direct play when the client supports HEVC '
        'HDR10', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, isNot(contains('DOVI_INVALID')));
    });

    test("blocks HEVC DOVIInvalid when the client can't render HEVC HDR10", () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'hevc');

      expect(unsupportedRanges, contains('DOVI_INVALID'));
    });
  });

  group('DeviceProfileBuilder AV1 Dolby Vision range filtering', () {
    test('a base-layer renderer direct plays profile 10.1, including its '
        'HDR10+ variant, on AV1 HDR10 alone', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: true,
        supportsAv1Hdr10Plus: false,
        supportsAv1DolbyVision: false,
        rendersAv1DoviViaHdr10BaseLayer: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10')));
      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
    });

    test('every other backend keeps the HDR10+ gate on DoVi HDR10+, so an '
        'HDR10-only client is never offered it', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: true,
        supportsAv1Hdr10Plus: false,
        supportsAv1DolbyVision: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, contains('DOVI_WITH_HDR10_PLUS'));
      // The plain HDR10 variant is unaffected: it never depended on HDR10+.
      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10')));
    });

    test('HDR10+ support alone still lifts the gate without the opt-in', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: true,
        supportsAv1Hdr10Plus: true,
        supportsAv1DolbyVision: false,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, isNot(contains('DOVI_WITH_HDR10_PLUS')));
    });

    test('a client that renders neither AV1 DoVi nor AV1 HDR10 excludes both '
        'profile 10 range types, opt-in or not', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: false,
        supportsAv1DolbyVision: false,
        rendersAv1DoviViaHdr10BaseLayer: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, contains('DOVI_WITH_HDR10'));
      expect(unsupportedRanges, contains('DOVI_WITH_HDR10_PLUS'));
    });

    test('an AV1 DoVi decoder keeps every profile 10 range type direct '
        'playable', () {
      final profile = DeviceProfileBuilder.build(
        supportsAv1: true,
        supportsAv1Main10: true,
        supportsAv1Hdr10: true,
        supportsAv1DolbyVision: true,
      );

      final unsupportedRanges = _codecUnsupportedRangeTypes(profile, 'av1');

      expect(unsupportedRanges, isEmpty);
    });
  });

  group('DeviceProfileBuilder HLS transcode video codec', () {
    test('lists hevc after h264 when the server was not probed as allowing '
        'HEVC encoding, so HEVC video can still be copied', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: true,
      );

      final videoTargets = _videoTranscodingVideoCodecs(profile);
      expect(videoTargets, isNotEmpty);
      for (final codec in videoTargets) {
        expect(codec, 'h264,hevc');
      }

      // Direct play still advertises hevc, so HEVC content plays without
      // transcoding.
      expect(_videoDirectPlayVideoCodecs(profile), contains('hevc'));
    });

    test('offers hevc ahead of h264 when the server allows HEVC encoding and '
        'the device decodes it', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        supportsHevcMain10: true,
        supportsHevcHdr10: true,
        transcodeHevcAllowed: true,
      );

      final videoTargets = _videoTranscodingVideoCodecs(profile);
      expect(videoTargets, isNotEmpty);
      for (final codec in videoTargets) {
        expect(codec, 'hevc,h264');
      }
    });

    test('keeps h264 only when the server allows HEVC encoding but the device '
        'lacks hevc decode', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: false,
        transcodeHevcAllowed: true,
      );

      final videoTargets = _videoTranscodingVideoCodecs(profile);
      expect(videoTargets, isNotEmpty);
      for (final codec in videoTargets) {
        expect(codec, 'h264');
      }
    });

    test('hevcRequiresFmp4Hls keeps HEVC out of the TS offer and lists fMP4 '
        'first', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        transcodeHevcAllowed: true,
        hevcRequiresFmp4Hls: true,
      );

      final videoProfiles = _hlsVideoTranscodingProfiles(profile);
      expect(videoProfiles.first['Container'], 'mp4');
      expect(videoProfiles.first['VideoCodec'], 'hevc,h264');
      final ts = videoProfiles.firstWhere((p) => p['Container'] == 'ts');
      expect(ts['VideoCodec'], 'h264');
    });

    test('hevcRequiresFmp4Hls lists hevc after h264 in the fMP4 offer only '
        "when the server doesn't allow HEVC encoding", () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        hevcRequiresFmp4Hls: true,
      );

      final videoProfiles = _hlsVideoTranscodingProfiles(profile);
      expect(videoProfiles.first['Container'], 'mp4');
      expect(videoProfiles.first['VideoCodec'], 'h264,hevc');
      final ts = videoProfiles.firstWhere((p) => p['Container'] == 'ts');
      expect(ts['VideoCodec'], 'h264');
    });

    test('without hevcRequiresFmp4Hls the TS offer keeps HEVC and stays '
        'first', () {
      final profile = DeviceProfileBuilder.build(
        supportsHevc: true,
        transcodeHevcAllowed: true,
      );

      final videoProfiles = _hlsVideoTranscodingProfiles(profile);
      expect(videoProfiles.first['Container'], 'ts');
      expect(videoProfiles.first['VideoCodec'], 'hevc,h264');
    });

    test('mp3 leaves the HLS offer entirely on AVFoundation', () {
      final profile = DeviceProfileBuilder.build(
        hevcRequiresFmp4Hls: true,
        hlsAudioForAvFoundation: true,
      );

      // Both entries, not just fMP4, because the server unions audio codecs
      // across the transcoding profiles it matched.
      for (final entry in _hlsVideoTranscodingProfiles(profile)) {
        expect(
          (entry['AudioCodec'] as String).split(','),
          isNot(contains('mp3')),
          reason: 'the ${entry['Container']} offer still carries mp3',
        );
      }
    });

    test('engines other than AVFoundation keep mp3 in the HLS offer', () {
      final profile = DeviceProfileBuilder.build(hevcRequiresFmp4Hls: true);

      final fmp4 = _hlsVideoTranscodingProfiles(
        profile,
      ).firstWhere((entry) => entry['Container'] == 'mp4');
      expect((fmp4['AudioCodec'] as String).split(','), contains('mp3'));
    });
  });

  group('DeviceProfileBuilder subtitle delivery', () {
    test("a player that can't read embedded subtitles is offered none", () {
      final profile = DeviceProfileBuilder.build(
        supportsEmbeddedSubtitles: false,
        supportsExternalTextSubtitles: false,
      );

      expect(
        _subtitleProfiles(profile).where((entry) => entry['Method'] == 'Embed'),
        isEmpty,
      );
    });

    test('text subtitles keep a vtt route the server can convert into', () {
      final profile = DeviceProfileBuilder.build(
        supportsEmbeddedSubtitles: false,
        supportsExternalTextSubtitles: false,
      );

      expect(_subtitleMethodsFor(profile, 'vtt'), contains('External'));
      expect(
        _subtitleMethodsFor(profile, 'webvtt'),
        isNot(contains('External')),
        reason: 'the server then sends the file as it is',
      );
      expect(_subtitleMethodsFor(profile, 'ass'), contains('External'));
    });

    test('a player that reads embedded subtitles still gets them', () {
      final profile = DeviceProfileBuilder.build();

      expect(_subtitleMethodsFor(profile, 'vtt'), contains('Embed'));
      expect(_subtitleMethodsFor(profile, 'srt'), contains('Embed'));
    });

    test("PGS isn't offered as a file unless the player reads .sup", () {
      final profile = DeviceProfileBuilder.build();

      expect(_subtitleMethodsFor(profile, 'pgssub'), {'Embed', 'Encode'});
    });

    test('a player that reads .sup files is offered PGS as a file', () {
      final profile = DeviceProfileBuilder.build(
        supportsExternalPgsSubtitles: true,
      );

      expect(_subtitleMethodsFor(profile, 'pgssub'), {
        'Embed',
        'External',
        'Encode',
      });
      expect(_subtitleMethodsFor(profile, 'pgs'), contains('External'));
    });

    test('a player without a TTML parser leaves TTML to the server', () {
      expect(_subtitleMethodsFor(DeviceProfileBuilder.build(), 'ttml'), {
        'Embed',
        'External',
      });

      final profile = DeviceProfileBuilder.build(supportsTtmlSubtitles: false);
      expect(_subtitleMethodsFor(profile, 'ttml'), isEmpty);
      expect(_subtitleMethodsFor(profile, 'srt'), {'Embed', 'External'});
    });

    test('turning PGS direct play off burns every PGS track in', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(pgsDirectPlay: false),
        supportsExternalPgsSubtitles: true,
      );

      expect(_subtitleMethodsFor(profile, 'pgssub'), {'Encode'});
    });
  });

  group('DeviceProfileBuilder stereo AAC fallback', () {
    test('adds stereo AAC fallback profile when enabled', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(maxAudioChannels: 2),
      );

      expect(_stereoCapProfile(profile), isNotNull);
    });

    test('does not add stereo AAC fallback profile when disabled', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(maxAudioChannels: 6),
      );

      expect(_stereoCapProfile(profile), isNull);
    });
  });

  group('DeviceProfileBuilder passthrough channel cap', () {
    test(
      'a channel cap below the track still direct plays passthrough audio',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            maxAudioChannels: 6,
            trueHdPassthroughEnabled: true,
            dtsCorePassthroughEnabled: true,
          ),
        );

        final codecs = _videoAudioChannelsConditionCodec(profile)!.split(',');
        expect(codecs, isNot(contains('truehd')));
        expect(codecs, isNot(contains('mlp')));
        expect(codecs, isNot(contains('dts')));
        expect(codecs, isNot(contains('dca')));
        expect(codecs, contains('aac'));
        expect(codecs, contains('flac'));
        expect(_videoDirectPlayAudioCodecs(profile), contains('truehd'));
      },
    );

    test('the cap still covers a codec left out of passthrough', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          maxAudioChannels: 6,
          trueHdPassthroughEnabled: true,
        ),
      );

      final codecs = _videoAudioChannelsConditionCodec(profile)!.split(',');
      expect(codecs, isNot(contains('truehd')));
      expect(codecs, contains('ac3'));
      expect(codecs, contains('eac3'));
    });

    test('the cap stays unscoped when nothing passes through', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(maxAudioChannels: 6),
      );

      expect(_videoAudioChannelsConditionCodec(profile), isNull);
      expect(_videoAudioChannelsConditionValue(profile), '6');
    });
  });

  group('DeviceProfileBuilder audio codec advertisement', () {
    test('keeps surround codecs in direct-play profile by default', () {
      final profile = DeviceProfileBuilder.build();

      final codecs = _videoDirectPlayAudioCodecs(profile);
      expect(codecs, contains('ac3'));
      expect(codecs, contains('eac3'));
      expect(codecs, contains('dts'));
      expect(codecs, contains('dca'));
      // Android has no hardware TrueHD/MLP decoder, but the bundled FFmpeg
      // decoder handles them, so they stay advertised there.
      expect(codecs, contains('truehd'));
      expect(codecs, contains('mlp'));
    });

    test('keeps TrueHD for direct play but not the fmp4 transcode target', () {
      final profile = DeviceProfileBuilder.build();

      expect(_videoDirectPlayAudioCodecs(profile), contains('truehd'));

      final fmp4 = _transcodingAudioCodecList(profile, 'mp4');
      expect(fmp4, isNot(contains('truehd')));
      expect(
        fmp4.any({'aac', 'ac3', 'eac3'}.contains),
        isTrue,
        reason: 'the transcode target still needs a re-encodable fallback',
      );
    });

    test(
      'keeps codec when local decode is available even without passthrough',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(
              canDecodeDts: true,
              canPassthroughDts: false,
              canPassthroughDtsHd: false,
            ),
            dtsCorePassthroughEnabled: false,
          ),
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, contains('dts'));
        expect(codecs, contains('dca'));
      },
    );

    test(
      'keeps codec when decode is unavailable but passthrough is enabled',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(
              canDecodeTrueHd: false,
              canPassthroughTrueHd: true,
            ),
            trueHdPassthroughEnabled: true,
          ),
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, contains('truehd'));
        expect(codecs, contains('mlp'));
      },
    );

    test('the DTS core toggle alone decides the dts/dca advertisement, since '
        'DTS-HD is a core stream plus a profile rather than its own codec', () {
      final capabilities = _capabilityProfile(
        canDecodeDts: false,
        canDecodeDtsHd: false,
        canPassthroughDts: false,
        canPassthroughDtsHd: true,
      );

      final kept = _videoDirectPlayAudioCodecs(
        DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: capabilities,
            dtsCorePassthroughEnabled: true,
          ),
        ),
      );
      expect(kept, containsAll(<String>['dts', 'dca']));

      final dropped = _videoDirectPlayAudioCodecs(
        DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: capabilities,
            dtsCorePassthroughEnabled: false,
          ),
        ),
      );
      expect(dropped, isNot(contains('dts')));
      expect(dropped, isNot(contains('dca')));
    });

    test('includes codec when the passthrough toggle is on, even if the probe '
        'did not detect support', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioCapabilityProfile: _capabilityProfile(
            canDecodeAc3: false,
            canDecodeEac3: false,
            canPassthroughAc3: false,
            canPassthroughEac3: false,
          ),
          ac3PassthroughEnabled: true,
          eac3PassthroughEnabled: true,
        ),
      );

      final codecs = _videoDirectPlayAudioCodecs(profile);
      expect(codecs, contains('ac3'));
      expect(codecs, contains('eac3'));
    });

    test(
      'removes codec when decode is unsupported and the passthrough toggle is off',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(
              canDecodeAc3: false,
              canDecodeEac3: false,
              canPassthroughAc3: false,
              canPassthroughEac3: false,
            ),
            ac3PassthroughEnabled: false,
            eac3PassthroughEnabled: false,
          ),
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, isNot(contains('ac3')));
        expect(codecs, isNot(contains('eac3')));
      },
    );

    test('eac3 fallback sets HLS MPEG-TS targets in preferred order', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioFallbackCodec: AudioFallbackCodec.eac3,
          audioCapabilityProfile: _capabilityProfile(
            canDecodeAc3: true,
            canDecodeEac3: true,
          ),
        ),
      );

      final codecs = _transcodingAudioCodecList(profile, 'ts');
      expect(
        codecs,
        equals(<String>['eac3', 'ac3', 'aac', 'mp3', 'dts', 'mp2']),
      );
    });

    test(
      'downmix keeps only stereo-safe audio codecs for a non-universal player',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(downmixToStereo: true),
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, equals(<String>{'aac', 'mp2', 'mp3'}));
      },
    );

    test('downmix caps every stereo-safe codec at two channels', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(downmixToStereo: true),
      );

      final stereo = _stereoCapProfile(profile);
      expect(stereo, isNotNull);
      expect(
        (stereo!['Codec'] as String).split(',').toSet(),
        equals(_videoDirectPlayAudioCodecs(profile)),
      );
    });
  });

  group('DeviceProfileBuilder universalAudioDecode', () {
    test('a player without a TrueHD decoder stops advertising it', () {
      final profile = DeviceProfileBuilder.build(
        universalAudioDecode: true,
        playerDecodesTrueHd: false,
      );

      final codecs = _videoDirectPlayAudioCodecs(profile);
      expect(codecs, isNot(contains('truehd')));
      expect(codecs, isNot(contains('mlp')));
      expect(
        codecs,
        containsAll(<String>['ac3', 'eac3', 'dts', 'flac', 'opus', 'aac']),
      );
    });

    test(
      'a missing TrueHD decoder still withholds it when the probe says the '
      'platform has one',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(canDecodeTrueHd: true),
          ),
          universalAudioDecode: true,
          playerDecodesTrueHd: false,
        );

        expect(
          _videoDirectPlayAudioCodecs(profile),
          isNot(contains('truehd')),
        );
      },
    );

    test(
      'downmix keeps the full codec list and 8ch direct play when the player '
      'decodes everything in software',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(downmixToStereo: true),
          universalAudioDecode: true,
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(
          codecs,
          containsAll(<String>['ac3', 'eac3', 'dts', 'truehd', 'flac', 'opus']),
        );
        expect(_stereoCapProfile(profile), isNull);
        expect(_videoAudioChannelsConditionValue(profile), '8');
      },
    );

    test(
      'a detected 2ch speaker route no longer restricts direct play (the AAC '
      '5.1 transcode bug)',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(
              maxPcmChannels: 2,
              activeRouteType: AudioRouteType.speaker,
            ),
          ),
          universalAudioDecode: true,
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(
          codecs,
          containsAll(<String>['aac', 'ac3', 'eac3', 'dts', 'truehd', 'flac']),
        );
        expect(_stereoCapProfile(profile), isNull);
        expect(_videoAudioChannelsConditionValue(profile), '8');
      },
    );

    test(
      'an explicit user channel cap is still honored without collapsing codecs',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(maxAudioChannels: 2),
          universalAudioDecode: true,
        );

        expect(_videoAudioChannelsConditionValue(profile), '2');
        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, contains('ac3'));
        expect(_stereoCapProfile(profile), isNull);
      },
    );

    test(
      'never transcodes for audio: every supported codec is advertised across '
      'routes, toggle states and failed capability probes',
      () {
        const everyCodec = <String>[
          'ac3',
          'eac3',
          'dts',
          'dca',
          'truehd',
          'mlp',
          'flac',
          'opus',
          'aac',
        ];
        for (final route in AudioRouteType.values) {
          for (final togglesOn in const <bool>[false, true]) {
            for (final canDecode in const <bool>[false, true]) {
              final profile = DeviceProfileBuilder.build(
                settings: DeviceProfileSettings(
                  audioCapabilityProfile: _capabilityProfile(
                    activeRouteType: route,
                    canDecodeAc3: canDecode,
                    canDecodeEac3: canDecode,
                    canDecodeDts: canDecode,
                    canDecodeDtsHd: canDecode,
                    canDecodeTrueHd: canDecode,
                    canDecodeFlac: canDecode,
                  ),
                  ac3PassthroughEnabled: togglesOn,
                  eac3PassthroughEnabled: togglesOn,
                  dtsCorePassthroughEnabled: togglesOn,
                  trueHdPassthroughEnabled: togglesOn,
                ),
                universalAudioDecode: true,
              );

              expect(
                _videoDirectPlayAudioCodecs(profile),
                containsAll(everyCodec),
                reason:
                    'route: ${route.name}, toggles: $togglesOn, '
                    'canDecode: $canDecode',
              );
            }
          }
        }
      },
    );

    test(
      'stereo output keeps a stereo transcode target via TranscodingProfiles '
      'for a non-universal player',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(downmixToStereo: true),
          universalAudioDecode: false,
        );

        final channels = _transcodingMaxAudioChannels(profile);
        expect(channels, isNotEmpty);
        expect(channels, everyElement('2'));
      },
    );

    test('downmix with universal decode doesn\'t cap the transcode target '
        '(stereo comes from the local downmix, and a video-forced transcode '
        'must keep multichannel audio)', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(downmixToStereo: true),
        universalAudioDecode: true,
      );

      expect(_transcodingMaxAudioChannels(profile), isEmpty);
      expect(_videoAudioChannelsConditionValue(profile), '8');
    });

    test(
      'downmix gets the stereo offer when the player can\'t downmix on its own',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(downmixToStereo: true),
          universalAudioDecode: true,
          appliesDownmixToStereo: false,
        );

        expect(
          _videoDirectPlayAudioCodecs(profile),
          equals(<String>{'aac', 'mp2', 'mp3'}),
        );
        expect(_stereoCapProfile(profile), isNotNull);
        final channels = _transcodingMaxAudioChannels(profile);
        expect(channels, isNotEmpty);
        expect(channels, everyElement('2'));
      },
    );

    test('a detected 2ch route still direct plays everything when the player '
        'can\'t downmix on its own', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioCapabilityProfile: _capabilityProfile(
            maxPcmChannels: 2,
            activeRouteType: AudioRouteType.speaker,
          ),
        ),
        universalAudioDecode: true,
        appliesDownmixToStereo: false,
      );

      expect(
        _videoDirectPlayAudioCodecs(profile),
        containsAll(<String>['aac', 'ac3', 'eac3', 'dts', 'truehd', 'flac']),
      );
      expect(_stereoCapProfile(profile), isNull);
      expect(_transcodingMaxAudioChannels(profile), isEmpty);
    });

    for (final cap in [1, 2, 6]) {
      test('an explicit cap of $cap channels also caps the transcode target', () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(maxAudioChannels: cap),
          universalAudioDecode: true,
        );

        final channels = _transcodingMaxAudioChannels(profile);
        expect(channels, isNotEmpty);
        expect(channels, everyElement('$cap'));
        expect(_videoAudioChannelsConditionValue(profile), '$cap');
      });
    }

    test('multichannel routes do not cap the transcode target', () {
      final profile = DeviceProfileBuilder.build(universalAudioDecode: true);

      expect(_transcodingMaxAudioChannels(profile), isEmpty);
    });

    test(
      'advertises ac3 even when the platform reports no hardware decoder',
      () {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(
              canDecodeAc3: false,
              canDecodeEac3: false,
            ),
          ),
          universalAudioDecode: true,
        );

        final codecs = _videoDirectPlayAudioCodecs(profile);
        expect(codecs, contains('ac3'));
        expect(codecs, contains('eac3'));
      },
    );

    test('advertises TrueHD on iOS, where the engine bridges it', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioCapabilityProfile: const AudioCapabilityProfile.optimistic(),
        ),
        universalAudioDecode: true,
      );

      final codecs = _videoDirectPlayAudioCodecs(profile);
      expect(
        codecs,
        containsAll(<String>['truehd', 'mlp', 'ac3', 'eac3', 'dts', 'flac']),
      );
    });
  });

  group('DeviceProfileBuilder audio transcode targets', () {
    test('TrueHD is never offered as a transcode target, since Jellyfin '
        "can't repackage it and the stream lands silent", () {
      for (final route in AudioRouteType.values) {
        final profile = DeviceProfileBuilder.build(
          settings: DeviceProfileSettings(
            audioCapabilityProfile: _capabilityProfile(activeRouteType: route),
          ),
          universalAudioDecode: true,
        );

        for (final container in const <String>['ts', 'mp4']) {
          final codecs = _transcodingAudioCodecList(profile, container);
          expect(codecs, isNot(contains('truehd')));
          expect(codecs, isNot(contains('mlp')));
        }
      }
    });

    test('every direct-played codec the container carries is also offered for '
        'transcode, so the server copies audio instead of encoding it', () {
      final profile = DeviceProfileBuilder.build(universalAudioDecode: true);

      expect(
        _transcodingAudioCodecList(profile, 'ts'),
        containsAll(<String>['aac', 'ac3', 'eac3', 'dts', 'mp3']),
      );
      expect(
        _transcodingAudioCodecList(profile, 'mp4'),
        containsAll(<String>['aac', 'ac3', 'eac3', 'dts', 'flac', 'opus']),
      );
    });

    test('the fallback preference only decides the encode target and never '
        'drops a copyable codec', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          audioFallbackCodec: AudioFallbackCodec.eac3,
        ),
        universalAudioDecode: true,
      );

      final tsCodecs = _transcodingAudioCodecList(profile, 'ts');
      expect(tsCodecs.first, 'eac3');
      expect(tsCodecs, containsAll(<String>['aac', 'ac3', 'dts', 'mp3']));
    });

    test('a stereo cap keeps the transcode offer stereo-safe', () {
      final profile = DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(maxAudioChannels: 2),
      );

      final tsCodecs = _transcodingAudioCodecList(profile, 'ts');
      expect(tsCodecs, isNot(contains('ac3')));
      expect(tsCodecs, isNot(contains('dts')));
      expect(tsCodecs, contains('aac'));
    });

    test('a player on AVFoundation keeps DTS and MP2 off both offers, since '
        'the server copies any codec it sees listed', () {
      final profile = DeviceProfileBuilder.build(hlsAudioForAvFoundation: true);

      expect(_transcodingAudioCodecList(profile, 'ts'), isNot(contains('dts')));
      expect(_transcodingAudioCodecList(profile, 'ts'), isNot(contains('mp2')));
      expect(
        _transcodingAudioCodecList(profile, 'mp4'),
        isNot(contains('dts')),
      );
      expect(_transcodingAudioCodecList(profile, 'ts'), contains('aac'));
      expect(_transcodingAudioCodecList(profile, 'mp4'), contains('aac'));
    });

    test('a player that decodes its own HLS output still offers MP2, so a DVB '
        'live channel is copied rather than re-encoded', () {
      final profile = DeviceProfileBuilder.build();

      expect(_transcodingAudioCodecList(profile, 'ts'), contains('mp2'));
    });
  });

  group('KnownDefects model mapping', () {
    test('matches the known MediaTek Fire TV models for the DoVi HDR10+ bug '
        'regardless of case', () {
      expect(KnownDefects.modelHasHevcDoviHdr10PlusBug('AFTKRT'), isTrue);
      expect(KnownDefects.modelHasHevcDoviHdr10PlusBug('aftmm'), isTrue);
      expect(KnownDefects.modelHasHevcDoviHdr10PlusBug('AFTSSS'), isFalse);
    });
  });

  group('KnownDefects DoVi Profile 7 EL direct play', () {
    test(
      'enabled and disabled behaviors take precedence over device signals',
      () {
        expect(
          KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
            behavior: DolbyVisionProfile7DirectPlayBehavior.enabled,
            hasHardwareDolbyVisionDecoder: false,
          ),
          isTrue,
        );
        expect(
          KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
            behavior: DolbyVisionProfile7DirectPlayBehavior.disabled,
            hasHardwareDolbyVisionDecoder: true,
          ),
          isFalse,
        );
      },
    );

    test('auto allows direct play when a hardware DoVi decoder is present', () {
      expect(
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: DolbyVisionProfile7DirectPlayBehavior.auto,
          model: 'not-in-allowlist',
          hasHardwareDolbyVisionDecoder: true,
        ),
        isTrue,
      );
    });

    test('auto allows direct play when the DoVi compat chain is present', () {
      expect(
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: DolbyVisionProfile7DirectPlayBehavior.auto,
          model: 'not-in-allowlist',
          hasHardwareDolbyVisionDecoder: false,
          hasDoviCompat: true,
        ),
        isTrue,
      );
    });

    test('disabled still blocks direct play with the compat chain present', () {
      expect(
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: DolbyVisionProfile7DirectPlayBehavior.disabled,
          hasHardwareDolbyVisionDecoder: true,
          hasDoviCompat: true,
        ),
        isFalse,
      );
    });
  });

  group('DeviceProfileBuilder MPEG-4 video', () {
    test('advertises mpeg4 in the direct play codec list', () {
      final profile = DeviceProfileBuilder.build();
      final directPlay = (profile['DirectPlayProfiles'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .firstWhere((p) => p['Type'] == 'Video');

      expect((directPlay['VideoCodec'] as String).split(','), contains('mpeg4'));
    });

    test('a device with an MPEG-4 decoder direct plays it', () {
      final profile = DeviceProfileBuilder.build(supportsMpeg4: true);

      expect(_videoProfileCondition(profile, 'mpeg4'), 'NotEquals');
    });

    test('a device without an MPEG-4 decoder transcodes it', () {
      final profile = DeviceProfileBuilder.build();

      expect(_videoProfileCondition(profile, 'mpeg4'), 'Equals');
    });

    test('a decoder that shows no ASP B-frames keeps to Simple Profile', () {
      List<String> conditions({required bool asp}) {
        final profile = DeviceProfileBuilder.build(
          supportsMpeg4: true,
          supportsMpeg4Asp: asp,
        );
        final mpeg4 = (profile['CodecProfiles'] as List<dynamic>)
            .cast<Map<dynamic, dynamic>>()
            .firstWhere((p) => p['Type'] == 'Video' && p['Codec'] == 'mpeg4');
        return [
          for (final c in mpeg4['Conditions'] as List<dynamic>)
            '${c['Condition']} ${c['Value']}',
        ];
      }

      expect(conditions(asp: true), ['NotEquals none']);
      expect(conditions(asp: false), [
        'NotEquals none',
        'EqualsAny Simple Profile|simple',
      ]);
    });
  });

  group('DeviceProfileBuilder direct play containers', () {
    Map<String, dynamic> videoDirectPlayProfile(Map<String, dynamic> profile) {
      final directPlay = (profile['DirectPlayProfiles'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      return directPlay.firstWhere((p) => p['Type'] == 'Video');
    }

    test('the default list matches the shared mpv-capable containers', () {
      final profile = DeviceProfileBuilder.build();

      expect(
        videoDirectPlayProfile(profile)['Container'],
        DeviceProfileBuilder.defaultDirectPlayVideoContainers,
      );
    });

    test('a caller-supplied list replaces the default', () {
      final profile = DeviceProfileBuilder.build(
        directPlayVideoContainers: 'mkv,mp4',
      );

      expect(videoDirectPlayProfile(profile)['Container'], 'mkv,mp4');
    });

    test('names MPEG-TS the way Emby labels a live channel too', () {
      final containers =
          (videoDirectPlayProfile(DeviceProfileBuilder.build())['Container']
                  as String)
              .split(',');

      expect(containers, containsAll(['ts', 'mpegts']));
    });
  });

  group('DeviceProfileBuilder h264 codec profiles', () {
    test('an AVC device advertises the h264 profiles the server matches an '
        'encoder against', () {
      final profile = DeviceProfileBuilder.build(
        supportsAvc: true,
        avcMainLevel: 41,
      );

      expect(
        _h264ApplyProfiles(profile),
        containsAll(<String>['high', 'main', 'baseline', 'constrained baseline']),
      );
    });

    test('caps reporting no AVC advertise no h264 profiles at all, which is '
        'what makes the server unable to pick any encoder', () {
      // Pins the state the AVC floor exists to keep from shipping, since an
      // empty profile list is what reaches the server as `h264-profile=none`.
      final profile = DeviceProfileBuilder.build(
        supportsAvc: false,
        avcMainLevel: 0,
      );

      expect(_h264ApplyProfiles(profile), isEmpty);
    });
  });

  group('DeviceProfileBuilder max resolution', () {
    const capped = (width: '1920', height: '1080');
    final backends = <String, Map<String, dynamic> Function()>{
      'Media3 and mpv': () => DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          maxResolution: MaxVideoResolution.res1080p,
        ),
        universalAudioDecode: true,
      ),
      'AetherEngine on iOS, macOS and tvOS': () => DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          maxResolution: MaxVideoResolution.res1080p,
        ),
        universalAudioDecode: true,
        appliesDownmixToStereo: false,
        bridgesAudioToEac3: true,
        hevcRequiresFmp4Hls: true,
        hlsAudioForAvFoundation: true,
      ),
      'external players': () => DeviceProfileBuilder.build(
        settings: DeviceProfileSettings(
          maxResolution: MaxVideoResolution.res1080p,
        ),
        universalAudioDecode: true,
        applyKnownDeviceDefects: false,
      ),
    };

    for (final MapEntry(key: name, value: build) in backends.entries) {
      test('caps every direct play codec on $name', () {
        final profile = build();
        final codecs = _videoDirectPlayVideoCodecs(profile);

        expect(codecs, contains('vp9'));
        for (final codec in codecs) {
          expect(_resolutionCap(profile, codec), capped, reason: codec);
        }
      });
    }

    test('Auto leaves codecs without a probed size uncapped', () {
      final profile = DeviceProfileBuilder.build();

      for (final codec in const ['mpeg', 'mpeg2video', 'mpeg4', 'vp8', 'vp9']) {
        expect(_resolutionCap(profile, codec), isNull, reason: codec);
      }
    });
  });
}

// The VideoProfile values the server reads to decide which encoder profiles
// the client accepts. These become the `h264-profile=` request parameter.
Set<String> _h264ApplyProfiles(Map<String, dynamic> profile) {
  final codecProfiles = profile['CodecProfiles'] as List<dynamic>? ?? const [];
  final values = <String>{};

  for (final rawProfile in codecProfiles) {
    final codecProfile = rawProfile as Map<dynamic, dynamic>;
    if (codecProfile['Type'] != 'Video' || codecProfile['Codec'] != 'h264') {
      continue;
    }

    final applyConditions =
        codecProfile['ApplyConditions'] as List<dynamic>? ?? const [];
    for (final rawCondition in applyConditions) {
      final condition = rawCondition as Map<dynamic, dynamic>;
      if (condition['Property'] == 'VideoProfile' &&
          condition['Condition'] == 'Equals') {
        final value = condition['Value'];
        if (value is String) values.add(value);
      }
    }
  }

  return values;
}
