import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';
import 'package:moonfin_design/moonfin_design.dart';

const _fixture = 'test/fixtures/preview/theme_editor_export.theme.json';

const _screens = {
  'details': detailsLayoutBlocks,
  'person': personLayoutBlocks,
  'mediaBar': mediaBarLayoutBlocks,
};

const _scopes = ['global', 'tv', 'mobile', 'desktop'];

void main() {
  final json =
      jsonDecode(File(_fixture).readAsStringSync()) as Map<String, dynamic>;

  test('the export parses as a theme', () {
    expect(ThemeSpec.fromJson(json).id, json['id']);
  });

  test('every tree in the export parses for its screen', () {
    final screens = (json['screens'] as Map?) ?? const {};
    var trees = 0;
    for (final MapEntry(key: screen, value: catalog) in _screens.entries) {
      final scopes = (screens[screen] as Map?) ?? const {};
      for (final scope in _scopes) {
        if (!scopes.containsKey(scope)) continue;
        final where = 'screens.$screen.$scope';
        final result = parseScreenLayout(scopes[scope], catalog, where: where);
        expect(result.errors, isEmpty, reason: where);
        expect(result.root, isNotNull, reason: where);
        trees++;
      }
    }
    expect(trees, greaterThan(0), reason: 'the export has no trees');
  });
}
