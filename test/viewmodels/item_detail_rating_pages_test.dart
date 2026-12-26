import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _Tmdb extends Mock implements TmdbRepository {}

class _MdbList extends Mock implements MdbListRepository {}

class _PluginSyncService extends Mock implements PluginSyncService {}

/// The details page opens each rating's own page, so the page has to come from
/// wherever the score did.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;
  late _Tmdb tmdb;
  late _MdbList mdbList;

  setUpAll(() => registerFallbackValue(
    const AggregatedItem(id: '', serverId: '', rawData: {}),
  ));

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.enableAdditionalRatings, true);
    await prefs.set(UserPreferences.enableEpisodeRatings, true);
    await prefs.set(UserPreferences.enabledRatings, 'tomatoes,tmdb');
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.tmdbReviewsAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);

    client = _Client();
    itemsApi = _ItemsApi();
    tmdb = _Tmdb();
    mdbList = _MdbList();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
  });

  tearDown(GetIt.instance.reset);

  Future<ItemDetailViewModel> open(String id) async {
    final vm = ItemDetailViewModel(
      itemId: id,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: mdbList,
      tmdbRepository: tmdb,
    );
    addTearDown(vm.dispose);
    await vm.load();
    for (var i = 0; i < 100 && vm.ratings.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    return vm;
  }

  test("an episode's page is the one its score was read from", () async {
    var show = '1396';
    when(() => itemsApi.getItem('episode-1')).thenAnswer(
      (_) async => {
        'Id': 'episode-1',
        'Type': 'Episode',
        'SeriesId': 'show',
        'ParentIndexNumber': 1,
        'IndexNumber': 2,
      },
    );
    when(() => itemsApi.getItem('show')).thenAnswer(
      (_) async => {
        'Id': 'show',
        'Type': 'Series',
        'ProviderIds': {'Tmdb': show},
      },
    );
    when(
      () => tmdb.getEpisodeRating(
        tmdbId: any(named: 'tmdbId'),
        season: 1,
        episode: 2,
      ),
    ).thenAnswer(
      (call) async => call.namedArguments[#tmdbId] == '1396' ? 8.6 : 5.1,
    );

    var vm = await open('episode-1');
    expect(vm.ratings, {'tmdb_episode': 8.6});
    expect(vm.ratingPages, {'tmdb_episode': '/tv/1396/season/1/episode/2'});

    // The server had the wrong show and now has the right one.
    show = '1398';
    vm = await open('episode-1');
    expect(vm.ratings, {'tmdb_episode': 5.1});
    expect(vm.ratingPages, {'tmdb_episode': '/tv/1398/season/1/episode/2'});
  });

  test("a movie's pages come with its scores", () async {
    when(() => itemsApi.getItem('movie-1')).thenAnswer(
      (_) async => {
        'Id': 'movie-1',
        'Type': 'Movie',
        'ProviderIds': {'Tmdb': '578'},
      },
    );
    when(() => mdbList.getRatings(tmdbId: '578', mediaType: 'Movie'))
        .thenAnswer((_) async => {'tomatoes': 97});
    when(() => mdbList.ratingPagesFor(any()))
        .thenReturn({'tomatoes': '/m/jaws'});

    final vm = await open('movie-1');
    expect(vm.ratings, {'tomatoes': 97});
    expect(vm.ratingPages, {'tomatoes': '/m/jaws'});
  });
}
