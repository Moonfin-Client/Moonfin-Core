import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:moonfin/playback/prismatic_device_profile.dart';
import 'package:moonfin/playback/web_playback_capabilities.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';

import '../util/media_segment_fakes.dart';

List<Map<String, dynamic>> _entries(Map<String, dynamic> profile, String key) =>
    (profile[key] as List).cast<Map<String, dynamic>>();

List<String> _video(Map<String, dynamic> profile, String key) =>
    (_entries(profile, 'DirectPlayProfiles')
                .firstWhere((entry) => entry['Type'] == 'Video')[key]
            as String)
        .split(',');

/// The conditions [profile] puts on [codec], as property and value.
List<(String, String)> _conditions(Map<String, dynamic> profile, String codec) =>
    [
      for (final entry in _entries(profile, 'CodecProfiles'))
        if (entry['Type'] == 'Video' &&
            '${entry['Codec']}'.split(',').contains(codec))
          for (final condition in _entries(entry, 'Conditions'))
            (condition['Property'] as String, condition['Value'] as String),
    ];

/// Chrome on a Mac that decodes HEVC, Safari, or Firefox when it has a version.
class _Browser extends Fake implements WebPlaybackCapabilities {
  _Browser({
    this.isSafari = false,
    this.supportsHevc = true,
    this.browserMajorVersion = 0,
  });

