import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<UserPreferences> _openPreferences() async {
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('starting video speed persists and follows the active account', () async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'server',
      'pref_last_user_id': 'viewer',
    });
    var prefs = await _openPreferences();
    expect(prefs.defaultVideoSpeed, isNull);
    await prefs.set(UserPreferences.defaultVideoSpeedPercent, 200);
    prefs.dispose();

    await (await SharedPreferences.getInstance()).reload();
    prefs = await _openPreferences();
    addTearDown(prefs.dispose);
    expect(prefs.defaultVideoSpeed, 2);
    await prefs.set(UserPreferences.lastUserId, 'other-viewer');
    expect(prefs.defaultVideoSpeed, isNull);
    await prefs.set(UserPreferences.lastUserId, 'viewer');
    expect(prefs.defaultVideoSpeed, 2);
    await prefs.set(UserPreferences.defaultVideoSpeedPercent, 0);
    expect(prefs.defaultVideoSpeed, isNull);
    await prefs.set(UserPreferences.defaultVideoSpeedPercent, 999);
    expect(prefs.defaultVideoSpeed, isNull);
  });
}
