import 'package:flutter/foundation.dart';

import 'oled_derivation.dart';
import 'oled_tuning.dart';
import 'theme_spec.dart';
import 'themes/moonfin_theme_spec.dart';
import 'themes/neon_pulse_theme_spec.dart';
import 'themes/glass_theme_spec.dart';
import 'themes/eightbit_hero_theme_spec.dart';

class ThemeRegistry {
  const ThemeRegistry._();

  static const String moonfinId = 'moonfin';
  static const String neonPulseId = 'neon_pulse';
  static const String glassId = 'glass';
  static const String eightbitHeroId = '8bit_hero';

  /// IDs that are bundled with the app and cannot be removed.
  static const Set<String> builtInIds = {
    moonfinId,
    neonPulseId,
    glassId,
    eightbitHeroId,
  };

  static const Map<String, ThemeSpec> _builtIns = {
    moonfinId: moonfinThemeSpec,
    neonPulseId: neonPulseThemeSpec,
    glassId: glassThemeSpec,
    eightbitHeroId: eightbitHeroThemeSpec,
  };

  static final Map<String, ThemeSpec> _custom = {};

  /// Themes the user saved from the Theme Store. Kept separate from [_custom]
  /// so server theme syncs (which call [replaceCustomThemes]) never clear them.
  static final Map<String, ThemeSpec> _store = {};

  static final ValueNotifier<int> _revision = ValueNotifier(0);

  /// Fires whenever a server or store theme is added, replaced or removed, so
  /// the active theme can be resolved again.
  static Listenable get changes => _revision;

  /// All themes (built-in + plugin-supplied + store-saved) keyed by id.
  /// Plugin/server themes take precedence over store themes on id clash.
  static Map<String, ThemeSpec> get availableThemes => {
        ..._builtIns,
        ..._store,
        ..._custom,
      };

  /// The theme the user picked, before OLED Mode is layered on.
  static ThemeSpec _base = moonfinThemeSpec;
  static OledTuning _oled = OledTuning.off;

  /// [_base] with [_oled] applied. Memoized rather than derived per read:
  /// `AppColorScheme` proxies this getter on every colour lookup, so deriving
  /// lazily would allocate `Color`s in the paint path.
  static ThemeSpec _active = moonfinThemeSpec;

  static ThemeSpec get active => _active;

  static void setActiveById(String id) {
    _base = availableThemes[id] ?? moonfinThemeSpec;
    _recompute();
  }

  /// Draws [spec] whether or not it is registered, for a preview.
  static void setActiveSpec(ThemeSpec spec) {
    _base = spec;
    _recompute();
  }

  static void setOledTuning(OledTuning tuning) {
    if (identical(tuning, _oled)) return;
    _oled = tuning;
    _recompute();
  }

  static void _recompute() => _active = applyOled(_base, _oled);

  static ThemeSpec resolveById(String id) {
    return availableThemes[id] ?? moonfinThemeSpec;
  }

  /// Register or replace a plugin-supplied theme. Built-in IDs are reserved
  /// and will be rejected to prevent shadowing.
  static void registerCustom(ThemeSpec spec) {
    if (builtInIds.contains(spec.id)) {
      throw ArgumentError(
        'Cannot register custom theme with reserved id "${spec.id}".',
      );
    }
    _custom[spec.id] = spec;
    _revision.value++;
  }

  /// Replace the entire set of custom themes (e.g. after fetching from the
  /// admin plugin). Built-ins are untouched.
  static void replaceCustomThemes(Iterable<ThemeSpec> specs) {
    _custom
      ..clear()
      ..addEntries(specs
          .where((s) => !builtInIds.contains(s.id))
          .map((s) => MapEntry(s.id, s)));
    _revision.value++;
  }

  static void removeCustom(String id) {
    if (_custom.remove(id) != null) _revision.value++;
  }

  static List<ThemeSpec> get customThemes => List.unmodifiable(_custom.values);

  /// Register a theme saved from the Theme Store. Built-in IDs are rejected.
  static void registerStoreTheme(ThemeSpec spec) {
    if (builtInIds.contains(spec.id)) {
      throw ArgumentError(
        'Cannot register store theme with reserved id "${spec.id}".',
      );
    }
    _store[spec.id] = spec;
    _revision.value++;
  }

  static void removeStoreTheme(String id) {
    if (_store.remove(id) != null) _revision.value++;
  }

  static List<ThemeSpec> get storeThemes => List.unmodifiable(_store.values);
}
