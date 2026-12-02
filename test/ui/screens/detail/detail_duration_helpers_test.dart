import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';

const _ticksPerMinute = 60 * 1000 * 1000 * 10;

AggregatedItem _item({
  String id = 'item',
  String type = 'Movie',
  int? runtimeMinutes,
  double? playedPercentage,
  String? seasonId,
  int? indexNumber,
  int? parentIndexNumber,
}) => AggregatedItem(
  id: id,
  serverId: 'server',
  rawData: {
    'Id': id,
    'Type': type,
    if (runtimeMinutes != null)
      'RunTimeTicks': runtimeMinutes * _ticksPerMinute,
    if (playedPercentage != null)
      'UserData': {'PlayedPercentage': playedPercentage},
    if (seasonId != null) 'SeasonId': seasonId,
    if (indexNumber != null) 'IndexNumber': indexNumber,
    if (parentIndexNumber != null) 'ParentIndexNumber': parentIndexNumber,
  },
);

void main() {
  group('detailRuntimeForItem', () {
    test('prefers selected media source runtime over item runtime', () {
      final item = _item(runtimeMinutes: 100);

      final runtime = detailRuntimeForItem(item, {
        'RunTimeTicks': 115 * _ticksPerMinute,
      });

      expect(runtime, const Duration(minutes: 115));
    });

    test('falls back to item runtime when media source has none', () {
      final item = _item(runtimeMinutes: 106);

      expect(detailRuntimeForItem(item, null), const Duration(minutes: 106));
      expect(
        detailRuntimeForItem(item, {'RunTimeTicks': 0}),
        const Duration(minutes: 106),
      );
    });

    test('prefers summed positive episode runtimes over season item runtime', () {
      final season = _item(id: 's1', type: 'Season', runtimeMinutes: 300);
      final episodes = [
        _item(id: 'e1', type: 'Episode', runtimeMinutes: 42),
        _item(id: 'e2', type: 'Episode', runtimeMinutes: 0),
        _item(id: 'e3', type: 'Episode', runtimeMinutes: 48),
      ];

      expect(
        detailRuntimeForItem(season, null, episodes: episodes),
        const Duration(minutes: 90),
      );
      expect(
        detailRuntimeForItem(season, null),
        const Duration(minutes: 300),
      );
    });

    test('excludes inlined specials from a regular season runtime total', () {
      final season = _item(id: 's1', type: 'Season', indexNumber: 1);
      final episodes = [
        _item(
          id: 'e1',
          type: 'Episode',
          runtimeMinutes: 42,
          seasonId: 's1',
          parentIndexNumber: 1,
        ),
        _item(
          id: 'sp1',
          type: 'Episode',
          runtimeMinutes: 60,
          seasonId: 's0',
          parentIndexNumber: 0,
        ),
        _item(
          id: 'sp2',
          type: 'Episode',
          runtimeMinutes: 30,
          parentIndexNumber: 0,
        ),
        _item(
          id: 'e2',
          type: 'Episode',
          runtimeMinutes: 48,
          seasonId: 's1',
          parentIndexNumber: 1,
        ),
      ];

      expect(
        detailRuntimeForItem(season, null, episodes: episodes),
        const Duration(minutes: 90),
      );
    });

    test('returns null when runtime is missing or zero', () {
      expect(detailRuntimeForItem(_item(), null), isNull);
      expect(detailRuntimeForItem(_item(runtimeMinutes: 0), null), isNull);
    });
  });

  group('detailEndsAt', () {
    final now = DateTime(2026, 12, 1, 19, 48);

    test('formats full runtime end time in 24-hour and 12-hour clock', () {
      final item = _item(runtimeMinutes: 106);
      const runtime = Duration(minutes: 106);

      expect(
        detailEndsAt(item, runtime, use24Hour: true, now: now),
        '21:34',
      );
      expect(
        detailEndsAt(item, runtime, use24Hour: false, now: now),
        '9:34 PM',
      );
    });

    test('uses remaining time for partially watched items', () {
      final item = _item(runtimeMinutes: 100, playedPercentage: 50);
      const runtime = Duration(minutes: 100);

      expect(
        detailEndsAt(item, runtime, use24Hour: true, now: now),
        '20:38',
      );
    });

    test('uses full runtime when item is fully watched (100%)', () {
      final item = _item(runtimeMinutes: 60, playedPercentage: 100);
      const runtime = Duration(minutes: 60);

      expect(
        detailEndsAt(item, runtime, use24Hour: true, now: now),
        '20:48',
      );
    });

    test('returns null for null or zero runtime', () {
      final item = _item();

      expect(detailEndsAt(item, null, use24Hour: true, now: now), isNull);
      expect(
        detailEndsAt(item, Duration.zero, use24Hour: true, now: now),
        isNull,
      );
    });
  });
}
