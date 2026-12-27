import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _Tmdb extends Mock implements TmdbRepository {}

class _PluginSyncService extends Mock implements PluginSyncService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test("a season's More Like This is its show's, from the engine the "
      'viewer picked', () async {
    await GetIt.instance.reset();
    addTearDown(GetIt.instance.reset);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(
      UserPreferences.recommendationSystemSource,
      RecommendationSystemSource.server,
    );
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);

    final client = _Client();
    final itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => itemsApi.getItem('season-1')).thenAnswer(
      (_) async => {
        'Id': 'season-1',
        'Type': 'Season',
        'SeriesId': 'show',
        'IndexNumber': 1,
      },
    );
    when(() => itemsApi.getItem('show')).thenAnswer(
      (_) async => {'Id': 'show', 'Type': 'Series', 'Name': 'The Show'},
    );
    when(
      () => itemsApi.getEpisodes(
        any(),
        seasonId: any(named: 'seasonId'),
        fields: any(named: 'fields'),
      ),
    ).thenAnswer((_) async => {'Items': []});
    when(() => itemsApi.getSpecialFeatures(any())).thenAnswer((_) async => []);
    when(
      () => itemsApi.getSimilarItems(
        any(),
        limit: any(named: 'limit'),
        bypass: any(named: 'bypass'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'like-1', 'Type': 'Series', 'Name': 'Like'},
        ],
      },
    );

    final tmdb = _Tmdb();
    final vm = ItemDetailViewModel(
      itemId: 'season-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    await vm.load();
    for (var i = 0; i < 100 && vm.similar.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }

    expect(vm.similar.map((i) => i.id), ['like-1']);
    verify(
      () => itemsApi.getSimilarItems(
        'show',
        limit: any(named: 'limit'),
        bypass: 'moonfin',
      ),
    ).called(1);
  });
}
