import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/inline_preview_engine.dart';

void main() {
  test('a clip starts at the resume point, unless that is in a later file', () {
    const minutes = [
      // resume, runtime, start
      (70, 120, 70),
      (70, null, 70),
      (70, 60, 3),
      (12, 10, 0),
      (0, 120, 3),
      (null, 14, 0),
      (null, 0, 3),
      (null, null, 3),
    ];
    Duration? length(int? value) =>
        value == null ? null : Duration(minutes: value);

    for (final (resume, runtime, start) in minutes) {
      expect(
        previewClipStart(resume: length(resume), runtime: length(runtime)),
        Duration(minutes: start),
        reason: '$resume of $runtime',
      );
    }
  });
}
