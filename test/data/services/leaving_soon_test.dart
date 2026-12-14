import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/leaving_soon.dart';

void main() {
  group('LeavingSoonStatus.fromJson', () {
    test('reads a title that is leaving', () {
      final status = LeavingSoonStatus.fromJson({
        'leaving': true,
        'leavingAt': '2026-12-20T00:00:00Z',
        'canKeep': true,
      });

      expect(status.leaving, isTrue);
      expect(status.leavingAt, DateTime.utc(2026, 12, 20));
      expect(status.canKeep, isTrue);
    });

    test('an empty answer is a title that is not leaving', () {
      final status = LeavingSoonStatus.fromJson(const {});

      expect(status.leaving, isFalse);
      expect(status.leavingAt, isNull);
      expect(status.canKeep, isFalse);
    });

    test('nulls read as missing', () {
      final status = LeavingSoonStatus.fromJson(const {
        'leaving': null,
        'leavingAt': null,
        'canKeep': null,
      });

      expect(status.leaving, isFalse);
      expect(status.leavingAt, isNull);
      expect(status.canKeep, isFalse);
    });

    test('a leaving title with no date still counts as leaving', () {
      final status = LeavingSoonStatus.fromJson(const {
        'leaving': true,
        'leavingAt': null,
        'canKeep': true,
      });

      expect(status.leaving, isTrue);
      expect(status.leavingAt, isNull);
      expect(status.canKeep, isTrue);
    });

    test('nothing to keep on a title that is not leaving', () {
      final status = LeavingSoonStatus.fromJson(const {
        'leaving': false,
        'leavingAt': '2026-12-20T00:00:00Z',
        'canKeep': true,
      });

      expect(status.leavingAt, isNull);
      expect(status.canKeep, isFalse);
    });

    test('a non-bool flag is not taken as true', () {
      final status = LeavingSoonStatus.fromJson(const {
        'leaving': 'true',
        'canKeep': 1,
      });

      expect(status.leaving, isFalse);
      expect(status.canKeep, isFalse);
    });
  });

  group('LeavingSoonKeepResult.fromReply', () {
    test('a kept title', () {
      final result = LeavingSoonKeepResult.fromReply(200, const {
        'success': true,
        'keptUntil': '2027-03-01T00:00:00Z',
        'error': null,
      });

      expect(result.success, isTrue);
      expect(result.statusCode, 200);
      expect(result.error, isNull);
      expect(result.staleStatus, isFalse);
    });

    test('keeps the status and the server\'s message on a refusal', () {
      final result = LeavingSoonKeepResult.fromReply(403, const {
        'success': false,
        'keptUntil': null,
        'error': 'Only admins can keep titles.',
      });

      expect(result.success, isFalse);
      expect(result.statusCode, 403);
      expect(result.error, 'Only admins can keep titles.');
      expect(result.staleStatus, isTrue);
    });

    test('a 404 means the page is out of date', () {
      final result = LeavingSoonKeepResult.fromReply(404, const {
        'success': false,
        'error': 'Not leaving.',
      });

      expect(result.staleStatus, isTrue);
    });

    test('a blank or missing message leaves the caller to word it', () {
      expect(
        LeavingSoonKeepResult.fromReply(500, const {'error': '  '}).error,
        isNull,
      );
      expect(LeavingSoonKeepResult.fromReply(500, 'oops').error, isNull);
      expect(LeavingSoonKeepResult.fromReply(null, null).statusCode, isNull);
    });

    test('a 2xx without success true is not a Keep', () {
      expect(
        LeavingSoonKeepResult.fromReply(200, const {'success': false}).success,
        isFalse,
      );
      expect(LeavingSoonKeepResult.fromReply(200, null).success, isFalse);
    });
  });

  group('mapLeavingSoonRow', () {
    test('matches schedule ids with or without dashes, in any case', () {
      final items = mapLeavingSoonRow({
        'success': true,
        'items': [
          {'Id': 'abcdef0123456789abcdef0123456789', 'Name': 'Dashless'},
          {'Id': 'ABCDEF01-2345-6789-ABCD-EF0123456780', 'Name': 'Upper'},
        ],
        'schedule': [
          {
            'itemId': 'ABCDEF01-2345-6789-ABCD-EF0123456789',
            'leavingAt': '2026-12-20T00:00:00Z',
            'canKeep': true,
          },
          {
            'itemId': 'abcdef0123456789abcdef0123456780',
            'leavingAt': '2026-12-25T00:00:00Z',
            'canKeep': false,
          },
        ],
      }, serverId: 'http://srv');

      expect(items.map((i) => i.rawData['Name']), ['Dashless', 'Upper']);
      expect(items[0].rawData['LeavingAt'], '2026-12-20T00:00:00Z');
      expect(items[1].rawData['LeavingAt'], '2026-12-25T00:00:00Z');
      expect(items.every((i) => i.serverId == 'http://srv'), isTrue);
    });

    test('a card without a schedule entry has no date', () {
      final items = mapLeavingSoonRow({
        'items': [
          {'Id': 'a1', 'Name': 'Unscheduled'},
        ],
        'schedule': [
          {'itemId': 'b2', 'leavingAt': '2026-12-20T00:00:00Z'},
        ],
      }, serverId: 'http://srv');

      expect(items, hasLength(1));
      expect(items.single.rawData['LeavingAt'], isNull);
    });

    test('keeps the server\'s order and skips cards without an id', () {
      final items = mapLeavingSoonRow({
        'items': [
          {'Id': 'z', 'Name': 'Soonest'},
          {'Name': 'No id'},
          {'Id': '', 'Name': 'Blank id'},
          'not a card',
          {'Id': 'a', 'Name': 'Later'},
        ],
      }, serverId: 'http://srv');

      expect(items.map((i) => i.id), ['z', 'a']);
    });

    test('nothing to show when the answer is a failure or empty', () {
      expect(
        mapLeavingSoonRow({
          'success': false,
          'items': [
            {'Id': 'a'},
          ],
        }, serverId: 'http://srv'),
        isEmpty,
      );
      expect(mapLeavingSoonRow(const {}, serverId: 'http://srv'), isEmpty);
      expect(
        mapLeavingSoonRow(const {
          'items': null,
          'schedule': null,
        }, serverId: 'http://srv'),
        isEmpty,
      );
    });
  });

  group('leavingSoonDaysLeft', () {
    test('counts calendar days, not 24 hour spans', () {
      // An hour apart, but tomorrow.
      expect(
        leavingSoonDaysLeft(
          DateTime(2026, 12, 15, 0, 30),
          now: DateTime(2026, 12, 14, 23, 30),
        ),
        1,
      );
      // Most of a day apart, but still today.
      expect(
        leavingSoonDaysLeft(
          DateTime(2026, 12, 14, 23, 30),
          now: DateTime(2026, 12, 14, 0, 30),
        ),
        0,
      );
    });

    test('a UTC date is counted on the local calendar', () {
      // However far the test machine sits from UTC, the same local moment
      // written in UTC lands on the same local day.
      final leavingAt = DateTime(2026, 12, 20, 0, 30).toUtc();
      expect(
        leavingSoonDaysLeft(leavingAt, now: DateTime(2026, 12, 14, 23, 59)),
        6,
      );
      expect(
        leavingSoonDaysLeft(
          leavingAt,
          now: DateTime(2026, 12, 14, 23, 59).toUtc(),
        ),
        6,
      );
    });

    // The conversion can only show on a machine that isn't on UTC, so this
    // picks the local moment whose UTC date is the neighbouring one on
    // whichever side of UTC the machine sits. A version that read the UTC
    // calendar day would be a day off here.
    test(
      'a UTC instant whose UTC date differs is counted on the local date',
      () {
        final east = !DateTime(2026, 12, 20).timeZoneOffset.isNegative;
        final local = east
            ? DateTime(2026, 12, 20, 0, 30)
            : DateTime(2026, 12, 20, 23, 30);
        final leavingAt = local.toUtc();
        expect(leavingAt.day, isNot(20));

        expect(
          leavingSoonDaysLeft(leavingAt, now: DateTime(2026, 12, 14, 12)),
          6,
        );
      },
      skip: DateTime(2026, 12, 20).timeZoneOffset == Duration.zero
          ? 'needs a runner outside UTC'
          : null,
    );

    test('a date already past is today, never negative', () {
      expect(
        leavingSoonDaysLeft(
          DateTime(2026, 12, 1),
          now: DateTime(2026, 12, 14, 12),
        ),
        0,
      );
    });

    test('the urgent cut-off is a calendar week', () {
      final now = DateTime(2026, 12, 14, 22);
      expect(
        leavingSoonDaysLeft(DateTime(2026, 12, 21, 1), now: now),
        leavingSoonUrgentDays,
      );
      expect(
        leavingSoonDaysLeft(DateTime(2026, 12, 22, 1), now: now),
        greaterThan(leavingSoonUrgentDays),
      );
    });
  });
}
