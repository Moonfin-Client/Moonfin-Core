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
import 'package:moonfin/data/services/media_bar_cache_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repository extends Mock implements MediaBarRepository {}

class _MdbList extends Mock implements MdbListRepository {}

class _Client extends Mock implements MediaServerClient {}

class _Cache implements MediaBarCacheStore {
  final saved = <String, List<MediaBarSlideItem>>{};

  @override
  Future<List<MediaBarSlideItem>?> read(String cacheKey) async =>
      saved[cacheKey];

  @override
  Future<void> write(String cacheKey, List<MediaBarSlideItem> slides) async {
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

  MediaBarViewModel create() {
    final client = _Client();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    return MediaBarViewModel(
      repository,
      _MdbList(),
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

  test('enabling mediaBarHideWatched clears stale slides if the reload fails', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([]));
    await pumpEventQueue();
    expect(loads, hasLength(1));

    await prefs.set(UserPreferences.mediaBarHideWatched, true);
    await pumpEventQueue();

    expect(loads, hasLength(2));
    expect(viewModel.state, isA<MediaBarLoading>());
    loads.last.complete(const MediaBarError('offline'));
    await pumpEventQueue();
    expect(viewModel.state, isA<MediaBarError>());
    viewModel.dispose();
  });

  test('enabling mediaBarHideWatched during an active reload still clears stale slides on error', () async {
    final viewModel = create();
    unawaited(viewModel.load());
    loads.first.complete(const MediaBarReady([]));
    await pumpEventQueue();

    // Start a forced refresh, then enable Hide Watched before it completes.
    unawaited(viewModel.load(force: true));
    await prefs.set(UserPreferences.mediaBarHideWatched, true);
    loads[1].complete(const MediaBarReady([]));
    await pumpEventQueue();

    expect(loads, hasLength(3));
    expect(viewModel.state, isA<MediaBarLoading>());
    loads.last.complete(const MediaBarError('offline'));
    await pumpEventQueue();
    expect(viewModel.state, isA<MediaBarError>());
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
}
