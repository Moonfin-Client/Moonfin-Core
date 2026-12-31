import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Cinema honors layout consent and the bar mode on phone and TV',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      addTearDown(() {
        PlatformDetection.setTvMode(false);
        ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
      });
      ThemeRegistry.setActiveById(ThemeRegistry.cinemaId);
      expect(prefs.effectiveMediaBarMode, UserPreferences.mediaBarModeGallery);
      await prefs.set(UserPreferences.themeMediaBarLayout, false);
      expect(activeMediaBarLayout(prefs), isNull);
      await prefs.set(UserPreferences.themeMediaBarLayout, true);
      expect(activeMediaBarLayout(prefs)?.height, 0.39);
      PlatformDetection.setTvMode(true);
      expect(activeMediaBarLayout(prefs)?.height, 0.40);
      await prefs.set(
        UserPreferences.mediaBarMode,
        UserPreferences.mediaBarModeOff,
      );
      expect(activeMediaBarLayout(prefs), isNull);
    },
  );
}
