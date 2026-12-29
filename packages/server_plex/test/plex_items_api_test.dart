import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart'
    show ImageType, MetadataRefreshMode, UserConfiguration, UserPolicy;
import 'package:server_plex/src/api/plex_admin_items_api.dart';
import 'package:server_plex/src/api/plex_apis.dart';
import 'package:server_plex/src/api/plex_items_api.dart';
import 'package:server_plex/src/api/plex_trickplay_api.dart';
import 'package:server_plex/src/plex_item_mapper.dart' show plexSectionPrefix;
import 'package:test/test.dart';

class _FakeServer extends Interceptor {
  _FakeServer(this.handle);

  final void Function(RequestOptions options, RequestInterceptorHandler handler)
  handle;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) =>
      handle(options, handler);
}

(Dio, List<RequestOptions>) _recordingDio(Map<String, dynamic> container) {
  final requests = <RequestOptions>[];
  final dio = Dio()
    ..interceptors.add(
      _FakeServer((options, handler) {
        requests.add(options);
        handler.resolve(
          Response(
            requestOptions: options,
            data: {'MediaContainer': container},
          ),
        );
      }),
    );
  return (dio, requests);
}

Map<String, dynamic> _episode(String key, String title, [String? aired]) => {
  'ratingKey': key,
  'type': 'episode',
  'title': title,
  'originallyAvailableAt': ?aired,
};

