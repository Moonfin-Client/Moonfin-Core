import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// The theme editor offers the four built-in themes as bases from its own copies
// in web/theme/bases, which must stay byte for byte equal to the shared fixtures.
void main() {
  for (final id in ['moonfin', 'neon_pulse', 'glass', '8bit_hero']) {
    test('web/theme/bases/$id.theme.json matches fixture_$id', () {
      final copy = File('web/theme/bases/$id.theme.json').readAsBytesSync();
      final fixture = File(
        'packages/design/test/fixtures/themes/good/fixture_$id.theme.json',
      ).readAsBytesSync();
      expect(copy, fixture);
    });
  }
}
