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

  group('resolveVersionProgress', () {
    final opened = {
      'IsFavorite': true,
      'Played': false,
      'PlaybackPositionTicks': 9000,
      'PlayedPercentage': 40.0,
    };

    test('a picked version with no progress shows Play from 0', () {
      final result = resolveVersionProgress(
        openedId: 'primary',
        openedUserData: opened,
        versions: [
          {'Id': 'primary', 'UserData': opened},
          _v('final', ticks: 0),
        ],
        pickedId: 'final',
      );
      expect(result?.userData['PlaybackPositionTicks'], 0);
      expect(result?.userData.containsKey('PlayedPercentage'), isFalse);
      expect(result?.userData['IsFavorite'], true);
      expect(result?.resumeSourceId, isNull);
    });

    test('a picked version missing from the response shows Play from 0', () {
      final result = resolveVersionProgress(
        openedId: 'primary',
        openedUserData: opened,
        versions: [
          {'Id': 'primary', 'UserData': opened},
        ],
        pickedId: 'final',
      );
      expect(result?.userData['PlaybackPositionTicks'], 0);
    });

    test('a picked version with progress takes only its progress', () {
      final result = resolveVersionProgress(
        openedId: 'primary',
        openedUserData: opened,
        versions: [
          _v('final', ticks: 5000, last: '2026-12-01T10:00:00Z'),
        ],
        pickedId: 'final',
      );
      expect(result?.userData['PlaybackPositionTicks'], 5000);
      expect(result?.userData['LastPlayedDate'], '2026-12-01T10:00:00Z');
      expect(result?.userData['IsFavorite'], true);
    });

    test('picking the opened item changes nothing', () {
      expect(
        resolveVersionProgress(
          openedId: 'primary',
          openedUserData: opened,
          versions: const [],
          pickedId: 'primary',
        ),
        isNull,
      );
    });

    test('the auto case keeps the opened item\'s IsFavorite and Played', () {
      final result = resolveVersionProgress(
        openedId: 'primary',
        openedUserData: {...opened, 'Played': true, 'PlaybackPositionTicks': 0},
        versions: [
          _v('final', ticks: 5000, last: '2026-12-01T10:00:00Z'),
        ],
      );
      expect(result?.resumeSourceId, 'final');
      expect(result?.userData['PlaybackPositionTicks'], 5000);
      expect(result?.userData['IsFavorite'], true);
      expect(result?.userData['Played'], true);
    });

    test('never mutates the opened UserData', () {
      final copy = Map<String, dynamic>.from(opened);
      resolveVersionProgress(
        openedId: 'primary',
        openedUserData: opened,
        versions: [_v('final', ticks: 5000)],
        pickedId: 'other',
      );
      expect(opened, copy);
    });
  });
}
