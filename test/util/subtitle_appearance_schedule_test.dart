import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/util/subtitle_appearance_schedule.dart';
import 'package:server_core/server_core.dart';

void main() {
  group('subtitleAppearanceDelays', () {
    test('waits long enough for a queued metadata refresh', () {
      // The old fixed schedule gave up after four seconds, which a busy server
      // misses. Anything under fifteen is back to guessing.
      final window = subtitleAppearanceDelays.fold(
        Duration.zero,
        (total, delay) => total + delay,
      );
      expect(window.inSeconds, greaterThanOrEqualTo(15));
      expect(window.inSeconds, lessThanOrEqualTo(30));
    });

    test('starts tight so a quick server still feels instant', () {
      expect(subtitleAppearanceDelays.first.inMilliseconds, lessThan(500));
      final firstThree = subtitleAppearanceDelays
          .take(3)
          .fold(Duration.zero, (total, delay) => total + delay);
      expect(firstThree.inMilliseconds, lessThan(1500));
    });

    test('never steps back down', () {
      for (var i = 1; i < subtitleAppearanceDelays.length; i++) {
        expect(
          subtitleAppearanceDelays[i],
          greaterThanOrEqualTo(subtitleAppearanceDelays[i - 1]),
          reason: 'delay $i is shorter than the one before it',
        );
      }
    });

    test('does not hammer the item endpoint', () {
      expect(subtitleAppearanceDelays.length + 1, lessThanOrEqualTo(15));
    });
  });

  group('pollForSubtitleAppearance', () {
    test('returns the first thing the probe turns up', () async {
      var calls = 0;
      final found = await pollForSubtitleAppearance<String>(() async {
        calls++;
        return calls >= 2 ? 'found' : null;
      });

      expect(found, 'found');
      expect(calls, 2);
    });

    test('stops when the caller asks it to', () async {
      var calls = 0;
      final found = await pollForSubtitleAppearance<String>(() async {
        calls++;
        return null;
      }, keepGoing: () => calls < 3);

      expect(found, isNull);
      expect(calls, 3);
    });

    test('stops before probing when the caller has gone away', () async {
      var calls = 0;
      final found = await pollForSubtitleAppearance<String>(() async {
        calls++;
        return 'found';
      }, keepGoing: () => false);

      expect(found, isNull);
      expect(calls, 0);
    });
  });

  group('awaitNewSubtitleStream', () {
    Future<Map<String, dynamic>?> wait(
      Map<String, dynamic> item, {
      String? mediaSourceId,
    }) {
      final client = _Client();
      final items = _ItemsApi();
      when(() => client.itemsApi).thenReturn(items);
      when(
        () => items.getItem(any(), fields: any(named: 'fields')),
      ).thenAnswer((_) async => item);
      return awaitNewSubtitleStream(
        client: client,
        item: AggregatedItem(id: 'i', serverId: 's', rawData: const {}),
        existingIndexes: {2},
        mediaSourceId: mediaSourceId,
      );
    }

    Map<String, dynamic> subtitle(int index) => {
      'Type': 'Subtitle',
      'Index': index,
    };

    test('looks at the version playing', () async {
      final found = await wait({
        'MediaStreams': [subtitle(2), subtitle(9)],
        'MediaSources': [
          {
            'Id': 'a',
            'MediaStreams': [subtitle(2), subtitle(9)],
          },
          {
            'Id': 'b',
            'MediaStreams': [subtitle(2), subtitle(5)],
          },
        ],
      }, mediaSourceId: 'b');
      expect(found?['Index'], 5);
    });

    test('an unknown version, or one with no streams, uses the item', () async {
      final item = {
        'MediaStreams': [subtitle(2), subtitle(4)],
        'MediaSources': [
          {'Id': 'a', 'MediaStreams': <Object>[]},
        ],
      };
      for (final id in [null, 'a', 'gone']) {
        expect((await wait(item, mediaSourceId: id))?['Index'], 4);
      }
    });
  });
}

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}
