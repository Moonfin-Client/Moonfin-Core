import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/offline/connectivity_aware_media_server_client.dart';
import 'package:moonfin/data/offline/offline_catalog.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:moonfin/data/services/pending_rating_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/utils/blocked_ratings.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockConnectivity extends Mock implements Connectivity {}

class _MockPluginSyncService extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockPendingRatingStore extends Mock implements PendingRatingStore {}

class _FailingEpisodesApi extends _FailingItemsApi {
  _FailingEpisodesApi(super.errorToThrow);

  @override
  Future<Map<String, dynamic>> getEpisodes(
    String seriesId, {
    String? seasonId,
    String? fields,
  }) => Future<Map<String, dynamic>>.error(errorToThrow);
}

class _FailingItemsApi extends Fake implements ItemsApi {
  Object errorToThrow;

  _FailingItemsApi(this.errorToThrow);

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) => Future<Map<String, dynamic>>.error(errorToThrow);

  @override
  Future<Map<String, dynamic>> getEpisodes(
    String seriesId, {
    String? seasonId,
    String? fields,
  }) async => const {'Items': <Map<String, dynamic>>[], 'TotalRecordCount': 0};

  @override
  Future<Map<String, dynamic>> getSeasons(
    String seriesId, {
    String? fields,
  }) async => const {'Items': <Map<String, dynamic>>[], 'TotalRecordCount': 0};

  @override
  Future<List<Map<String, dynamic>>> getSpecialFeatures(String itemId) async =>
      const [];

  @override
  Future<List<Map<String, dynamic>>> getLocalTrailers(String itemId) async =>
      const [];

  @override
  Future<Map<String, dynamic>> getSimilarItems(
    String itemId, {
    int? limit,
    String? bypass,
  }) async => const {'Items': <Map<String, dynamic>>[], 'TotalRecordCount': 0};

  @override
  Future<List<Map<String, dynamic>>> getAncestors(String itemId) async =>
      const [];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late OfflineDatabase db;
  late OfflineRepository repo;
  late OfflineCatalog catalog;
  late ConnectivityService connectivityService;
  late _MockClient client;
  late _FailingItemsApi itemsApi;

  Future<void> seedDownloadedEpisode(String id, String name) async {
    await repo.upsertItem(
      DownloadedItemsCompanion(
        itemId: Value(id),
        serverId: const Value('srv1'),
        type: const Value('Episode'),
        name: Value(name),
        seriesId: const Value('series-1'),
        seriesName: const Value('Patriot'),
        seasonId: const Value('season-1'),
        seasonName: const Value('Season 1'),
        parentIndexNumber: const Value(1),
        indexNumber: const Value(1),
        downloadStatus: const Value(2),
        fileSizeBytes: const Value(500000000),
        metadataJson: Value(
          jsonEncode({
            'Id': id,
            'Name': name,
            'Type': 'Episode',
            'MediaType': 'Video',
            'SeriesId': 'series-1',
            'SeriesName': 'Patriot',
            'SeasonId': 'season-1',
            'ParentIndexNumber': 1,
            'IndexNumber': 1,
            'MediaSources': [
              {'Id': id, 'MediaStreams': const <Map<String, dynamic>>[]},
            ],
            'MediaStreams': const <Map<String, dynamic>>[],
            'UserData': {'Played': false, 'PlaybackPositionTicks': 0},
          }),
        ),
      ),
    );
    await catalog.warm();
  }

  ItemDetailViewModel vmFor(String itemId) {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: itemId,
      serverId: 'srv1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
  }

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
    resetParentalFilterCache();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    final pluginSync = _MockPluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);

    db = OfflineDatabase(DatabaseConnection(NativeDatabase.memory()));
    repo = OfflineRepository(db);
    catalog = OfflineCatalog(repo);
    GetIt.instance.registerSingleton<OfflineRepository>(repo);
    GetIt.instance.registerSingleton<OfflineCatalog>(catalog);

    final mockConn = _MockConnectivity();
    when(() => mockConn.onConnectivityChanged)
        .thenAnswer((_) => const Stream.empty());
    when(() => mockConn.checkConnectivity())
        .thenAnswer((_) async => [ConnectivityResult.wifi]);
    connectivityService = ConnectivityService(
      connectivity: mockConn,
      retryBase: const Duration(minutes: 10),
    );
    GetIt.instance.registerSingleton<ConnectivityService>(connectivityService);

    client = _MockClient();
    itemsApi = _FailingItemsApi(
      DioException(
        requestOptions: RequestOptions(path: '/Items/ep-1'),
        type: DioExceptionType.connectionError,
      ),
    );
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('https://hbtv.example');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
  });

  tearDown(() async {
    connectivityService.dispose();
    catalog.dispose();
    await db.close();
    userDataSync.reset();
    resetParentalFilterCache();
    await GetIt.instance.reset();
  });

  test(
    'downloaded episode falls back to OfflineCatalog and flips connectivity '
    'offline on connectionError when reachability is stale',
    () async {
      await seedDownloadedEpisode('ep-1', 'Milwaukee, America');
      expect(connectivityService.canReachServer, isTrue);

      final vm = vmFor('ep-1');
      await vm.load();

      expect(vm.state, ItemDetailState.ready);
      expect(vm.item?.id, 'ep-1');
      expect(vm.item?.name, 'Milwaukee, America');
      expect(connectivityService.canReachServer, isFalse);
    },
  );

  test(
    'downloaded episode falls back to OfflineCatalog on connectionTimeout '
    'and TimeoutException',
    () async {
      await seedDownloadedEpisode('ep-1', 'Milwaukee, America');

      for (final err in <Object>[
        DioException(
          requestOptions: RequestOptions(path: '/Items/ep-1'),
          type: DioExceptionType.connectionTimeout,
        ),
        TimeoutException('timed out'),
      ]) {
        itemsApi.errorToThrow = err;
        final vm = vmFor('ep-1');
        await vm.load();

        expect(vm.state, ItemDetailState.ready, reason: '$err');
        expect(vm.item?.id, 'ep-1', reason: '$err');
      }
    },
  );

  test(
    'non-downloaded item still errors on connectionError while marking server '
    'unreachable',
    () async {
      await catalog.warm();
      expect(connectivityService.canReachServer, isTrue);

      final vm = vmFor('not-downloaded');
      await vm.load();

      expect(vm.state, ItemDetailState.error);
      expect(connectivityService.canReachServer, isFalse);
    },
  );

  test(
    'server 404 badResponse does not mark server unreachable or fall back',
    () async {
      await seedDownloadedEpisode('ep-1', 'Milwaukee, America');
      itemsApi.errorToThrow = DioException(
        requestOptions: RequestOptions(path: '/Items/ep-1'),
        response: Response(
          requestOptions: RequestOptions(path: '/Items/ep-1'),
          statusCode: 404,
        ),
        type: DioExceptionType.badResponse,
      );

      final vm = vmFor('ep-1');
      await vm.load();

      expect(vm.state, ItemDetailState.error);
      expect(connectivityService.canReachServer, isTrue);
    },
  );

  test(
    'fetchEpisodesOrOfflineFallback flips connectivity offline and returns '
    'downloaded series episodes on connectionError',
    () async {
      await seedDownloadedEpisode('ep-1', 'Milwaukee, America');
      final failingClient = _MockClient();
      final failingEpisodesApi = _FailingEpisodesApi(
        DioException(
          requestOptions: RequestOptions(path: '/Shows/series-1/Episodes'),
          type: DioExceptionType.connectionError,
        ),
      );
      when(() => failingClient.itemsApi).thenReturn(failingEpisodesApi);
      when(() => failingClient.imageApi).thenReturn(_MockImageApi());
      when(() => failingClient.baseUrl).thenReturn('https://hbtv.example');
      when(() => failingClient.serverType).thenReturn(ServerType.jellyfin);

      final wrapped = ConnectivityAwareMediaServerClient(
        failingClient,
        useOffline: () => !connectivityService.canReachServer,
        catalog: catalog,
        storagePath: StoragePathService(),
        pendingRatings: _MockPendingRatingStore(),
        offlineRepo: repo,
      );

      expect(connectivityService.canReachServer, isTrue);
      final result = await fetchEpisodesOrOfflineFallback(wrapped, 'series-1');
      final items = (result['Items'] as List).cast<Map<String, dynamic>>();

      expect(connectivityService.canReachServer, isFalse);
      expect(items.map((e) => e['Id']), ['ep-1']);
    },
  );
}
