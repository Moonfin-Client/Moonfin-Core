import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';

AggregatedItem episode(Map<String, dynamic> raw) => AggregatedItem(
  id: 'e1',
  serverId: 'srv',
  rawData: {'Type': 'Episode', 'Name': 'Boxed In', ...raw},
);

void main() {
  test('a multi-episode file numbers its whole range', () {
    final item = episode({
      'ParentIndexNumber': 1,
      'IndexNumber': 3,
      'IndexNumberEnd': 4,
      'SeriesName': 'Beavis',
    });

    expect(item.indexNumberEnd, 4);
    expect(item.episodeNumberText, '3-4');
    expect(item.seasonEpisodeCode, 'S1:E3-4');
    expect(item.displayTitle, 'Beavis - S1:E3-4 - Boxed In');
  });

  test('a single episode keeps its plain number', () {
    final item = episode({'ParentIndexNumber': 1, 'IndexNumber': 3});

    expect(item.indexNumberEnd, isNull);
    expect(item.episodeNumberText, '3');
    expect(item.seasonEpisodeCode, 'S1:E3');
  });

  test('an end that is not past the start is ignored', () {
    final item = episode({
      'ParentIndexNumber': 1,
      'IndexNumber': 3,
      'IndexNumberEnd': 3,
    });

    expect(item.indexNumberEnd, isNull);
    expect(item.seasonEpisodeCode, 'S1:E3');
  });

  test('no code without a season number', () {
    final item = episode({'IndexNumber': 3, 'IndexNumberEnd': 4});

    expect(item.episodeNumberText, '3-4');
    expect(item.seasonEpisodeCode, isNull);
  });
}