void main() {
  test(
    'a library page asks Plex for the type, sort, filter and window',
    () async {
      final (dio, requests) = _recordingDio({
        'totalSize': 572,
        'Metadata': [
          {'ratingKey': '1', 'type': 'movie', 'title': 'Zootopia 2'},
        ],
      });

      final result = await PlexItemsApi(dio).getItems(
        parentId: 'section-1',
        includeItemTypes: ['Movie'],
        sortBy: 'SortName,ProductionYear',
        sortOrder: 'Descending',
        filters: ['IsUnplayed'],
        recursive: true,
        startIndex: 75,
        limit: 48,
      );

      final request = requests.single;
      expect(request.path, '/library/sections/1/all');
      expect(request.queryParameters, {
        'type': '1',
        'sort': 'titleSort:desc,year:desc',
        'unwatched': '1',
        'X-Plex-Container-Start': 75,
        'X-Plex-Container-Size': 48,
      });
      expect(result['TotalRecordCount'], 572);
      expect(result['StartIndex'], 75);
      expect((result['Items'] as List).single['Name'], 'Zootopia 2');
    },
  );

  group('grouping items into collections', () {
    const listing = {
      'totalSize': 140,
      'Metadata': [
        {'ratingKey': '9001', 'index': 501, 'type': 'collection'},
        {'ratingKey': '9002', 'index': 502, 'type': 'collection'},
      ],
    };

    Future<Map<String, dynamic>> browse(
      PlexItemsApi api, {
      String parentId = 'section-1',
      List<String> types = const ['Movie', 'BoxSet'],
      bool collapse = true,
      int startIndex = 0,
      List<String>? filters,
      List<String>? genreIds,
      String? searchTerm,
      bool? isFavorite,
      DateTime? minPremiereDate,
    }) => api.getItems(
      parentId: parentId,
      includeItemTypes: types,
      collapseBoxSetItems: collapse,
      sortBy: 'SortName',
      recursive: true,
      startIndex: startIndex,
      limit: 48,
      filters: filters,
      genreIds: genreIds,
      searchTerm: searchTerm,
      isFavorite: isFavorite,
      minPremiereDate: minPremiereDate,
    );

    test('a library leaves out the titles in its collections', () async {
      for (final (type, number) in [('Movie', 1), ('Series', 2)]) {
        final (dio, requests) = _recordingDio(listing);

        final result = await browse(PlexItemsApi(dio), types: [type, 'BoxSet']);

        expect(requests, hasLength(2));
        expect(requests.first.path, '/library/sections/1/all');
        expect(requests.first.queryParameters, {'type': 18});
        expect(requests.last.path, '/library/sections/1/all');
        expect(requests.last.queryParameters, {
          'type': '$number,18',
          'sort': 'titleSort',
          'collection!': '501,502',
          'X-Plex-Container-Start': 0,
          'X-Plex-Container-Size': 48,
        });
        expect(result['TotalRecordCount'], 140);
      }
    });

    test('an ungrouped, filtered or searched library stays whole', () async {
      final (dio, requests) = _recordingDio(listing);
      final api = PlexItemsApi(dio);

      await browse(api, collapse: false);
      expect(requests.single.queryParameters, {
        'type': '1,18',
        'sort': 'titleSort',
        'X-Plex-Container-Start': 0,
        'X-Plex-Container-Size': 48,
      });
      await browse(api, types: ['Movie']);
      await browse(api, filters: ['IsUnplayed']);
      await browse(api, genreIds: ['genre-7']);
      await browse(api, searchTerm: 'har');
      await browse(api, isFavorite: true);
      await browse(api, minPremiereDate: DateTime.utc(2026, 10, 4));

      expect(requests, hasLength(7));
      expect(
        requests.any((r) => r.queryParameters.containsKey('collection!')),
        isFalse,
      );
    });

    test('no collections add no filter, and too many name the first', () async {
      for (final (count, named) in [(0, null), (801, 800)]) {
        final (dio, requests) = _recordingDio({
          'Metadata': [
            for (var i = 0; i < count; i++) {'index': i, 'type': 'collection'},
          ],
        });

        await browse(PlexItemsApi(dio));

        final filter = requests.last.queryParameters['collection!'] as String?;
        expect(filter?.split(',').length, named);
      }
    });

    test('later pages reuse the collections until the list restarts', () async {
      final (dio, requests) = _recordingDio(listing);
      final api = PlexItemsApi(dio);

      await browse(api);
      await browse(api, parentId: 'section-2');
      await browse(api, startIndex: 48);
      await browse(api, parentId: 'section-2', startIndex: 48);
      expect(requests, hasLength(6));
      expect(requests.last.queryParameters['collection!'], '501,502');

      await browse(api);
      expect(requests, hasLength(8));
    });

    test('a failed lookup fails the list and is asked again', () async {
      var down = true;
      final dio = Dio()
        ..interceptors.add(
          _FakeServer(
            (options, handler) => down
                ? handler.reject(DioException(requestOptions: options))
                : handler.resolve(
                    Response(
                      requestOptions: options,
                      data: {'MediaContainer': listing},
                    ),
                  ),
          ),
        );
      final api = PlexItemsApi(dio);

      await expectLater(browse(api), throwsA(isA<DioException>()));
      down = false;
      expect((await browse(api))['Items'], hasLength(2));
    });
  });

  group('folder view', () {
    const listing = {
      'Metadata': [
        {'key': '/library/sections/2/folder?parent=571', 'title': 'Air'},
        {'key': '/library/sections/2/folder?parent=572', 'title': 'Bay'},
        {'ratingKey': '1715', 'type': 'movie', 'title': 'Cove'},
        {'ratingKey': '1716', 'type': 'movie', 'title': 'Dune'},
      ],
    };

    test('a library one level at a time lists its folders on disk', () async {
      final (dio, requests) = _recordingDio(listing);
      final api = PlexItemsApi(dio);

      final all = await api.getItems(parentId: 'section-2', recursive: false);
      expect(requests.single.path, '/library/sections/2/folder');
      expect(requests.single.queryParameters, isEmpty);
      expect(all['TotalRecordCount'], 4);
      expect((all['Items'] as List).first, {
        'Id': 'folder-2-571',
        'Name': 'Air',
        'Type': 'Folder',
        'IsFolder': true,
        'ParentId': 'section-2',
        'ImageTags': <String, dynamic>{},
      });

      final folders = await api.getItems(
        parentId: 'section-2',
        recursive: false,
        includeItemTypes: ['Folder', 'CollectionFolder'],
      );
      expect(
        [for (final i in folders['Items'] as List) i['Id']],
        ['folder-2-571', 'folder-2-572'],
      );

      final files = await api.getItems(
        parentId: 'section-2',
        recursive: false,
        excludeItemTypes: ['Folder', 'CollectionFolder'],
        startIndex: 1,
        limit: 1,
      );
      expect(files['TotalRecordCount'], 2);
      expect(files['StartIndex'], 1);
      expect((files['Items'] as List).single['Name'], 'Dune');
      expect(requests, hasLength(2));
    });

    test(
      'a folder lists its own level and knows its name and parent',
      () async {
        final requests = <RequestOptions>[];
        final dio = Dio()
          ..interceptors.add(
            _FakeServer((options, handler) {
              requests.add(options);
              final inAir = options.queryParameters['parent'] == '571';
              handler.resolve(
                Response(
                  requestOptions: options,
                  data: {
                    'MediaContainer': inAir
                        ? {
                            'Metadata': [
                              {
                                'key': '/library/sections/2/folder?parent=590',
                                'title': 'Season 1',
                              },
                            ],
                          }
                        : listing,
                  },
                ),
              );
            }),
          );
        final api = PlexItemsApi(dio);

        await api.getItems(parentId: 'section-2', recursive: false);
        final inside = await api.getItems(parentId: 'folder-2-571');
        expect(requests.last.path, '/library/sections/2/folder');
        expect(requests.last.queryParameters, {'parent': '571'});
        expect((inside['Items'] as List).single['Id'], 'folder-2-590');

        final season = await api.getItem('folder-2-590');
        expect(season['Name'], 'Season 1');
        expect(season['ParentId'], 'folder-2-571');
        final air = await api.getItem('folder-2-571');
        expect(air['Name'], 'Air');
        expect(air['ParentId'], 'section-2');
        expect(requests, hasLength(2));
      },
    );

    test('a folder not listed yet still leads back to its library', () async {
      final (dio, requests) = _recordingDio({});

      final folder = await PlexItemsApi(dio).getItem('folder-4-33806');
      expect(folder['Type'], 'Folder');
      expect(folder['ParentId'], 'section-4');
      expect(requests, isEmpty);
    });

    test('a filtered folder answers with nothing', () async {
      final (dio, requests) = _recordingDio(listing);

      final result = await PlexItemsApi(dio).getItems(
        parentId: 'section-2',
        recursive: false,
        filters: ['IsUnplayed'],
      );
      expect(result['Items'], isEmpty);
      expect(requests, isEmpty);
    });
  });

  test('an album keeps Plex track order over a title sort', () async {
    final (dio, requests) = _recordingDio(const {
      'Metadata': [
        {'ratingKey': '1', 'type': 'track', 'title': 'One'},
      ],
    });

    await PlexItemsApi(dio).getItems(
      parentId: '22999',
      sortBy: 'ParentIndexNumber,IndexNumber,SortName',
    );

    expect(requests.single.path, '/library/metadata/22999/children');
    expect(requests.single.queryParameters.containsKey('sort'), isFalse);
  });

  test('a list asked for provider ids gets them', () async {
    final (dio, requests) = _recordingDio({
      'Metadata': [
        {
          'ratingKey': '7',
          'type': 'movie',
          'title': 'The Ledger of the Tides',
          'Guid': [
            {'id': 'tmdb://1005'},
            {'id': 'imdb://tt9000002'},
          ],
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final listed = await api.getItems(
      parentId: 'section-1',
      includeItemTypes: ['Movie'],
      fields: 'SortName,ProviderIds',
    );
    await api.getItems(ids: ['7', '8'], fields: 'ProviderIds');
    await api.getItems(parentId: 'section-1', includeItemTypes: ['Movie']);
    await api.getItems(ids: ['7'], fields: 'UserData');

    expect(requests[0].queryParameters['includeGuids'], 1);
    expect(requests[1].path, '/library/metadata/7,8');
    expect(requests[1].queryParameters['includeGuids'], 1);
    expect(requests[2].queryParameters.containsKey('includeGuids'), isFalse);
    expect(requests[3].queryParameters.containsKey('includeGuids'), isFalse);
    final item = (listed['Items'] as List).single as Map;
    expect(item['ProviderIds'], {'Tmdb': '1005', 'Imdb': 'tt9000002'});
  });

  test("a library's latest items get provider ids only when asked", () async {
    final (dio, requests) = _recordingDio({
      'Metadata': [
        {
          'ratingKey': '7',
          'type': 'movie',
          'title': 'The Ledger of the Tides',
          'Guid': [
            {'id': 'tmdb://1005'},
          ],
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final latest = await api.getLatestItems(
      parentId: 'section-1',
      limit: 5,
      fields: 'DateCreated,ProviderIds',
    );
    await api.getLatestItems(parentId: 'section-1', fields: 'DateCreated');
    await api.getLatestItems(parentId: 'section-1');

    expect(requests[0].path, '/library/sections/1/recentlyAdded');
    expect(requests[0].queryParameters['includeGuids'], 1);
    expect(requests[0].queryParameters['X-Plex-Container-Size'], 5);
    expect(requests[1].queryParameters.containsKey('includeGuids'), isFalse);
    expect(requests[2].queryParameters.containsKey('includeGuids'), isFalse);
    final item = (latest['Items'] as List).single as Map;
    expect(item['ProviderIds'], {'Tmdb': '1005'});
  });

  test('a search across libraries keeps only titles that match', () async {
    final (dio, requests) = _recordingDio({
      'Hub': [
        {
          'type': 'movie',
          'Metadata': [
            {'ratingKey': '1804', 'type': 'movie', 'title': 'Despicable Me 3'},
            {
              'ratingKey': '139',
              'type': 'movie',
              'title': 'Bruce Almighty',
              'reason': 'actor',
            },
          ],
        },
        {
          'type': 'show',
          'Metadata': [
            {'ratingKey': '15887', 'type': 'show', 'title': 'The Office (US)'},
          ],
        },
        {
          'type': 'actor',
          'Directory': [
            {'id': 2027, 'tag': 'Steve Carell'},
          ],
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final all = await api.getItems(searchTerm: 'des', limit: 24);
    final movies = await api.getItems(
      searchTerm: 'des',
      includeItemTypes: ['Movie'],
    );

    expect(requests.first.path, '/hubs/search');
    expect(requests.first.queryParameters, {
      'query': 'des',
      'includeCollections': 1,
      'limit': 24,
    });
    expect((all['Items'] as List).map((i) => i['Name']), [
      'Despicable Me 3',
      'The Office (US)',
    ]);
    expect((movies['Items'] as List).map((i) => i['Name']), [
      'Despicable Me 3',
    ]);
  });

  test('an artist lists its albums and all its tracks', () async {
    final (dio, requests) = _recordingDio(const {
      'Metadata': [
        {'ratingKey': '1', 'type': 'album', 'title': 'One'},
      ],
    });
    final api = PlexItemsApi(dio);

    await api.getItems(
      artistIds: ['23023'],
      includeItemTypes: ['MusicAlbum'],
      recursive: true,
    );
    await api.getItems(
      artistIds: ['23023'],
      includeItemTypes: ['Audio'],
      recursive: true,
    );
    final both = await api.getItems(artistIds: ['23023', '22998']);

    expect(requests.map((r) => r.path), [
      '/library/metadata/23023/children',
      '/library/metadata/23023/allLeaves',
    ]);
    expect(both['Items'], isEmpty);
  });

  test('library filters become Plex filters', () async {
    final (dio, requests) = _recordingDio(const {'Metadata': []});
    final api = PlexItemsApi(dio);

    await api.getItems(
      parentId: 'section-1',
      includeItemTypes: ['Movie'],
      genres: ['Action', 'Comedy'],
      years: [2009],
      officialRatings: ['PG-13'],
      tags: ['Kids'],
      studios: ['Columbia Pictures'],
      audioLanguages: ['ja'],
      subtitleLanguages: ['es'],
      isHd: true,
      isFavorite: true,
    );
    await api.getItems(parentId: 'section-1', isHd: false);
    await api.getItems(parentId: 'section-1', is4K: true, isHd: true);
    final contradiction = await api.getItems(
      parentId: 'section-1',
      is4K: true,
      isHd: false,
    );

    expect(requests.first.queryParameters, {
      'type': '1',
      'genre': ['Action,Comedy'],
      'year': '2009',
      'contentRating': 'PG-13',
      'label': 'Kids',
      'studio': 'Columbia Pictures',
      'audioLanguage': 'ja',
      'subtitleLanguage': 'es',
      'resolution': '720,1080,4k',
      'userRating': '10',
    });
    expect(requests[1].queryParameters['resolution'], 'sd,480,576');
    expect(requests[2].queryParameters['resolution'], '4k');
    expect(requests, hasLength(3));
    expect(contradiction['Items'], isEmpty);
  });

  test('favorites of every kind name every kind for Plex', () async {
    final (dio, requests) = _recordingDio(const {'Metadata': []});

    await PlexItemsApi(dio).getItems(isFavorite: true, recursive: true);

    expect(requests.single.path, '/library/all');
    expect(requests.single.queryParameters, {
      'type': '1,2,3,4,8,9,10,18',
      'userRating': '10',
    });
  });

  test("a library's filter values come from Plex's own lists", () async {
    final dio = Dio()
      ..interceptors.add(
        _FakeServer(
          (options, handler) => handler.resolve(
            Response(
              requestOptions: options,
              data: {
                'MediaContainer': switch (options.path) {
                  '/library/sections/1/genre' => {
                    'Directory': [
                      {'key': '7', 'title': 'Action'},
                    ],
                  },
                  '/library/sections/1/year' => {
                    'Directory': [
                      {'key': '2009', 'title': '2009'},
                    ],
                  },
                  '/library/sections/1/contentRating' => {
                    'Directory': [
                      {'key': 'Not%20Rated', 'title': 'Not Rated'},
                    ],
                  },
                  '/library/sections/1/audioLanguage' => {
                    'Directory': [
                      {'key': 'ja', 'title': '日本語'},
                    ],
                  },
                  _ => const <String, dynamic>{},
                },
              },
            ),
          ),
        ),
      );

    final values = await PlexItemsApi(
      dio,
    ).getQueryFilters(parentId: 'section-1', includeItemTypes: ['Movie']);

    expect(values.genres, ['Action']);
    expect(values.years, [2009]);
    expect(values.officialRatings, ['Not Rated']);
    expect(values.tags, isEmpty);
    expect(values.audioLanguages.single.value, 'ja');
    expect(values.audioLanguages.single.name, '日本語');
  });

  test(
    'a favorite is a 10 rating, and clearing it clears the rating',
    () async {
      final (dio, requests) = _recordingDio(const {});
      final library = PlexUserLibraryApi(dio, PlexItemsApi(dio));

      await library.markFavorite('1715');
      await library.unmarkFavorite('1715');

      expect(requests.map((r) => (r.method, r.path)), [
        ('PUT', '/:/rate'),
        ('PUT', '/:/rate'),
      ]);
      expect(requests.map((r) => r.queryParameters['rating']), [10, -1]);
      expect(requests.first.queryParameters['key'], '1715');
    },
  );

  test("a split movie's file is watched and loved as the movie", () async {
    final (dio, requests) = _recordingDio(const {});
    final library = PlexUserLibraryApi(dio, PlexItemsApi(dio));

    await library.markPlayed('part-23070-0-1');
    await library.markFavorite('part-23070-0-1');

    expect(requests.map((r) => r.queryParameters['key']), ['23070', '23070']);
  });

  test('Continue Watching drops an item through Plex, a split movie as the '
      'movie', () async {
    final (dio, requests) = _recordingDio(const {});
    final library = PlexUserLibraryApi(dio, PlexItemsApi(dio));

    await library.setHiddenFromResume('part-23070-0-1', hidden: true);

    expect(
      (requests.single.method, requests.single.path),
      ('PUT', '/actions/removeFromContinueWatching'),
    );
    expect(requests.single.queryParameters, {'ratingKey': '23070'});
    await expectLater(
      library.setHiddenFromResume('23070', hidden: false),
      throwsUnsupportedError,
    );
    expect(requests, hasLength(1));
  });

  test("downloads follow the server's allowSync", () async {
    for (final allowSync in [true, false]) {
      final (dio, _) = _recordingDio({'allowSync': allowSync});
      final user = await PlexUsersApi(
        dio,
        () => 'account',
        (_) {},
      ).getCurrentUser();
      expect(user.id, 'account');
      expect(user.policy?.enableContentDownloading, allowSync);
      expect(user.policy?.enableAllFolders, isTrue);
      expect(user.policy?.enableLiveTvManagement, isTrue);
    }
  });

  test('only the owner edits the library, and deletes only when the server '
      'allows it, while a dead token still fails as a plain 401', () async {
    Future<UserPolicy> policyFor({
      required int accountStatus,
      bool allowDeletion = true,
    }) async {
      UserPolicy? told;
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            if (options.path == '/myplex/account' && accountStatus != 200) {
              handler.reject(
                DioException(
                  requestOptions: options,
                  response: Response(
                    requestOptions: options,
                    statusCode: accountStatus,
                  ),
                  type: DioExceptionType.badResponse,
                ),
              );
              return;
            }
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': {'allowMediaDeletion': allowDeletion},
                },
              ),
            );
          }),
        );
      final user = await PlexUsersApi(
        dio,
        () => 'account',
        (policy) => told = policy,
      ).getCurrentUser();
      expect(told, same(user.policy));
      return user.policy!;
    }

    final owner = await policyFor(accountStatus: 200);
    expect((owner.isAdministrator, owner.enableContentDeletion), (true, true));
    final locked = await policyFor(accountStatus: 200, allowDeletion: false);
    expect(
      (locked.isAdministrator, locked.enableContentDeletion),
      (true, false),
    );
    final member = await policyFor(accountStatus: 403);
    expect(
      (member.isAdministrator, member.enableContentDeletion),
      (false, false),
    );
    await expectLater(
      policyFor(accountStatus: 401),
      throwsA(
        isA<DioException>().having(
          (e) => e.response?.statusCode,
          'status',
          401,
        ),
      ),
    );
  });

  test('the user configuration is saved to the store and read back by user, '
      'with Plex defaults until one is saved', () async {
    final saved = <String, Map<String, dynamic>>{};
    final PlexUserConfigurationStore store = (
      read: (userId) => saved[userId],
      write: (userId, json) async => saved[userId] = json,
    );
    final (dio, requests) = _recordingDio(const {});
    var userId = 'owner';
    final api = PlexUsersApi(dio, () => userId, (_) {}, configStore: store);

    expect((await api.getUserConfiguration()).hidePlayedInLatest, isFalse);
    await api.updateUserConfiguration(
      const UserConfiguration(
        orderedViews: ['plex-section-2', 'plex-section-1'],
        myMediaExcludes: ['plex-section-3'],
      ),
    );
    final config = await api.getUserConfiguration();
    expect(config.orderedViews, ['plex-section-2', 'plex-section-1']);
    expect(config.myMediaExcludes, ['plex-section-3']);

    userId = 'home-member';
    expect((await api.getUserConfiguration()).orderedViews, isEmpty);
    expect(requests, isEmpty);
  });

  test('views follow the saved order, with the rest after in server order, '
      'and leave out hidden libraries unless asked', () async {
    final (dio, _) = _recordingDio({
      'Directory': [
        {'key': '1', 'title': 'Movies', 'type': 'movie'},
        {'key': '2', 'title': 'TV Shows', 'type': 'show'},
        {'key': '3', 'title': 'Docs', 'type': 'movie'},
      ],
    });
    Future<List<Object?>> idsFor(
      List<String> order, {
      List<String> hidden = const [],
      bool includeHidden = false,
    }) async {
      final response = await PlexUserViewsApi(
        dio,
        () async =>
            UserConfiguration(orderedViews: order, myMediaExcludes: hidden),
      ).getUserViews(includeHidden: includeHidden);
      return [for (final view in response['Items'] as List) view['Id']];
    }

    expect(await idsFor(const []), [
      '${plexSectionPrefix}1',
      '${plexSectionPrefix}2',
      '${plexSectionPrefix}3',
      'plex-playlists',
      'livetv',
    ]);
    expect(await idsFor(['livetv', '${plexSectionPrefix}3']), [
      'livetv',
      '${plexSectionPrefix}3',
      '${plexSectionPrefix}1',
      '${plexSectionPrefix}2',
      'plex-playlists',
    ]);
    final hidden = ['${plexSectionPrefix}2'];
    expect(await idsFor(const [], hidden: hidden), [
      '${plexSectionPrefix}1',
      '${plexSectionPrefix}3',
      'plex-playlists',
      'livetv',
    ]);
    expect(
      await idsFor(const [], hidden: hidden, includeHidden: true),
      hasLength(5),
    );
  });

  group('PlexAdminItemsApi', () {
    PlexAdminItemsApi admin(Dio dio) =>
        PlexAdminItemsApi(dio, PlexImageApi(() => 'http://plex', () => null));

    test('identify searches Plex matches and applies the guid', () async {
      final (dio, requests) = _recordingDio({
        'SearchResult': [
          {
            'guid': 'plex://movie/5d776b74594b2b001e6da7ac',
            'name': 'Despicable Me 3',
            'year': 2017,
            'thumb': 'https://images.plex.tv/photo?url=poster',
          },
        ],
      });
      final api = admin(dio);

      final results = await api.searchRemote('Movie', {
        'ItemId': '1804',
        'SearchInfo': {'Name': 'Despicable Me 3', 'Year': 2017},
      });
      await api.applyRemoteSearchResult('1804', results.single);

      expect(requests.first.path, '/library/metadata/1804/matches');
      expect(requests.first.queryParameters, {
        'manual': 1,
        'title': 'Despicable Me 3',
        'year': 2017,
      });
      expect(results.single, containsPair('ProductionYear', 2017));
      expect(
        (requests.last.method, requests.last.path),
        ('PUT', '/library/metadata/1804/match'),
      );
      expect(
        requests.last.queryParameters,
        containsPair('guid', 'plex://movie/5d776b74594b2b001e6da7ac'),
      );
    });

    test('artwork lists every choice and picks one by its key', () async {
      final (dio, requests) = _recordingDio({
        'Metadata': [
          {
            'ratingKey': 'metadata://art/9ff1',
            'thumb': '/library/metadata/1804/file?url=metadata://art/9ff1',
            'provider': 'local',
          },
          {
            'ratingKey': 'https://image.tmdb.org/t/p/original/e72K.jpg',
            'thumb': 'https://images.plex.tv/photo?url=e72K',
            'provider': 'tmdb',
          },
        ],
      });
      final api = admin(dio);

      final images =
          (await api.getRemoteImages(
                '1804',
                imageType: ImageType.backdrop,
              ))['Images']
              as List;
      await api.downloadRemoteImage(
        '1804',
        imageType: ImageType.backdrop,
        imageUrl: 'https://image.tmdb.org/t/p/original/e72K.jpg',
      );

      expect(requests.first.path, '/library/metadata/1804/arts');
      expect(images.first, {
        'Url': 'metadata://art/9ff1',
        'ThumbnailUrl':
            'http://plex/photo/:/transcode?width=300&height=1200&url='
            '${Uri.encodeQueryComponent('/library/metadata/1804/file?url=metadata://art/9ff1')}',
        'ProviderName': 'local',
        'Type': 'backdrop',
      });
      expect(
        images.last['ThumbnailUrl'],
        'https://images.plex.tv/photo?url=e72K',
      );
      expect(
        (requests.last.method, requests.last.path),
        ('PUT', '/library/metadata/1804/art'),
      );
      expect(requests.last.queryParameters, {
        'url': 'https://image.tmdb.org/t/p/original/e72K.jpg',
      });
      expect(
        (await api.getRemoteImages(
          '1804',
          imageType: ImageType.banner,
        ))['Images'],
        isEmpty,
      );
    });

    test('a full refresh forces Plex to ask its agents again', () async {
      final (dio, requests) = _recordingDio(const {});
      final api = admin(dio);

      await api.refreshItem('1804');
      await api.refreshItem(
        '1804',
        metadataRefreshMode: MetadataRefreshMode.fullRefresh,
      );

      expect(requests.map((r) => (r.method, r.path)).toSet(), {
        ('PUT', '/library/metadata/1804/refresh'),
      });
      expect(requests.map((r) => r.queryParameters), [
        <String, dynamic>{},
        {'force': 1},
      ]);
    });
  });

  test('media is deletable only when the account may delete', () async {
    final (dio, _) = _recordingDio({
      'Metadata': [
        {'ratingKey': '23091', 'type': 'movie', 'title': 'Extras Test'},
      ],
    });
    var mayDelete = false;
    final api = PlexItemsApi(dio, mayDeleteMedia: () => mayDelete);

    expect((await api.getItem('23091')).containsKey('CanDelete'), isFalse);
    mayDelete = true;
    expect((await api.getItem('23091'))['CanDelete'], isTrue);
  });

  test('a saved position becomes the Plex resume point', () async {
    final (dio, requests) = _recordingDio(const {});

    await PlexUserLibraryApi(
      dio,
      PlexItemsApi(dio),
    ).updatePlayedPosition('1715', positionTicks: 1200000000);

    expect(
      (requests.single.method, requests.single.path),
      ('PUT', '/:/progress'),
    );
    expect(requests.single.queryParameters, {
      'key': '1715',
      'identifier': 'com.plexapp.plugins.library',
      'time': 120000,
      'state': 'stopped',
    });
  });

  group('people', () {
    (Dio, List<RequestOptions>) server() {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': switch (options.path) {
                    '/library/people/2027' => {
                      'Directory': [
                        {
                          'id': 2027,
                          'tag': 'Steve Carell',
                          'thumb': 'https://metadata-static.plex.tv/carell.jpg',
                        },
                      ],
                    },
                    '/library/people/2027/media' => {
                      'Metadata': [
                        {
                          'ratingKey': '139',
                          'type': 'movie',
                          'title': 'Bruce Almighty',
                          'year': 2003,
                        },
                        {
                          'ratingKey': '863',
                          'type': 'movie',
                          'title': 'Despicable Me 4',
                          'year': 2024,
                        },
                        {
                          'ratingKey': '15887',
                          'type': 'show',
                          'title': 'The Office (US)',
                          'year': 2005,
                        },
                      ],
                    },
                    '/hubs/search' => {
                      'Hub': [
                        {
                          'type': 'movie',
                          'Metadata': [
                            {
                              'ratingKey': '139',
                              'type': 'movie',
                              'title': 'Bruce Almighty',
                            },
                          ],
                        },
                        {
                          'type': 'actor',
                          'Directory': [
                            {'id': 2027, 'tag': 'Steve Carell'},
                            {'id': 2027, 'tag': 'Steve Carell'},
                          ],
                        },
                        {
                          'type': 'director',
                          'Directory': [
                            {'id': 16991, 'tag': 'Kyle Balda'},
                          ],
                        },
                      ],
                    },
                    _ => const <String, dynamic>{'Metadata': []},
                  },
                },
              ),
            );
          }),
        );
      return (dio, requests);
    }

    test('a person opens as a Person item', () async {
      final (dio, _) = server();

      final person = await PlexItemsApi(dio).getItem('person-2027');

      expect(person, {
        'Id': 'person-2027',
        'Name': 'Steve Carell',
        'Type': 'Person',
        'ImageTags': {'Primary': 'https://metadata-static.plex.tv/carell.jpg'},
      });
    });

    test('a person lists their titles newest first', () async {
      final (dio, _) = server();

      final result = await PlexItemsApi(dio).getItems(
        personIds: ['person-2027'],
        includeItemTypes: ['Movie', 'Series'],
        recursive: true,
      );

      expect((result['Items'] as List).map((i) => i['Name']), [
        'Despicable Me 4',
        'The Office (US)',
        'Bruce Almighty',
      ]);
    });

    test('people inside a library filter on Plex actors', () async {
      final (dio, requests) = server();
      final api = PlexItemsApi(dio);

      await api.getItems(
        parentId: 'section-1',
        personIds: ['person-2027', 'person-16991'],
      );
      final unknown = await api.getItems(personIds: ['2027']);

      expect(requests.single.queryParameters['actor'], '2027,16991');
      expect(unknown['Items'], isEmpty);
    });

    test('search finds each person once', () async {
      final (dio, _) = server();

      final result = await PlexItemsApi(dio).getPersons(searchTerm: 'carell');

      expect((result['Items'] as List).map((i) => (i['Id'], i['Type'])), [
        ('person-2027', 'Person'),
        ('person-16991', 'Person'),
      ]);
    });
  });

  group('genres and studios', () {
    (Dio, List<RequestOptions>) server() {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': switch (options.path) {
                    '/library/sections' => {
                      'Directory': [
                        {'key': '1'},
                        {'key': '2'},
                      ],
                    },
                    '/library/sections/1/genre' => {
                      'Directory': [
                        {'key': '7', 'title': 'Action'},
                        {'key': '6', 'title': 'Comedy'},
                      ],
                    },
                    '/library/sections/2/genre' => {
                      'Directory': [
                        {'key': '49839', 'title': 'Action/Adventure'},
                        {'key': '6', 'title': 'Comedy'},
                      ],
                    },
                    '/library/sections/1/studio' => {
                      'Directory': [
                        {'key': 'Illumination', 'title': 'Illumination'},
                        {
                          'key': 'Universal%2520Pictures',
                          'title': 'Universal Pictures',
                        },
                      ],
                    },
                    _ => const <String, dynamic>{'Metadata': []},
                  },
                },
              ),
            );
          }),
        );
      return (dio, requests);
    }

    test("every library's genres merge into one list", () async {
      final (dio, requests) = server();

      final result = await PlexItemsApi(dio).getGenres(
        includeItemTypes: ['Movie', 'Series'],
        startIndex: 1,
        limit: 2,
      );

      expect(
        requests.where((r) => r.path.endsWith('/genre')).map((r) => r.uri),
        everyElement(
          predicate<Uri>((uri) => uri.queryParameters['type'] == '1,2'),
        ),
      );
      expect(result['TotalRecordCount'], 3);
      expect(result['Items'], [
        {'Id': 'genre-49839', 'Name': 'Action/Adventure', 'Type': 'Genre'},
        {'Id': 'genre-6', 'Name': 'Comedy', 'Type': 'Genre'},
      ]);
    });

    test("a library's studios come from that library alone", () async {
      final (dio, requests) = server();
      final api = PlexItemsApi(dio);

      final result = await api.getStudios(
        parentId: 'section-1',
        sortOrder: 'Descending',
      );
      final collection = await api.getStudios(parentId: '4410');

      expect(requests.single.path, '/library/sections/1/studio');
      expect((result['Items'] as List).map((i) => (i['Id'], i['Name'])), [
        ('studio-Universal%2520Pictures', 'Universal Pictures'),
        ('studio-Illumination', 'Illumination'),
      ]);
      expect(collection['Items'], isEmpty);
    });

    test('a genre id must match on top of any picked genres', () async {
      final (dio, requests) = server();
      final api = PlexItemsApi(dio);

      await api.getItems(
        parentId: 'section-1',
        genreIds: ['genre-6'],
        genres: ['Action', 'Horror'],
      );
      final unknown = await api.getItems(genreIds: ['6']);

      expect(requests.single.uri.queryParametersAll['genre'], [
        'Action,Horror',
        '6',
      ]);
      expect(unknown['Items'], isEmpty);
    });
  });

  group("a collection's items", () {
    // Answers the way Plex does: nothing under metadata for a smart
    // collection, no leaves for any collection, and a 404 for anything else
    // asked for as one.
    late Map<String, List<Map<String, dynamic>>> lists;
    (PlexItemsApi, List<RequestOptions>) server() {
      final requests = <RequestOptions>[];
      const smart = [
        {'ratingKey': '1', 'type': 'movie', 'title': 'Alien', 'viewCount': 1},
        {'ratingKey': '20', 'type': 'show', 'title': 'Andor'},
        {'ratingKey': '30', 'type': 'season', 'title': 'Season 1'},
        {'ratingKey': '2', 'type': 'movie', 'title': 'Zodiac'},
      ];
      lists = {
        '/library/metadata/10': const [
          {
            'ratingKey': '10',
            'type': 'collection',
            'title': 'Smart Picks',
            'smart': '1',
          },
        ],
        '/library/metadata/10/children': const [],
        '/library/metadata/10/allLeaves': const [],
        '/library/collections/10/children': smart,
        '/library/metadata/11': const [
          {'ratingKey': '11', 'type': 'collection', 'title': 'Manual Picks'},
        ],
        '/library/metadata/11/children': [smart.first],
        '/library/metadata/11/allLeaves': const [],
        '/library/collections/11/children': [smart.first],
        '/library/metadata/12/allLeaves': const [],
        '/library/collections/12/children': const [
          {'ratingKey': '50', 'type': 'artist', 'title': 'Daft Punk'},
          {'ratingKey': '60', 'type': 'album', 'title': 'Discovery'},
        ],
        '/library/metadata/20/allLeaves': [
          _episode('21', 'Kassa'),
          {..._episode('22', 'Reckoning'), 'viewCount': 1},
        ],
        '/library/metadata/30/children': [_episode('31', 'Pilot')],
        '/library/metadata/40/children': const [],
        '/library/metadata/40/allLeaves': const [],
        '/library/metadata/50/allLeaves': const [
          {'ratingKey': '51', 'type': 'track', 'title': 'Around the World'},
        ],
        '/library/metadata/60/children': const [
          {'ratingKey': '61', 'type': 'track', 'title': 'One More Time'},
        ],
      };
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            final list = lists[options.path];
            if (list == null) {
              handler.reject(
                DioException.badResponse(
                  statusCode: 404,
                  requestOptions: options,
                  response: Response(
                    requestOptions: options,
                    statusCode: 404,
                  ),
                ),
              );
              return;
            }
            final start =
                options.queryParameters['X-Plex-Container-Start'] as int?;
            final size =
                options.queryParameters['X-Plex-Container-Size'] as int?;
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': {
                    if (size != null) 'totalSize': list.length,
                    'Metadata': list
                        .skip(start ?? 0)
                        .take(size ?? list.length)
                        .toList(),
                  },
                },
              ),
            );
          }),
        );
      return (PlexItemsApi(dio), requests);
    }

    List<Object?> names(Map<String, dynamic> result) => [
      for (final item in result['Items'] as List) (item as Map)['Name'],
    ];
    List<String> paths(List<RequestOptions> requests) => [
      for (final request in requests) request.path,
    ];
    const playable = ['Episode', 'Movie', 'Video', 'Audio'];

    test('a smart one is read as a collection on each page', () async {
      final (api, requests) = server();

      final first = await api.getItems(parentId: '10', startIndex: 0, limit: 3);
      expect(names(first), ['Alien', 'Andor', 'Season 1']);
      expect(first['TotalRecordCount'], 4);

      final next = await api.getItems(parentId: '10', startIndex: 3, limit: 3);
      expect(names(next), ['Zodiac']);
      expect(next['TotalRecordCount'], 4);
      expect(paths(requests), [
        '/library/metadata/10/children',
        '/library/collections/10/children',
        '/library/metadata/10/children',
        '/library/collections/10/children',
      ]);
    });

    test('a regular one takes one request, past its end too', () async {
      final (api, requests) = server();

      expect(names(await api.getItems(parentId: '11')), ['Alien']);
      final past = await api.getItems(parentId: '11', startIndex: 5, limit: 5);
      expect(names(past), isEmpty);
      expect(paths(requests), [
        '/library/metadata/11/children',
        '/library/metadata/11/children',
      ]);
    });

    test('an empty item that is no collection stays empty', () async {
      final (api, _) = server();

      final result = await api.getItems(parentId: '40');

      expect(result['Items'], isEmpty);
      expect(result['TotalRecordCount'], 0);
    });

    test('playable items open its shows and seasons in order', () async {
      final (api, requests) = server();

      final result = await api.getItems(
        parentId: '10',
        recursive: true,
        includeItemTypes: playable,
      );

      expect(names(result), ['Alien', 'Kassa', 'Reckoning', 'Pilot', 'Zodiac']);
      expect(result['TotalRecordCount'], 5);
      expect(paths(requests), [
        '/library/metadata/10/allLeaves',
        '/library/collections/10/children',
        '/library/metadata/20/allLeaves',
        '/library/metadata/30/children',
      ]);
    });

    test('playable items open its artists and albums too', () async {
      final (api, _) = server();

      final result = await api.getItems(
        parentId: '12',
        recursive: true,
        includeItemTypes: playable,
      );

      expect(names(result), ['Around the World', 'One More Time']);
      expect(result['TotalRecordCount'], 2);
    });

    test('playable items are paged after they are opened', () async {
      final (api, requests) = server();

      final page = await api.getItems(
        parentId: '10',
        recursive: true,
        includeItemTypes: playable,
        startIndex: 1,
        limit: 2,
      );

      expect(names(page), ['Kassa', 'Reckoning']);
      expect(page['StartIndex'], 1);
      expect(page['TotalRecordCount'], 5);
      final collectionRequest = requests.firstWhere(
        (r) => r.path == '/library/collections/10/children',
      );
      expect(
        collectionRequest.queryParameters,
        isNot(contains('X-Plex-Container-Size')),
      );
    });

    test('watched playable items are left out when asked', () async {
      final (api, _) = server();

      final result = await api.getItems(
        parentId: '10',
        recursive: true,
        includeItemTypes: playable,
        filters: ['IsUnplayed'],
      );

      expect(names(result), ['Kassa', 'Pilot', 'Zodiac']);
      expect(result['TotalRecordCount'], 3);
    });

    test('episodes alone make no collection request', () async {
      final (api, requests) = server();

      final result = await api.getItems(
        parentId: '10',
        recursive: true,
        includeItemTypes: ['Episode'],
        limit: 2,
      );

      expect(result['Items'], isEmpty);
      expect(result['TotalRecordCount'], 0);
      expect(paths(requests), ['/library/metadata/10/allLeaves']);
    });

    test('playable items of a non collection stay empty', () async {
      final (api, requests) = server();

      final result = await api.getItems(
        parentId: '40',
        recursive: true,
        includeItemTypes: playable,
      );

      expect(result['Items'], isEmpty);
      expect(result['TotalRecordCount'], 0);
      expect(paths(requests), [
        '/library/metadata/40/allLeaves',
        '/library/collections/40/children',
      ]);
    });

    test("an error reading a show's episodes surfaces", () async {
      final (api, _) = server();
      lists.remove('/library/metadata/20/allLeaves');

      await expectLater(
        api.getItems(
          parentId: '10',
          recursive: true,
          includeItemTypes: playable,
        ),
        throwsA(isA<DioException>()),
      );
    });

    test('a filtered read makes no collection request', () async {
      final (api, requests) = server();

      final byYear = await api.getItems(parentId: '10', years: [1800]);
      final played = await api.getItems(parentId: '10', filters: ['IsPlayed']);
      final playedLeaves = await api.getItems(
        parentId: '10',
        recursive: true,
        includeItemTypes: playable,
        filters: ['IsPlayed'],
      );

      expect(byYear['Items'], isEmpty);
      expect(played['Items'], isEmpty);
      expect(playedLeaves['Items'], isEmpty);
      expect(paths(requests), [
        '/library/metadata/10/children',
        '/library/metadata/10/children',
        '/library/metadata/10/allLeaves',
      ]);
    });

    test('watched ones are left out when asked, before paging', () async {
      final (api, _) = server();

      final result = await api.getItems(
        parentId: '10',
        filters: ['IsUnplayed'],
        limit: 2,
      );

      expect(names(result), ['Andor', 'Season 1']);
      expect(result['TotalRecordCount'], 3);
    });

    test('a smart collection detail item carries the smart flag', () async {
      final (api, _) = server();

      final smartDetail = await api.getItem('10');
      final manualDetail = await api.getItem('11');

      expect(smartDetail['IsSmart'], isTrue);
      expect(manualDetail, isNot(contains('IsSmart')));
    });
  });

  group('watched collections', () {
    // Answers the way Plex does: a collection carries no watched state, and a
    // library lists the tags of those that still hold something unwatched.
    Map<String, dynamic> collection(
      int id, {
      String? subtype = 'movie',
      Object? childCount = '3',
      int? section,
      bool smart = false,
      bool tagged = true,
    }) => {
      'ratingKey': '$id',
      'type': 'collection',
      'title': 'Collection $id',
      'subtype': ?subtype,
      'childCount': ?childCount,
      if (tagged) 'index': 9000 + id,
      if (smart) 'smart': '1',
      'librarySectionID': ?section,
    };
    Map<String, dynamic> tags(List<int> ids) => {
      'size': ids.length,
      // Plex leaves an empty list out.
      if (ids.isNotEmpty)
        'Directory': [
          for (final id in ids) {'key': '${9000 + id}', 'title': 'Tag $id'},
        ],
    };
    (PlexItemsApi, List<RequestOptions>) server(
      Map<String, Map<String, dynamic>?> answers,
    ) {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            final type = options.queryParameters['type'];
            final answer =
                answers['${options.path}?type=$type'] ?? answers[options.path];
            if (answer == null) {
              handler.reject(
                DioException.badResponse(
                  statusCode: 500,
                  requestOptions: options,
                  response: Response(
                    requestOptions: options,
                    statusCode: 500,
                  ),
                ),
              );
              return;
            }
            handler.resolve(
              Response(
                requestOptions: options,
                data: {'MediaContainer': answer},
              ),
            );
          }),
        );
      return (PlexItemsApi(dio), requests);
    }

    Map<String, Object?> played(Map<String, dynamic> result) => {
      for (final item in result['Items'] as List)
        item['Id'] as String: item['UserData']['Played'],
    };
    List<RequestOptions> lookups(List<RequestOptions> requests) => [
      for (final request in requests)
        if (request.path.endsWith('/collection')) request,
    ];
    Future<Map<String, dynamic>> list(PlexItemsApi api) => api.getItems(
      parentId: 'section-1',
      includeItemTypes: ['Movie', 'BoxSet'],
      recursive: true,
    );

    test('a library asks once which of them still hold something', () async {
      final (api, requests) = server({
        '/library/sections/1/all': {
          'Metadata': [
            collection(1),
            collection(2),
            {'ratingKey': '3', 'type': 'movie', 'viewCount': 1},
            collection(4, childCount: 2),
          ],
        },
        '/library/sections/1/collection': tags([2, 7]),
      });

      final result = await list(api);

      expect(played(result), {'1': true, '2': false, '3': true, '4': true});
      expect(requests, hasLength(2));
      expect(requests.last.path, '/library/sections/1/collection');
      expect(requests.last.queryParameters, {'type': 1, 'unwatched': '1'});
      for (final item in result['Items'] as List) {
        expect(item['UserData'], isNot(contains('UnplayedItemCount')));
      }
    });

    test('a library with everything watched ticks them all', () async {
      final (api, _) = server({
        '/library/sections/1/all': {
          'Metadata': [collection(1), collection(2)],
        },
        '/library/sections/1/collection': tags([]),
      });

      expect(played(await list(api)), {'1': true, '2': true});
    });

    test('each library and kind is asked on its own', () async {
      final (api, requests) = server({
        '/library/all': {
          'Metadata': [
            collection(1, section: 1),
            collection(2, section: 5),
            collection(3, section: 2, subtype: 'show'),
            collection(4, section: 2, subtype: 'show'),
          ],
        },
        '/library/sections/1/collection': tags([]),
        '/library/sections/5/collection': tags([1, 2]),
        '/library/sections/2/collection': tags([4]),
      });

      final result = await api.getItems(includeItemTypes: ['BoxSet']);

      expect(played(result), {'1': true, '2': false, '3': true, '4': false});
      expect(
        {for (final r in lookups(requests)) r.path: r.queryParameters},
        {
          '/library/sections/1/collection': {'type': 1, 'unwatched': '1'},
          '/library/sections/5/collection': {'type': 1, 'unwatched': '1'},
          '/library/sections/2/collection': {
            'type': 2,
            'unwatchedLeaves': '1',
          },
        },
      );
      expect(requests, hasLength(4));
    });

    test('reads by id, the detail page and search agree', () async {
      final watched = collection(1, section: 1);
      final partly = collection(2, section: 1);
      final (api, requests) = server({
        '/library/metadata/1,2': {
          'Metadata': [watched, partly],
        },
        '/library/metadata/1': {
          'Metadata': [watched],
        },
        '/library/metadata/2': {
          'Metadata': [partly],
        },
        '/hubs/search': {
          'Hub': [
            {
              'Metadata': [watched, partly],
            },
          ],
        },
        '/library/sections/1/collection': tags([2]),
      });

      expect(played(await api.getItems(ids: ['1', '2'])), {
        '1': true,
        '2': false,
      });
      expect((await api.getItem('1'))['UserData']['Played'], isTrue);
      expect((await api.getItem('2'))['UserData']['Played'], isFalse);
      expect(played(await api.getItems(searchTerm: 'collection')), {
        '1': true,
        '2': false,
      });
      // Every read asks again, since what's watched changes in between.
      expect(lookups(requests), hasLength(4));

      requests.clear();
      final movies = await api.getItems(
        searchTerm: 'collection',
        includeItemTypes: ['Movie'],
      );
      expect(movies['Items'], isEmpty);
      expect(lookups(requests), isEmpty);
    });

    test('one Plex never lists there keeps its state', () async {
      final unlisted = [
        collection(1, smart: true),
        collection(2, childCount: null),
        collection(3, childCount: 0),
        collection(4, childCount: '0'),
        collection(5, tagged: false),
        collection(6, subtype: 'artist'),
        collection(7, subtype: null),
      ];
      final (api, requests) = server({
        '/library/sections/1/all': {
          'Metadata': [collection(10), ...unlisted],
        },
        '/library/sections/2/all': {'Metadata': unlisted},
        '/library/metadata/10': {
          'Metadata': [collection(10)],
        },
        '/library/sections/1/collection': tags([]),
      });

      expect(played(await list(api)), {
        '10': true,
        for (var id = 1; id <= 7; id++) '$id': false,
      });

      // Without one that can be looked up, or its library, nothing is asked.
      requests.clear();
      await api.getItems(parentId: 'section-2', includeItemTypes: ['BoxSet']);
      expect((await api.getItem('10'))['UserData']['Played'], isFalse);
      expect(requests.map((r) => r.path), [
        '/library/sections/2/all',
        '/library/metadata/10',
      ]);
    });

    test('a list without collections asks nothing more', () async {
      final (api, requests) = server({
        '/library/sections/1/all': {
          'Metadata': [
            {'ratingKey': '3', 'type': 'movie'},
          ],
        },
      });

      expect(played(await list(api)), {'3': false});
      expect(requests, hasLength(1));
    });

    test('a failed or broken answer leaves them as they were', () async {
      for (final answer in <Map<String, dynamic>?>[
        null,
        const {},
        const {'size': 3},
        const {'size': 1, 'Directory': 'broken'},
        const {
          'size': 1,
          'Directory': [
            {'title': 'No key'},
          ],
        },
        const {
          'size': 1,
          'totalSize': 2,
          'Directory': [
            {'key': '9002'},
          ],
        },
      ]) {
        final (api, requests) = server({
          '/library/sections/1/all': {
            'totalSize': 1,
            'Metadata': [collection(1)],
          },
          '/library/sections/1/collection': answer,
        });

        final result = await list(api);

        expect(played(result), {'1': false}, reason: '$answer');
        expect(result['TotalRecordCount'], 1);
        expect(lookups(requests), hasLength(1));
      }
    });

    test('one failing library leaves the others their ticks', () async {
      final (api, _) = server({
        '/library/all': {
          'Metadata': [
            collection(1, section: 1),
            collection(2, section: 5),
          ],
        },
        '/library/sections/5/collection': tags([]),
      });

      final result = await api.getItems(includeItemTypes: ['BoxSet']);
      expect(played(result), {'1': false, '2': true});
    });
  });

  group('playlists and collections', () {
    (PlexItemsApi, List<RequestOptions>) server() {
      final requests = <RequestOptions>[];
      Map<String, dynamic> item(
        String key,
        String type, [
        Map<String, dynamic>? extra,
      ]) => {
        'Metadata': [
          {'ratingKey': key, 'type': type, ...?extra},
        ],
      };
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': switch (options.path) {
                    '/identity' => {'machineIdentifier': 'abc'},
                    '/playlists' => item('23065', 'playlist', {
                      'title': 'Road Trip',
                      'playlistType': 'audio',
                      'leafCount': 4,
                      'composite': '/playlists/23065/composite/1',
                    }),
                    '/library/collections' => item('23069', 'collection'),
                    '/playlists/9/items' => {
                      'Metadata': [
                        for (final entry in [1, 2, 3])
                          {
                            'ratingKey': '$entry',
                            'type': 'movie',
                            'playlistItemID': entry,
                          },
                      ],
                    },
                    '/library/metadata/23010,23011' => item('23010', 'track'),
                    '/library/metadata/863' => item('863', 'movie', {
                      'librarySectionID': 1,
                    }),
                    '/library/metadata/23065' => item('23065', 'playlist'),
                    '/library/metadata/23062' => item('23062', 'collection'),
                    _ => const <String, dynamic>{},
                  },
                },
              ),
            );
          }),
        );
      return (PlexItemsApi(dio), requests);
    }

    test("a library's playlists come from Plex's playlist list", () async {
      final (api, requests) = server();

      final result = await api.getItems(
        parentId: 'section-3',
        includeItemTypes: ['Playlist'],
        sortBy: 'SortName',
      );

      expect(requests.single.path, '/playlists');
      expect(requests.single.queryParameters, {
        'sectionID': '3',
        'sort': 'titleSort',
      });
      final playlist = (result['Items'] as List).single as Map;
      expect(playlist['MediaType'], 'Audio');
      expect(playlist['ChildCount'], 4);
      expect(playlist['CanDelete'], isTrue);
      expect(playlist['ImageTags'], {
        'Primary': '/playlists/23065/composite/1',
      });
      expect(playlist['UserData'], isNot(contains('UnplayedItemCount')));
    });

    test('a new playlist takes its kind from its first item', () async {
      final (api, requests) = server();

      final created = await api.createPlaylist(
        name: 'Road Trip',
        itemIds: ['23010', '23011'],
      );

      final post = requests.last;
      expect((post.method, post.path), ('POST', '/playlists'));
      expect(post.queryParameters, {
        'type': 'audio',
        'title': 'Road Trip',
        'smart': 0,
        'uri':
            'server://abc/com.plexapp.plugins.library/library/metadata/23010,23011',
      });
      expect(created['Id'], '23065');
    });

    test('an entry moves to just after the one before its new spot', () async {
      final (api, requests) = server();

      await api.movePlaylistItem('9', '3', 1);
      await api.movePlaylistItem('9', '2', 0);

      final moves = requests.where((r) => r.method == 'PUT').toList();
      expect(moves.map((r) => r.path), [
        '/playlists/9/items/3/move',
        '/playlists/9/items/2/move',
      ]);
      expect(moves.map((r) => r.queryParameters), [
        {'after': '1'},
        isEmpty,
      ]);
    });

    test('an empty collection is made once its first items arrive', () async {
      final (api, requests) = server();

      final pending = await api.createCollection(name: 'Scratch Set');
      expect(requests, isEmpty);
      await api.addToCollection(pending['Id'] as String, ['863']);

      final post = requests.last;
      expect((post.method, post.path), ('POST', '/library/collections'));
      expect(post.queryParameters, {
        'type': 1,
        'title': 'Scratch Set',
        'smart': 0,
        'sectionId': 1,
        'uri': 'server://abc/com.plexapp.plugins.library/library/metadata/863',
      });
    });

    test('deleting a playlist or collection drops the list, anything else '
        'the media', () async {
      final (api, requests) = server();

      await api.deleteItem('23065');
      await api.deleteItem('23062');
      await api.deleteItem('863');

      expect(requests.where((r) => r.method == 'DELETE').map((r) => r.path), [
        '/playlists/23065',
        '/library/collections/23062',
        '/library/metadata/863',
      ]);
    });
  });

  group('adding a selection', () {
    const library = 'server://abc/com.plexapp.plugins.library/library';

    /// Films under 1000, tracks under 2000 and [collections] by what they
    /// hold. Adding goes as it was measured on a real server: a collection
    /// among other ids is skipped, one on its own is refused, and only its
    /// own children address adds what's in it.
    (PlexItemsApi, Map<String, List<String>>, List<RequestOptions>) server({
      Map<String, List<String>> collections = const {},
      String? subtype = 'movie',
      int? failAt,
    }) {
      final requests = <RequestOptions>[];
      final lists = <String, List<String>>{'/library/collections/77': []};
      var made = 0;
      var adds = 0;

      Map<String, dynamic> describe(String id) => collections.containsKey(id)
          ? {
              'ratingKey': id,
              'type': 'collection',
              'subtype': ?subtype,
              'librarySectionID': 4,
            }
          : {
              'ratingKey': id,
              'type': int.parse(id) < 1000 ? 'movie' : 'track',
              'librarySectionID': 1,
            };

      /// The ids [uri] adds, or null for one Plex refuses.
      List<String>? named(String uri) {
        final path = uri.replaceFirst('$library/', '');
        final children = RegExp(r'^collections/(\d+)/children$');
        if (children.firstMatch(path) case final match?) {
          return collections[match[1]];
        }
        final ids = RegExp(r'^metadata/([\d,]+)$').firstMatch(path)?[1];
        if (ids == null) return null;
        final titles = [
          for (final id in ids.split(','))
            if (!collections.containsKey(id)) id,
        ];
        return titles.isEmpty ? null : titles;
      }

      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, handler) {
            requests.add(options);
            void answer(Map<String, dynamic> container) => handler.resolve(
              Response(
                requestOptions: options,
                data: {'MediaContainer': container},
              ),
            );
            void refuse(int status) => handler.reject(
              DioException.badResponse(
                statusCode: status,
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: status,
                ),
              ),
            );
            final path = options.path;
            if (options.method == 'GET') {
              final children = RegExp(
                r'^/library/collections/(\d+)/children$',
              ).firstMatch(path);
              if (path == '/identity') {
                answer({'machineIdentifier': 'abc'});
              } else if (children != null) {
                answer({
                  'Metadata': [
                    for (final id in collections[children[1]]!) describe(id),
                  ],
                });
              } else {
                answer({
                  'Metadata': [
                    for (final id in path.split('/').last.split(','))
                      describe(id),
                  ],
                });
              }
              return;
            }
            if (++adds == failAt) return refuse(500);
            final uri = options.queryParameters['uri'] as String?;
            final titles = uri == null ? const <String>[] : named(uri);
            if (titles == null) return refuse(400);
            if (options.method == 'POST') {
              final id = '${9000 + ++made}';
              lists['$path/$id'] = [...titles];
              answer({
                'Metadata': [
                  {'ratingKey': id, 'type': 'collection'},
                ],
              });
            } else {
              lists[path.replaceFirst('/items', '')]!.addAll(titles);
              answer(const {});
            }
          }),
        );
      return (PlexItemsApi(dio), lists, requests);
    }

    Iterable<RequestOptions> writes(List<RequestOptions> requests) =>
        requests.where((r) => r.method != 'GET');

    const target = '/library/collections/77';

    test('films go in with one request', () async {
      final (api, lists, requests) = server();

      await api.addToCollection('77', ['1', '2', '3']);

      expect(lists[target], ['1', '2', '3']);
      expect(writes(requests).single.queryParameters, {
        'uri': '$library/metadata/1,2,3',
      });
      expect(requests.map((r) => r.path), [
        '/library/metadata/1,2,3',
        '/identity',
        '$target/items',
      ]);
    });

    test('a collection stands for its titles, in the order picked', () async {
      final (api, lists, requests) = server(
        collections: {
          '50': ['11', '12'],
          '51': ['13'],
        },
      );

      await api.addToCollection('77', ['1', '50', '2', '3', '51']);

      expect(lists[target], ['1', '11', '12', '2', '3', '13']);
      expect(writes(requests), hasLength(4));
    });

    test('nothing but collections goes in too, also to a playlist', () async {
      final (api, lists, _) = server(
        collections: {
          '50': ['11', '12'],
          '51': ['13'],
        },
      );
      lists['/playlists/8'] = [];

      await api.addToCollection('77', ['50']);
      await api.addToPlaylist('8', ['51', '50']);

      expect(lists[target], ['11', '12']);
      expect(lists['/playlists/8'], ['13', '11', '12']);
    });

    test('over 100 ids are split, around a collection too', () async {
      final (api, lists, requests) = server(
        collections: {
          '900': ['901'],
        },
      );
      final films = [for (var i = 1; i <= 230; i++) '$i'];

      await api.addToCollection('77', [
        ...films.take(120),
        '900',
        ...films.skip(120),
      ]);

      expect(lists[target], [...films.take(120), '901', ...films.skip(120)]);
      final named = [
        for (final r in requests)
          if (r.path.startsWith('/library/metadata/'))
            r.path.split('/').last.split(',').length,
        for (final r in writes(requests))
          (r.queryParameters['uri'] as String).split(',').length,
      ];
      expect(named, [100, 100, 31, 100, 20, 1, 100, 10]);
    });

    test('a new playlist is made once and gets the rest after', () async {
      final (api, lists, requests) = server(
        collections: {
          '50': ['11', '12'],
        },
      );

      final created = await api.createPlaylist(
        name: 'Mix',
        itemIds: ['50', '1', '2'],
      );

      expect(created['Id'], '9001');
      expect(lists['/playlists/9001'], ['11', '12', '1', '2']);
      final made = writes(requests).where((r) => r.method == 'POST').single;
      expect(made.queryParameters, {
        'type': 'video',
        'title': 'Mix',
        'smart': 0,
        'uri': '$library/collections/50/children',
      });
    });

    test('a new playlist of a music collection holds audio', () async {
      final (api, _, requests) = server(
        subtype: null,
        collections: {
          '50': ['1001'],
        },
      );

      await api.createPlaylist(name: 'Songs', itemIds: ['50']);

      expect(writes(requests).single.queryParameters['type'], 'audio');
    });

    for (final (subtype, type) in [('movie', 1), ('show', 2), (null, 1)]) {
      test('a new collection that starts with one of subtype $subtype is '
          'filed under type $type', () async {
        final (api, lists, requests) = server(
          subtype: subtype,
          collections: {
            '50': ['11', '12'],
          },
        );

        final pending = await api.createCollection(name: 'Mix');
        await api.addToCollection(pending['Id'] as String, ['50', '1']);

        expect(lists['/library/collections/9001'], ['11', '12', '1']);
        final made = writes(requests).where((r) => r.method == 'POST').single;
        expect(made.queryParameters, {
          'type': type,
          'title': 'Mix',
          'smart': 0,
          'sectionId': 4,
          'uri': '$library/collections/50/children',
        });
      });
    }

    test('a failure halfway is told and makes nothing twice', () async {
      final (api, lists, requests) = server(
        failAt: 2,
        collections: {
          '50': ['11'],
        },
      );

      await expectLater(
        api.createCollection(name: 'Mix', itemIds: ['1', '50', '2']),
        throwsA(isA<DioException>()),
      );

      expect(lists['/library/collections/9001'], ['1']);
      expect(writes(requests).map((r) => r.method), ['POST', 'PUT']);
    });
  });

  test('a filter Plex has no answer for returns nothing', () async {
    final (dio, requests) = _recordingDio(const {});

    final result = await PlexItemsApi(
      dio,
    ).getItems(parentId: 'section-1', hasTrailer: true);

    expect(requests, isEmpty);
    expect(result['Items'], isEmpty);
  });

  test("a show's episodes since a date are read whole, then filtered and "
      'paged', () async {
    final (dio, requests) = _recordingDio({
      'Metadata': [
        _episode('1', 'Old', '2020-01-01'),
        _episode('2', 'New', '2026-10-20'),
        _episode('3', 'Newer', '2026-10-27'),
        _episode('4', 'Undated'),
      ],
    });

    final result = await PlexItemsApi(dio).getItems(
      parentId: '17098',
      includeItemTypes: ['Episode'],
      recursive: true,
      minPremiereDate: DateTime.utc(2026, 10, 4),
      limit: 1,
    );

    final request = requests.single;
    expect(request.path, '/library/metadata/17098/allLeaves');
    expect(request.queryParameters, isNot(contains('X-Plex-Container-Size')));
    expect((result['Items'] as List).map((item) => item['Name']), ['New']);
    expect(result['TotalRecordCount'], 2);
  });

  test("a library's recent episodes keep Plex's paging and sort", () async {
    final (dio, requests) = _recordingDio({
      'totalSize': 900,
      'Metadata': [
        _episode('3', 'Newer', '2026-10-27'),
        _episode('1', 'Old', '2020-01-01'),
      ],
    });

    final result = await PlexItemsApi(dio).getItems(
      parentId: 'section-2',
      includeItemTypes: ['Episode'],
      sortBy: 'PremiereDate',
      sortOrder: 'Descending',
      recursive: true,
      minPremiereDate: DateTime.utc(2026, 10, 4),
      limit: 300,
    );

    final request = requests.single;
    expect(request.path, '/library/sections/2/all');
    expect(request.queryParameters['sort'], 'originallyAvailableAt:desc');
    expect(request.queryParameters['X-Plex-Container-Size'], 300);
    expect((result['Items'] as List).map((item) => item['Name']), ['Newer']);
  });

  test('a season lists its episodes and a series all of them', () async {
    final (dio, requests) = _recordingDio(const {'Metadata': []});
    final api = PlexItemsApi(dio);

    await api.getEpisodes('17098', seasonId: '17099');
    await api.getEpisodes('17098');

    expect(requests.map((r) => r.path), [
      '/library/metadata/17099/children',
      '/library/metadata/17098/allLeaves',
    ]);
  });

  test('Continue Watching splits into resume and next up', () async {
    final (dio, _) = _recordingDio({
      'Metadata': [
        {
          'ratingKey': '17101',
          'type': 'episode',
          'title': 'Red Coast',
          'librarySectionID': 2,
        },
        {
          'ratingKey': '1715',
          'type': 'movie',
          'title': '10 Cloverfield Lane',
          'viewOffset': 1800000,
          'librarySectionID': 1,
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final resume = await api.getResumeItems(limit: 15);
    final nextUp = await api.getNextUp(limit: 15);
    final moviesNextUp = await api.getNextUp(parentId: 'section-1');

    expect((resume['Items'] as List).map((i) => i['Name']), [
      '10 Cloverfield Lane',
    ]);
    expect((nextUp['Items'] as List).map((i) => i['Name']), ['Red Coast']);
    expect(moviesNextUp['Items'], isEmpty);
  });

  test('a library id reads back as its view', () async {
    final (dio, _) = _recordingDio({
      'Directory': [
        {'key': '1', 'type': 'movie', 'title': 'Movies'},
        {'key': '2', 'type': 'show', 'title': 'TV Shows'},
      ],
    });

    final view = await PlexItemsApi(dio).getItem('section-2');

    expect(view['Name'], 'TV Shows');
    expect(view['CollectionType'], 'tvshows');
  });

  test('lyrics turn into timed lines, and none into an empty list', () async {
    Map<String, dynamic> track(List<Map<String, dynamic>> streams) => {
      'Metadata': [
        {
          'Media': [
            {
              'Part': [
                {'Stream': streams},
              ],
            },
          ],
        },
      ],
    };
    final dio = Dio()
      ..interceptors.add(
        _FakeServer(
          (options, handler) => handler.resolve(
            Response(
              requestOptions: options,
              data: {
                'MediaContainer': switch (options.path) {
                  '/library/metadata/23025' => track([
                    {'streamType': 2, 'codec': 'mp3'},
                    {'streamType': 4, 'key': '/library/streams/149652'},
                  ]),
                  '/library/streams/149652' => {
                    'Lyrics': [
                      {
                        'timed': true,
                        'Line': [
                          {
                            'startOffset': 1070,
                            'Span': [
                              {'text': 'Yo, yo, your dog is here'},
                            ],
                          },
                          {
                            'startOffset': 9820,
                            'Span': [
                              {'text': 'Where '},
                              {'text': 'the hood at'},
                            ],
                          },
                        ],
                      },
                    ],
                  },
                  _ => track([
                    {'streamType': 2, 'codec': 'mp3'},
                  ]),
                },
              },
            ),
          ),
        ),
      );
    final api = PlexItemsApi(dio);

    expect((await api.getLyrics('23025'))['Lyrics'], [
      {'Start': 10700000, 'Text': 'Yo, yo, your dog is here'},
      {'Start': 98200000, 'Text': 'Where the hood at'},
    ]);
    expect((await api.getLyrics('23010'))['Lyrics'], isEmpty);
  });

  test(
    "a music library's artists and album artists are its Plex artists",
    () async {
      final (dio, requests) = _recordingDio({
        'Metadata': [
          {'ratingKey': '22990', 'type': 'artist', 'title': 'DMX'},
        ],
      });
      final api = PlexItemsApi(dio);

      final artists = await api.getArtists(
        parentId: 'section-3',
        sortBy: 'SortName',
      );
      final albumArtists = await api.getAlbumArtists(parentId: 'section-3');

      expect(requests.map((r) => (r.path, r.queryParameters['type'])), [
        ('/library/sections/3/all', '8'),
        ('/library/sections/3/all', '8'),
      ]);
      expect(requests.first.queryParameters['sort'], 'titleSort');
      for (final result in [artists, albumArtists]) {
        expect((result['Items'] as List).single['Type'], 'MusicArtist');
      }
    },
  );

  test("an item's extras come typed, with trailers among them", () async {
    Map<String, dynamic> clip(String key, String subtype) => {
      'ratingKey': key,
      'type': 'clip',
      'subtype': subtype,
      'index': 1,
    };
    final dio = Dio()
      ..interceptors.add(
        _FakeServer(
          (options, handler) => handler.resolve(
            Response(
              requestOptions: options,
              data: {
                'MediaContainer': switch (options.path) {
                  '/library/metadata/23071' => {
                    'Metadata': [
                      {
                        'ratingKey': '23071',
                        'primaryExtraKey': '/library/metadata/23072',
                        'Extras': {
                          'Metadata': [
                            clip('23072', 'trailer'),
                            clip('23075', 'featurette'),
                          ],
                        },
                      },
                    ],
                  },
                  '/library/metadata/17098' => {
                    'Metadata': [
                      {
                        'ratingKey': '17098',
                        'primaryExtraKey': '/library/metadata/17160',
                        'Extras': {'size': 0},
                      },
                    ],
                  },
                  '/library/metadata/17160' => {
                    'Metadata': [clip('17160', 'trailer')],
                  },
                  _ => const <String, dynamic>{},
                },
              },
            ),
          ),
        ),
      );
    final api = PlexItemsApi(dio);

    final extras = await api.getSpecialFeatures('23071');

    expect(extras.map((e) => (e['Id'], e['ExtraType'])), [
      ('23072', 'Trailer'),
      ('23075', 'Featurette'),
    ]);
    expect(extras.first, isNot(contains('IndexNumber')));
    expect((await api.getLocalTrailers('23071')).single['Id'], '23072');
    expect((await api.getLocalTrailers('17098')).single['Id'], '17160');
  });

  test("a movie's pre-rolls are what Plex queues ahead of it", () async {
    final (dio, requests) = _recordingDio({
      'machineIdentifier': 'abc',
      'Metadata': [
        {'ratingKey': '6564', 'type': 'clip', 'subtype': 'trailer'},
        {'ratingKey': '23076', 'type': 'clip'},
        {'ratingKey': '1804', 'type': 'movie'},
      ],
    });

    final intros = await PlexItemsApi(dio).getIntros('1804');

    final queue = requests.last;
    expect((queue.method, queue.path), ('POST', '/playQueues'));
    expect(queue.queryParameters, {
      'type': 'video',
      'uri': 'server://abc/com.plexapp.plugins.library/library/metadata/1804',
      'extrasPrefixCount': 2,
    });
    expect(intros.map((i) => i['Id']), ['6564', '23076']);
  });

  test("a show's theme song plays from its own path", () async {
    final (dio, _) = _recordingDio({
      'Metadata': [
        {
          'ratingKey': '17100',
          'type': 'episode',
          'grandparentTheme': '/library/metadata/17098/theme/1',
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final inherited = await api.getThemeMedia('17100');
    final own = await api.getThemeMedia('17100', inheritFromParent: false);

    expect(inherited['ThemeSongsResult']['Items'], [
      {'Id': '/library/metadata/17098/theme/1', 'Type': 'Audio'},
    ]);
    expect(own['ThemeSongsResult']['Items'], isEmpty);
  });

  test(
    "an instant mix is random tracks sharing the seed's album genres",
    () async {
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer(
            (options, handler) => handler.resolve(
              Response(
                requestOptions: options,
                data: {
                  'MediaContainer': switch (options.path) {
                    '/library/metadata/23013' => {
                      'Metadata': [
                        {
                          'ratingKey': '23013',
                          'type': 'track',
                          'librarySectionID': 3,
                          'parentRatingKey': '22999',
                        },
                      ],
                    },
                    '/library/metadata/22999' => {
                      'Metadata': [
                        {
                          'ratingKey': '22999',
                          'type': 'album',
                          'Genre': [
                            {'id': 90805, 'tag': 'Electronic'},
                          ],
                        },
                      ],
                    },
                    // Not analyzed yet, so nothing sounds alike.
                    '/library/metadata/23013/nearest' =>
                      const <String, dynamic>{},
                    _ => {
                      'Metadata': [
                        {'ratingKey': '23029', 'type': 'track'},
                      ],
                    },
                  },
                },
              ),
            ),
          ),
        )
        ..interceptors.insert(
          0,
          InterceptorsWrapper(
            onRequest: (options, handler) {
              requests.add(options);
              handler.next(options);
            },
          ),
        );

      final mix = await PlexInstantMixApi(
        dio,
      ).getInstantMix('23013', limit: 25);

      expect(requests.last.path, '/library/sections/3/all');
      expect(requests.last.queryParameters, {
        'type': 10,
        'sort': 'random',
        'album.genre': '90805',
        'X-Plex-Container-Start': 0,
        'X-Plex-Container-Size': 25,
      });
      expect((mix['Items'] as List).single['Id'], '23029');
    },
  );

  test(
    'an analyzed track mixes with the tracks that sound most like it',
    () async {
      final (dio, requests) = _recordingDio({
        'Metadata': [
          {'ratingKey': '23012', 'type': 'track'},
        ],
      });

      final mix = await PlexInstantMixApi(
        dio,
      ).getInstantMix('23013', limit: 25);

      expect(requests.single.path, '/library/metadata/23013/nearest');
      expect(requests.single.queryParameters, {'limit': 25});
      expect((mix['Items'] as List).single['Id'], '23012');
    },
  );

  test(
    'subtitle search asks Plex in two letters, and a pick is fetched',
    () async {
      final (dio, requests) = _recordingDio({
        'Stream': [
          {
            'id': 149730,
            'title': 'Despicable Me 3 (2017) Bluray-1080p.en',
            'languageCode': 'eng',
            'format': 'srt',
            'providerTitle': 'OpenSubtitles',
            'hearingImpaired': true,
          },
        ],
      });
      final api = PlexItemsApi(dio);

      final results = await api.searchRemoteSubtitles('1804', language: 'eng');
      await api.downloadRemoteSubtitle('1804', '149730');

      expect(requests.first.path, '/library/metadata/1804/subtitles');
      expect(requests.first.queryParameters, {'language': 'en'});
      expect(results.single, {
        'Id': '149730',
        'Name': 'Despicable Me 3 (2017) Bluray-1080p.en',
        'ThreeLetterISOLanguageName': 'eng',
        'ProviderName': 'OpenSubtitles',
        'Format': 'srt',
        'HearingImpaired': true,
      });
      expect(requests.last.method, 'PUT');
      expect(requests.last.path, '/library/metadata/1804/subtitles');
      expect(requests.last.queryParameters, {'key': '/library/streams/149730'});
    },
  );

  test('intro and credits markers become skip segments', () async {
    final (dio, requests) = _recordingDio({
      'Metadata': [
        {
          'Marker': [
            {'type': 'intro', 'startTimeOffset': 5000, 'endTimeOffset': 60000},
            {'type': 'bookmark', 'startTimeOffset': 70000},
            {'type': 'commercial', 'startTimeOffset': 90000},
            {
              'type': 'credits',
              'startTimeOffset': 1380000,
              'endTimeOffset': 1420512,
              'final': true,
            },
          ],
        },
      ],
    });
    final api = PlexItemsApi(dio);

    final segments = await api.getMediaSegments('3060');

    expect(requests.single.queryParameters, {'includeMarkers': 1});
    expect(segments.map((s) => (s['Type'], s['StartTicks'], s['EndTicks'])), [
      ('Intro', 50000000, 600000000),
      ('Outro', 13800000000, 14205120000),
    ]);
    expect(await api.getMediaSegments('part-23070-0-1'), isEmpty);
    expect(requests, hasLength(1));
  });

  test('a file with built previews has one every ten seconds', () async {
    Map<String, dynamic> movie(String? indexes) => {
      'Metadata': [
        {
          'Media': [
            {
              'aspectRatio': 1.78,
              'Part': [
                {'id': 3930, 'duration': 25000, 'indexes': ?indexes},
              ],
            },
          ],
        },
      ],
    };
    final (built, _) = _recordingDio(movie('sd'));
    final (missing, _) = _recordingDio(movie(null));
    final api = PlexTrickplayApi(built, () => 'http://plex:32400', () => 'tok');

    final set = await api.getThumbnailSet('1804', width: 320);

    expect(set!.aspectRatio, 1.78);
    expect(set.thumbnails.map((t) => (t.positionTicks, t.imageTag)), [
      (0, '3930'),
      (100000000, '3930'),
      (200000000, '3930'),
    ]);
    expect(
      api.getFrameImageUrl(
        '1804',
        width: 320,
        positionTicks: 100000000,
        imageTag: '3930',
      ),
      'http://plex:32400/library/parts/3930/indexes/sd/10000?X-Plex-Token=tok',
    );
    expect(
      await PlexTrickplayApi(
        missing,
        () => '',
        () => null,
      ).getThumbnailSet('1804', width: 320),
      isNull,
    );
  });

  group('PlexImageApi', () {
    final images = PlexImageApi(() => 'http://plex:32400', () => 'tok');

    test('resizes the stored image path through the transcoder', () {
      expect(
        images.getPrimaryImageUrl(
          '17100',
          maxWidth: 300,
          tag: '/library/metadata/17098/thumb/1',
        ),
        'http://plex:32400/photo/:/transcode?width=300&height=1200'
        '&url=%2Flibrary%2Fmetadata%2F17098%2Fthumb%2F1&X-Plex-Token=tok',
      );
    });

    test('passes a full image URL through', () {
      expect(
        images.getPrimaryImageUrl('3053', tag: 'https://plex.tv/a.jpg'),
        'https://plex.tv/a.jpg',
      );
    });

    test('falls back to the item path without a tag or size', () {
      expect(
        images.getLogoImageUrl('1715'),
        'http://plex:32400/library/metadata/1715/clearLogo?X-Plex-Token=tok',
      );
    });
  });
}
