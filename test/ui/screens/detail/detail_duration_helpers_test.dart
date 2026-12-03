import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';

const _ticksPerMinute = 60 * 1000 * 1000 * 10;

AggregatedItem _item({
  String type = 'Movie',
  int? runtimeMinutes,
  double? playedPercentage,
  bool played = false,
  int? positionMinutes,
}) => AggregatedItem(
  id: 'item',
  serverId: 'server',
  rawData: {
    'Id': 'item',
    'Type': type,
    if (runtimeMinutes != null)
      'RunTimeTicks': runtimeMinutes * _ticksPerMinute,
    'UserData': {
      'PlayedPercentage': ?playedPercentage,
      'Played': played,
      if (positionMinutes != null)
        'PlaybackPositionTicks': positionMinutes * _ticksPerMinute,
    },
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

    test('prefers the episode total over the season runtime', () {
      final season = _item(type: 'Season', runtimeMinutes: 300);
      final episodes = [
        _item(type: 'Episode', runtimeMinutes: 42),
        _item(type: 'Episode', runtimeMinutes: 0),
        _item(type: 'Episode', runtimeMinutes: 48),
      ];

      expect(
        detailRuntimeForItem(season, null, episodes: episodes),
        const Duration(minutes: 90),
      );
      expect(detailRuntimeForItem(season, null), const Duration(minutes: 300));
    });

    test('returns null when runtime is missing or zero', () {
      expect(detailRuntimeForItem(_item(), null), isNull);
      expect(detailRuntimeForItem(_item(runtimeMinutes: 0), null), isNull);
    });
  });

  group('detailEndsAt', () {
    final now = DateTime(2026, 12, 1, 19, 48);

    test('formats full runtime end time in 24-hour and 12-hour clock', () {
      final item = _item();
      const runtime = Duration(minutes: 106);

      expect(detailEndsAt(item, runtime, use24Hour: true, now: now), '21:34');
      expect(
        detailEndsAt(item, runtime, use24Hour: false, now: now),
        '9:34 PM',
      );
    });

    test('uses remaining time for partially watched items', () {
      final item = _item(playedPercentage: 50);
      const runtime = Duration(minutes: 100);

      expect(detailEndsAt(item, runtime, use24Hour: true, now: now), '20:38');
    });

    test('uses full runtime when item is fully watched (100%)', () {
      final item = _item(playedPercentage: 100);
      const runtime = Duration(minutes: 60);

      expect(detailEndsAt(item, runtime, use24Hour: true, now: now), '20:48');
    });

    test('counts a season down by what is left of its episodes', () {
      final season = _item(type: 'Season', playedPercentage: 50);
      final episodes = [
        _item(type: 'Episode', runtimeMinutes: 20, played: true),
        _item(type: 'Episode', runtimeMinutes: 60, positionMinutes: 15),
        _item(type: 'Episode', runtimeMinutes: 30),
      ];

      expect(
        detailEndsAt(
          season,
          const Duration(minutes: 110),
          use24Hour: true,
          episodes: episodes,
          now: now,
        ),
        '21:03',
      );
    });

    test('runs a fully watched season from the start', () {
      final season = _item(type: 'Season', playedPercentage: 100);
      final episodes = [
        _item(type: 'Episode', runtimeMinutes: 20, played: true),
      ];

      expect(
        detailEndsAt(
          season,
          const Duration(minutes: 20),
          use24Hour: true,
          episodes: episodes,
          now: now,
        ),
        '20:08',
      );
    });
  });
}
