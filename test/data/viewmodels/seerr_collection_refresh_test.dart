import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/utils/blocked_ratings.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A Seerr server whose collection answers can be changed, or made to fail,
/// between refreshes.
class _FakeSeerr extends Fake implements SeerrRepository {
  /// The collection the movie belongs to, or null for none.
  SeerrCollectionRef? collectionRef = const SeerrCollectionRef(id: 10);

  /// The collection's parts, by TMDB id and Seerr status.
  Map<int, int?> parts = {1: 5, 2: null, 3: null};

  /// Processing, so the open page keeps polling Seerr.
  int movieStatus = 3;
  Set<int> nsfw = {};

  int failuresLeft = 0;
  int collectionFetches = 0;

  SeerrMovieDetails get _details => SeerrMovieDetails(
    id: 1,
    title: 'Part One',
    mediaInfo: SeerrMediaInfo(status: movieStatus),
    collection: collectionRef,
  );

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  Future<Map<String, dynamic>> getPublicSettings() async => const {};

  @override
  Future<SeerrUser> getCurrentUser() async =>
      const SeerrUser(id: 1, permissions: SeerrPermission.admin);

  @override
  Future<(SeerrMovieDetails, bool)> getMovieDetailsWithWatchlist(
    int tmdbId,
  ) async => (_details, false);

  @override
  Future<SeerrMovieDetails> getMovieDetails(int tmdbId) async => _details;

  @override
  Future<SeerrCollection> getCollectionDetails(int collectionId) async {
    collectionFetches++;
    if (failuresLeft > 0) {
      failuresLeft--;
      throw Exception('Seerr is unreachable');
    }
    return SeerrCollection(
      id: collectionId,
      name: 'Saga',
      parts: [
        for (final MapEntry(key: id, value: status) in parts.entries)
          SeerrDiscoverItem(
            id: id,
            mediaType: 'movie',
            title: 'Part $id',
            adult: nsfw.contains(id),
            mediaInfo: status == null ? null : SeerrMediaInfo(status: status),
          ),
      ],
    );
  }
}

class _FakePrefs extends Fake implements SeerrPreferences {
  @override
  bool blockNsfw = false;
}

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _PluginSyncService extends Mock implements PluginSyncService {}

