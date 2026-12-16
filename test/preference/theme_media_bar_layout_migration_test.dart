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

    test('an account that becomes active later gets its bar stamped from its '
        'own screens value', () async {
      SharedPreferences.setMockInitialValues({
        'pref_last_server_id': 'srvA',
        'pref_last_user_id': 'usrA',
      });
      final store = PreferenceStore();
      await store.init();
      await store.setBool('pref_theme_screen_layouts_srvA_usrA', true);
      final prefs = UserPreferences(store);
      // The constructor migration stamped the launch account's bar.
      expect(prefs.get(UserPreferences.themeMediaBarLayout), isTrue);

      // Switch to account B. Its screens layout is on, but its bar key was
      // never stamped, because the migration only ran for the launch account.
      await store.setString('pref_last_server_id', 'srvB');
      await store.setString('pref_last_user_id', 'usrB');
      await store.setBool('pref_theme_screen_layouts_srvB_usrB', true);

      // Reading B's bar stamps it from B's own screens value, not the bare
      // default the launch account's stamp left behind.
      expect(prefs.get(UserPreferences.themeMediaBarLayout), isTrue);
      expect(store.getBool('pref_theme_media_bar_layout_srvB_usrB'), isTrue);
    });
  });
}
