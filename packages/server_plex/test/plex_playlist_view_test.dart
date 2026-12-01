import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_plex/src/api/plex_apis.dart';
import 'package:server_plex/src/api/plex_items_api.dart';
import 'package:test/test.dart';

const viewId = 'plex-playlists';

(Dio, List<RequestOptions>) fixture(Map<String, dynamic> container) {
  final requests = <RequestOptions>[];
  final dio = Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (o, h) {
          requests.add(o);
          h.resolve(
            Response(requestOptions: o, data: {'MediaContainer': container}),
          );
        },
      ),
    );
  return (dio, requests);
}

void main() {
  test(
    'incompatible item type never queries a virtual playlist library',
    () async {
      final (dio, requests) = fixture({'Metadata': []});
      final result = await PlexItemsApi(
        dio,
      ).getItems(parentId: viewId, includeItemTypes: ['Movie']);
      expect(result['Items'], isEmpty);
      expect(requests, isEmpty);
    },
  );
  test(
    'mixed metadata IDs resolve the virtual view locally without leaking its ID',
    () async {
      final (dio, requests) = fixture({
        'Metadata': [
          {'ratingKey': '7', 'type': 'movie', 'title': 'Fixture'},
        ],
      });
      final result = await PlexItemsApi(dio).getItems(ids: [viewId, '7']);
      expect(
        [for (final item in result['Items'] as List) item['Id']],
        [viewId, '7'],
      );
      expect(requests.map((r) => r.path), ['/library/metadata/7']);
    },
  );
  test(
    'virtual library uses existing playlist paging search and sort without section ID',
    () async {
      final (dio, requests) = fixture({
        'totalSize': 37,
        'Metadata': [
          {
            'ratingKey': '55',
            'type': 'playlist',
            'title': 'Mixed',
            'playlistType': 'video',
          },
        ],
      });
      final result = await PlexItemsApi(dio).getItems(
        parentId: viewId,
        startIndex: 12,
        limit: 6,
        searchTerm: 'Mixed',
        sortBy: 'SortName',
        sortOrder: 'Descending',
      );
      expect(requests.single.path, '/playlists');
      expect(requests.single.queryParameters, {
        'sort': 'titleSort:desc',
        'title': 'Mixed',
        'X-Plex-Container-Start': 12,
        'X-Plex-Container-Size': 6,
      });
      expect(result['TotalRecordCount'], 37);
      expect(result['StartIndex'], 12);
      expect((result['Items'] as List).single['Id'], '55');
    },
  );
  test('playlist library metadata is local and matches discovery', () async {
    final (dio, requests) = fixture({'Directory': []});
    final views = await PlexUserViewsApi(
      dio,
      () async => const UserConfiguration(),
    ).getUserViews();
    final discovery = (views['Items'] as List).singleWhere(
      (v) => v['Id'] == viewId,
    );
    requests.clear();
    expect(await PlexItemsApi(dio).getItem(viewId), discovery);
    expect(requests, isEmpty);
  });
  test(
    'discovers a collision-safe playlist library even with no sections',
    () async {
      final (dio, requests) = fixture({'Directory': []});
      final result = await PlexUserViewsApi(
        dio,
        () async => const UserConfiguration(),
      ).getUserViews();
      final views = (result['Items'] as List).cast<Map>();
      final playlists = views.singleWhere((v) => v['Id'] == viewId);
      expect(playlists, containsPair('CollectionType', 'playlists'));
      expect(playlists, containsPair('Type', 'CollectionFolder'));
      expect(playlists, containsPair('IsFolder', true));
      expect(requests.map((r) => r.path), ['/library/sections']);
    },
  );

  test(
    'playlist view follows existing visibility and ordering preferences',
    () async {
      final (dio, _) = fixture({
        'Directory': [
          {'key': '1', 'title': 'Movies', 'type': 'movie'},
        ],
      });
      var config = const UserConfiguration(orderedViews: [viewId, 'section-1']);
      final api = PlexUserViewsApi(dio, () async => config);
      List<Object?> ids(Map<String, dynamic> r) => [
        for (final v in r['Items'] as List) v['Id'],
      ];
      expect(ids(await api.getUserViews()), [viewId, 'section-1', 'livetv']);
      config = const UserConfiguration(myMediaExcludes: [viewId]);
      expect(ids(await api.getUserViews()), ['section-1', 'livetv']);
      expect(
        ids(await api.getUserViews(includeHidden: true)),
        contains(viewId),
      );
    },
  );
  test(
    'virtual ID does not collide with a section key or leak mutable metadata',
    () async {
      final (dio, _) = fixture({
        'Directory': [
          {'key': viewId, 'title': 'Fixture', 'type': 'movie'},
        ],
      });
      final result = await PlexUserViewsApi(
        dio,
        () async => const UserConfiguration(),
      ).getUserViews();
      expect(
        [for (final v in result['Items'] as List) v['Id']],
        ['section-$viewId', viewId, 'livetv'],
      );
      final api = PlexItemsApi(dio);
      (await api.getItem(viewId))['Name'] = 'changed';
      expect((await api.getItem(viewId))['Name'], 'Playlists');
    },
  );
  test(
    'empty playlist library stays empty without a metadata fallback',
    () async {
      final (dio, requests) = fixture({'Metadata': [], 'totalSize': 0});
      final r = await PlexItemsApi(
        dio,
      ).getItems(parentId: viewId, includeItemTypes: ['Playlist']);
      expect(r['Items'], isEmpty);
      expect(r['TotalRecordCount'], 0);
      expect(requests.single.path, '/playlists');
    },
  );
  test(
    'permission failures stay failures instead of a successful empty library',
    () async {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (o, h) {
              requests.add(o);
              h.reject(
                DioException(
                  requestOptions: o,
                  type: DioExceptionType.badResponse,
                  response: Response(requestOptions: o, statusCode: 403),
                ),
              );
            },
          ),
        );
      await expectLater(
        PlexItemsApi(dio).getItems(parentId: viewId),
        throwsA(
          isA<DioException>().having(
            (e) => e.response?.statusCode,
            'status',
            403,
          ),
        ),
      );
      expect(requests.single.path, '/playlists');
    },
  );
  test('discovery failures are not hidden by a synthetic view', () async {
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) => h.reject(DioException(requestOptions: o)),
        ),
      );
    await expectLater(
      PlexUserViewsApi(
        dio,
        () async => const UserConfiguration(),
      ).getUserViews(),
      throwsA(isA<DioException>()),
    );
  });
  test(
    'playlist lists and visibility stay on their own account clients',
    () async {
      final (a, ra) = fixture({
        'Metadata': [
          {'ratingKey': '11', 'type': 'playlist', 'title': 'A'},
        ],
      });
      final (b, rb) = fixture({
        'Metadata': [
          {'ratingKey': '22', 'type': 'playlist', 'title': 'B'},
        ],
      });
      final aa = PlexItemsApi(a);
      final bb = PlexItemsApi(b);
      expect(
        ((await aa.getItems(parentId: viewId))['Items'] as List).single['Id'],
        '11',
      );
      expect(
        ((await bb.getItems(parentId: viewId))['Items'] as List).single['Id'],
        '22',
      );
      expect(ra.single.path, '/playlists');
      expect(rb.single.path, '/playlists');
      final hidden = await PlexUserViewsApi(
        a,
        () async => const UserConfiguration(myMediaExcludes: [viewId]),
      ).getUserViews();
      final shown = await PlexUserViewsApi(
        b,
        () async => const UserConfiguration(),
      ).getUserViews();
      expect([
        for (final v in hidden['Items'] as List) v['Id'],
      ], isNot(contains(viewId)));
      expect([
        for (final v in shown['Items'] as List) v['Id'],
      ], contains(viewId));
    },
  );
}
