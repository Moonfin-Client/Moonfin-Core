import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<UserPreferences> prefsWith(Map<String, Object> initial) async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'server1',
      'pref_last_user_id': 'user1',
      ...initial,
    });
    final store = PreferenceStore();
    await store.init();
    return UserPreferences(store);
  }

  test('reads the named account, not the last-used one', () async {
    final prefs = await prefsWith({
      'pref_custom_theme_id_server1_user1': 'last_used_theme',
      'pref_custom_theme_id_server2_user2': 'auto_login_theme',
    });

    expect(
      prefs.getForAccount(UserPreferences.customThemeId, 'server2', 'user2'),
      'auto_login_theme',
    );
    expect(prefs.get(UserPreferences.customThemeId), 'last_used_theme');
  });

  test('an account with no choice of its own gets the default', () async {
    final prefs = await prefsWith({
      'pref_custom_theme_id_server1_user1': 'last_used_theme',
    });

    expect(
      prefs.getForAccount(UserPreferences.customThemeId, 'server2', 'user2'),
      '',
    );
  });
}
