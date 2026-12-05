import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:server_core/server_core.dart';

void main() {
  RecommendationSystemSource source(
    RecommendationSystemSource setting, {
    ServerType serverType = ServerType.silo,
    bool kidsMode = false,
  }) => similarItemsSource(
    setting: setting,
    kidsMode: kidsMode,
    serverType: serverType,
  );

  group('similarItemsSource', () {
    test('Moonfin Recommends (the default) asks Silo\'s engine on Silo', () {
      expect(
        source(RecommendationSystemSource.local),
        RecommendationSystemSource.server,
      );
    });

    test('Jellyfin and Emby keep the setting', () {
      for (final type in [ServerType.jellyfin, ServerType.emby]) {
        for (final setting in RecommendationSystemSource.values) {
          expect(source(setting, serverType: type), setting);
        }
      }
    });

    test('TMDb Similarity stays TMDb on Silo', () {
      expect(
        source(RecommendationSystemSource.online),
        RecommendationSystemSource.online,
      );
    });

    test('kids mode keeps the local algorithm everywhere', () {
      for (final type in ServerType.values) {
        expect(
          source(
            RecommendationSystemSource.server,
            serverType: type,
            kidsMode: true,
          ),
          RecommendationSystemSource.local,
        );
      }
    });
  });

  group('mergeRecommendations', () {
    AggregatedItem item(String id) => AggregatedItem(
      id: id,
      serverId: 'server-1',
      rawData: {'Id': id, 'Name': id, 'Type': 'Movie'},
    );
    List<String> ids(List<AggregatedItem> items) => [
      for (final i in items) i.id,
    ];

    test('the server picks lead, then Moonfin tops up without repeats', () {
      final merged = mergeRecommendations(
        [item('a'), item('b')],
        [item('b'), item('c'), item('d')],
        20,
      );
      expect(ids(merged), ['a', 'b', 'c', 'd']);
    });

    test('stops at the cap', () {
      final merged = mergeRecommendations(
        [item('a'), item('b')],
        [item('c'), item('d')],
        3,
      );
      expect(ids(merged), ['a', 'b', 'c']);
    });
  });
}
