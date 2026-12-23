import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/repositories/multi_server_repository.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:moonfin/data/services/ios_widget_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/data/viewmodels/media_bar_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart';

class _Session extends Mock implements SessionRepository {}

class _Client extends Mock implements MediaServerClient {}

class _Preferences extends Mock implements UserPreferences {}

class _Source extends Mock implements RowDataSource {}

class _Images extends Mock implements ImageApi {}

class _Items extends Mock implements ItemsApi {}

class _Storage extends Mock implements StoragePathService {}

class _Cache extends Mock implements BaseCacheManager {}

class _MediaBar extends Mock implements MediaBarViewModel {}

class _MultiServer extends Mock implements MultiServerRepository {}

class _Connectivity extends Mock implements ConnectivityService {}

class _RealHttpOverrides extends HttpOverrides {}

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('moonfin/ios_widgets');
  const server = 'https://media.example';
  const episode = AggregatedItem(
    id: 'episode',
    serverId: server,
    rawData: {
      'Type': 'Episode',
      'Name': 'The We We Are',
      'SeriesName': 'Severance',
      'SeriesId': 'series',
      'ParentIndexNumber': 1,
      'IndexNumber': 9,
      'RunTimeTicks': 3_000_000_000,
      'UserData': {'PlaybackPositionTicks': 1_740_000_000},
      'DateCreated': '2026-11-02T00:00:00Z',
    },
  );
  const movie = AggregatedItem(
    id: 'movie',
    serverId: server,
    rawData: {
      'Type': 'Movie',
      'Name': 'Dune: Part Two',
      'OfficialRating': 'PG',
      'DateCreated': '2026-12-01T00:00:00Z',
    },
  );
  const foreign = AggregatedItem(
    id: 'foreign',
    serverId: 'https://other.example',
    rawData: {'Type': 'Movie', 'Name': 'Title on another server'},
  );
  const nextEpisode = AggregatedItem(
    id: 'next-episode',
    serverId: server,
    rawData: {'Type': 'Episode', 'Name': 'The next episode'},
  );

  HomeRow row(HomeRowType type, List<AggregatedItem> items) =>
      HomeRow(id: type.name, title: type.name, rowType: type, items: items);

  late _Client client;
  late _Session session;
  late _Preferences preferences;
  late _Source source;
  late _Images images;
  late _Items items;
  late bool available;
  final calls = <MethodCall>[];

  HomeViewModel emptyHome() {
    when(() => client.userId).thenReturn('profile');
    final home = HomeViewModel(
      dataSource: source,
      prefs: preferences,
      client: client,
      mediaBarViewModel: _MediaBar(),
      multiServerRepo: _MultiServer(),
    );
    addTearDown(home.dispose);
    return home;
  }

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    calls.clear();
    available = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method == 'isAvailable' ? available : null;
    });
    client = _Client();
    session = _Session();
    preferences = _Preferences();
    source = _Source();
    when(() => client.baseUrl).thenReturn(server);
    images = _Images();
    items = _Items();
    when(() => client.imageApi).thenReturn(images);
    when(() => client.itemsApi).thenReturn(items);
    when(() => session.activeUserId).thenReturn('profile');
    when(() => session.activeServerId).thenReturn(server);
    when(() => session.accountSelectionGeneration).thenReturn(1);
    when(() => preferences.get(UserPreferences.kidsModeEnabled))
        .thenReturn(false);
    when(() => preferences.get(UserPreferences.blockedParentalRatings))
        .thenReturn('');
    when(() => preferences.filterContinueWatching(any())).thenAnswer(
      (call) => call.positionalArguments.first as List<AggregatedItem>,
    );
    when(() => preferences.filterNextUp(any())).thenAnswer(
      (call) => call.positionalArguments.first as List<AggregatedItem>,
    );
    when(() => source.loadResume(server))
        .thenAnswer((_) async => row(HomeRowType.resume, [episode]));
    when(() => source.loadNextUp(server))
        .thenAnswer((_) async => row(HomeRowType.nextUp, [nextEpisode]));
    when(
      () => source.loadLatestByType(
        server,
        ['Movie'],
        limit: 6,
        respectLibraryVisibility: true,
      ),
    ).thenAnswer((_) async => [movie]);
    when(
      () => source.loadLatestByType(
        server,
        ['Series', 'Episode'],
        limit: 6,
        respectLibraryVisibility: true,
      ),
    ).thenAnswer((_) async => [episode, episode]);
    when(
      () => source.loadFavorites(
        server,
        rowId: 'favorites',
        includeItemTypes: ['Movie', 'Series'],
      ),
    ).thenAnswer((_) async => row(HomeRowType.favorites, [movie, foreign]));
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<SessionRepository>(session);
    GetIt.instance.registerSingleton<UserPreferences>(preferences);
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(channel, null);
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  Future<bool> refresh({String owner = 'profile'}) =>
      IosWidgetService.refresh(source, ownerClient: client, ownerUserId: owner);

  List<Map<Object?, Object?>> payload(String section) {
    final update = calls.singleWhere((call) => call.method == 'update');
    final data = update.arguments as Map<Object?, Object?>;
    return (data[section] as List<Object?>).cast<Map<Object?, Object?>>();
  }

  test('publishes all four sections independently of Home layout', () async {
    await refresh();
    final resume = payload('continueWatching').single;
    expect(resume['title'], 'Severance');
    expect(resume['detail'], 'S1:E9');
    expect(resume['subtitle'], 'The We We Are');
    expect(resume['progress'], 0.58);
    expect(resume['minutesLeft'], 3);
    final link = Uri.parse(resume['destination'] as String);
    expect(link.host, 'play');
    expect(link.queryParameters, {'id': 'episode', 'serverId': server});

    final next = Uri.parse(payload('nextUp').single['destination'] as String);
    expect(next.host, 'item');
    expect(next.queryParameters, {'id': 'next-episode', 'serverId': server});
    expect(payload('recentlyAdded').map((item) => item['id']), [
      'movie',
      'series',
    ]);
    expect(payload('favorites').map((item) => item['id']), ['movie']);
    final update = calls.singleWhere((call) => call.method == 'update');
    expect((update.arguments as Map)['owner'], '$server/profile');
  });

  test('playback refresh skips recently added and favorites', () async {
    await IosWidgetService.refresh(
      source,
      ownerClient: client,
      ownerUserId: 'profile',
      requested: {'continueWatching', 'nextUp'},
    );
    final update = calls.singleWhere((call) => call.method == 'update');
    expect(
      (update.arguments as Map).keys,
      unorderedEquals(['continueWatching', 'nextUp', 'owner']),
    );
  });

  test('offline refresh keeps the last online snapshot', () async {
    final connectivity = _Connectivity();
    when(() => connectivity.canReachServer).thenReturn(false);
    GetIt.instance.registerSingleton<ConnectivityService>(connectivity);
    expect(await refresh(), isTrue);
    expect(calls.map((call) => call.method), ['isAvailable']);
    verifyZeroInteractions(source);
  });

  test('ignores rows owned by a previous profile or during a switch', () async {
    await refresh(owner: 'previous');
    when(() => session.accountSelectionGeneration).thenReturn(null);
    await refresh();
    expect(calls, isEmpty);
    verifyZeroInteractions(source);
  });

  test('a previous profile cannot replace a queued refresh', () {
    fakeAsync((time) {
      IosWidgetService.scheduleRefresh(
        source,
        ownerClient: client,
        ownerUserId: 'profile',
        playbackOnly: true,
      );
      IosWidgetService.scheduleRefresh(
        source,
        ownerClient: client,
        ownerUserId: 'previous',
      );
      time.elapse(const Duration(seconds: 1));

      expect(calls.map((call) => call.method), ['isAvailable', 'update']);
      expect((calls.last.arguments as Map).keys, {
        'continueWatching',
        'nextUp',
        'owner',
      });
    });
  });

  test('user-data changes refresh Favorites with no visible Home rows', () {
    final home = emptyHome();

    fakeAsync((time) {
      expect(home.rows, isEmpty);
      home.applyUserDataChanges();
      time.elapse(const Duration(seconds: 1));

      expect(payload('favorites').single['id'], 'movie');
      expect(home.rows, isEmpty);
    });
  });

  test('returning from playback refreshes a hidden merged resume widget', () {
    when(() => preferences.effectiveMergeContinueWatchingNextUp)
        .thenReturn(true);
    when(() => preferences.get(UserPreferences.enableMultiServerLibraries))
        .thenReturn(false);
    when(() => preferences.activeHomeSections).thenReturn([]);

    fakeAsync((time) {
      final home = emptyHome();
      unawaited(home.refreshResumeAndNextUp());
      time.flushMicrotasks();
      time.elapse(const Duration(seconds: 1));

      expect(home.rows, isEmpty);
      expect(payload('continueWatching').single['id'], 'episode');
      expect(payload('nextUp').single['id'], 'next-episode');
      expect((calls.last.arguments as Map).keys, {
        'continueWatching',
        'nextUp',
        'owner',
      });
    });
  });

  test('blocked ratings leave eligible titles available', () async {
    const blocked = AggregatedItem(
      id: 'blocked',
      serverId: server,
      rawData: {
        'Type': 'Movie',
        'Name': 'Blocked title',
        'OfficialRating': 'R',
      },
    );
    when(() => preferences.get(UserPreferences.blockedParentalRatings))
        .thenReturn('R');
    when(
      () => source.loadLatestByType(
        server,
        ['Movie'],
        limit: 6,
        respectLibraryVisibility: true,
      ),
    ).thenAnswer((_) async => [movie, blocked]);
    when(() => items.getItems(ids: ['series'])).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'series', 'OfficialRating': 'TV-PG'},
        ],
      },
    );

    expect(await refresh(), isTrue);
    expect(payload('recentlyAdded').map((item) => item['id']), [
      'movie',
      'series',
    ]);
    expect(payload('favorites').single['id'], 'movie');
  });

  test(
    'blocks unrated episodes and recent series cards from a blocked show',
    () async {
      when(() => preferences.get(UserPreferences.blockedParentalRatings))
          .thenReturn('R');
      final recentCard = AggregatedItem(
        id: 'series',
        serverId: server,
        rawData: {...episode.rawData, 'Type': 'Series', 'OfficialRating': 'PG'},
      );
      final ratedEpisode = AggregatedItem(
        id: 'rated-episode',
        serverId: server,
        rawData: {...episode.rawData, 'OfficialRating': 'PG'},
      );
      when(() => source.loadResume(server)).thenAnswer(
        (_) async => row(HomeRowType.resume, [episode, ratedEpisode]),
      );
      when(() => source.loadNextUp(server))
          .thenAnswer((_) async => row(HomeRowType.nextUp, [episode]));
      when(
        () => source.loadLatestByType(
          server,
          ['Series', 'Episode'],
          limit: 6,
          respectLibraryVisibility: true,
        ),
      ).thenAnswer((_) async => [recentCard]);
      when(() => items.getItems(ids: ['series'])).thenAnswer(
        (_) async => {
          'Items': [
            {'Id': 'series', 'OfficialRating': 'R'},
          ],
        },
      );

      expect(await refresh(), isTrue);
      expect(payload('continueWatching').single['id'], 'rated-episode');
      expect(payload('nextUp'), isEmpty);
      expect(payload('recentlyAdded').single['id'], 'movie');
      verify(() => items.getItems(ids: ['series'])).called(1);
    },
  );

  test('reports a failed feed and still publishes the others', () async {
    when(() => source.loadNextUp(server)).thenThrow(StateError('offline'));

    expect(await refresh(), isFalse);
    expect(
      (calls.last.arguments as Map).keys,
      unorderedEquals([
        'continueWatching',
        'recentlyAdded',
        'favorites',
        'owner',
      ]),
    );
  });

  test('clears cached history when Kids Mode is on', () async {
    when(() => preferences.get(UserPreferences.kidsModeEnabled))
        .thenReturn(true);
    await refresh();
    expect(calls.single.method, 'clear');
    verifyZeroInteractions(source);
  });

  test('does not fetch any private media without a shared container', () async {
    available = false;
    await refresh();
    expect(calls.single.method, 'isAvailable');
    verifyZeroInteractions(source);
  });

  test('passes artwork bytes and keeps artwork locations in the app', () async {
    final directory = await Directory.systemTemp.createTemp('moonfin-widget');
    addTearDown(() => directory.delete(recursive: true));
    final artworkDirectory = await Directory('${directory.path}/images')
        .create();
    final storage = _Storage();
    when(storage.getImageCacheDir).thenAnswer((_) async => artworkDirectory);
    GetIt.instance.registerSingleton<StoragePathService>(storage);

    final artwork = File('${artworkDirectory.path}/poster.jpg');
    final outside = await File('${directory.path}/outside.jpg')
        .writeAsBytes([4, 5, 6]);
    final escaped = await Link('${artworkDirectory.path}/outside.jpg')
        .create(outside.path);
    await artwork.writeAsBytes([1, 2, 3]);
    // A Windows path reads as an address with the drive letter as its scheme.
    String location(FileSystemEntity entity) =>
        Platform.isWindows ? entity.uri.toString() : entity.path;

    const posterMovie = AggregatedItem(
      id: 'artwork',
      serverId: server,
      rawData: {
        'Type': 'Movie',
        'Name': 'Artwork test',
        'ImageTags': {'Primary': 'tag'},
      },
    );
    when(() => images.getPrimaryImageUrl('artwork', maxWidth: 320, tag: 'tag'))
        .thenReturn(location(artwork));
    when(
      () => source.loadLatestByType(
        server,
        ['Movie'],
        limit: 6,
        respectLibraryVisibility: true,
      ),
    ).thenAnswer((_) async => [posterMovie]);
    await refresh();
    final image = payload('recentlyAdded')
        .firstWhere((item) => item['id'] == 'artwork');
    expect(image['poster'], [1, 2, 3]);
    expect(image.values, isNot(contains(location(artwork))));

    calls.clear();
    when(() => images.getPrimaryImageUrl('artwork', maxWidth: 320, tag: 'tag'))
        .thenReturn(location(escaped));
    await refresh();
    expect(
      payload('recentlyAdded')
          .firstWhere((item) => item['id'] == 'artwork')['poster'],
      isNull,
    );
  });

  test(
    'authenticates same-origin artwork without following redirects',
    () async {
      final backend = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      addTearDown(() => backend.close(force: true));
      final base = 'http://127.0.0.1:${backend.port}';
      final callsToServer = <String, String?>{};
      backend.listen((request) async {
        callsToServer[request.uri.toString()] = request.headers.value(
          'X-Plex-Token',
        );
        if (request.uri.path == '/redirect') {
          await request.response.redirect(Uri.parse('$base/destination'));
        } else {
          request.response.add([1, 2, 3]);
          await request.response.close();
        }
      });

      final cache = _Cache();
      when(() => cache.getFileFromCache(any())).thenAnswer((_) async => null);
      CachedNetworkImageProvider.defaultCacheManager = cache;
      when(() => client.baseUrl).thenReturn(base);
      when(() => client.accessToken).thenReturn('test-token');
      when(() => client.serverType).thenReturn(ServerType.plex);

      const posterMovie = AggregatedItem(
        id: 'artwork',
        serverId: server,
        rawData: {
          'Type': 'Movie',
          'Name': 'Artwork test',
          'ImageTags': {'Primary': 'tag'},
        },
      );
      when(
        () => source.loadLatestByType(
          base,
          ['Movie'],
          limit: 6,
          respectLibraryVisibility: true,
        ),
      ).thenAnswer((_) async => [posterMovie]);
      when(
        () => source.loadLatestByType(
          base,
          ['Series', 'Episode'],
          limit: 6,
          respectLibraryVisibility: true,
        ),
      ).thenAnswer((_) async => []);

      Future<void> readPoster(String endpoint) {
        when(
          () => images.getPrimaryImageUrl('artwork', maxWidth: 320, tag: 'tag'),
        ).thenReturn('$base/$endpoint');
        return HttpOverrides.runWithHttpOverrides(
          () => IosWidgetService.refresh(
            source,
            ownerClient: client,
            ownerUserId: 'profile',
            requested: {'recentlyAdded'},
          ),
          _RealHttpOverrides(),
        );
      }

      await readPoster('poster');
      expect(payload('recentlyAdded').single['poster'], [1, 2, 3]);
      calls.clear();
      await readPoster('redirect');
      expect(payload('recentlyAdded').single['poster'], isNull);
      expect(callsToServer, {
        '/poster': 'test-token',
        '/redirect': 'test-token',
      });
    },
  );

  test('sends active Moonfin color tokens to the widget bridge', () async {
    final colors = ThemeRegistry.active.colors;
    IosWidgetService.setPalette(colors);
    await Future<void>.delayed(Duration.zero);
    expect(calls.single.method, 'palette');
    expect(calls.single.arguments, {
      'background': colors.background.toARGB32() & 0xffffff,
      'surface': colors.surface.toARGB32() & 0xffffff,
      'text': colors.onBackground.toARGB32() & 0xffffff,
      'accent': colors.accent.toARGB32() & 0xffffff,
    });
  });

  test('a clear names the account whose snapshots it keeps', () async {
    await IosWidgetService.clear(keep: (serverId: server, userId: 'profile'));
    await IosWidgetService.clear();
    expect(calls.map((call) => [call.method, call.arguments]), [
      ['clear', '$server/profile'],
      ['clear', null],
    ]);
  });

  test('discards an in-flight snapshot when the account changes', () async {
    final loading = Completer<HomeRow>();
    when(() => source.loadResume(server)).thenAnswer((_) => loading.future);
    final refreshing = refresh();
    await Future<void>.delayed(Duration.zero);
    await IosWidgetService.clear();
    loading.complete(row(HomeRowType.resume, [episode]));
    await refreshing;
    expect(calls.map((call) => call.method), ['isAvailable', 'clear']);
  });

  test(
    'a failed cache clear surfaces and is retried before an update',
    () async {
      var rejectClear = true;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        if (call.method == 'clear' && rejectClear) {
          throw PlatformException(code: 'widget_cache_failed');
        }
        return call.method == 'isAvailable' ? true : null;
      });

      await expectLater(
        IosWidgetService.clear(),
        throwsA(isA<PlatformException>()),
      );
      rejectClear = false;
      expect(await refresh(), isTrue);
      expect(calls.map((call) => call.method), [
        'clear',
        'isAvailable',
        'clear',
        'update',
      ]);
    },
  );

  test('a failed privacy clear retries without a widget refresh', () {
    var attempts = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'clear');
      if (++attempts == 1) throw PlatformException(code: 'widget_cache_failed');
      return null;
    });

    fakeAsync((time) {
      var cleared = false;
      unawaited(
        IosWidgetService.clear(retry: true).then((_) => cleared = true),
      );
      time.flushMicrotasks();
      expect(cleared, isFalse);
      time.elapse(const Duration(seconds: 1));
      expect(cleared, isTrue);
      expect(attempts, 2);
    });
  });
}
