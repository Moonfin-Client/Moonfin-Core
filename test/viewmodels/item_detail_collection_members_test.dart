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

class _PluginSyncService extends Mock implements PluginSyncService {}

class _MdbList extends Mock implements MdbListRepository {}

/// The original title, year, runtime, age rating and ratings are for the
/// details over the grid, so a page without them would leave those empty.
const _gridFields =
    'PrimaryImageAspectRatio,BasicSyncInfo,People,OriginalTitle,CommunityRating,CriticRating,OfficialRating,ProductionYear,RunTimeTicks';

void main() {
  setUpAll(() {
    registerFallbackValue(_Client());
    registerFallbackValue(
      AggregatedItem(id: 'fallback', serverId: 'server-1', rawData: const {}),
    );
  });
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);

    client = _Client();
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');

    when(
      () => itemsApi.getItem('boxset-1', mediaSourceId: any(named: 'mediaSourceId')),
    ).thenAnswer(
      (_) async => {'Id': 'boxset-1', 'Type': 'BoxSet', 'Name': 'Crossovers'},
    );

    // The strict shape is the assertion. A page fetch that walks the tree or
    // filters by type carries extra arguments, misses this stub, and the grid
    // stays empty, which is the reported bug.
    when(
      () => itemsApi.getItems(
        parentId: 'boxset-1',
        startIndex: 0,
        limit: any(named: 'limit'),
        fields: _gridFields,
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'ep-flash', 'Type': 'Episode', 'Name': 'Flash vs. Arrow', 'SeriesName': 'The Flash'},
          {'Id': 'ep-arrow', 'Type': 'Episode', 'Name': 'The Brave and the Bold', 'SeriesName': 'Arrow'},
        ],
        'TotalRecordCount': 2,
      },
    );
  });

  tearDown(() => GetIt.instance.reset());

  test('the details over the grid come from one notifier that looks titles up '
      'on the collection\'s own server', () async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.enableAdditionalRatings,
      true,
    );
    final mdbList = _MdbList();
    when(
      () => mdbList.getRatingsForItem(
        any(),
        resolveClient: any(named: 'resolveClient'),
        episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
      ),
    ).thenAnswer((_) async => {'tomatoes': 98.0});
    final vm = ItemDetailViewModel(
      itemId: 'boxset-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: mdbList,
      tmdbRepository: TmdbRepository(client),
    );

    final focused = vm.focusedMember;
    expect(vm.focusedMember, same(focused));
    await focused.show(
      AggregatedItem(
        id: 'movie-1',
        serverId: 'server-1',
        rawData: const {'Id': 'movie-1', 'Name': 'Alien', 'Type': 'Movie'},
      ),
    );

    verify(
      () => mdbList.getRatingsForItem(
        any(),
        resolveClient: client,
        episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
      ),
    ).called(1);
    expect(focused.value.ratings, {'tomatoes': 98.0});
  });

  test('collection grid asks for the members themselves, episodes included',
      () async {
    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'boxset-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );

    await vm.load();
    // load() kicks the grid fetch off without awaiting it, so give the
    // page a moment to land before looking.
    for (var i = 0; i < 100 && vm.collectionItems.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }

    expect(vm.collectionItems, hasLength(2));
    expect(vm.collectionItems.map((i) => i.type), everyElement('Episode'));
    expect(vm.collectionItems.first.name, 'Flash vs. Arrow');
  });

  test('the playlist keeps the server order until another sort is picked',
      () async {
    when(
      () => GetIt.instance<PluginSyncService>().collectionOrderSupported(
        any(),
      ),
    ).thenReturn(false);
    when(
      () => itemsApi.getItems(
        parentId: 'boxset-1',
        limit: any(named: 'limit'),
        fields: 'BasicSyncInfo',
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'late', 'Type': 'Movie', 'Name': 'Late', 'ProductionYear': 2010},
          {'Id': 'show', 'Type': 'Series', 'Name': 'Show'},
          {'Id': 'early', 'Type': 'Movie', 'Name': 'Early', 'ProductionYear': 1990},
        ],
      },
    );
    when(() => itemsApi.getEpisodes('show')).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'ep', 'Type': 'Episode', 'Name': 'Pilot', 'ProductionYear': 2000},
        ],
      },
    );
    when(
      () => itemsApi.getItems(
        ids: any(named: 'ids'),
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo,People,Overview',
      ),
    ).thenAnswer((invocation) async {
      final ids = invocation.namedArguments[#ids] as List<String>;
      return {
        'Items': [for (final id in ids) {'Id': id, 'Type': 'Movie', 'Name': id}],
      };
    });

    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'boxset-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );

    await vm.load();
    for (var i = 0; i < 100 && vm.playlistItems.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    List<String> order() => vm.playlistItems.map((i) => i.id).toList();

    expect(vm.collectionSort, CollectionSortOption.server);
    expect(order(), ['late', 'ep', 'early']);

    await vm.setCollectionSort(CollectionSortOption.releaseAscending);
    expect(order(), ['early', 'ep', 'late']);

    await vm.setCollectionSort(CollectionSortOption.server);
    expect(order(), ['late', 'ep', 'early']);
  });

  test('reading the rest of a collection stops at a page that fails',
      () async {
    final page = [
      for (var i = 0; i < 50; i++) {'Id': 'film-$i', 'Type': 'Movie'},
    ];
    when(
      () => itemsApi.getItems(
        parentId: 'boxset-1',
        startIndex: 0,
        limit: any(named: 'limit'),
        fields: _gridFields,
      ),
    ).thenAnswer((_) async => {'Items': page, 'TotalRecordCount': 120});
    when(
      () => itemsApi.getItems(
        parentId: 'boxset-1',
        startIndex: 50,
        limit: any(named: 'limit'),
        fields: _gridFields,
      ),
    ).thenThrow(Exception('offline'));

    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'boxset-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    await vm.load();
    for (var i = 0; i < 100 && vm.collectionItems.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }

    await vm.loadAllCollectionItems();
    // A rebuild after the failure asks again, which must not fetch again.
    await vm.loadAllCollectionItems();

    expect(vm.collectionItems, hasLength(50));
    expect(vm.collectionPagesPending, isFalse);
    Future<void> secondPage() => itemsApi.getItems(
      parentId: 'boxset-1',
      startIndex: 50,
      limit: any(named: 'limit'),
      fields: _gridFields,
    );
    verify(secondPage).called(1);

    await vm.loadMoreCollectionItems();
    verify(secondPage).called(1);
  });
}
