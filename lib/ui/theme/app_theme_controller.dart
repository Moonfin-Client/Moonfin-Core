import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import 'oled_mode_tuning.dart';
import 'vibrance.dart';

class AppThemeController extends ChangeNotifier {
  ThemeSpec _activeSpec;

  /// The resolved spec before OLED Mode, kept to spot a theme edited in place.
  ThemeSpec _baseSpec;
  VisualThemeId _activeThemeId;
  String _activeCustomId;
  OledMode _activeOled;
  bool _previewing = false;

  AppThemeController(
    this._activeSpec,
    this._activeThemeId,
    this._activeCustomId,
    this._activeOled,
  ) : _baseSpec = _activeSpec {
    ThemeRegistry.setActiveById(_activeSpec.id);
    ThemeRegistry.setOledTuning(_activeOled.tuning);
    Vibrance.apply(_activeOled.tuning);
    // Re-read so we hold the derived spec, not the plain one we were given.
    _activeSpec = ThemeRegistry.active;
  }

  ThemeSpec get activeSpec => _activeSpec;

  /// Whether [preview] is drawing a theme over the picked one.
  bool get previewing => _previewing;

  /// The theme drawn when no preview is up.
  ThemeSpec get pickedTheme => _baseSpec;
  String get pickedThemeId => _baseSpec.id;
  VisualThemeId get activeThemeId => _activeThemeId;

  /// Empty string when no plugin-supplied theme is active.
  String get activeCustomId => _activeCustomId;

  static String builtInThemeIdFor(VisualThemeId id) {
    return switch (id) {
      VisualThemeId.moonfin => ThemeRegistry.moonfinId,
      VisualThemeId.neonPulse => ThemeRegistry.neonPulseId,
      VisualThemeId.glass => ThemeRegistry.glassId,
      VisualThemeId.eightbitHero => ThemeRegistry.eightbitHeroId,
      VisualThemeId.cinema => ThemeRegistry.cinemaId,
    };
  }

  static VisualThemeId? _builtInThemeForId(String id) {
    return switch (id) {
      ThemeRegistry.moonfinId => VisualThemeId.moonfin,
      ThemeRegistry.neonPulseId => VisualThemeId.neonPulse,
      ThemeRegistry.glassId => VisualThemeId.glass,
      ThemeRegistry.eightbitHeroId => VisualThemeId.eightbitHero,
      ThemeRegistry.cinemaId => VisualThemeId.cinema,
      _ => null,
    };
  }

  static AppTheme _defaultFocusColorForTheme(VisualThemeId themeId) {
    return switch (themeId) {
      VisualThemeId.moonfin => AppTheme.moonfinCyan,
      VisualThemeId.neonPulse => AppTheme.neonPulseMagenta,
      VisualThemeId.glass => AppTheme.white,
      VisualThemeId.eightbitHero => AppTheme.eightBitGold,
      VisualThemeId.cinema => AppTheme.themeDefault,
    };
  }

  /// Re-resolve the active spec from the current preferences. Call this after
  /// the custom theme registry has been updated (e.g. plugin sync) or when any
  /// of the theme preferences change.
  void refreshFromPreferences(UserPreferences prefs) {
    final builtIn = prefs.get(UserPreferences.visualTheme);
    final customId = prefs.get(UserPreferences.customThemeId);
    _apply(builtIn, customId, prefs.get(UserPreferences.oledMode));
  }

  void setByThemeId(VisualThemeId themeId) {
    _apply(themeId, _activeCustomId, _activeOled);
  }

  /// The spec to draw and the custom id behind it, empty for a built-in.
  /// A reserved [customId] picks that built-in. A custom id that isn't
  /// registered (yet) draws [builtIn] and leaves the stored choice alone.
  static (ThemeSpec, String) _resolve(VisualThemeId builtIn, String customId) {
    final reserved = _builtInThemeForId(customId);
    if (reserved == null &&
        customId.isNotEmpty &&
        ThemeRegistry.availableThemes.containsKey(customId)) {
      return (ThemeRegistry.resolveById(customId), customId);
    }
    return (ThemeRegistry.resolveById(builtInThemeIdFor(reserved ?? builtIn)), '');
  }

