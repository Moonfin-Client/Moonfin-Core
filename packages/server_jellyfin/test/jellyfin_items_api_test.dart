import 'dart:convert';
import 'dart:typed_data';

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
    expect(request?.path, '/Users/user-1/Items/movie-1');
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

  test('getLatestItems requests /Users/\$userId/Items/Latest when userId is present', () async {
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
    expect(request?.path, '/Users/user-1/Items/Latest');
    expect(request?.queryParameters['IncludeItemTypes'], 'Movie');
  });

  test('getLatestItems falls back to /Items/Latest when userId is empty', () async {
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

  test('subtitle upload posts base64 data to the video', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(Response(requestOptions: options, statusCode: 204));
        }),
      );

    await JellyfinItemsApi(dio, () => 'user-1').uploadSubtitle(
      'movie-1',
      data: Uint8List.fromList(utf8.encode('1\n')),
      language: 'pol',
      format: 'srt',
    );

    expect(request?.method, 'POST');
    expect(request?.path, '/Videos/movie-1/Subtitles');
    final body = request?.data as Map;
    expect(body['Language'], 'pol');
    expect(body['Format'], 'srt');
    expect(body['IsForced'], false);
    expect(body['Data'], base64Encode(utf8.encode('1\n')));
  });

  test('subtitle file fetch asks the stream endpoint for bytes', () async {
    RequestOptions? request;
    final dio = Dio()
      ..interceptors.add(
        _FakeServer((options, handler) {
          request = options;
          handler.resolve(
            Response<List<int>>(
              requestOptions: options,
              statusCode: 200,
              data: utf8.encode('1\n'),
            ),
          );
        }),
      );

    final bytes = await JellyfinItemsApi(dio, () => 'user-1').fetchSubtitleFile(
      'movie-1',
      mediaSourceId: 'source-1',
      streamIndex: 4,
      format: 'srt',
    );

    expect(request?.method, 'GET');
    expect(request?.path, '/Videos/movie-1/source-1/Subtitles/4/0/Stream.srt');
    expect(request?.responseType, ResponseType.bytes);
    expect(bytes, utf8.encode('1\n'));
  });
}
