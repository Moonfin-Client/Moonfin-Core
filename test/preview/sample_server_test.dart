import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/offline/offline_views.dart';
import 'package:moonfin/data/preview/sample_catalog.dart';
import 'package:moonfin/data/preview/sample_server.dart';
import 'package:moonfin/data/preview/sample_stand_ins.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/pending_rating_store.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockSession extends Mock implements SessionRepository {}

const _fixture = 'test/fixtures/preview/library.json';

/// The fixture's ids, 32 hex digits like Jellyfin's.
String _id(int n) => (0x5a0000 + n).toRadixString(16).padLeft(32, '0');

/// Loads a `library.json` from disk the way the app loads it over HTTP.
Future<SampleCatalog> loadSample(String path) => SampleCatalog.load(
  File(path).absolute.uri,
  read: (url) => File.fromUri(url).readAsString(),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late SampleCatalog catalog;
  late SampleMediaServerClient client;
  late OfflineDatabase db;
  late PreferenceStore store;
  // 10:40 local, so the current half hour starts at 10:30.
  final now = DateTime(2026, 11, 30, 10, 40);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    store = PreferenceStore();
    await store.init();
    db = OfflineDatabase(NativeDatabase.memory());
    catalog = await loadSample(_fixture);
    client = SampleMediaServerClient(
      catalog,
      deviceInfo: const DeviceInfo(
        id: 'dev',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
      storagePath: StoragePathService(),
      pendingRatings: PendingRatingStore(store),
      offlineRepo: OfflineRepository(db),
      clock: () => now,
    );
  });

  tearDown(() => db.close());

  for (final path in [_fixture, 'web/preview/library.json']) {
    test('$path names only images it has and unique item ids', () async {
      final library = await loadSample(path);
      final missing = [
        for (final url in library.imageUrls)
          if (!File.fromUri(Uri.parse(url)).existsSync()) url,
      ];
      expect(missing, isEmpty);
      final ids = [for (final e in library.entries) e.id];
      expect(ids.toSet(), hasLength(ids.length));
      expect(
        ids.where((id) => !RegExp(r'^[0-9a-f]{32}$').hasMatch(id)),
        isEmpty,
      );
    });
  }

  group('SampleCatalog', () {
    test('libraries take the offline view id of their collection type', () {
      expect(catalog.views.map((v) => v['Id']), [
        OfflineViews.movies,
        OfflineViews.tvshows,
        OfflineViews.music,
        OfflineViews.books,
      ]);
      final movie = catalog.byId(_id(10))!;
      expect(movie.metadata['ParentId'], OfflineViews.movies);
      expect(movie.row.serverId, sampleServerId);
    });

    test('image paths resolve beside library.json', () {
      final url = catalog.imageUrl(_id(10), 'Primary')!;
      expect(url, startsWith(File(_fixture).absolute.parent.uri.toString()));
      expect(url, endsWith('/img/movie0.png'));
      expect(catalog.imageUrl('missing', 'Primary'), isNull);
    });

    test('a Live TV library keeps its own id', () {
      final catalog = SampleCatalog.fromJson({
        'views': [
          {'Id': 'tv', 'Name': 'Live TV', 'CollectionType': 'livetv'},
        ],
      }, Uri.parse('https://app.test/preview/'));
      expect(catalog.views.single['Id'], 'tv');
    });

    test('a track without an album id keeps its album as the parent', () {
      final catalog = SampleCatalog.fromJson({
        'items': [
          {'Id': 'a', 'Type': 'MusicAlbum', 'Name': 'Album'},
          {'Id': 't', 'Type': 'Audio', 'Name': 'Track', 'ParentId': 'a'},
        ],
      }, Uri.parse('https://app.test/preview/'));
      expect(catalog.byId('t')!.metadata['AlbumId'], 'a');
    });
  });

  group('SampleMediaServerClient', () {
    test('browses the libraries through the offline items API', () async {
      final views = await client.userViewsApi.getUserViews();
      expect((views['Items'] as List).length, 4);

      final movies = await client.itemsApi.getItems(
        parentId: OfflineViews.movies,
      );
      expect(
        (movies['Items'] as List).map((i) => i['Name']),
        containsAll(['Blue Harbor', 'Night Train']),
      );

      final found = await client.itemsApi.getItems(
        searchTerm: 'harbor',
        recursive: true,
        includeItemTypes: ['Series'],
      );
      expect((found['Items'] as List).single['Name'], 'Harbor Lights');
    });

    test("a credit's person has a page with their titles and is listed "
        'nowhere else', () async {
      final person = await client.itemsApi.getItem(_id(100));
      expect(person['Type'], 'Person');
      expect(person['Name'], 'Ada Lane');

      final titles = await client.itemsApi.getItems(
        personIds: [_id(100)],
        includeItemTypes: ['Movie', 'Series', 'MusicVideo', 'Episode'],
        recursive: true,
      );
      expect(
        (titles['Items'] as List).map((i) => i['Name']),
        unorderedEquals(['Blue Harbor', 'Harbor Lights']),
      );

      final everything = await client.itemsApi.getItems(recursive: true);
      expect(
        (everything['Items'] as List).map((i) => i['Type']),
        isNot(contains('Person')),
      );
      final found = await client.itemsApi.getItems(
        searchTerm: 'Ada',
        recursive: true,
      );
      expect(found['Items'], isEmpty);
    });

    test('serves the library artwork and nothing for unknown ids', () {
      final seriesId = _id(20);
      expect(
        client.imageApi.getPrimaryImageUrl(seriesId),
        endsWith('/img/series.png'),
      );
      expect(client.imageApi.getUserImageUrl('anyone'), isEmpty);
      expect(client.imageApi.getChapterImageUrl('x', index: 0), isEmpty);
    });

    test('always answers a ping and has a viewer with no schedule', () async {
      expect(await client.systemApi.ping(), isTrue);
      final user = await client.usersApi.getCurrentUser();
      expect(user.id, sampleUserId);
      expect(await client.usersApi.getAccessSchedules(user.id), isEmpty);
      expect(await client.usersApi.getAccessWindow(), isNull);
    });

    test('everything else fails like an unreachable server', () async {
      await expectLater(
        client.sessionApi.reportCapabilities(const {}),
        throwsA(isA<DioException>()),
      );
      await expectLater(
        client.playbackApi.reportPlaybackStart(const {}),
        throwsA(isA<DioException>()),
      );
    });

    test('the guide is laid out around the current half hour', () async {
      final channels = await client.liveTvApi.getChannels();
      expect((channels['Items'] as List).length, 2);

      final guide = await client.liveTvApi.getGuide(
        startDate: now.subtract(const Duration(hours: 1)),
        endDate: now.add(const Duration(hours: 3)),
      );
      final programs = (guide['Items'] as List).cast<Map<String, dynamic>>();
      final morning = programs.firstWhere((p) => p['Name'] == 'Morning Tide');
      expect(
        DateTime.parse(morning['StartDate'] as String).toLocal(),
        DateTime(2026, 11, 30, 10),
      );
      expect(
        DateTime.parse(morning['EndDate'] as String).toLocal(),
        DateTime(2026, 11, 30, 11),
      );

      final oneChannel = await client.liveTvApi.getGuide(
        channelIds: [_id(51)],
      );
      expect((oneChannel['Items'] as List).single['Name'], 'Blue Harbor');

      final airing = await client.liveTvApi.getRecommendedPrograms(
        isAiring: true,
      );
      expect(
        (airing['Items'] as List).map((p) => p['Name']),
        unorderedEquals(['Morning Tide', 'Blue Harbor']),
      );
    });
  });

  group('stand-ins', () {
    test('Seerr discovers the sample movies and series', () async {
      final session = _MockSession();
      when(() => session.activeUserId).thenReturn(sampleUserId);
      final seerr = SampleSeerrRepository(store, session, client, catalog);

      await seerr.ensureInitialized(force: true);
      expect(seerr.isAvailable, isTrue);
      expect((await seerr.getCurrentUser()).isAdmin, isTrue);
      final trending = await seerr.getTrending();
      expect(trending.results.map((i) => i.displayTitle), [
        'Blue Harbor',
        'Night Train',
        'Harbor Lights',
      ]);
      expect(trending.results.first.posterPath, endsWith('/img/movie0.png'));
      expect(
        (await seerr.getTrendingTv()).results.single.mediaType,
        'tv',
      );
    });

    test('the calendar fills the coming days from the sample library', () async {
      final calendar = SampleCalendarRepository(client, catalog);
      final today = DateTime.now();
      final start = DateTime(today.year, today.month, today.day - 7);
      final result = await calendar.load(
        start: start,
        end: start.add(const Duration(days: 30)),
      );
      expect(result.problem, isNull);
      expect(result.entries.where((e) => e.isEpisode), hasLength(2));
      expect(result.entries.where((e) => e.isMovie), hasLength(2));
      expect(await calendar.reminderKeys(), isEmpty);
    });
  });
}
