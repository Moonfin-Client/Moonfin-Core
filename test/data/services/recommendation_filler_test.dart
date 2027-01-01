// The filler tops up a thin candidate pool and stops after a fixed number of
// extras, so asking for more than it can add must not cost a fetch.
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/data/services/library_scope_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockViewsRepository extends Mock implements UserViewsRepository {}

class _RecordingItemsApi extends Fake implements ItemsApi {
  final List<Map<Symbol, dynamic>> calls = [];
  List<Map<String, dynamic>> pool = const [];
  // The server's count of matches. Unset, it is the page's length, which is
  // what Jellyfin sends for a search that isn't asked to count.
  int? total;
  Set<String> failingLibraries = const {};

  @override
  dynamic noSuchMethod(Invocation invocation) {
    calls.add(invocation.namedArguments);
    if (failingLibraries.contains(invocation.namedArguments[#parentId])) {
      return Future<Map<String, dynamic>>.error(
        DioException(requestOptions: RequestOptions(path: '/Items')),
      );
    }
    return Future.value(<String, dynamic>{
      'Items': pool,
      'TotalRecordCount': total ?? pool.length,
    });
  }

  bool get searchedGenres =>
      calls.any((c) => c[#genres] != null && c[#sortBy] == null);

  bool get fetchedFiller =>
      calls.any((c) => c[#sortBy] == 'ProductionYear,SortName');
}

List<Map<String, dynamic>> _pool(int count) => [
      for (var i = 0; i < count; i++)
        <String, dynamic>{
          'Id': 'cand$i',
          'Name': 'Candidate $i',
          'Genres': ['Action'],
        },
    ];

final _seed = AggregatedItem(
  id: 'seed',
  serverId: 'srv',
  rawData: const {
    'Id': 'seed',
    'Name': 'Seed',
    'Type': 'Movie',
    'Genres': ['Action'],
  },
);

void main() {
  late _RecordingItemsApi api;
  late RowDataSource dataSource;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    RowDataSource.clearRecommendationCache();
    api = _RecordingItemsApi();
    final client = _MockClient();
    when(() => client.itemsApi).thenReturn(api);
    dataSource = RowDataSource(client);
  });

  test("a home row over fetching does not pay for filler it can't use", () async {
    api.pool = _pool(40);

    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 100,
      includeWatched: true,
    );

    expect(api.fetchedFiller, isFalse);
  });

  test('a thin pool still gets topped up', () async {
    // The genre search came back full, so there may be more to find, but
    // every candidate it found is watched and filtered out.
    api.pool = [
      for (final item in _pool(40))
        {
          ...item,
          'UserData': {'Played': true},
        },
    ];

    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 20,
      includeWatched: false,
    );

    expect(api.fetchedFiller, isTrue);
  });

  // The filler searches the same genres again, so after a genre search that
  // came back short it can only find films already in the pool, and the item
  // page's similar row waited one more round trip for it.
  test('a genre search that found every match is not searched again',
      () async {
    api.pool = _pool(5);

    final row = await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 20,
      includeWatched: true,
    );

    expect(api.searchedGenres, isTrue);
    expect(
      row.map((item) => item.id),
      unorderedEquals(['cand0', 'cand1', 'cand2', 'cand3', 'cand4']),
    );
    expect(api.fetchedFiller, isFalse);
  });

  // The genre pool comes from the cache on the next visit, which can't tell
  // that it was complete, so the filler's answer has to be kept for it.
  test('opening the same page again does not search again either', () async {
    api.pool = _pool(5);

    for (var visit = 0; visit < 2; visit++) {
      await dataSource.getRecommendations(
        serverId: 'srv',
        baseItem: _seed,
        isLocal: true,
        limit: 20,
        includeWatched: true,
      );
    }

    expect(api.fetchedFiller, isFalse);
  });

  // The recommendation cache holds 64 entries, so a complete genre search is
  // kept as the filler's answer only when the filler was needed, as the
  // filler's own answer was before.
  test('a build that needed no filler keeps no filler answer', () async {
    api.pool = _pool(25);

    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 20,
      includeWatched: true,
    );
    // A row asking for more than the cached pool holds needs the filler, and
    // nothing tells it the cached pool was complete.
    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 30,
      includeWatched: true,
    );

    expect(api.fetchedFiller, isTrue);
  });

  // Plex's API documentation lets a page hold fewer items than asked for
  // while its total counts more, so a short page alone doesn't show that
  // every match was found.
  test('a short page whose total says more match is still topped up',
      () async {
    api.pool = _pool(5);
    api.total = 10;

    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 20,
      includeWatched: true,
    );

    expect(api.fetchedFiller, isTrue);
  });

  // A library that fails is left out of the answers, so the short page of
  // the library that answered doesn't show that every match was found.
  test('a library that fails to answer still gets topped up', () async {
    final views = _MockViewsRepository();
    when(views.getMyMediaExcludes).thenAnswer((_) async => {'hidden'});
    when(views.getUserViews).thenAnswer(
      (_) async => [
        for (final id in ['hidden', 'films', 'more-films'])
          AggregatedLibrary(
            id: id,
            name: id,
            collectionType: 'movies',
            serverId: 'srv',
          ),
      ],
    );
    final client = _MockClient();
    when(() => client.itemsApi).thenReturn(api);
    GetIt.instance.registerSingleton<LibraryScopeService>(
      LibraryScopeService(client, views),
    );
    api.pool = _pool(5);
    api.failingLibraries = {'more-films'};

    await dataSource.getRecommendations(
      serverId: 'srv',
      baseItem: _seed,
      isLocal: true,
      limit: 20,
      includeWatched: true,
    );

    expect(
      {
        for (final call in api.calls)
          if (call[#genres] != null && call[#sortBy] == null) call[#parentId],
      },
      {'films', 'more-films'},
    );
    expect(api.fetchedFiller, isTrue);
  });
}
