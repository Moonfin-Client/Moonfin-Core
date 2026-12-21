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
    when(() => items.getItem(any())).thenAnswer((_) async => const {});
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

      seerr.mediaInfo = const SeerrMediaInfo(
        status: 5,
        jellyfinMediaId: 'library-item',
      );
      async.elapse(const Duration(seconds: 30));
      expect(vm.seerrResolvedLibraryId, 'library-item');

      vm.dispose();
    });
  });

  test('a title gone from the library stays on its Seerr page', () {
    fakeAsync((async) {
      when(() => items.getItem('gone')).thenThrow(httpError(404));
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 7,
        jellyfinMediaId: 'gone',
      );
      final vm = open();
      async.flushMicrotasks();

      expect(vm.seerrResolvedLibraryId, isNull);
      expect(vm.state, ItemDetailState.ready);
      expect(vm.item?.name, 'Avengers: Endgame');
      verify(() => items.getItem('gone')).called(1);

      vm.dispose();
    });
  });

  for (final (failure, error) in [
    ('a server error', httpError(500)),
    ('an item Moonfin cannot show', StateError('Silo item there has a type')),
  ]) {
    test('$failure is left to the library page', () {
      fakeAsync((async) {
        when(() => items.getItem('there')).thenThrow(error);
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
      when(() => items.getItem('gone')).thenThrow(httpError(404));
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

  test('an id Seerr dropped while it was looked up is not opened', () {
    fakeAsync((async) {
      final vm = open();
      async.flushMicrotasks();

      final lookup = Completer<Map<String, dynamic>>();
      when(() => items.getItem('old')).thenAnswer((_) => lookup.future);
      seerr.mediaInfo = const SeerrMediaInfo(status: 3, jellyfinMediaId: 'old');
      async.elapse(const Duration(seconds: 30));
      seerr.mediaInfo = const SeerrMediaInfo(status: 3);
      async.elapse(const Duration(seconds: 30));

      lookup.complete(const {});
      async.flushMicrotasks();
      expect(vm.seerrResolvedLibraryId, isNull);
      vm.dispose();
    });
  });

  test('an id Seerr drops while the page loads is not opened either', () {
    fakeAsync((async) {
      final lookup = Completer<Map<String, dynamic>>();
      when(() => items.getItem('old')).thenAnswer((_) => lookup.future);
      seerr.mediaInfo = const SeerrMediaInfo(status: 3, jellyfinMediaId: 'old');
      final vm = open();
      async.flushMicrotasks();
      expect(vm.state, ItemDetailState.loading);
      seerr.mediaInfo = const SeerrMediaInfo(status: 3);
      async.elapse(const Duration(seconds: 30));

      lookup.complete(const {});
      async.flushMicrotasks();
      expect(vm.seerrResolvedLibraryId, isNull);
      expect(vm.state, ItemDetailState.ready);
      vm.dispose();
    });
  });

  test('a page closed during the lookup loads nothing more', () {
    fakeAsync((async) {
      final lookup = Completer<Map<String, dynamic>>();
      when(() => items.getItem('gone')).thenAnswer((_) => lookup.future);
      seerr.mediaInfo = const SeerrMediaInfo(
        status: 7,
        status4k: 5,
        jellyfinMediaId: 'gone',
        jellyfinMediaId4k: 'uhd',
      );
      final vm = open();
      async.flushMicrotasks();
      vm.dispose();
      lookup.completeError(httpError(404));
      async.flushMicrotasks();
      expect(vm.item, isNull);
      expect(vm.state, ItemDetailState.loading);
      verifyNever(() => items.getItem('uhd'));
    });
  });
}
