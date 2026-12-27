import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    expect(item.subtitle, 'S1:E3-4 - Beavis');
  });

  test('a single episode keeps its plain number', () {
    final item = episode({'ParentIndexNumber': 1, 'IndexNumber': 3});

    expect(item.indexNumberEnd, isNull);
    expect(item.episodeNumberText, '3');
    expect(item.seasonEpisodeCode, 'S1:E3');
  });

  test('context-free episode titles respect the language override', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.languageOverride, 'es');
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    addTearDown(() => GetIt.instance.unregister<UserPreferences>());
    final item = episode({'ParentIndexNumber': 1, 'IndexNumber': 3});
    expect(item.seasonEpisodeCode, 'T1 E3');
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