void main() {
  setUpAll(() => registerFallbackValue(_Client()));
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeSeerr seerr;
  late _Client client;
  late UserPreferences prefs;
  late _PluginSyncService pluginSync;
  late _FakePrefs seerrPrefs;

  setUp(() async {
    await GetIt.instance.reset();
    resetParentalFilterCache();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    seerr = _FakeSeerr();
    // Registered the way the app does, since the view model reaches it with
    // getAsync.
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );
    seerrPrefs = _FakePrefs();
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);
    client = _Client();
    pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(true);
    when(() => pluginSync.arrQueueAvailable).thenReturn(false);
    when(() => pluginSync.tmdbReviewsAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
  });

  tearDown(() async {
    await GetIt.instance.reset();
    resetParentalFilterCache();
  });

  ItemDetailViewModel viewModel(String itemId) {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: itemId,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
  }

  List<int?> statuses(SeerrCollection? collection) => [
    for (final part in collection?.parts ?? const <SeerrDiscoverItem>[])
      part.mediaInfo?.status,
  ];

  group("a movie's collection", () {
    test('is fetched again on the next Seerr change after a failure', () {
      fakeAsync((async) {
        seerr.failuresLeft = 1;
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        expect(vm.movieSeerrCollection, isNull);

        async.elapse(const Duration(seconds: 30));
        expect(vm.movieSeerrCollection?.id, 10);

        vm.dispose();
      });
    });

    test('is given up on after three failures, until the page is back', () {
      fakeAsync((async) {
        seerr.failuresLeft = 100;
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        async.elapse(const Duration(minutes: 10));
        expect(seerr.collectionFetches, 3);

        seerr.failuresLeft = 0;
        vm.refreshSeerrCollections();
        async.flushMicrotasks();
        expect(vm.movieSeerrCollection?.id, 10);

        vm.dispose();
      });
    });

    test("is fetched again when the movie's own status changes", () {
      fakeAsync((async) {
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        async.elapse(const Duration(minutes: 2));
        expect(seerr.collectionFetches, 1);

        seerr
          ..movieStatus = 2
          ..parts = {1: 2, 2: null, 3: null};
        async.elapse(const Duration(minutes: 2));
        expect(seerr.collectionFetches, 2);
        expect(statuses(vm.movieSeerrCollection), [2, null, null]);

        vm.dispose();
      });
    });

    test('drops adult titles as soon as they are blocked', () {
      fakeAsync((async) {
        seerr.nsfw = {3};
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        expect(vm.movieSeerrCollection?.parts, hasLength(3));

        seerrPrefs.blockNsfw = true;
        expect(vm.movieSeerrCollection?.parts.map((part) => part.id), [1, 2]);

        vm.dispose();
      });
    });

    test('goes away once Seerr is turned off', () {
      fakeAsync((async) {
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        expect(vm.movieSeerrCollection?.id, 10);

        when(() => pluginSync.seerrAvailable).thenReturn(false);
        expect(vm.movieSeerrCollection, isNull);

        vm.dispose();
      });
    });

    test('goes away when Seerr no longer files the movie under one', () {
      fakeAsync((async) {
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        expect(vm.movieSeerrCollection?.id, 10);

        seerr.collectionRef = null;
        async.elapse(const Duration(seconds: 30));
        expect(vm.movieSeerrCollection, isNull);

        vm.dispose();
      });
    });

    test('shows what was requested elsewhere once the page is back', () {
      fakeAsync((async) {
        final vm = viewModel('tmdb:movie:1');
        vm.load();
        async.flushMicrotasks();
        expect(statuses(vm.movieSeerrCollection), [5, null, null]);

        seerr.parts = {1: 5, 2: 2, 3: 2};
        vm.refreshSeerrCollections();
        async.flushMicrotasks();
        expect(statuses(vm.movieSeerrCollection), [5, 2, 2]);

        vm.dispose();
      });
    });
  });

  group("a box set's missing titles", () {
    late _ItemsApi itemsApi;

    setUp(() {
      when(() => pluginSync.collectionOrderSupported(any())).thenReturn(false);

      itemsApi = _ItemsApi();
      when(() => client.itemsApi).thenReturn(itemsApi);
      when(() => client.baseUrl).thenReturn('http://server');
      when(
        () => itemsApi.getItem(
          'boxset-1',
          mediaSourceId: any(named: 'mediaSourceId'),
        ),
      ).thenAnswer(
        (_) async => {
          'Id': 'boxset-1',
          'Type': 'BoxSet',
          'Name': 'Saga',
          'ProviderIds': {'Tmdb': '10'},
        },
      );
      when(() => itemsApi.getItems(parentId: 'boxset-1', fields: 'ProviderIds'))
          .thenAnswer(
            (_) async => {
              'Items': [
                {
                  'Id': 'one',
                  'Type': 'Movie',
                  'OfficialRating': 'PG',
                  'ProviderIds': {'Tmdb': '1'},
                },
                {
                  'Id': 'two',
                  'Type': 'Movie',
                  'OfficialRating': 'R',
                  'ProviderIds': {'Tmdb': '2'},
                },
              ],
            },
          );
    });

    test("leave out a member the parental filter hides", () async {
      // The second movie is in the box set but blocked for this viewer. It is
      // still in the library, so it's neither missing nor up for request.
      await prefs.set(UserPreferences.blockedParentalRatings, 'R');

      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && vm.seerrCollection == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(vm.missingCollectionItems.map((item) => item.id), ['3']);
      expect(vm.seerrCollection?.parts.map((part) => part.id), [3]);

      vm.dispose();
    });

    test('include a movie whose id a series in the box set shares', () async {
      when(() => itemsApi.getItems(parentId: 'boxset-1', fields: 'ProviderIds'))
          .thenAnswer(
            (_) async => {
              'Items': [
                {
                  'Id': 'one',
                  'Type': 'Movie',
                  'ProviderIds': {'Tmdb': '1'},
                },
                {
                  'Id': 'series',
                  'Type': 'Series',
                  'ProviderIds': {'Tmdb': '2'},
                },
              ],
            },
          );

      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && vm.seerrCollection == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(vm.missingCollectionItems.map((item) => item.id), ['2', '3']);
      expect(vm.seerrCollection?.parts.map((part) => part.id), [2, 3]);

      vm.dispose();
    });

    test('can still be requested when the setting hides them', () async {
      await prefs.set(UserPreferences.seerrShowMissingCollectionItems, false);
      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && vm.seerrCollection == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }

      expect(vm.seerrCollection?.parts.map((part) => part.id), [3]);
      expect(vm.missingCollectionItems, isEmpty);

      vm.dispose();
    });

    test("aren't looked up while Seerr is off", () async {
      when(() => pluginSync.seerrAvailable).thenReturn(false);
      final vm = viewModel('boxset-1');
      await vm.load();
      await vm.reloadSeerrCollection();

      expect(seerr.collectionFetches, 0);
      expect(vm.seerrCollection, isNull);

      vm.dispose();
    });

    test("can't be requested once adult titles are blocked", () async {
      seerr.nsfw = {3};
      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && vm.seerrCollection == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      expect(vm.seerrCollection?.parts.map((part) => part.id), [3]);

      seerrPrefs.blockNsfw = true;
      expect(vm.seerrCollection?.parts, isEmpty);
      seerrPrefs.blockNsfw = false;
      expect(vm.seerrCollection?.parts.map((part) => part.id), [3]);

      vm.dispose();
    });

    test('are looked up again on return after a failure', () async {
      seerr.failuresLeft = 1;
      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && seerr.failuresLeft > 0; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      expect(vm.seerrCollection, isNull);

      await vm.refreshSeerrCollections();
      expect(vm.seerrCollection, isNotNull);

      vm.dispose();
    });

    test('go away once the box set holds none of the collection', () async {
      final vm = viewModel('boxset-1');
      await vm.load();
      for (var i = 0; i < 100 && vm.seerrCollection == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      expect(vm.seerrCollection, isNotNull);

      when(() => itemsApi.getItems(parentId: 'boxset-1', fields: 'ProviderIds'))
          .thenAnswer(
            (_) async => {
              'Items': [
                {
                  'Id': 'other',
                  'Type': 'Movie',
                  'ProviderIds': {'Tmdb': '99'},
                },
              ],
            },
          );
      await vm.reloadSeerrCollection();

      expect(vm.missingCollectionItems, isEmpty);
      expect(vm.seerrCollection, isNull);

      vm.dispose();
    });
  });
}
