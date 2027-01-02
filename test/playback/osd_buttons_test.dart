import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The Apple style player is drawn natively and can't read the preferences
// itself, so the arrangement reaches it as this list of ids. Getting the list
// wrong is the whole setting going missing there.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;

  setUp(() async {
    PlatformDetection.setTvMode(true);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
  });

  tearDown(() => PlatformDetection.setTvMode(false));

  test('offers every button a TV can draw and no others', () async {
    expect(visibleOsdButtonIds(prefs), [
      OsdButton.subtitles.id,
      OsdButton.audio.id,
      OsdButton.syncPlay.id,
      OsdButton.favorite.id,
      OsdButton.speed.id,
      OsdButton.chapters.id,
      OsdButton.episodes.id,
      OsdButton.queue.id,
      OsdButton.castAndCrew.id,
      OsdButton.quality.id,
      OsdButton.zoom.id,
      OsdButton.sleepTimer.id,
      OsdButton.info.id,
    ]);
  });

  // The Smart TV app reads and writes the same setting, so an id of our own
  // would leave the two disagreeing about this button.
  test('stores the sleep timer under the id the Smart TV app uses', () {
    expect(OsdButton.sleepTimer.id, 'sleep');
  });

  test('drops the buttons switched off for this kind of device', () async {
    await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'favorite,speed');

    final visible = visibleOsdButtonIds(prefs);
    expect(visible, isNot(contains(OsdButton.favorite.id)));
    expect(visible, isNot(contains(OsdButton.speed.id)));
    expect(visible, contains(OsdButton.subtitles.id));
  });

  test('leaves the phone list to phones', () async {
    await prefs.set(UserPreferences.hiddenOsdButtonsMobile, 'subtitles');

    expect(visibleOsdButtonIds(prefs), contains(OsdButton.subtitles.id));
  });

  test(
    'follows the order the user arranged, carrying the rest along',
    () async {
      await prefs.set(UserPreferences.osdButtonOrderTv, 'info,subtitles');
      await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'favorite,speed');

      expect(visibleOsdButtonIds(prefs), [
        // Never placed and declared before anything that was, so they stay put.
        OsdButton.syncPlay.id,
        OsdButton.chapters.id,
        OsdButton.episodes.id,
        OsdButton.queue.id,
        OsdButton.info.id,
        OsdButton.subtitles.id,
        // These follow the button they were declared after.
        OsdButton.audio.id,
        OsdButton.castAndCrew.id,
        OsdButton.quality.id,
        OsdButton.zoom.id,
        OsdButton.sleepTimer.id,
      ]);
    },
  );
}
