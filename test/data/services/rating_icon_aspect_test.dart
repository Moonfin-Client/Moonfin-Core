import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/rating_icon_provider.dart';

void main() {
  test('every rating icon is laid out at its own shape', () {
    final icons = Directory('assets/icons/ratings')
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.png'));
    expect(icons, isNotEmpty);
    for (final icon in icons) {
      final header = ByteData.sublistView(icon.readAsBytesSync(), 16, 24);
      final actual = header.getUint32(0) / header.getUint32(4);
      expect(
        RatingIconProvider.aspectRatio(icon.uri.path),
        closeTo(actual, 0.05),
        reason: icon.path,
      );
    }
  });
}
