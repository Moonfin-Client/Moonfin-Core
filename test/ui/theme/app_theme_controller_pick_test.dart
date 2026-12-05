import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<UserPreferences> _prefs() async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'pref_last_server_id': 'srv1',
    'pref_last_user_id': 'usr1',
  });
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

ThemeSpec _custom(String id, {Color accent = const Color(0xFFAA0000)}) {
  final json = ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
    ..['id'] = id
    ..['displayName'] = id;
  json['colors'] = Map<String, dynamic>.from(json['colors'] as Map)
    ..['accent'] =
        '#${accent.toARGB32().toRadixString(16).padLeft(8, '0')}';
  return ThemeSpec.fromJson(json);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    ThemeRegistry.replaceCustomThemes(const []);
    for (final spec in ThemeRegistry.storeThemes) {
      ThemeRegistry.removeStoreTheme(spec.id);
    }
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
  });

  test('a built-in pick writes both ids and its named focus color', () async {
    final prefs = await _prefs();
    final controller = AppThemeController.fromPreferences(prefs);

    await controller.applyThemeSelection(prefs, VisualThemeId.neonPulse);
    expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.neonPulse);
    expect(prefs.get(UserPreferences.customThemeId), 'neon_pulse');
    expect(prefs.get(UserPreferences.focusColor), AppTheme.neonPulseMagenta);

    await controller.applyThemeById(prefs, ThemeRegistry.eightbitHeroId);
    expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.eightbitHero);
    expect(prefs.get(UserPreferences.customThemeId), '8bit_hero');
    expect(controller.activeSpec.id, ThemeRegistry.eightbitHeroId);
  });

  test('a custom pick writes its id and Theme Default', () async {
    final prefs = await _prefs();
    ThemeRegistry.registerCustom(_custom('server_one'));
    final controller = AppThemeController.fromPreferences(prefs);

    await controller.applyThemeById(prefs, 'server_one');

    expect(prefs.get(UserPreferences.customThemeId), 'server_one');
    expect(prefs.get(UserPreferences.focusColor), AppTheme.themeDefault);
    expect(controller.activeSpec.id, 'server_one');
  });

  test('a reserved custom id draws that built-in', () async {
    final prefs = await _prefs();
    await prefs.set(UserPreferences.visualTheme, VisualThemeId.moonfin);
    await prefs.set(UserPreferences.customThemeId, 'glass');

    final controller = AppThemeController.fromPreferences(prefs);

    expect(controller.activeSpec.id, ThemeRegistry.glassId);
    expect(controller.activeCustomId, '');
  });

  test('a missing custom theme draws visualTheme and keeps the choice',
      () async {
    final prefs = await _prefs();
    await prefs.set(UserPreferences.visualTheme, VisualThemeId.neonPulse);
    await prefs.set(UserPreferences.customThemeId, 'not_here_yet');
    final controller = AppThemeController.fromPreferences(prefs);

    expect(controller.activeSpec.id, ThemeRegistry.neonPulseId);

    await controller.applyThemeById(prefs, 'not_here_yet');
    await controller.applyCustomTheme(prefs, 'not_here_yet');
    controller.refreshFromPreferences(prefs);
    expect(prefs.get(UserPreferences.customThemeId), 'not_here_yet');

    ThemeRegistry.registerStoreTheme(_custom('not_here_yet'));
    controller.refreshFromPreferences(prefs);
    expect(controller.activeSpec.id, 'not_here_yet');
  });

  test('a theme edited under the same id repaints', () async {
    final prefs = await _prefs();
    ThemeRegistry.registerCustom(_custom('edited'));
    await prefs.set(UserPreferences.customThemeId, 'edited');
    final controller = AppThemeController.fromPreferences(prefs);
    var notifications = 0;
    controller.addListener(() => notifications++);

    ThemeRegistry.replaceCustomThemes([_custom('edited')]);
    controller.refreshFromPreferences(prefs);
    expect(notifications, 0, reason: 'same content, no repaint');

    ThemeRegistry.replaceCustomThemes([
      _custom('edited', accent: const Color(0xFF00AA00)),
    ]);
    controller.refreshFromPreferences(prefs);
    expect(notifications, 1);
    expect(controller.activeSpec.colors.accent, const Color(0xFF00AA00));
  });

  test('Theme Default follows the active theme focus border', () {
    ThemeRegistry.setActiveById(ThemeRegistry.eightbitHeroId);
    expect(
      AppTheme.themeDefault.colorValue,
      ThemeRegistry.active.borders.focusBorder.color.toARGB32(),
    );
    expect(AppTheme.white.colorValue, 0xFFFFFFFF);
  });
}