  static bool _sameSpec(ThemeSpec a, ThemeSpec b) =>
      identical(a, b) ||
      (a.id == b.id &&
          jsonEncode(a.toStoredJson()) == jsonEncode(b.toStoredJson()));

  void _apply(VisualThemeId builtIn, String customId, OledMode oled) {
    final (resolved, activeCustomId) = _resolve(builtIn, customId);

    // OLED Mode changes no theme id, so it has to be part of this guard or
    // toggling it would be a silent no-op.
    if (_sameSpec(resolved, _baseSpec) &&
        builtIn == _activeThemeId &&
        activeCustomId == _activeCustomId &&
        oled == _activeOled) {
      // A refetch of the same content, so later checks stay on the fast path.
      _baseSpec = resolved;
      return;
    }
    _baseSpec = resolved;
    _activeThemeId = builtIn;
    _activeCustomId = activeCustomId;
    _activeOled = oled;
    _previewing = false;
    ThemeRegistry.setActiveById(resolved.id);
    ThemeRegistry.setOledTuning(oled.tuning);
    Vibrance.apply(oled.tuning);
    // The derived spec, not `resolved`.
    _activeSpec = ThemeRegistry.active;
    notifyListeners();
  }

  /// Draws [spec] without saving or pushing anything, until [endPreview] or
  /// the next theme change.
  void preview(ThemeSpec spec) {
    _previewing = true;
    ThemeRegistry.setActiveSpec(spec);
    _activeSpec = ThemeRegistry.active;
    notifyListeners();
  }

  /// Draws the picked theme again after [preview].
  void endPreview() {
    if (!_previewing) return;
    _previewing = false;
    ThemeRegistry.setActiveSpec(_baseSpec);
    _activeSpec = ThemeRegistry.active;
    notifyListeners();
  }

  /// A built-in pick writes both fields, so 3.1 apps that read only one of
  /// them still agree.
  Future<void> applyThemeSelection(
    UserPreferences prefs,
    VisualThemeId themeId,
  ) async {
    await prefs.set(UserPreferences.visualTheme, themeId);
    await prefs.set(UserPreferences.customThemeId, builtInThemeIdFor(themeId));
    await prefs.set(UserPreferences.focusColor, _defaultFocusColorForTheme(themeId));
    _apply(themeId, builtInThemeIdFor(themeId), _activeOled);
  }

  /// Applies a theme by registry id. Built-in IDs go through
  /// [applyThemeSelection], other registered ids through [applyCustomTheme].
  Future<void> applyThemeById(UserPreferences prefs, String themeId) async {
    final builtIn = _builtInThemeForId(themeId);
    if (builtIn != null) {
      await applyThemeSelection(prefs, builtIn);
      return;
    }
    await applyCustomTheme(prefs, themeId);
  }

  /// Switch to a plugin-supplied theme by its string id. Pass an empty string
  /// to clear the custom override and fall back to [visualTheme]. An id that
  /// isn't registered changes nothing.
  Future<void> applyCustomTheme(UserPreferences prefs, String customId) async {
    if (customId.isEmpty) {
      await prefs.set(UserPreferences.customThemeId, '');
      _apply(prefs.get(UserPreferences.visualTheme), '', _activeOled);
      return;
    }
    final builtIn = _builtInThemeForId(customId);
    if (builtIn != null) {
      await applyThemeSelection(prefs, builtIn);
      return;
    }
    if (!ThemeRegistry.availableThemes.containsKey(customId)) return;
    await prefs.set(UserPreferences.customThemeId, customId);
    await prefs.set(UserPreferences.focusColor, AppTheme.themeDefault);
    _apply(prefs.get(UserPreferences.visualTheme), customId, _activeOled);
  }

  static AppThemeController fromPreferences(UserPreferences prefs) {
    final prefTheme = prefs.get(UserPreferences.visualTheme);
    final (initial, customId) =
        _resolve(prefTheme, prefs.get(UserPreferences.customThemeId));
    return AppThemeController(
      initial,
      prefTheme,
      customId,
      prefs.get(UserPreferences.oledMode),
    );
  }
}

class AppThemeScope extends InheritedNotifier<AppThemeController> {
  const AppThemeScope({
    super.key,
    required AppThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppThemeScope>();
    assert(scope != null, 'No AppThemeScope found in context');
    return scope!.notifier!;
  }
}