  @override
  final bool isSafari;
  @override
  final bool supportsHevc;
  @override
  final int browserMajorVersion;
  @override
  bool get isFirefox => browserMajorVersion > 0;
  @override
  bool get isMacOS => true;
  @override
  bool get supportsHevcMain10 => supportsHevc;
  @override
  bool get supportsHevcHdr10 => supportsHevc;
  @override
  bool get supportsHevcHdr10Plus => supportsHevc;
  @override
  int get hevcMainLevel => supportsHevc ? 153 : 0;
  @override
  bool get supportsDvProfile5 => isSafari;
  @override
  bool get supportsAvc => true;
  @override
  bool get supportsAvcHigh10 => false;
  @override
  int get avcMainLevel => 52;
  @override
  int get avcHigh10Level => 0;
  @override
  bool get supportsVp8 => true;
  @override
  bool get supportsVp9 => true;
  @override
  bool get supportsAv1 => true;
  @override
  bool get supportsAv1Main10 => true;
  @override
  bool get supportsAv1Hdr10 => true;
  @override
  bool get supportsAv1Hdr10Plus => true;
  @override
  bool get supportsAv1DolbyVision => false;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  setUp(() async => prefs = await testPrefs());
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    PlatformDetection.setMediaCodecCapabilities(null);
  });

  for (final platform in TargetPlatform.values) {
    if (platform == TargetPlatform.fuchsia) continue;
    test('older formats play as they are on ${platform.name}', () {
      debugDefaultTargetPlatformOverride = platform;
      final backend = PrismaticBackend(prefs);
      addTearDown(backend.dispose);
      final profile = backend.getDeviceProfile();
      expect(
        _video(profile, 'Container'),
        containsAll(['mkv', 'mp4', 'avi', 'flv', 'mpeg', 'ogg']),
      );
      expect(
        _video(profile, 'VideoCodec'),
        containsAll(['hevc', 'mpeg1video', 'msmpeg4v3', 'wmv3', 'prores']),
      );
      expect(
        _video(profile, 'AudioCodec'),
        containsAll(['truehd', 'wmav2', 'wavpack', 'pcm_bluray']),
      );
      final mpeg4 = _entries(
        profile,
        'CodecProfiles',
      ).firstWhere((entry) => entry['Codec'] == 'mpeg4');
      final condition = _entries(mpeg4, 'Conditions').single;
      expect(condition['Condition'], 'NotEquals');
      expect(condition['IsRequired'], isFalse);
    });
  }

  test('on Android the decoders set the limits, but not for older formats', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    Map<String, dynamic> on(int sdk, {bool hdr10 = false}) {
      PlatformDetection.setMediaCodecCapabilities({
        'sdkInt': sdk,
        'supportsAvc': true,
        'avcMainLevel': 51,
        'supportsHevc': true,
        'supportsHevcMain10': true,
        'supportsHevcHdr10': hdr10,
      });
      return prismaticHardwareDeviceProfile(prefs, mapsDolbyVision: true);
    }

    String ranges(Map<String, dynamic> profile) => _conditions(profile, 'hevc')
        .where((c) => c.$1 == 'VideoRangeType')
        .map((c) => c.$2)
        .last;

    final old = on(25);
    expect(_conditions(old, 'h264'), contains(('VideoLevel', '51')));
    expect(_conditions(old, 'h264').map((c) => c.$1), isNot(contains('RefFrames')));
    expect(_conditions(old, 'hevc'), contains(('VideoProfile', 'main|main 10')));
    for (final codec in ['vc1', 'wmv3']) {
      expect(_conditions(old, codec), contains(('Height', '576')));
    }
    expect(_conditions(old, 'mpeg4').map((c) => c.$1), ['VideoProfile']);
    expect(_conditions(old, 'wmv2'), isEmpty);
    expect(ranges(old).split('|'), containsAll(['HDR10', 'DOVI']));

    final recent = ranges(on(33, hdr10: true)).split('|');
    expect(recent, isNot(contains('HDR10')));
    expect(recent, isNot(contains('DOVI')));
  });

  test('Dolby Vision with HDR10+ plays on the models that trip over it', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setMediaCodecCapabilities({
      'supportsHevcHdr10': true,
      'knownHevcDoviHdr10PlusBug': true,
    });
    final profile = prismaticHardwareDeviceProfile(prefs);
    final refused = _conditions(
      profile,
      'hevc',
    ).lastWhere((c) => c.$1 == 'VideoRangeType').$2;
    expect(refused, isNot(contains('HDR10Plus')));
  });

  test('in a browser every file and sound plays, but only its pictures', () {
    final chrome = prismaticBrowserDeviceProfile(prefs, browser: _Browser());
    expect(
      _video(chrome, 'Container'),
      containsAll(['mkv', 'mp4', 'avi', 'ts', 'webm']),
    );
    expect(
      _video(chrome, 'AudioCodec'),
      containsAll(['ac3', 'eac3', 'dts', 'truehd', 'flac', 'wmav2']),
    );
    expect(_video(chrome, 'VideoCodec'), ['h264', 'hevc', 'av1', 'vp9', 'vp8']);
    for (final codec in ['h264', 'hevc', 'av1']) {
      expect(
        _conditions(chrome, codec),
        contains(('IsInterlaced', 'true')),
        reason: codec,
      );
    }
    expect(
      _video(
        prismaticBrowserDeviceProfile(
          prefs,
          browser: _Browser(isSafari: true, supportsHevc: false),
        ),
        'VideoCodec',
      ),
      ['h264', 'av1', 'vp9'],
    );
  });

  test('a browser that refuses HEVC gets none from the server', () {
    List<String> converted(int version, {bool refused = false}) => [
      for (final profile in prismaticBrowserDeviceProfile(
        prefs,
        browser: _Browser(browserMajorVersion: version),
        hevcDirectPlayOnly: refused,
      )['TranscodingProfiles'] as List)
        if (profile['Type'] == 'Video') profile['VideoCodec'] as String,
    ];
    // Firefox on a Mac couldn't start it in the middle before 164.
    expect(converted(162).toSet(), {'h264'});
    expect(converted(164), everyElement(contains('hevc')));
    expect(converted(164, refused: true).toSet(), {'h264'});
  });

  test('a browser shows the video under Dolby Vision, where there is one', () {
    List<String> refused(_Browser browser) => _conditions(
      prismaticBrowserDeviceProfile(prefs, browser: browser),
      'hevc',
    ).lastWhere((c) => c.$1 == 'VideoRangeType').$2.split('|');
    expect(refused(_Browser()), contains('DOVI'));
    expect(refused(_Browser()), isNot(contains('DOVIWithHDR10')));
    expect(refused(_Browser(isSafari: true)), isNot(contains('DOVI')));
  });

  test('no level, size, reference frame or range is held back', () {
    final profile = prismaticDesktopDeviceProfile(prefs, mapsDolbyVision: true);
    for (final codec in ['h264', 'hevc', 'av1', 'vc1', 'mpeg4', 'wmv3']) {
      expect(
        _conditions(profile, codec).where((c) => c.$1 != 'VideoProfile'),
        isEmpty,
        reason: codec,
      );
    }
  });

  test('only Dolby Vision with nothing under it takes a build that maps it', () {
    List<String> refused(String codec) =>
        _conditions(prismaticDesktopDeviceProfile(prefs), codec)
            .where((c) => c.$1 == 'VideoRangeType')
            .expand((c) => c.$2.split('|'))
            .toList();
    expect(refused('hevc'), ['DOVI']);
    expect(refused('av1'), contains('DOVI'));
    expect(refused('av1'), isNot(contains('DOVIWithHDR10')));
  });

  test("the viewer's settings still count", () async {
    await prefs.set(
      UserPreferences.maxVideoResolution,
      MaxVideoResolution.res720p,
    );
    await prefs.set(UserPreferences.transcodeAudioCodecs, 'pcm');
    await prefs.set(UserPreferences.maxAudioChannels, 2);
    await prefs.set(
      UserPreferences.audioPassthroughMode,
      AudioPassthroughMode.manual,
    );
    await prefs.set(UserPreferences.ac3PassthroughEnabled, true);
    await prefs.set(
      UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
      DolbyVisionProfile7DirectPlayBehavior.disabled,
    );
    final profile = prismaticDesktopDeviceProfile(prefs);
    for (final codec in ['h264', 'wmv3']) {
      expect(_conditions(profile, codec), contains(('Height', '720')));
    }
    expect(
      _video(profile, 'AudioCodec').where((c) => c.startsWith('pcm')),
      isEmpty,
    );
    final capped = _entries(profile, 'CodecProfiles').singleWhere(
      (entry) =>
          entry['Type'] == 'VideoAudio' &&
          _entries(entry, 'Conditions').single['Value'] == '2',
    )['Codec'];
    expect('$capped'.split(','), contains('wmapro'));
    expect('$capped'.split(','), isNot(contains('ac3')));
    expect(
      _conditions(
        profile,
        'hevc',
      ).singleWhere((c) => c.$1 == 'VideoRangeType').$2,
      contains('DOVIWithEL'),
    );
  });
}
