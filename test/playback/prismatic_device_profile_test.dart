import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/prismatic_device_profile.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  setUp(() async => prefs = await testPrefs());

  for (final (device, build) in [
    ('a desktop', prismaticDesktopDeviceProfile),
    ('Apple devices', prismaticAppleDeviceProfile),
  ]) {
    test('older formats play as they are on $device', () {
      final profile = build(prefs);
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

  test('no level, size, reference frame or range is held back', () {
    final profile = prismaticDesktopDeviceProfile(prefs);
    for (final codec in ['h264', 'hevc', 'av1', 'vc1', 'mpeg4', 'wmv3']) {
      expect(
        _conditions(profile, codec).where((c) => c.$1 != 'VideoProfile'),
        isEmpty,
        reason: codec,
      );
    }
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
