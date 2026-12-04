import 'dart:convert';
import 'dart:io';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin_design/moonfin_design.dart';

// The shared fixtures from the Themes repo, pinned by its sync-fixtures.sh.
const _root = 'test/fixtures/themes';

void main() {
  for (final folder in ['good', 'warn']) {
    final dir = Directory('$_root/$folder');
    final files = dir.existsSync()
        ? (dir
              .listSync()
              .whereType<File>()
              .where((f) => f.path.endsWith('.theme.json'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path)))
        : const <File>[];

    group('$folder fixtures', () {
      if (files.isEmpty) {
        test(
          'parse',
          () {},
          skip: 'No fixtures in $_root/$folder. Run Themes/scripts/sync-fixtures.sh.',
        );
        return;
      }
      for (final file in files) {
        test(file.uri.pathSegments.last, () {
          final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
          final spec = ThemeSpec.fromJson(json);
          expect(spec.id, json['id']);
          expect(spec.toStoredJson(), same(json));
        });
      }
    });
  }

  // The validators refuse every bad fixture. An app refuses only a theme it
  // can't draw, and otherwise skips the bad value and keeps the rest.
  group('bad fixtures', () {
    Map<String, dynamic>? read(String name) {
      final file = File('$_root/bad/$name.theme.json');
      if (!file.existsSync()) return null;
      return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    }

    for (final name in [
      'missing_color',
      'path_id',
      'schema_version_3',
      'uppercase_id',
    ]) {
      test('$name is refused', () {
        final json = read(name);
        if (json == null) return markTestSkipped('$name is not pinned yet.');
        expect(
          () => ThemeSpec.fromJson(json),
          throwsA(isA<ThemeSpecParseException>()),
        );
      });
    }

    test('reserved_id loads but never registers', () {
      final json = read('reserved_id');
      if (json == null) return markTestSkipped('reserved_id is not pinned yet.');
      final spec = ThemeSpec.fromJson(json);
      expect(() => ThemeRegistry.registerCustom(spec), throwsArgumentError);
      expect(() => ThemeRegistry.registerStoreTheme(spec), throwsArgumentError);
    });

    test('a bad optional value is skipped', () {
      final focusScale = read('focus_scale');
      final navSurface = read('nav_surface');
      final stringFlag = read('string_flag');
      if (focusScale == null || navSurface == null || stringFlag == null) {
        return markTestSkipped('The bad fixtures are not pinned yet.');
      }
      expect(ThemeSpec.fromJson(focusScale).cardFocusScale, isNull);
      expect(ThemeSpec.fromJson(navSurface).navSurface, ThemeNavSurface.solid);
      expect(ThemeSpec.fromJson(stringFlag).isGlass, isFalse);
    });

    // rgb_color uses #RGB, which apps may read and the validators refuse.
    for (final name in [
      'layout_value',
      'oversized',
      'rgb_color',
      'script_display_name',
    ]) {
      test('$name still loads', () {
        final json = read(name);
        if (json == null) return markTestSkipped('$name is not pinned yet.');
        expect(ThemeSpec.fromJson(json).id, json['id']);
      });
    }
  });

  test('the maximal fixture reads every version 2 field', () {
    final file = File('$_root/good/fixture_v2_maximal.theme.json');
    if (!file.existsSync()) {
      markTestSkipped('fixture_v2_maximal is not pinned yet.');
      return;
    }
    final spec = ThemeSpec.fromJson(
      jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    );
    expect(spec.author, 'Moonfin fixtures');
    expect(spec.bodyFontFamily, 'NeonPulseBody');
    expect(spec.accentTitles, isTrue);
    expect(spec.edgeGlow, isTrue);
    expect(spec.outlinePanels, isTrue);
    expect(spec.navSurface, ThemeNavSurface.glass);
    expect(spec.cardFocusScale, 1.08);
    expect(spec.cardFocusEffect, ThemeCardFocusEffect.glow);
    expect(spec.colors.accentSecondary, const Color(0xFF00E5FF));
    expect(spec.layout?['tv'], containsPair('navbarPosition', 'left'));
  });
}
