import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/utils/blocked_ratings.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _PluginSyncService extends Mock implements PluginSyncService {}

const _movie = {'Id': 'movie-1', 'Name': 'A movie', 'Type': 'Movie'};
const _folderSet = {'Id': 'set-folder', 'Name': 'Folder set', 'Type': 'BoxSet'};
const _linkedSet = {'Id': 'set-linked', 'Name': 'Linked set', 'Type': 'BoxSet'};
const _regularSet = {
  'Id': 'set-regular',
  'Name': 'Regular set',
  'Type': 'BoxSet',
};
const _smartSet = {
  'Id': 'set-smart',
  'Name': 'Smart set',
  'Type': 'BoxSet',
  'IsSmart': true,
};

/// A Jellyfin 12 server: the movie is linked into [_linkedSet] and sits in
/// the [_folderSet] folder, which only its ancestors show.
class _ItemsApi extends Fake implements ItemsApi, ItemCollectionsApi {
  List<Map<String, dynamic>>? linked = [_linkedSet];
  List<Map<String, dynamic>> scannedBoxSets = const [];
  var collectionsFail = false;
  final collectionsAskedFor = <String>[];
  final boxSetScans = <String?>[];
  final parentIdsRequested = <String>[];

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) async => _movie;

  @override
  Future<List<Map<String, dynamic>>> getAncestors(String itemId) async => [
    _folderSet,
    {'Id': 'lib', 'Name': 'Movies', 'Type': 'CollectionFolder'},
  ];

  @override
  Future<List<Map<String, dynamic>>?> getItemCollections(
    String itemId, {
    String? fields,
  }) async {
    collectionsAskedFor.add(itemId);
    if (collectionsFail) throw Exception('503');
    return linked;
  }

  @override
  Future<Map<String, dynamic>> getItems({
    bool? serverWide,
    String? parentId,
    List<String>? ids,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    String? sortBy,
    String? sortOrder,
    int? startIndex,
    int? limit,
    bool? recursive,
    String? searchTerm,
    String? fields,
    List<String>? personIds,
    List<String>? artistIds,
    List<String>? filters,
    List<String>? seriesStatus,
    String? nameStartsWith,
    String? nameLessThan,
    List<String>? genreIds,
    List<String>? genres,
    bool? isFavorite,
    bool? collapseBoxSetItems,
    bool? enableTotalRecordCount,
    String? enableImageTypes,
    int? imageTypeLimit,
    List<String>? tags,
    List<String>? studios,
    DateTime? minPremiereDate,
    String? maxOfficialRating,
    bool? hasParentalRating,
    String? anyProviderIdEquals,
    List<String>? officialRatings,
    List<int>? years,
    List<String>? videoTypes,
    List<String>? audioLanguages,
    List<String>? subtitleLanguages,
    bool? hasSubtitles,
    bool? hasTrailer,
    bool? hasSpecialFeature,
    bool? hasThemeSong,
    bool? hasThemeVideo,
    bool? isHd,
    bool? is4K,
    bool? is3D,
    bool? enableUserData,
  }) async {
    if (includeItemTypes?.contains('BoxSet') ?? false) {
      boxSetScans.add(parentId);
      return {'Items': scannedBoxSets};
    }
    if (parentId != null) {
      parentIdsRequested.add(parentId);
    }
    if (parentId == 'set-folder' ||
        parentId == 'set-linked' ||
        parentId == 'set-regular' ||
        parentId == 'set-smart') {
      return {
        'Items': [_movie],
      };
    }
    return {'Items': <Map<String, dynamic>>[]};
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late _ItemsApi itemsApi;

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
    resetParentalFilterCache();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.tmdbReviewsAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
    client = _Client();
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    GetIt.instance.registerSingleton<BlockedContentGate>(
      BlockedContentGate(client, prefs),
    );
  });

  tearDown(() async {
    userDataSync.reset();
    resetParentalFilterCache();
    await GetIt.instance.reset();
  });

  Future<ItemDetailViewModel> loaded() async {
    final tmdbRepository = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'movie-1',
      serverId: 'srv1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdbRepository),
      tmdbRepository: tmdbRepository,
    );
    await vm.load();
    return vm;
  }

  test('folder collections are kept next to the linked ones', () async {
    final vm = await loaded();
    await vm.loadParentCollections();

    expect(itemsApi.collectionsAskedFor, ['movie-1']);
    expect(itemsApi.boxSetScans, isEmpty);
    expect(vm.parentCollections.map((c) => c.name), [
      'Folder set',
      'Linked set',
    ]);
  });

  test('a failed lookup keeps folder collections, with no scan', () async {
    itemsApi.collectionsFail = true;
    final vm = await loaded();
    await vm.loadParentCollections();

    expect(itemsApi.boxSetScans, isEmpty);
    expect(vm.parentCollections.map((c) => c.name), ['Folder set']);
  });

  test('a server without the endpoint scans every collection', () async {
    itemsApi.linked = null;
    final vm = await loaded();
    await vm.loadParentCollections();

    expect(itemsApi.boxSetScans, isNotEmpty);
    expect(vm.parentCollections.map((c) => c.name), ['Folder set']);
  });

  test('smart collections are skipped before their items are requested',
      () async {
    itemsApi.linked = null;
    itemsApi.scannedBoxSets = const [_regularSet, _smartSet];
    final vm = await loaded();
    await vm.loadParentCollections();

    expect(vm.parentCollections.map((c) => c.name), [
      'Folder set',
      'Regular set',
    ]);
    expect(itemsApi.parentIdsRequested, contains('set-regular'));
    expect(itemsApi.parentIdsRequested, isNot(contains('set-smart')));
  });
}
