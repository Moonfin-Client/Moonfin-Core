import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _Tmdb extends Mock implements TmdbRepository {}

class _Sync extends Mock implements PluginSyncService {}

AggregatedItem _item(String type) => AggregatedItem(
  id: 'item-1',
  serverId: 'server-1',
  rawData: {
    'Type': type,
    'ProviderIds': const {'Tmdb': '578'},
  },
);

/// The plugin sends MDBList's own page for a rating next to its score. The
/// details page reads them once it has the ratings.
void main() {
  late HttpServer server;
  late _Client client;
  late MdbListRepository repository;

  setUp(() async {
    final sync = _Sync();
    when(() => sync.currentDeviceProfile).thenReturn('desktop');
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) {
      request.response
        ..headers.contentType = ContentType.json
        ..write(
          jsonEncode({
            'success': true,
            'ratings': [
              {'source': 'imdb', 'value': 8.1, 'url': '99'},
              {'source': 'metacritic', 'value': 87, 'url': '/jaws'},
              {'source': 'trakt', 'value': 80, 'url': null},
              {'source': 'tomatoes', 'value': 97, 'url': '/m/jaws'},
              // One the viewer never sees, for want of a score.
              {'source': 'popcorn', 'value': null, 'url': '/m/jaws'},
            ],
          }),
        )
        ..close();
    });
    client = _Client();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.baseUrl).thenReturn('http://127.0.0.1:${server.port}');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'device',
        name: 'Device',
        appName: 'Moonfin',
        appVersion: '1.0.0',
      ),
    );
    repository = MdbListRepository(client, TmdbRepository(client));
  });

  tearDown(() async {
    repository.dispose();
    await server.close(force: true);
    await GetIt.instance.reset();
  });

  test('keeps the page of each rating beside its score', () async {
    expect(repository.ratingPagesFor(_item('Movie')), isEmpty);

    final ratings = await repository.getRatings(
      tmdbId: '578',
      mediaType: 'Movie',
    );

    expect(ratings, {
      'imdb': 8.1,
      'metacritic': 87,
      'trakt': 80,
      'tomatoes': 97,
    });
    expect(repository.ratingPagesFor(_item('Movie')), {
      'imdb': '99',
      'metacritic': '/jaws',
      'tomatoes': '/m/jaws',
      'tomatoes_audience': '/m/jaws',
    });
    // The same number is another title among the shows, and none elsewhere.
    expect(repository.ratingPagesFor(_item('Series')), isEmpty);
    expect(repository.ratingPagesFor(_item('BoxSet')), isEmpty);
  });

  test('an episode has the page its TMDB rating came from', () async {
    var serverUp = false;
    final items = _ItemsApi();
    when(() => client.itemsApi).thenReturn(items);
    when(() => items.getItem('show-1', fields: 'ProviderIds')).thenAnswer(
      (_) async => serverUp
          ? {
              'ProviderIds': {'Tmdb': '1396'},
            }
          : throw Exception('no answer'),
    );
    final tmdb = _Tmdb();
    when(
      () => tmdb.getEpisodeRating(tmdbId: '1396', season: 1, episode: 2),
    ).thenAnswer((_) async => 8.6);
    repository = MdbListRepository(client, tmdb);
    AggregatedItem episode(String show) => AggregatedItem(
      id: 'item-1',
      serverId: 'server-1',
      rawData: {
        'Type': 'Episode',
        'SeriesId': show,
        'ParentIndexNumber': 1,
        'IndexNumber': 2,
        'ProviderIds': const {'Tmdb': '62086'},
      },
    );

    Future<Map<String, double>?> ratings() => repository.getRatingsForItem(
      episode('show-1'),
      episodeRatingsEnabled: true,
    );

    expect(await ratings(), isNull);
    expect(repository.ratingPagesFor(episode('show-1')), isEmpty);
    // A failed lookup is asked again, not remembered.
    serverUp = true;
    expect(await ratings(), {'tmdb_episode': 8.6});
    expect(repository.ratingPagesFor(episode('show-1')), {
      'tmdb_episode': '/tv/1396/season/1/episode/2',
    });
    expect(repository.ratingPagesFor(episode('show-2')), isEmpty);
  });

  test('drops the pages with the scores', () async {
    await repository.getRatings(tmdbId: '578', mediaType: 'Movie');
    for (var other = 1; other <= 64; other++) {
      await repository.getRatings(tmdbId: '$other', mediaType: 'Movie');
    }
    expect(repository.ratingPagesFor(_item('Movie')), isEmpty);

    await repository.getRatings(tmdbId: '578', mediaType: 'Movie');
    expect(repository.ratingPagesFor(_item('Movie')), isNotEmpty);
    repository.clearCache();
    expect(repository.ratingPagesFor(_item('Movie')), isEmpty);
  });
}
