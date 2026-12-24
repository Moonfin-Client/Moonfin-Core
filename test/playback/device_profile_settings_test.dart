import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/device_profile_settings.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';

import '../util/media_segment_fakes.dart';

void main() {
  late UserPreferences prefs;

  setUp(() async {
    prefs = await testPrefs();
    await prefs.set(
      UserPreferences.audioPassthroughMode,
      AudioPassthroughMode.manual,
    );
    await prefs.set(UserPreferences.ac3PassthroughEnabled, true);
  });

  test('the viewer\'s settings are read as they stand', () {
    final settings = DeviceProfileSettings.of(prefs);
    expect(settings.ac3PassthroughEnabled, isTrue);
    expect(settings.pgsDirectPlay, isTrue);
  });

  test('a player that isn\'t passing sound through leaves passthrough out', () {
    final settings = DeviceProfileSettings.of(prefs, bitstream: false);
    expect(settings.ac3PassthroughEnabled, isFalse);
  });

  test('a player that can\'t draw picture subtitles leaves PGS out', () {
    final settings = DeviceProfileSettings.of(prefs, bitmapSubtitles: false);
    expect(settings.pgsDirectPlay, isFalse);
    expect(settings.assDirectPlay, isTrue);
  });
}
