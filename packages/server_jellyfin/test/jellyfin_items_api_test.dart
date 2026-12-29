import 'package:dio/dio.dart';
import 'package:server_jellyfin/src/api/jellyfin_items_api.dart';
import 'package:test/test.dart';

class _FakeServer extends Interceptor {
  _FakeServer(this.handle);

  final void Function(RequestOptions options, RequestInterceptorHandler handler)
  handle;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) =>
      handle(options, handler);
}

void main() {
  test('item details request UserData', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getItem('movie-1');

    expect(request?.method, 'GET');
    expect(request?.path, '/Items/movie-1');
    expect(request?.queryParameters['UserId'], 'user-1');
    expect(request?.queryParameters['Fields'], contains('UserData'));
  });

  test('resume items page through StartIndex', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getResumeItems(startIndex: 30, limit: 15);

    expect(request?.path, '/UserItems/Resume');
    expect(request?.queryParameters['StartIndex'], 30);
    expect(request?.queryParameters['Limit'], 15);
  });

  test('resume items send MediaTypes instead of a type list', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getResumeItems(mediaTypes: 'Video', limit: 12);

    expect(request?.path, '/UserItems/Resume');
    expect(request?.queryParameters['MediaTypes'], 'Video');
    expect(request?.queryParameters.containsKey('IncludeItemTypes'), isFalse);
  });

  test('next up pages through StartIndex', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getNextUp(startIndex: 15);

    expect(request?.path, '/Shows/NextUp');
    expect(request?.queryParameters['StartIndex'], 15);
  });

  test('an unpaged request sends no StartIndex', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getResumeItems(limit: 15);

    expect(request?.queryParameters.containsKey('StartIndex'), isFalse);
  });

  test('seasons ask for the child count', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getSeasons('series-1', fields: 'ChildCount');

    expect(request?.path, '/Shows/series-1/Seasons');
    expect(request?.queryParameters['Fields'], 'ChildCount');
    expect(request?.queryParameters['UserId'], 'user-1');
  });

  test('seasons send no Fields when none are asked for', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getSeasons('series-1');

    expect(request?.queryParameters.containsKey('Fields'), isFalse);
    expect(request?.queryParameters['UserId'], 'user-1');
  });

  test('collection removal deletes with the joined Ids param', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).removeFromCollection('boxset-1', ['a', 'b']);

    expect(request?.method, 'DELETE');
    expect(request?.path, '/Collections/boxset-1/Items');
    expect(request?.queryParameters['Ids'], 'a,b');
  });

  test('getLatestItems passes the user as a query parameter', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <dynamic>[]),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getLatestItems(includeItemTypes: ['Movie']);

    expect(request?.method, 'GET');
    expect(request?.path, '/Items/Latest');
    expect(request?.queryParameters['UserId'], 'user-1');
    expect(request?.queryParameters['IncludeItemTypes'], 'Movie');
  });

  test('getLatestItems sends no UserId when userId is empty', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <dynamic>[]),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => '',
    ).getLatestItems(includeItemTypes: ['Movie']);

    expect(request?.method, 'GET');
    expect(request?.path, '/Items/Latest');
    expect(request?.queryParameters.containsKey('UserId'), isFalse);
  });

  test('items go to /Items with the user and language filters', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getItems(
      parentId: 'lib-1',
      audioLanguages: ['jpn', 'eng'],
      subtitleLanguages: ['eng'],
    );

    expect(request?.path, '/Items');
    expect(request?.queryParameters['UserId'], 'user-1');
    expect(request?.queryParameters['AudioLanguages'], 'jpn,eng');
    expect(request?.queryParameters['SubtitleLanguages'], 'eng');
  });

  test('a server-wide items query sends no UserId', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').getItems(serverWide: true);

    expect(request?.path, '/Items');
    expect(request?.queryParameters.containsKey('UserId'), isFalse);
  });

  // Issue #2388: with grouping into collections on, a movie in a collection
  // came back as the collection, which the media bar skips.
  test('recently released asks for titles, not their collections', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getRecentlyReleasedItems(includeItemTypes: ['Movie']);

    expect(request?.queryParameters['CollapseBoxSetItems'], isFalse);
  });

  test('a new playlist is made private', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(requestOptions: options, data: <String, dynamic>{}),
          );
        }),
      );

    await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).createPlaylist(name: 'Mix', itemIds: ['a']);

    expect(request?.path, '/Playlists');
    expect(request?.data, {
      'Name': 'Mix',
      'Ids': ['a'],
      'IsPublic': false,
    });
  });

  test('item collections come from the server in one request', () async {
    final requests = <RequestOptions>[];
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          requests.add(options);
          handler.resolve(
            Response(
              requestOptions: options,
              data: <String, dynamic>{
                'Items': [
                  {'Id': 'set-1', 'Name': 'Alien Collection', 'Type': 'BoxSet'},
                ],
                'TotalRecordCount': 1,
              },
            ),
          );
        }),
      );

    final collections = await JellyfinItemsApi(
      dio,
      () => 'user-1',
    ).getItemCollections('movie-1', fields: 'ProviderIds');

    expect(requests.single.path, '/Items/movie-1/Collections');
    expect(requests.single.queryParameters['UserId'], 'user-1');
    expect(requests.single.queryParameters['Fields'], 'ProviderIds');
    expect(collections, [
      {'Id': 'set-1', 'Name': 'Alien Collection', 'Type': 'BoxSet'},
    ]);
  });

  test('a server that answers 404 returns null each time', () async {
    var calls = 0;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          calls++;
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response(requestOptions: options, statusCode: 404),
              type: DioExceptionType.badResponse,
            ),
          );
        }),
      );
    final api = JellyfinItemsApi(dio, () => 'user-1');

    expect(await api.getItemCollections('movie-1'), isNull);
    expect(await api.getItemCollections('movie-2'), isNull);
    expect(calls, 2);
  });

  test('a server error from item collections is thrown, not scanned', () async {
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          handler.reject(
            DioException(
              requestOptions: options,
              response: Response(requestOptions: options, statusCode: 503),
              type: DioExceptionType.badResponse,
            ),
          );
        }),
      );

    await expectLater(
      JellyfinItemsApi(dio, () => 'user-1').getItemCollections('movie-1'),
      throwsA(isA<DioException>()),
    );
  });

  test('an unexpected item collections response returns null', () async {
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          handler.resolve(
            Response(
              requestOptions: options,
              data: <String, dynamic>{'Items': 'oops'},
            ),
          );
        }),
      );

    expect(
      await JellyfinItemsApi(dio, () => 'user-1').getItemCollections('movie-1'),
      isNull,
    );
  });

  group('long id lists', () {
    late List<RequestOptions> sent;
    late JellyfinItemsApi api;

    List<String> ids(int count) => [for (var i = 0; i < count; i++) 'i$i'];
    List<String> idsOf(RequestOptions request) =>
        (request.queryParameters['Ids'] as String).split(',');

    setUp(() {
      sent = [];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            sent.add(options);
            handler.resolve(
              Response(requestOptions: options, data: const {'Id': 'new-1'}),
            );
          }),
        );
      api = JellyfinItemsApi(dio, () => 'user-1');
    });

    test('a hundred go to a playlist or collection in one request', () async {
      await api.addToPlaylist('p1', ids(100));
      await api.addToCollection('c1', ids(100));

      expect(sent.map((r) => r.path), [
        '/Playlists/p1/Items',
        '/Collections/c1/Items',
      ]);
      expect(sent.map(idsOf), everyElement(ids(100)));
    });

    test('more go to a playlist a hundred at a time and in order', () async {
      await api.addToPlaylist('p1', ids(201));

      expect(sent.map((r) => r.path).toSet(), {'/Playlists/p1/Items'});
      expect(sent.map((r) => idsOf(r).length), [100, 100, 1]);
      expect(sent.expand(idsOf), ids(201));
    });

    test('more go to the same collection a hundred at a time', () async {
      await api.addToCollection('c1', ids(150));

      expect(sent.map((r) => r.path).toSet(), {'/Collections/c1/Items'});
      expect(sent.map((r) => idsOf(r).length), [100, 50]);
      expect(sent.expand(idsOf), ids(150));
    });
  });

  test('trickplay is asked for on its own for the item being played', () async {
    RequestOptions? request;
    const trickplay = <String, dynamic>{
      'source-1': {
        '320': {'Width': 320, 'Height': 180},
      },
      'source-2': {
        '320': {'Width': 320, 'Height': 134},
      },
    };
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response(
              requestOptions: options,
              data: <String, dynamic>{
                'Items': [
                  <String, dynamic>{'Id': 'movie-1', 'Trickplay': trickplay},
                ],
              },
            ),
          );
        }),
      );

    final api = JellyfinItemsApi(dio, () => 'user-1');
    final manifest = await api.getTrickplayManifest(
      'movie-1',
      mediaSourceId: 'source-1',
    );

    expect(request?.path, '/Items');
    expect(request?.queryParameters['UserId'], 'user-1');
    expect(request?.queryParameters['Ids'], 'movie-1');
    expect(request?.queryParameters['Fields'], 'Trickplay');
    expect(manifest, {'source-1': trickplay['source-1']});
    // A version without previews doesn't get another version's.
    expect(
      await api.getTrickplayManifest('movie-1', mediaSourceId: 'source-3'),
      isNull,
    );
  });

  test('an item the server no longer lists has no trickplay', () async {
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          handler.resolve(
            Response(
              requestOptions: options,
              data: <String, dynamic>{'Items': <dynamic>[]},
            ),
          );
        }),
      );

    expect(
      await JellyfinItemsApi(
        dio,
        () => 'user-1',
      ).getTrickplayManifest('movie-1', mediaSourceId: 'source-1'),
      isNull,
    );
  });
}
