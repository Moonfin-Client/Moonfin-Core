import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/prismatic_backend.dart';

void main() {
  test('the list for the engine has every font the web app serves', () {
    final folder = Directory('web/${PrismaticBackend.webFontsDir}');
    final list =
        (jsonDecode(File('${folder.path}/fonts.json').readAsStringSync())
                as Map<String, dynamic>)
            .cast<String, String>();
    expect(
      list.keys,
      unorderedEquals([
        for (final file in folder.listSync())
          if (!file.path.endsWith('.json')) file.uri.pathSegments.last,
      ]),
    );
    // Only one font comes with every subtitle, the others with their letters.
    expect(list.entries.where((e) => e.value.isEmpty), hasLength(1));
    for (final letters in list.values.where((v) => v.isNotEmpty)) {
      expect(letters, matches(r'^[0-9A-F]+-[0-9A-F]+( [0-9A-F]+-[0-9A-F]+)*$'));
    }
  });
}
