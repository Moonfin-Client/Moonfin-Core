import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/theme/app_theme.dart' as ui;
import 'package:moonfin/ui/theme/app_theme_controller.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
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

/// What each built-in drew when the app checked theme ids. A null title color
/// or font means the theme's text was left as Flutter's default.
class _Look {
  final Color? titleColor;
  final bool titleBold;
  final bool titleGlow;
  final String? displayFont;
  final String? bodyFont;
  final Color focusRing;
  final double cardRingWidth;
  final bool edgeGlow;
  final bool outlinePanels;
  final double textScale;

  const _Look({
    this.titleColor,
    this.titleBold = false,
    this.titleGlow = false,
    this.displayFont,
    this.bodyFont,
    required this.focusRing,
    this.edgeGlow = false,
    this.outlinePanels = false,
    this.textScale = 1.0,
  }) : cardRingWidth = 3.0;
}

const _before = {
  VisualThemeId.moonfin: _Look(focusRing: Color(0xFF00A4DC)),
  VisualThemeId.neonPulse: _Look(
    titleColor: Color(0xFFFF2E92),
    titleBold: true,
    titleGlow: true,
    displayFont: 'NeonPulseDisplay',
    bodyFont: 'NeonPulseBody',
    focusRing: Color(0xFFFF2E92),
    edgeGlow: true,
    outlinePanels: true,
  ),
  VisualThemeId.glass: _Look(focusRing: Color(0xFFFFFFFF)),
  VisualThemeId.eightbitHero: _Look(
    displayFont: 'EightBitHero',
    bodyFont: 'EightBitHero',
    focusRing: Color(0xFFFFCD75),
    textScale: 0.6,
  ),
};

ThemeSpec _neonIn(Color accent) {
  final json = ThemeRegistry.resolveById(ThemeRegistry.neonPulseId).toJson()
    ..['id'] = 'neon_purple'
    ..['displayName'] = 'Neon Purple';
  final hex = '#${accent.toARGB32().toRadixString(16).padLeft(8, '0')}';
  json['colors'] = Map<String, dynamic>.from(json['colors'] as Map)
    ..['accent'] = hex;
  final borders = Map<String, dynamic>.from(json['borders'] as Map);
  borders['focusBorder'] = Map<String, dynamic>.from(
    borders['focusBorder'] as Map,
  )..['color'] = hex;
  json['borders'] = borders;
  return ThemeSpec.fromJson(json);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    ThemeRegistry.replaceCustomThemes(const []);
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
  });

  for (final entry in _before.entries) {
    test('${entry.key.name} keeps the look it had before flags', () async {
      final want = entry.value;
      final prefs = await _prefs();
      final controller = AppThemeController.fromPreferences(prefs);
      await controller.applyThemeSelection(prefs, entry.key);
      final spec = controller.activeSpec;

      final base = ThemeData(
        brightness: Brightness.dark,
        fontFamily: spec.fontFamily,
      ).textTheme;
      final text = ui.AppTheme.buildTheme(spec).textTheme;
      final title = text.titleLarge!;
      final body = text.bodyMedium!;

      expect(title.color, want.titleColor ?? base.titleLarge!.color);
      expect(
        title.fontWeight,
        want.titleBold ? FontWeight.bold : base.titleLarge!.fontWeight,
      );
      expect(title.shadows?.isNotEmpty ?? false, want.titleGlow);
      expect(title.fontFamily, want.displayFont ?? base.titleLarge!.fontFamily);
      expect(body.fontFamily, want.bodyFont ?? base.bodyMedium!.fontFamily);

      // Focus rings read the Focus Color pref, which a built-in pick sets.
      expect(
        Color(prefs.get(UserPreferences.focusColor).colorValue),
        want.focusRing,
      );
      // MediaCard's ring rule.
      expect(
        math.max(3.0, spec.borders.focusBorder.width),
        want.cardRingWidth,
      );
      expect(spec.edgeGlow, want.edgeGlow);
      expect(spec.outlinePanels, want.outlinePanels);
      expect(spec.textScale, want.textScale);
    });
  }

  test('Neon Pulse keeps its spacing, body color and cyan', () {
    final spec = ThemeRegistry.resolveById(ThemeRegistry.neonPulseId);
    final base = ThemeData(
      brightness: Brightness.dark,
      fontFamily: spec.fontFamily,
    ).textTheme;
    final text = ui.AppTheme.buildTheme(spec).textTheme;

    expect(text.titleLarge!.shadows, spec.textGlow);
    expect(
      text.titleLarge!.letterSpacing,
      (base.titleLarge!.letterSpacing ?? 0) + 0.4,
    );
    expect(text.bodyMedium!.color, const Color(0xFF00E5FF));
    expect(text.bodyMedium!.letterSpacing, 0.6);
    expect(text.labelLarge!.color, const Color(0xFFFF2E92));
    // The cyan the old code hardcoded, and its secondary text color.
    expect(spec.colors.accentSecondary, const Color(0xFF00E5FF));
    expect(spec.colors.accentSecondary, spec.colors.onSurface);
  });

  test('a theme with only textGlow keeps its own fonts and title colors', () {
    final json = ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
      ..['id'] = 'glow_only'
      ..['textGlow'] = [
        {'color': '#66FF0000', 'blurRadius': 6},
      ];
    final spec = ThemeSpec.fromJson(json);
    final base = ThemeData(brightness: Brightness.dark).textTheme;
    final text = ui.AppTheme.buildTheme(spec).textTheme;

    expect(text.titleLarge!.shadows, isNotEmpty);
    expect(text.titleLarge!.color, base.titleLarge!.color);
    expect(text.titleLarge!.fontWeight, base.titleLarge!.fontWeight);
    expect(text.bodyMedium!.fontFamily, base.bodyMedium!.fontFamily);
  });

  test('Neon Pulse but purple draws purple where Neon draws pink', () async {
    const purple = Color(0xFF9B5CFF);
    ThemeRegistry.registerCustom(_neonIn(purple));
    final prefs = await _prefs();
    final controller = AppThemeController.fromPreferences(prefs);
    await controller.applyThemeById(prefs, 'neon_purple');
    final spec = controller.activeSpec;
    final text = ui.AppTheme.buildTheme(spec).textTheme;

    expect(spec.id, 'neon_purple');
    expect(text.titleLarge!.color, purple);
    expect(text.labelLarge!.color, purple);
    expect(AppColorScheme.accentTitles, isTrue);
    expect(AppColorScheme.edgeGlow, isTrue);
    expect(AppColorScheme.outlinePanels, isTrue);
    expect(AppColorScheme.accentSecondary, const Color(0xFF00E5FF));
    // A custom pick follows the theme's own focus border.
    expect(Color(prefs.get(UserPreferences.focusColor).colorValue), purple);
  });

  for (final (id, title) in [
    (ThemeRegistry.neonPulseId, const Color(0xFFFF2E92)),
    ('neon_purple', const Color(0xFF9B5CFF)),
  ]) {
    testWidgets('a card title on $id is drawn in its accent', (tester) async {
      ThemeRegistry.registerCustom(_neonIn(const Color(0xFF9B5CFF)));
      ThemeRegistry.setActiveById(id);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: MediaCard(
              title: 'Test Movie',
              width: 150,
              aspectRatio: 2 / 3,
              itemType: 'Movie',
              onTap: () {},
            ),
          ),
        ),
      );
      expect(tester.widget<Text>(find.text('Test Movie')).style?.color, title);
    });
  }
}
