import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/utils/version_resume.dart';

Map<String, dynamic> _v(
  String id, {
  int? ticks,
  bool played = false,
  String? last,
}) => {
  'Id': id,
  'UserData': {
    'PlaybackPositionTicks': ?ticks,
    'Played': played,
    'LastPlayedDate': ?last,
  },
};

void main() {
  group('pickVersionResume', () {
    test('finds progress held on a sibling version', () {
      final resume = pickVersionResume([
        _v('primary', ticks: 0, played: true),
        _v('final', ticks: 5000, last: '2026-12-01T10:00:00Z'),
      ]);
      expect(resume?.itemId, 'final');
      expect(resume?.userData['PlaybackPositionTicks'], 5000);
    });

    test('takes the most recently played of several', () {
      final resume = pickVersionResume([
        _v('a', ticks: 100, last: '2026-12-01T10:00:00Z'),
        _v('b', ticks: 200, last: '2026-12-05T10:00:00Z'),
        _v('c', ticks: 300, last: '2026-12-03T10:00:00Z'),
      ]);
      expect(resume?.itemId, 'b');
    });

    test('skips played and zero position versions', () {
      expect(
        pickVersionResume([
          _v('a', ticks: 100, played: true, last: '2026-12-05T10:00:00Z'),
          _v('b', ticks: 0),
          _v('c'),
        ]),
        isNull,
      );
    });

    test('a dated version beats an undated one', () {
      final resume = pickVersionResume([
        _v('a', ticks: 100),
        _v('b', ticks: 100, last: '2026-12-01T10:00:00Z'),
      ]);
      expect(resume?.itemId, 'b');
    });
  });
}
