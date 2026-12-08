import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/search_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/search_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

class _MockSeerr extends Mock implements SeerrRepository {}

class _MockGamesApi extends Mock implements GamesApi {}

void main() {
  late _MockClient client;
  late _MockItemsApi itemsApi;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    client = _MockClient();
    itemsApi = _MockItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.gamesApi).thenReturn(null);
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
  });

  tearDown(() => GetIt.instance.reset());

  void itemsFor(String term, List<(String, String)> items) {
    when(
      () => itemsApi.getItems(
        searchTerm: term,
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        parentId: any(named: 'parentId'),
        includeItemTypes: any(named: 'includeItemTypes'),
        excludeItemTypes: any(named: 'excludeItemTypes'),
        limit: any(named: 'limit'),
        recursive: any(named: 'recursive'),
        fields: any(named: 'fields'),
        studios: any(named: 'studios'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          for (final (id, type) in items) {'Id': id, 'Type': type, 'Name': id},
        ],
      },
    );
  }

  Completer<Map<String, dynamic>> peopleFor(String term) {
    final people = Completer<Map<String, dynamic>>();
    when(
      () => itemsApi.getPersons(
        searchTerm: term,
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
        enableImageTypes: any(named: 'enableImageTypes'),
      ),
    ).thenAnswer((_) => people.future);
    return people;
  }

  Map<String, dynamic> person(String id) => {
    'Items': [
      {'Id': id, 'Name': id},
    ],
  };

  List<String> groupTypes(SearchViewModel vm) => [
    for (final group in vm.results) group.itemTypes.first,
  ];

  test('requests are searched only from the length the server asks for', () {
    fakeAsync((async) {
      final seerr = _MockSeerr();
      when(() => seerr.ensureInitialized()).thenAnswer((_) async {});
      when(() => seerr.isAvailable).thenReturn(true);
      when(() => seerr.minSearchQueryLength).thenReturn(2);
      when(
        () => seerr.search(any(), limit: any(named: 'limit')),
      ).thenAnswer((_) async => const SeerrDiscoverPage());
      for (final term in ['a', 'al']) {
        itemsFor(term, [('m1', 'Movie')]);
        peopleFor(term).complete(person('p1'));
      }
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerr,
      );

      vm.searchImmediate('a');
      async.flushMicrotasks();
      vm.searchImmediate('al');
      async.flushMicrotasks();

      verifyNever(() => seerr.search('a', limit: any(named: 'limit')));
      verify(() => seerr.search('al', limit: any(named: 'limit'))).called(1);
      vm.dispose();
    });
  });

  _MockSeerr seerrAnswering(Future<SeerrDiscoverPage> page) {
    final seerr = _MockSeerr();
    when(() => seerr.ensureInitialized()).thenAnswer((_) async {});
    when(() => seerr.isAvailable).thenReturn(true);
    when(() => seerr.minSearchQueryLength).thenReturn(1);
    when(
      () => seerr.search(any(), limit: any(named: 'limit')),
    ).thenAnswer((_) => page);
    return seerr;
  }

  Future<void> kidsMode(bool on) => GetIt.instance<UserPreferences>().set(
    UserPreferences.kidsModeEnabled,
    on,
  );

  test('Kids Mode never searches requests', () {
    fakeAsync((async) {
      kidsMode(true);
      final seerr = seerrAnswering(Future.value(const SeerrDiscoverPage()));
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerr,
      );

      vm.searchImmediate('alien');
      async.flushMicrotasks();

      verifyNever(() => seerr.search(any(), limit: any(named: 'limit')));
      vm.dispose();
    });
  });

  test('Seerr from before Kids Mode went on stays hidden', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final page = Completer<SeerrDiscoverPage>();
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerrAnswering(page.future),
      );

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));
      expect(vm.seerrPending, isTrue);

      var notified = false;
      vm.addListener(() => notified = true);
      kidsMode(true);
      async.flushMicrotasks();
      expect(notified, isTrue);
      expect(vm.seerrPending, isFalse);

      page.complete(
        const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
      );
      async.flushMicrotasks();

      expect(vm.seerrResults, isEmpty);
      vm.dispose();
    });
  });

  test('turning Kids Mode off brings Seerr back', () {
    fakeAsync((async) {
      kidsMode(true);
      final seerr = seerrAnswering(
        Future.value(
          const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
        ),
      );
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerr,
      );

      vm.searchImmediate('alien');
      async.flushMicrotasks();
      expect(vm.seerrResults, isEmpty);

      kidsMode(false);
      async.flushMicrotasks();

      expect(vm.seerrResults.single.id, 7);
      expect(groupTypes(vm), ['Movie', 'Person']);
      vm.dispose();
    });
  });

  test('slow Seerr results fill in after the library results are up', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final page = Completer<SeerrDiscoverPage>();
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerrAnswering(page.future),
      );

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Movie', 'Person']);
      expect(vm.seerrPending, isTrue);

      page.complete(
        const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
      );
      async.flushMicrotasks();

      expect(vm.seerrPending, isFalse);
      expect(vm.seerrResults.single.id, 7);
      vm.dispose();
    });
  });

  test('a library miss with Seerr still out does not wait for people', () {
    fakeAsync((async) {
      itemsFor('alien', []);
      final people = peopleFor('alien');
      final page = Completer<SeerrDiscoverPage>();
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerrAnswering(page.future),
      );

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 2));

      expect(vm.state, SearchState.ready);
      expect(vm.seerrPending, isTrue);

      page.complete(
        const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
      );
      async.flushMicrotasks();

      expect(vm.seerrResults.single.id, 7);
      people.complete(person('p1'));
      async.flushMicrotasks();
      vm.dispose();
    });
  });

  test('Seerr results that answer in time come up with the rest', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerrAnswering(
          Future.value(
            const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
          ),
        ),
      );

      vm.searchImmediate('alien');
      async.flushMicrotasks();

      expect(vm.state, SearchState.ready);
      expect(vm.seerrPending, isFalse);
      expect(vm.seerrResults.single.id, 7);
      vm.dispose();
    });
  });

  test('slow Seerr results for an older search stay out of a newer one', () {
    fakeAsync((async) {
      for (final term in ['alien', 'aliens']) {
        itemsFor(term, [('m1', 'Movie')]);
        peopleFor(term).complete(person('p1'));
      }
      final oldPage = Completer<SeerrDiscoverPage>();
      final seerr = seerrAnswering(oldPage.future);
      when(
        () => seerr.search('aliens', limit: any(named: 'limit')),
      ).thenAnswer((_) async => const SeerrDiscoverPage());
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        seerrRepository: seerr,
      );

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));
      vm.searchImmediate('aliens');
      async.flushMicrotasks();
      oldPage.complete(
        const SeerrDiscoverPage(results: [SeerrDiscoverItem(id: 7)]),
      );
      async.flushMicrotasks();

      expect(vm.seerrPending, isFalse);
      expect(vm.seerrResults, isEmpty);
      vm.dispose();
    });
  });

  test('slow games fill in after the library results are up', () {
    fakeAsync((async) {
      itemsFor('zelda', [('m1', 'Movie')]);
      peopleFor('zelda').complete(person('p1'));
      final gamesApi = _MockGamesApi();
      final libraries = Completer<List<GameLibrary>>();
      when(() => client.gamesApi).thenReturn(gamesApi);
      when(() => gamesApi.getLibraries()).thenAnswer((_) => libraries.future);
      when(() => gamesApi.getGames('g')).thenAnswer(
        (_) async => const [
          GameSummary(
            id: 'z1',
            title: 'Zelda',
            system: 'nes',
            core: 'fceumm',
            fileName: 'zelda.nes',
          ),
        ],
      );
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('zelda');
      async.elapse(const Duration(seconds: 1));

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Movie', 'Person']);
      expect(vm.gamesPending, isTrue);

      libraries.complete(const [GameLibrary(id: 'g', name: 'Games')]);
      async.flushMicrotasks();

      expect(vm.gamesPending, isFalse);
      expect(vm.gameResults.single.game.id, 'z1');
      vm.dispose();
    });
  });

  test('a slow people search fills in after the other results are up', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie'), ('f1', 'Folder')]);
      final people = peopleFor('alien');
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Movie', 'Folder']);

      people.complete(person('p1'));
      async.flushMicrotasks();

      expect(groupTypes(vm), ['Movie', 'Person', 'Folder']);
      vm.dispose();
    });
  });

  test('people that answer in time come up with the rest at once', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      peopleFor('alien').complete(person('p1'));
      final vm = SearchViewModel(SearchRepository(client), client);
      var updates = 0;
      vm.addListener(() => updates++);

      vm.searchImmediate('alien');
      async.flushMicrotasks();

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Movie', 'Person']);
      async.elapse(const Duration(seconds: 15));
      expect(updates, 2);
      vm.dispose();
    });
  });

  test('with nothing else found the search waits for people', () {
    fakeAsync((async) {
      itemsFor('hanks', []);
      final people = peopleFor('hanks');
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('hanks');
      async.elapse(const Duration(seconds: 3));

      expect(vm.state, SearchState.loading);

      people.complete(person('p1'));
      async.flushMicrotasks();

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Person']);
      vm.dispose();
    });
  });

  test('a people search that never answers is given up on', () {
    fakeAsync((async) {
      itemsFor('hanks', []);
      peopleFor('hanks');
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('hanks');
      async.elapse(const Duration(seconds: 10));

      expect(vm.state, SearchState.ready);
      expect(vm.results, isEmpty);
      vm.dispose();
    });
  });

  test('people that answer late stay out of a newer search', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      final alienPeople = peopleFor('alien');
      itemsFor('aliens', [('m2', 'Movie')]);
      peopleFor('aliens').complete({'Items': []});
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));
      vm.searchImmediate('aliens');
      async.flushMicrotasks();
      alienPeople.complete(person('p1'));
      async.flushMicrotasks();

      expect(groupTypes(vm), ['Movie']);
      expect(vm.results.single.items.single.id, 'm2');
      vm.dispose();
    });
  });

  test('people that answer after the screen closed are dropped', () {
    fakeAsync((async) {
      itemsFor('alien', [('m1', 'Movie')]);
      final people = peopleFor('alien');
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('alien');
      async.elapse(const Duration(seconds: 1));
      vm.dispose();
      people.complete(person('p1'));
      async.flushMicrotasks();

      expect(groupTypes(vm), ['Movie']);
    });
  });

  test('a search that answers after the screen closed is dropped', () {
    fakeAsync((async) {
      itemsFor('hanks', []);
      final people = peopleFor('hanks');
      final vm = SearchViewModel(SearchRepository(client), client);

      vm.searchImmediate('hanks');
      async.elapse(const Duration(seconds: 1));
      vm.dispose();
      people.complete(person('p1'));
      async.flushMicrotasks();

      expect(vm.state, SearchState.loading);
    });
  });

  test('a library scoped search never asks for people', () {
    fakeAsync((async) {
      itemsFor('dune', [('b1', 'Book')]);
      final vm = SearchViewModel(
        SearchRepository(client),
        client,
        scopedParentId: 'books',
      );

      vm.searchImmediate('dune');
      async.flushMicrotasks();

      expect(vm.state, SearchState.ready);
      expect(groupTypes(vm), ['Book', 'AudioBook']);
      verifyNever(
        () => itemsApi.getPersons(
          searchTerm: any(named: 'searchTerm'),
          limit: any(named: 'limit'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
        ),
      );
      vm.dispose();
    });
  });
}
