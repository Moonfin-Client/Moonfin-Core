import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _AuthStore extends Mock implements AuthenticationStore {}

class _Credentials extends Mock implements CredentialStore {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _Session extends Mock implements SessionRepository {}

class _Client extends Mock implements MediaServerClient {}

class _Views extends Mock implements UserViewsApi {}

class _Users extends Mock implements UsersApi {}

class _Items extends Mock implements ItemsApi {}

Map<String, dynamic> _movie(String id, String tmdb, {bool played = false}) => {
  'Id': id,
  'Name': 'Movie $id',
  'Type': 'Movie',
  'ProviderIds': {'Tmdb': tmdb},
  'UserData': {'Played': played},
};

/// Only answers a request for the played movies with their provider
/// ids and watched state, so a wrong watch-history query gets nothing.
Future<Map<String, dynamic>> _playedLookup(_Items items, {int? start}) =>
    items.getItems(
      recursive: true,
      includeItemTypes: any(named: 'includeItemTypes', that: equals(['Movie'])),
      filters: any(named: 'filters', that: equals(['IsPlayed'])),
      fields: any(named: 'fields', that: contains('ProviderIds')),
      sortBy: any(named: 'sortBy'),
      startIndex: start ?? any(named: 'startIndex'),
      limit: any(named: 'limit'),
      enableUserData: true,
      enableImageTypes: any(named: 'enableImageTypes'),
      imageTypeLimit: any(named: 'imageTypeLimit'),
      enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
    );

Map<String, dynamic> _show(String id, String tvdb, {bool played = false}) => {
  'Id': id,
  'Name': 'Show $id',
  'Type': 'Series',
  'ProviderIds': {'Tvdb': tvdb},
  'UserData': {'Played': played},
};

/// Any items query at all, so a check that none was sent can't miss one that
/// asked for the wrong thing.
Future<Map<String, dynamic>> _anyItemsQuery(_Items items) => items.getItems(
  recursive: any(named: 'recursive'),
  includeItemTypes: any(named: 'includeItemTypes'),
  filters: any(named: 'filters'),
  fields: any(named: 'fields'),
  sortBy: any(named: 'sortBy'),
  startIndex: any(named: 'startIndex'),
  limit: any(named: 'limit'),
  enableUserData: any(named: 'enableUserData'),
  enableImageTypes: any(named: 'enableImageTypes'),
  imageTypeLimit: any(named: 'imageTypeLimit'),
  enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
);

void main() {
  late UserPreferences prefs;
  late _Items fooItems;
  late _Items barItems;
  late MultiServerRepository repository;

  setUpAll(() => registerFallbackValue(<String>[]));

  Server server(String id, ServerType type) => Server(
    id: id,
    name: id,
    address: 'http://$id',
    version: '10.11.0',
    serverType: type,
    dateAdded: DateTime(2026),
  );

  PrivateUser user(String serverId) => PrivateUser(
    id: 'john-$serverId',
    name: 'John',
    serverId: serverId,
    accessToken: 'token-$serverId',
    lastUsed: DateTime(2026),
  );

  _Items clientFor(
    _ClientFactory factory,
    String id,
    ServerType type,
    List<Map<String, dynamic>> latest,
  ) {
    final client = _Client();
    final views = _Views();
    final users = _Users();
    final items = _Items();
    when(() => client.userViewsApi).thenReturn(views);
    when(() => client.usersApi).thenReturn(users);
    when(() => client.itemsApi).thenReturn(items);
    when(() => views.getUserViews(includeHidden: true)).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': '$id-movies', 'Name': 'Movies', 'CollectionType': 'movies'},
        ],
      },
    );
    when(users.getUserConfiguration)
        .thenAnswer((_) async => const UserConfiguration());
    when(
      () => items.getLatestItems(
        parentId: '$id-movies',
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
        enableImageTypes: any(named: 'enableImageTypes'),
        imageTypeLimit: any(named: 'imageTypeLimit'),
      ),
    ).thenAnswer((_) async => {'Items': latest});
    when(
      () => factory.getClient(
        serverId: id,
        serverType: type,
        baseUrl: 'http://$id',
      ),
    ).thenReturn(client);
    return items;
  }

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    await prefs.set(UserPreferences.hideWatchedInRecentRows, true);

    final auth = _AuthStore();
    final credentials = _Credentials();
    final session = _Session();
    final factory = _ClientFactory();
    when(auth.getServers).thenReturn([
      server('foo', ServerType.jellyfin),
      server('bar', ServerType.emby),
    ]);
    for (final id in ['foo', 'bar']) {
      when(() => auth.getUsers(id)).thenReturn([user(id)]);
      when(() => auth.getUser(id, 'john-$id')).thenReturn(user(id));
      when(() => credentials.getToken(id)).thenAnswer((_) async => null);
    }
    when(() => session.accountSelectionGeneration).thenReturn(0);
    when(() => session.activeServerId).thenReturn('foo');
    when(() => session.activeUserId).thenReturn('john-foo');

    fooItems = clientFor(factory, 'foo', ServerType.jellyfin, [
      _movie('f1', '300'),
    ]);
    // b1 was watched on foo, the signed-in server, which bar can't know.
    barItems = clientFor(factory, 'bar', ServerType.emby, [
      _movie('b1', '100'),
      _movie('b2', '200'),
    ]);
    when(() => _playedLookup(fooItems)).thenAnswer(
      (_) async => {
        'Items': [_movie('f0', '100', played: true)],
        'TotalRecordCount': 1,
      },
    );
    repository = MultiServerRepository(auth, credentials, factory, session);
  });

  tearDown(() => GetIt.instance.reset());

  Map<String, List<String>> idsByRow(List<HomeRow> rows) => {
    for (final row in rows) row.id: [for (final item in row.items) item.id],
  };

  test(
    'a title watched on the signed-in server leaves the other server’s row',
    () async {
      final rows = await repository.getAggregatedLatestMediaRows();

      expect(idsByRow(rows), {
        'latest_foo_foo-movies': ['f1'],
        'latest_bar_bar-movies': ['b2'],
      });
      verify(() => _playedLookup(fooItems)).called(1);
      verifyNever(() => _anyItemsQuery(barItems));
    },
  );

  test('another server’s copy is found by its provider ids', () async {
    Future<Map<String, dynamic>> search(_Items items) => items.getItems(
      searchTerm: 'Movie f1',
      includeItemTypes: any(named: 'includeItemTypes', that: equals(['Movie'])),
      limit: any(named: 'limit'),
      recursive: true,
      fields: any(named: 'fields'),
      enableTotalRecordCount: false,
    );
    when(() => search(barItems)).thenAnswer(
      (_) async => {
        'Items': [_movie('b1', '300'), _movie('b2', '200')],
      },
    );
    final mine = AggregatedItem(
      id: 'f1',
      serverId: 'foo',
      rawData: _movie('f1', '300'),
    );

    final copies = await repository.findCopiesOf(mine);

    expect([for (final copy in copies) '${copy.serverId}/${copy.id}'], [
      'foo/f1',
      'bar/b1',
    ]);
    verifyNever(() => search(fooItems));
  });

  test('it leaves the merged row too', () async {
    await prefs.set(UserPreferences.mergeRecentRowsByType, true);

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(
      rows.single.items.map((item) => item.id),
      unorderedEquals(['f1', 'b2']),
    );
  });

  test('nothing is asked or left out while watched titles show', () async {
    await prefs.set(UserPreferences.hideWatchedInRecentRows, false);

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b1', 'b2']);
    verifyNever(() => _anyItemsQuery(fooItems));
  });

  test('a played list the server did not filter hides nothing', () async {
    when(() => _playedLookup(fooItems)).thenAnswer(
      (_) async => {
        'Items': [_movie('f0', '100')],
        'TotalRecordCount': 1,
      },
    );

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b1', 'b2']);
  });

  test('a failed played list hides nothing', () async {
    when(() => _playedLookup(fooItems)).thenThrow(StateError('offline'));

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b1', 'b2']);
  });

  void barLatest(List<Map<String, dynamic>> latest) => when(
    () => barItems.getLatestItems(
      parentId: 'bar-movies',
      limit: any(named: 'limit'),
      fields: any(named: 'fields'),
      enableImageTypes: any(named: 'enableImageTypes'),
      imageTypeLimit: any(named: 'imageTypeLimit'),
    ),
  ).thenAnswer((_) async => {'Items': latest});

  test('two servers giving different titles one id both stay merged', () async {
    await prefs.set(UserPreferences.mergeRecentRowsByType, true);
    barLatest([_movie('f1', '500')]);

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(
      rows.single.items.map((item) => '${item.serverId}/${item.id}'),
      unorderedEquals(['foo/f1', 'bar/f1']),
    );
  });

  test('a next page holding only titles watched here ends the row', () async {
    // A full first page, then only a title watched on foo behind it.
    barLatest([
      for (var i = 2; i <= 16; i++) _movie('b$i', '${200 + i}'),
      _movie('b1', '100'),
    ]);
    final first = (await repository.getAggregatedLatestMediaRows()).firstWhere(
      (row) => row.id == 'latest_bar_bar-movies',
    );
    expect(first.items, hasLength(15));
    expect(first.hasMore, isTrue);

    final (items, total) = await repository.loadMore(row: first);

    expect(items, hasLength(15));
    expect(total, 15);
  });

  test('a show watched on the signed-in server stays on the others', () async {
    // Its played state only covers the episodes the signed-in server holds.
    when(() => _playedLookup(fooItems)).thenAnswer(
      (_) async => {
        'Items': [_show('f5', '700', played: true)],
        'TotalRecordCount': 1,
      },
    );
    barLatest([_show('b5', '700'), _movie('b2', '200')]);

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b5', 'b2']);
  });

  test('a slow watch history holds the rows only a few seconds', () {
    fakeAsync((async) {
      // A full first page, holding b1, then a page that never comes.
      when(() => _playedLookup(fooItems, start: 0)).thenAnswer(
        (_) async => {
          'Items': [
            _movie('f0', '100', played: true),
            for (var i = 1; i < 1000; i++)
              _movie('p$i', '${5000 + i}', played: true),
          ],
          'TotalRecordCount': 2000,
        },
      );
      when(() => _playedLookup(fooItems, start: 1000))
          .thenAnswer((_) => Completer<Map<String, dynamic>>().future);

      List<HomeRow>? rows;
      repository.getAggregatedLatestMediaRows().then((value) => rows = value);
      async.elapse(const Duration(seconds: 4));
      expect(rows, isNull);
      async.elapse(const Duration(seconds: 2));

      // What was read by then is left out all the same.
      expect(idsByRow(rows!)['latest_bar_bar-movies'], ['b2']);
      async.elapse(const Duration(seconds: 30));
    });
  });

  test('a server sending shorter pages is read to its total', () async {
    // Fewer titles than asked for each time, so b1 comes on the second page.
    when(() => _playedLookup(fooItems, start: 0)).thenAnswer(
      (_) async => {
        'Items': [_movie('f9', '900', played: true)],
        'TotalRecordCount': 2,
      },
    );
    when(() => _playedLookup(fooItems, start: 1)).thenAnswer(
      (_) async => {
        'Items': [_movie('f0', '100', played: true)],
        'TotalRecordCount': 2,
      },
    );

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b2']);
  });

  test('a later page failing keeps what the pages before it read', () async {
    when(() => _playedLookup(fooItems, start: 0)).thenAnswer(
      (_) async => {
        'Items': [
          _movie('f0', '100', played: true),
          for (var i = 1; i < 1000; i++)
            _movie('p$i', '${5000 + i}', played: true),
        ],
        'TotalRecordCount': 2000,
      },
    );
    when(() => _playedLookup(fooItems, start: 1000))
        .thenThrow(StateError('offline'));

    final rows = await repository.getAggregatedLatestMediaRows();

    expect(idsByRow(rows)['latest_bar_bar-movies'], ['b2']);
  });

  test(
    'watched copies do not crowd older movies out of the merged row',
    () async {
      await prefs.set(UserPreferences.mergeRecentRowsByType, true);
      // Bar's newest hundred were all watched on foo, and f1 is older.
      when(() => _playedLookup(fooItems)).thenAnswer(
        (_) async => {
          'Items': [
            for (var i = 0; i < 100; i++)
              _movie('w$i', '${7000 + i}', played: true),
          ],
          'TotalRecordCount': 100,
        },
      );
      barLatest([
        for (var i = 0; i < 100; i++)
          {
            ..._movie('c$i', '${7000 + i}'),
            'DateCreated': '2026-11-02T00:00:00Z',
          },
      ]);

      final rows = await repository.getAggregatedLatestMediaRows();

      expect(rows.single.items.map((item) => item.id), ['f1']);
    },
  );
}
