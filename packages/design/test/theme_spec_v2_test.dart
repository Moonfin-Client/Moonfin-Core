import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin_design/moonfin_design.dart';

Map<String, dynamic> _theme([Map<String, dynamic> extra = const {}]) {
  final json = ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
    ..['id'] = 'v2_test'
    ..['displayName'] = 'V2 test'
    ..remove('schemaVersion');
  (json['colors'] as Map).remove('accentSecondary');
  return {...json, ...extra};
}

void main() {
  test('reads version 1 and 2 and refuses anything newer', () {
    expect(ThemeSpec.fromJson(_theme({'schemaVersion': 1})).id, 'v2_test');
    expect(ThemeSpec.fromJson(_theme({'schemaVersion': 2})).id, 'v2_test');
    expect(ThemeSpec.fromJson(_theme()).id, 'v2_test');
    expect(
      () => ThemeSpec.fromJson(_theme({'schemaVersion': 3})),
      throwsA(isA<ThemeSpecParseException>()),
    );
  });

  test('a v1 theme gets the v2 defaults', () {
    final spec = ThemeSpec.fromJson(_theme({'schemaVersion': 1}));
    expect(spec.colors.accentSecondary, spec.colors.accent);
    expect(spec.accentTitles, isFalse);
    expect(spec.edgeGlow, isFalse);
    expect(spec.outlinePanels, isFalse);
    expect(spec.bodyFontFamily, isNull);
    expect(spec.navSurface, ThemeNavSurface.solid);
    expect(spec.cardFocusScale, isNull);
    expect(spec.cardFocusEffect, ThemeCardFocusEffect.ring);
    expect(spec.layout, isNull);
    expect(spec.author, isNull);
  });

  test('a v1 transparent navbar reads as a transparent nav surface', () {
    final spec = ThemeSpec.fromJson(_theme({'transparentNavbarSurface': true}));
    expect(spec.navSurface, ThemeNavSurface.transparent);
    expect(spec.transparentNavbarSurface, isTrue);
  });

  test('navSurface wins over the v1 flag and keeps transparency for glass', () {
    expect(
      ThemeSpec.fromJson(
        _theme({'navSurface': 'solid', 'transparentNavbarSurface': true}),
      ).transparentNavbarSurface,
      isFalse,
    );
    expect(
      ThemeSpec.fromJson(_theme({'navSurface': 'glass'})).transparentNavbarSurface,
      isTrue,
    );
    expect(
      ThemeSpec.fromJson(
        _theme({'navSurface': 'translucent'}),
      ).transparentNavbarSurface,
      isFalse,
    );
  });

  test('flags that are not booleans read as false and never throw', () {
    final spec = ThemeSpec.fromJson(
      _theme({
        'isGlass': 'true',
        'isPixel': 1,
        'transparentNavbarSurface': 'yes',
        'accentTitles': 'true',
        'edgeGlow': null,
        'outlinePanels': [],
      }),
    );
    expect(spec.isGlass, isFalse);
    expect(spec.isPixel, isFalse);
    expect(spec.transparentNavbarSurface, isFalse);
    expect(spec.accentTitles, isFalse);
    expect(spec.edgeGlow, isFalse);
    expect(spec.outlinePanels, isFalse);
  });

  test('a bad optional field is ignored instead of dropping the theme', () {
    final good = ThemeSpec.fromJson(_theme());
    final colors = Map<String, dynamic>.from(_theme()['colors'] as Map)
      ..['accentSecondary'] = 'pink'
      ..['error'] = 42;
    final spec = ThemeSpec.fromJson(
      _theme({
        'colors': colors,
        'textGlow': 'glow',
        'navColorCycle': ['#nothex'],
        'semantic': {'statusAvailable': 7},
        'book': {'background': false, 'placeholderPalette': 'none'},
        'navSurface': 'neon',
        'card': {'focusScale': 3, 'focusEffect': 'sparkle'},
        'layout': 'tall',
        'fontFamily': 12,
        'author': ['me'],
      }),
    );
    expect(spec.colors.accentSecondary, spec.colors.accent);
    expect(spec.colors.error, isNull);
    expect(spec.textGlow, isEmpty);
    expect(spec.navColorCycle, isEmpty);
    expect(
      spec.semantic.statusAvailable,
      ThemeSemanticTokens.defaults.statusAvailable,
    );
    expect(spec.book.background, ThemeBookTokens.defaults.background);
    expect(
      spec.book.placeholderPalette,
      ThemeBookTokens.defaults.placeholderPalette,
    );
    expect(spec.navSurface, ThemeNavSurface.solid);
    expect(spec.cardFocusScale, isNull);
    expect(spec.cardFocusEffect, ThemeCardFocusEffect.ring);
    expect(spec.layout, isNull);
    expect(spec.fontFamily, isNull);
    expect(spec.author, isNull);
    expect(spec.colors.background, good.colors.background);
  });

  test('a bad required color still refuses the theme', () {
    final colors = Map<String, dynamic>.from(_theme()['colors'] as Map)
      ..['accent'] = 'pink';
    expect(
      () => ThemeSpec.fromJson(_theme({'colors': colors})),
      throwsA(isA<ThemeSpecParseException>()),
    );
  });

  test('the stored JSON is the source, unknown keys included', () {
    final json = _theme({'someFutureField': {'a': 1}});
    final spec = ThemeSpec.fromJson(json);
    expect(spec.toStoredJson()['someFutureField'], {'a': 1});
    expect(spec.withColors(spec.colors).toStoredJson(), same(json));
  });

  test('toJson round trips the v2 fields', () {
    final spec = ThemeSpec.fromJson(
      _theme({
        'author': 'A',
        'bodyFontFamily': 'NeonPulseBody',
        'accentTitles': true,
        'edgeGlow': true,
        'outlinePanels': true,
        'navSurface': 'translucent',
        'card': {'focusScale': 1.1, 'focusEffect': 'glow'},
        'layout': {
          'global': {'posterSize': 'large'},
        },
      }),
    );
    final again = ThemeSpec.fromJson(spec.toJson());
    expect(again.author, 'A');
    expect(again.bodyFontFamily, 'NeonPulseBody');
    expect(again.accentTitles && again.edgeGlow && again.outlinePanels, isTrue);
    expect(again.navSurface, ThemeNavSurface.translucent);
    expect(again.cardFocusScale, 1.1);
    expect(again.cardFocusEffect, ThemeCardFocusEffect.glow);
    expect(again.layout, {
      'global': {'posterSize': 'large'},
    });
  });

  test('built-in themes keep their look under the new fields', () {
    expect(
      ThemeRegistry.resolveById(ThemeRegistry.neonPulseId).transparentNavbarSurface,
      isTrue,
    );
    expect(
      ThemeRegistry.resolveById(ThemeRegistry.glassId).transparentNavbarSurface,
      isTrue,
    );
    expect(
      ThemeRegistry.resolveById(ThemeRegistry.moonfinId).transparentNavbarSurface,
      isFalse,
    );
  });

  test('registry changes are announced', () {
    var calls = 0;
    void listener() => calls++;
    ThemeRegistry.changes.addListener(listener);
    addTearDown(() => ThemeRegistry.changes.removeListener(listener));

    final spec = ThemeSpec.fromJson(_theme());
    ThemeRegistry.registerStoreTheme(spec);
    ThemeRegistry.removeStoreTheme(spec.id);
    ThemeRegistry.replaceCustomThemes([spec]);
    ThemeRegistry.replaceCustomThemes(const []);
    expect(calls, 4);
  });
}
