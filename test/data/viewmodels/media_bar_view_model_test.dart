import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_bar_state.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/media_bar_cache_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repository extends Mock implements MediaBarRepository {}

class _MdbList extends Mock implements MdbListRepository {}

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _Cache implements MediaBarCacheStore {
  final saved = <String, List<MediaBarSlideItem>>{};

  @override
  Future<List<MediaBarSlideItem>?> read(
    String cacheKey,
    String? token,
  ) async => saved[cacheKey];

  @override
  Future<void> write(
    String cacheKey,
    List<MediaBarSlideItem> slides,
    String? token,
  ) async {
    saved[cacheKey] = slides;
  }
}

class _Sync extends ChangeNotifier implements PluginSyncService {
  bool available = false;

  @override
  bool get pluginAvailable => available;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late UserPreferences prefs;
  late _Repository repository;
  late _Sync sync;
  late List<Completer<MediaBarState>> loads;
  late _Cache cache;
  late Future<Map<String, dynamic>> Function() heldTitles;

  setUpAll(() => registerFallbackValue(<MediaBarSlideItem>[]));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    sync = _Sync();
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
    loads = [];
    cache = _Cache();
    heldTitles = () async => {
      'Items': [
        {'Id': 'cached'},
      ],
    };
    repository = _Repository();
    when(() => repository.loadItems()).thenAnswer((_) {
      final load = Completer<MediaBarState>();
      loads.add(load);
      return load.future;
    });
    when(
      () => repository.loadNewReleases(any()),
    ).thenAnswer((_) async => const {});
  });

  tearDown(() => GetIt.instance.reset());

  MediaBarViewModel create({MdbListRepository? mdbList}) {
    final client = _Client();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    final itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(
      () => itemsApi.getItems(
        ids: any(named: 'ids'),
        recursive: any(named: 'recursive'),
        limit: any(named: 'limit'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
      ),
    ).thenAnswer((_) => heldTitles());
    return MediaBarViewModel(
      repository,
      mdbList ?? _MdbList(),
      prefs,
      client,
      cache: cache,
    );
  }

  const cached = MediaBarSlideItem(
    itemId: 'cached',
    serverId: 'server',
    title: 'Cached',
  );
  const fresh = MediaBarSlideItem(
    itemId: 'fresh',
    serverId: 'server',
    title: 'Fresh',
  );

  Future<void> seedCache() async {
    final first = create();
    unawaited(first.load());
    loads.removeLast().complete(const MediaBarReady([cached]));
    await pumpEventQueue();
    first.dispose();
  }

  test('a cold start shows the saved slides before the load ends', () async {
    await seedCache();
    final viewModel = create();
    unawaited(viewModel.load());
    await pumpEventQueue();

    expect(viewModel.items.single.itemId, 'cached');
    expect(loads, hasLength(1));
    viewModel.dispose();
  });

  test('a random draw waits for the next start instead of swapping', () async {
    await seedCache();
    final viewModel = create();
    unawaited(viewModel.load());
    await pumpEventQueue();
    loads.single.complete(const MediaBarReady([fresh]));
    await pumpEventQueue();

    expect(viewModel.items.single.itemId, 'cached');
    expect(cache.saved.values.single.single.itemId, 'fresh');
    viewModel.dispose();
  });

  Future<String> shownWhen(
    Future<Map<String, dynamic>> Function() reply,
  ) async {
    await seedCache();
    heldTitles = reply;
    final viewModel = create();
    unawaited(viewModel.load());
    await pumpEventQueue();
    loads.single.complete(const MediaBarReady([fresh]));
    await pumpEventQueue();
    final shown = viewModel.items.single.itemId;
    viewModel.dispose();
    return shown;
  }

  Future<Map<String, dynamic>> failWith(int status) {
    final request = RequestOptions();
    return Future.error(
      DioException(
        requestOptions: request,
        response: Response(requestOptions: request, statusCode: status),
      ),
    );
  }

  test('a random draw shows at once when a saved title was removed', () async {
    expect(await shownWhen(() async => {'Items': []}), 'fresh');
    expect(cache.saved.values.single.single.itemId, 'fresh');
  });

  test('a random draw shows at once when the server has none left', () async {
    expect(await shownWhen(() => failWith(404)), 'fresh');
  });

  test('the saved slides stay when the server cannot be asked', () async {
    expect(await shownWhen(() => failWith(503)), 'cached');
  });

  test('a dated source swaps in the fresh slides', () async {
    await prefs.set(
      UserPreferences.mediaBarSourceType,
      UserPreferences.mediaBarSourceRecentlyAdded,
    );
    await seedCache();
    final viewModel = create();
    unawaited(viewModel.load());
    await pumpEventQueue();
    loads.single.complete(const MediaBarReady([fresh]));
    await pumpEventQueue();

    expect(viewModel.items.single.itemId, 'fresh');
    viewModel.dispose();
  });

  test('a failed load keeps the saved slides', () async {
    await seedCache();
    final viewModel = create();
    unawaited(viewModel.load());
    await pumpEventQueue();
    loads.single.complete(const MediaBarError('offline'));
    await pumpEventQueue();

    expect(viewModel.items.single.itemId, 'cached');
    viewModel.dispose();
  });

  test('a source change made during a load runs once that load ends', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    await prefs.set(UserPreferences.mediaBarLibraryIds, 'lib');
    expect(loads, hasLength(1));

    loads.first.complete(const MediaBarDisabled());
    await pumpEventQueue();

    expect(loads, hasLength(2));
  });

  test('the bar shows before its new release labels, which follow', () async {
    const series = MediaBarSlideItem(
      itemId: 'series',
      serverId: 'server',
      title: 'Show',
      itemType: 'Series',
    );
    const movie = MediaBarSlideItem(
      itemId: 'movie',
      serverId: 'server',
      title: 'Film',
    );
    final labels = Completer<Map<String, MediaBarNewReleaseInfo>>();
    when(
      () => repository.loadNewReleases(any()),
    ).thenAnswer((_) => labels.future);
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([series, movie]));
    await pumpEventQueue();

    expect(viewModel.state, isA<MediaBarReady>());
    expect(viewModel.items.map((item) => item.newRelease), [null, null]);

    labels.complete({
      'series': const MediaBarNewReleaseInfo(
        kind: MediaBarNewRelease.newSeason,
        season: 2,
      ),
    });
    await pumpEventQueue();

    expect(viewModel.items.first.newRelease?.kind, MediaBarNewRelease.newSeason);
    expect(viewModel.items.last.newRelease, isNull);
    viewModel.dispose();
  });

  test('picked lists load again once Moonbase answers', () async {
    await prefs.set(UserPreferences.mediaBarExternalLists, 'imdb_top_250_movies');
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarDisabled());
    await pumpEventQueue();

    sync
      ..available = true
      ..notifyListeners();
    await pumpEventQueue();

    expect(loads, hasLength(2));
    viewModel.dispose();
  });

  test('seeding hideWatchedInRecentRows reloads the media bar when changed', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([]));
    await pumpEventQueue();
    expect(loads, hasLength(1));

    prefs.seedHideWatchedFromServer(const UserConfiguration(hidePlayedInLatest: true));
    await pumpEventQueue();

    expect(loads, hasLength(2));
    viewModel.dispose();
  });

  test('changing the blocked ratings reloads the media bar', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([]));
    await pumpEventQueue();

    await prefs.set(UserPreferences.blockedParentalRatings, 'R');
    await pumpEventQueue();

    expect(loads, hasLength(2));
    viewModel.dispose();
  });

  test('changing the recently released sort reloads the media bar', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([]));
    await pumpEventQueue();

    await prefs.set(
      UserPreferences.recentlyReleasedSeriesType,
      RecentlyReleasedSeriesType.episode,
    );
    await pumpEventQueue();

    expect(loads, hasLength(2));
    viewModel.dispose();
  });

  group('ratings', () {
    const kept = MediaBarSlideItem(
      itemId: 'kept',
      serverId: 'server',
      title: 'Kept',
      tmdbId: '1',
    );
    const dropped = MediaBarSlideItem(
      itemId: 'dropped',
      serverId: 'server',
      title: 'Dropped',
      tmdbId: '2',
    );

    _MdbList ratingsSource() {
      final mdbList = _MdbList();
      when(
        () => mdbList.resolveTmdbId(
          itemId: any(named: 'itemId'),
          serverId: any(named: 'serverId'),
          knownTmdbId: any(named: 'knownTmdbId'),
        ),
      ).thenAnswer((call) async => call.namedArguments[#knownTmdbId]);
      when(
        () => mdbList.getRatings(
          tmdbId: any(named: 'tmdbId'),
          mediaType: any(named: 'mediaType'),
        ),
      ).thenAnswer((_) async => {'imdb': 7.5});
      return mdbList;
    }

    setUp(() async {
      await prefs.set(UserPreferences.mediaBarEnableAdditionalRatings, true);
      await prefs.set(
        UserPreferences.mediaBarMode,
        UserPreferences.mediaBarModeMoonfin,
      );
    });

    test('a reload keeps the ratings of the slides that stay', () async {
      final mdbList = ratingsSource();
      final viewModel = create(mdbList: mdbList);
      unawaited(viewModel.load());
      loads.first.complete(const MediaBarReady([kept, dropped]));
      await pumpEventQueue();

      unawaited(viewModel.load(force: true));
      loads.last.complete(const MediaBarReady([kept]));
      await pumpEventQueue();

      expect(viewModel.ratingsFor('kept'), {'imdb': 7.5});
      expect(viewModel.ratingsFor('dropped'), isEmpty);
      verify(
        () => mdbList.getRatings(tmdbId: '1', mediaType: 'Movie'),
      ).called(1);
      viewModel.dispose();
    });

    test('a style that draws no ratings looks none up', () async {
      await prefs.set(
        UserPreferences.mediaBarMode,
        UserPreferences.mediaBarModeAya,
      );
      final mdbList = ratingsSource();
      final viewModel = create(mdbList: mdbList);
      unawaited(viewModel.load());
      loads.first.complete(const MediaBarReady([kept]));
      await pumpEventQueue();

      verifyNever(
        () => mdbList.getRatings(
          tmdbId: any(named: 'tmdbId'),
          mediaType: any(named: 'mediaType'),
        ),
      );
      viewModel.dispose();
    });

    test('a theme tree taking over from Aya looks the ratings up', () async {
      await prefs.set(
        UserPreferences.mediaBarMode,
        UserPreferences.mediaBarModeAya,
      );
      await prefs.set(UserPreferences.themeMediaBarLayout, false);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      ThemeRegistry.setActiveSpec(
        ThemeSpec.fromJson({
          ...ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toStoredJson(),
          'screens': {
            'mediaBar': {
              'tv': {
                'type': 'overlay',
                'children': [
                  {'block': 'backdrop', 'scrim': 'start'},
                  {
                    'type': 'column',
                    'align': 'start',
                    'children': ['logo', 'info', 'ratings'],
                  },
                ],
              },
            },
          },
        }),
      );
      addTearDown(() {
        ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
        PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      });
      final mdbList = ratingsSource();
      final viewModel = create(mdbList: mdbList);
      unawaited(viewModel.load());
      loads.first.complete(const MediaBarReady([kept]));
      await pumpEventQueue();
      expect(viewModel.ratingsFor('kept'), isEmpty);

      await prefs.set(UserPreferences.themeMediaBarLayout, true);
      await pumpEventQueue();

      expect(viewModel.ratingsFor('kept'), {'imdb': 7.5});
      expect(loads, hasLength(1));
      viewModel.dispose();
    });

    test('an IMDb-only outside title stays off the server', () async {
      final server = _Client();
      final mdbList = MdbListRepository(server, TmdbRepository(server));
      addTearDown(mdbList.dispose);
      final viewModel = create(mdbList: mdbList);
      unawaited(viewModel.load());
      loads.first.complete(
        const MediaBarReady([
          MediaBarSlideItem(
            itemId: 'tt0133093',
            serverId: MediaBarSlideItem.externalServerId,
            title: 'The Matrix',
            imdbId: 'tt0133093',
          ),
        ]),
      );
      await pumpEventQueue();

      await viewModel.ensureRatings('tt0133093');

      verifyNever(() => server.itemsApi);
      viewModel.dispose();
    });
  });
}
