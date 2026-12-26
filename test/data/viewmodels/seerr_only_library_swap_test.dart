import 'dart:async';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A Seerr server whose answer for the title can be changed between refreshes.
class _FakeSeerr extends Fake implements SeerrRepository {
  SeerrMediaInfo mediaInfo = const SeerrMediaInfo(status: 3);

  SeerrMovieDetails get _details => SeerrMovieDetails(
    id: 299534,
    title: 'Avengers: Endgame',
    mediaInfo: mediaInfo,
  );

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  Future<Map<String, dynamic>> getPublicSettings() async => const {};

  @override
  Future<SeerrUser> getCurrentUser() async => SeerrUser(id: 1);

  @override
  Future<(SeerrMovieDetails, bool)> getMovieDetailsWithWatchlist(
    int tmdbId,
  ) async => (_details, false);

  @override
  Future<SeerrMovieDetails> getMovieDetails(int tmdbId) async => _details;
}

class _FakePrefs extends Fake implements SeerrPreferences {}

class _Client extends Mock implements MediaServerClient {}

class _Items extends Mock implements ItemsApi {}

class _Connectivity extends Mock implements ConnectivityService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeSeerr seerr;
  late _Client client;
  late _Items items;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    seerr = _FakeSeerr();
    // Registered the way the app does, since the view model reaches it with
    // getAsync.
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );
    GetIt.instance.registerSingleton<SeerrPreferences>(_FakePrefs());
    client = _Client();
    items = _Items();
    when(() => client.itemsApi).thenReturn(items);
    when(
      () => items.getItem(any(), fields: any(named: 'fields')),
    ).thenAnswer((_) async => const {});
  });

  tearDown(() => GetIt.instance.reset());

  ItemDetailViewModel open() {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: 'tmdb:movie:299534',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    )..load();
  }

  When<Future<Map<String, dynamic>>> lookup(String id) =>
      when(() => items.getItem(id, fields: ''));

  DioException httpError(int status) {
    final options = RequestOptions(path: '/Items/gone');
    return DioException(
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: status),
    );
  }

  test('a title that lands while its page is open swaps it out', () {
    fakeAsync((async) {
      final vm = open();
      async.flushMicrotasks();
      expect(vm.isSeerrOnly, isTrue);
      expect(vm.seerrResolvedLibraryId, isNull);
      String? heard;
      vm.addListener(() => heard = vm.seerrResolvedLibraryId);

      seerr.mediaInfo = const SeerrMediaInfo(
        status: 5,
        jellyfinMediaId: 'library-item',
      );
      async.elapse(const Duration(seconds: 30));
      expect(heard, 'library-item');

      vm.dispose();
    });
  });

  test('a title gone from the library stays on its Seerr page', () {
    fakeAsync((async) {
      lookup('gone').thenThrow(httpError(404));
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 7,
        jellyfinMediaId: 'gone',
      );
      final vm = open();
      async.flushMicrotasks();

      expect(vm.seerrResolvedLibraryId, isNull);
      expect(vm.state, ItemDetailState.ready);
      expect(vm.item?.name, 'Avengers: Endgame');
      verify(() => items.getItem('gone', fields: '')).called(1);

      vm.dispose();
    });
  });

  for (final (failure, error, reachable) in [
    ('a server error', httpError(500), true),
    (
      'an item Moonfin cannot show',
      StateError('Silo item there has a type'),
      true,
    ),
    ('a title that is not downloaded', httpError(404), false),
  ]) {
    test('$failure is left to the library page', () {
      fakeAsync((async) {
        final connectivity = _Connectivity();
        when(() => connectivity.canReachServer).thenReturn(reachable);
        GetIt.instance.registerSingleton<ConnectivityService>(connectivity);
        lookup('there').thenThrow(error);
        seerr.mediaInfo = const SeerrMediaInfo(
          status: 5,
          jellyfinMediaId: 'there',
        );
        final vm = open();
        async.flushMicrotasks();
        expect(vm.seerrResolvedLibraryId, 'there');
        vm.dispose();
      });
    });
  }

  test('a 4K copy is opened when the HD one is gone', () {
    fakeAsync((async) {
      lookup('gone').thenThrow(httpError(404));
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 7,
        status4k: 5,
        jellyfinMediaId: 'gone',
        jellyfinMediaId4k: 'uhd',
      );
      final vm = open();
      async.flushMicrotasks();
      expect(vm.seerrResolvedLibraryId, 'uhd');
      vm.dispose();
    });
  });

  test('the page loads until the server answers, then swaps', () {
    fakeAsync((async) {
      final answer = Completer<Map<String, dynamic>>();
      lookup('there').thenAnswer((_) => answer.future);
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 5,
        jellyfinMediaId: 'there',
      );
      final vm = open();
      async.flushMicrotasks();
      expect(vm.state, ItemDetailState.loading);
      expect(vm.seerrResolvedLibraryId, isNull);

      answer.complete(const {});
      async.flushMicrotasks();
      expect(vm.seerrResolvedLibraryId, 'there');
      vm.dispose();
    });
  });

  test('a page closed during the lookup loads nothing more', () {
    fakeAsync((async) {
      final answer = Completer<Map<String, dynamic>>();
      lookup('gone').thenAnswer((_) => answer.future);
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 7,
        status4k: 5,
        jellyfinMediaId: 'gone',
        jellyfinMediaId4k: 'uhd',
      );
      final vm = open();
      async.flushMicrotasks();
      vm.dispose();
      answer.completeError(httpError(404));
      async.flushMicrotasks();
      expect(vm.item, isNull);
      expect(vm.state, ItemDetailState.loading);
      verifyNever(() => items.getItem('uhd', fields: ''));
    });
  });
}
