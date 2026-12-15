import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<UserPreferences> _prefsWith(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

const _scope = <String, Object>{
  'pref_last_server_id': 'srv1',
  'pref_last_user_id': 'usr1',
};

void main() {
  group('media bar layout migration', () {
    test('a stored screens layout of true carries over to the bar', () async {
      final prefs = await _prefsWith({
        ..._scope,
        'pref_theme_screen_layouts_srv1_usr1': true,
      });

      expect(prefs.get(UserPreferences.themeMediaBarLayout), isTrue);
    });

    test('a stored screens layout of false carries over as false', () async {
      final prefs = await _prefsWith({
        ..._scope,
        'pref_theme_screen_layouts_srv1_usr1': false,
      });

      expect(prefs.get(UserPreferences.themeMediaBarLayout), isFalse);
    });

    test('turning the screens layout on later leaves the bar off', () async {
      final prefs = await _prefsWith(_scope);
      await prefs.set(UserPreferences.themeScreenLayouts, true);

      final store = PreferenceStore();
      await store.init();
      final relaunched = UserPreferences(store);

      expect(relaunched.get(UserPreferences.themeMediaBarLayout), isFalse);
    });

    test('a value already set on the bar pref is never overwritten', () async {
      final prefs = await _prefsWith({
        ..._scope,
        'pref_theme_screen_layouts_srv1_usr1': true,
        'pref_theme_media_bar_layout_srv1_usr1': false,
      });

      expect(prefs.get(UserPreferences.themeMediaBarLayout), isFalse);
    });
  });
}
