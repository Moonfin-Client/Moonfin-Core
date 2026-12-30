import 'dart:async';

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

class _AnsweringItemsApi extends Mock implements ItemsApi, MissingItemsApi {}

class _Cache implements MediaBarCacheStore {
  final saved = <String, List<MediaBarSlideItem>>{};

  @override
  Future<List<MediaBarSlideItem>?> read(
    String cacheKey,
    String? token,
  ) async => saved[cacheKey]?.isEmpty ?? true ? null : saved[cacheKey];

  @override
  Future<void> write(
    String cacheKey,
    List<MediaBarSlideItem> slides,
    String? token,
  ) async {
    saved[cacheKey] = slides;
  }

  @override
  Future<void> drop(String cacheKey, Set<String> itemIds) async {
    if (!saved.containsKey(cacheKey)) return;
    saved[cacheKey] = [
      for (final slide in saved[cacheKey] ?? const <MediaBarSlideItem>[])
        if (!itemIds.contains(slide.itemId)) slide,
    ];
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

  MediaBarViewModel create({MdbListRepository? mdbList, ItemsApi? itemsApi}) {
    final client = _Client();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    if (itemsApi != null) when(() => client.itemsApi).thenReturn(itemsApi);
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

  group('titles gone from the server', () {
    const kept = MediaBarSlideItem(
      itemId: 'kept',
      serverId: 'server',
      title: 'Kept',
    );
    const outside = MediaBarSlideItem(
      itemId: 'outside',
      serverId: MediaBarSlideItem.externalServerId,
      title: 'Outside',
    );
    late _ItemsApi itemsApi;
    late List<List<String>?> asked;
    late Future<Map<String, dynamic>> Function() answer;

    Map<String, dynamic> held(List<String> ids) => {
      'Items': [
        for (final id in ids) {'Id': id},
      ],
    };

    setUp(() {
      asked = [];
      itemsApi = _ItemsApi();
      when(
        () => itemsApi.getItems(
          ids: any(named: 'ids'),
          recursive: any(named: 'recursive'),
          limit: any(named: 'limit'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        ),
      ).thenAnswer((call) {
        asked.add(call.namedArguments[#ids] as List<String>?);
        return answer();
      });
    });

    Future<MediaBarViewModel> ready(
      List<MediaBarSlideItem> slides, {
      ItemsApi? api,
    }) async {
      final viewModel = create(itemsApi: api ?? itemsApi);
      unawaited(viewModel.load());
      loads.removeLast().complete(MediaBarReady(slides));
      await pumpEventQueue();
      return viewModel;
    }

    List<String> shown(MediaBarViewModel viewModel) => [
      for (final item in viewModel.items) item.itemId,
    ];

    test('leave the bar when Home loads again', () async {
      answer = () async => held(['kept']);
      final viewModel = await ready(const [cached, kept, outside]);
      await viewModel.load();
      await pumpEventQueue();

      expect(asked, [
        ['cached', 'kept'],
      ]);
      expect(shown(viewModel), ['kept', 'outside']);
      viewModel.dispose();
    });

    test('leave the saved slides of a random source', () async {
      answer = () async => held(['kept']);
      final first = await ready(const [cached, kept]);
      first.dispose();
      final viewModel = create(itemsApi: itemsApi);
      unawaited(viewModel.load());
      await pumpEventQueue();
      expect(shown(viewModel), ['kept']);

      loads.single.complete(const MediaBarReady([fresh]));
      await pumpEventQueue();
      expect(shown(viewModel), ['kept']);
      viewModel.dispose();
    });

    test('stay when the server cannot answer', () async {
      answer = () async => throw Exception('offline');
      final viewModel = await ready(const [cached, kept]);
      await viewModel.dropMissing();
      expect(shown(viewModel), ['cached', 'kept']);

      answer = () async => {};
      await viewModel.dropMissing();
      expect(shown(viewModel), ['cached', 'kept']);
      viewModel.dispose();
    });

    test('do not come back when a load running meanwhile fails', () async {
      answer = () async => held(['kept']);
      final viewModel = await ready(const [cached, kept]);
      unawaited(viewModel.load(force: true));
      await viewModel.dropMissing();
      loads.single.complete(const MediaBarError('offline'));
      await pumpEventQueue();

      expect(shown(viewModel), ['kept']);
      viewModel.dispose();
    });

    test('do not come back with a load that started before', () async {
      answer = () async => held(['kept', 'fresh']);
      final viewModel = await ready(const [cached, kept]);
      unawaited(viewModel.load(force: true));
      await viewModel.dropMissing();
      loads.single.complete(const MediaBarReady([cached, fresh]));
      await pumpEventQueue();

      expect(shown(viewModel), ['fresh']);
      expect(cache.saved.values.single.map((s) => s.itemId), ['fresh']);
      viewModel.dispose();
    });

    test('leave the saved slides too', () async {
      answer = () async => held(['kept']);
      final viewModel = await ready(const [cached, kept]);
      await viewModel.dropMissing();
      expect(cache.saved.values.single.map((s) => s.itemId), ['kept']);
      viewModel.dispose();
    });

    test('are looked for again when asked during a check', () async {
      final first = Completer<Map<String, dynamic>>();
      answer = () => first.future;
      final viewModel = await ready(const [cached, kept]);
      unawaited(viewModel.dropMissing());
      unawaited(viewModel.dropMissing());
      answer = () async => held(['kept']);
      first.complete(held(['cached', 'kept']));
      await pumpEventQueue();

      expect(asked, hasLength(2));
      expect(shown(viewModel), ['kept']);
      viewModel.dispose();
    });

    test('are the ones the server itself names when it can', () async {
      final api = _AnsweringItemsApi();
      when(
        () => api.missingItems(any()),
      ).thenAnswer((_) async => const {'cached'});
      final viewModel = await ready(const [cached, kept], api: api);
      await viewModel.dropMissing();

      expect(shown(viewModel), ['kept']);
      verify(() => api.missingItems(['cached', 'kept'])).called(1);
      viewModel.dispose();
    });

    test('leave the saved slides of a fixed source whose load fails', () async {
      await prefs.set(UserPreferences.mediaBarSourceType, UserPreferences.mediaBarSourceRecentlyAdded);
      answer = () async => held(['kept']);
      final first = await ready(const [cached, kept]);
      first.dispose();
      final viewModel = create(itemsApi: itemsApi);
      unawaited(viewModel.load());
      await pumpEventQueue();
      loads.removeLast().complete(const MediaBarError('offline'));
      await pumpEventQueue();

      expect(shown(viewModel), ['kept']);
      viewModel.dispose();
    });

    test('are looked for in the slides a running load brings', () async {
      final gone = <String>{};
      answer = () async => held([
        for (final id in asked.last!)
          if (!gone.contains(id)) id,
      ]);
      final viewModel = await ready(const [cached]);
      unawaited(viewModel.load(force: true));
      gone.add('kept');
      await viewModel.dropMissing();
      loads.single.complete(const MediaBarReady([kept, fresh]));
      await pumpEventQueue();

      expect(shown(viewModel), ['fresh']);
      viewModel.dispose();
    });

    test('leave the bar when none are left and the next load fails', () async {
      answer = () async => held([]);
      final viewModel = await ready(const [cached, kept]);
      await viewModel.dropMissing();
      loads.single.complete(const MediaBarError('empty'));
      await pumpEventQueue();

      expect(viewModel.state, isA<MediaBarError>());
      expect(cache.saved.values.single, isEmpty);

      loads.clear();
      unawaited(viewModel.load());
      await pumpEventQueue();
      loads.single.complete(const MediaBarReady([fresh]));
      await pumpEventQueue();
      expect(shown(viewModel), ['fresh']);
      viewModel.dispose();
    });

    test('are looked for once a load that was running ends', () async {
      answer = () async => held(['kept']);
      final viewModel = create(itemsApi: itemsApi);
      unawaited(viewModel.load());
      await pumpEventQueue();
      await viewModel.dropMissing();
      expect(asked, isEmpty);
      loads.single.complete(const MediaBarReady([cached, kept]));
      await pumpEventQueue();

      expect(shown(viewModel), ['kept']);
      viewModel.dispose();
    });

    test('leave the others to be saved when labels are still loading', () async {
      final labels = <Completer<Map<String, MediaBarNewReleaseInfo>>>[];
      when(() => repository.loadNewReleases(any())).thenAnswer((_) {
        labels.add(Completer());
        return labels.last.future;
      });
      answer = () async => held(['kept']);
      final viewModel = await ready(const [cached, kept]);
      expect(cache.saved, isEmpty);
      await viewModel.dropMissing();
      for (final label in labels) {
        label.complete(const {});
      }
      await pumpEventQueue();

      expect(labels, hasLength(2));
      expect(cache.saved.values.single.map((s) => s.itemId), ['kept']);
      viewModel.dispose();
    });

    test('stay out of the slides of a source that failed to load', () async {
      answer = () async => held(['kept']);
      final viewModel = await ready(const [cached, kept]);
      await prefs.set(UserPreferences.mediaBarLibraryIds, 'lib');
      loads.single.complete(const MediaBarError('offline'));
      await pumpEventQueue();
      expect(cache.saved, hasLength(1));
      await viewModel.dropMissing();

      expect(cache.saved.values.single.map((s) => s.itemId), ['kept']);
      viewModel.dispose();
    });

    test('stay out of a save still waiting when they left the bar', () async {
      answer = () async => held(['cached', 'kept']);
      final first = await ready(const [cached, kept]);
      first.dispose();
      final labels = <Completer<Map<String, MediaBarNewReleaseInfo>>>[];
      when(() => repository.loadNewReleases(any())).thenAnswer((_) {
        labels.add(Completer());
        return labels.last.future;
      });
      final reply = Completer<Map<String, dynamic>>();
      answer = () => reply.future;
      final viewModel = create(itemsApi: itemsApi);
      unawaited(viewModel.load());
      await pumpEventQueue();
      loads.removeLast().complete(const MediaBarReady([cached, fresh]));
      await pumpEventQueue();
      unawaited(viewModel.load(force: true));
      loads.removeLast().complete(const MediaBarReady([kept]));
      await pumpEventQueue();
      reply.complete(held(['kept']));
      await pumpEventQueue();
      labels.first.complete(const {});
      await pumpEventQueue();

      expect(cache.saved.values.single.map((s) => s.itemId), ['fresh']);
      viewModel.dispose();
    });

    test('leave the saved slides of a bar turned off meanwhile', () async {
      final reply = Completer<Map<String, dynamic>>();
      answer = () => reply.future;
      final viewModel = await ready(const [cached, kept]);
      unawaited(viewModel.dropMissing());
      await prefs.set(UserPreferences.mediaBarLibraryIds, 'lib');
      loads.single.complete(const MediaBarDisabled());
      await pumpEventQueue();
      reply.complete(held(['kept']));
      await pumpEventQueue();

      expect(viewModel.state, isA<MediaBarDisabled>());
      expect(cache.saved.values.single.map((s) => s.itemId), ['kept']);
      viewModel.dispose();
    });

    test('leave the saved slides of the source they came from', () async {
      final reply = Completer<Map<String, dynamic>>();
      answer = () => reply.future;
      final viewModel = await ready(const [cached, kept]);
      unawaited(viewModel.dropMissing());
      await prefs.set(UserPreferences.mediaBarLibraryIds, 'lib');
      reply.complete(held(['kept']));
      await pumpEventQueue();

      expect(cache.saved.values.single.map((s) => s.itemId), ['kept']);
      viewModel.dispose();
    });

    test('bring in a new set once none are left', () async {
      answer = () async => held([]);
      final first = await ready(const [cached]);
      first.dispose();
      final viewModel = create(itemsApi: itemsApi);
      unawaited(viewModel.load());
      await pumpEventQueue();
      loads.removeLast().complete(const MediaBarReady([kept]));
      await pumpEventQueue();
      loads.removeLast().complete(const MediaBarReady([fresh]));
      await pumpEventQueue();

      expect(loads, isEmpty);
      expect(shown(viewModel), ['fresh']);
      viewModel.dispose();
    });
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
