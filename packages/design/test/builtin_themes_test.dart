import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../tool/generate_builtin_themes.dart';

// The built-in themes are JSON files that a generator embeds in the package.
void main() {
  test('the generated file matches builtin_themes/', () {
    expect(
      File(generatedPath).readAsStringSync(),
      renderBuiltInThemes(Directory('builtin_themes')),
      reason: 'Run dart run tool/generate_builtin_themes.dart',
    );
  });

  test('every reserved id has a built-in and nothing else does', () {
    expect(builtInThemeOrder.toSet(), ThemeRegistry.builtInIds);
    for (final id in ThemeRegistry.builtInIds) {
      expect(ThemeRegistry.availableThemes[id]?.id, id);
    }
  });

  for (final id in builtInThemeOrder) {
    test('$id matches the shared fixture apart from its id', () {
      final builtIn = File('builtin_themes/$id.theme.json').readAsStringSync();
      final fixture = File(
        'test/fixtures/themes/good/fixture_$id.theme.json',
      ).readAsStringSync();
      expect(
        builtIn.replaceFirst('"id": "$id"', '"id": "fixture_$id"'),
        fixture,
      );
    });

    test('$id loads with its source JSON intact', () {
      final spec = ThemeRegistry.resolveById(id);
      final json = jsonDecode(
        File('builtin_themes/$id.theme.json').readAsStringSync(),
      );
      expect(spec.toStoredJson(), json);
      expect(jsonDecode(jsonEncode(spec.toJson())), json);
    });
  }
}
