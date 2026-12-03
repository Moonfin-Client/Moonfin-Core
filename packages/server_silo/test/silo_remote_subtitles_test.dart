import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import '../../playback_silo/test/silo_contract.dart';
import 'fixture_server.dart';
import 'silo_test_client.dart';

const _film = 'movie-imdb-tt0295701';

ResponseBody Function(RequestOptions) _json(Object body) =>
    (_) => FixtureServer.json(200, jsonEncode(body));

Map<String, dynamic> _body(RequestOptions request) =>
    request.data as Map<String, dynamic>;

final _search = _json({
  'results': [
    {
      'id': 'os-123',
      'provider': 'opensubtitles',
      'release_name': 'xXx.2002.1080p.BluRay',
      'format': 'srt',
      'language': 'en',
      'hearing_impaired': false,
      'downloads': 5120,
      'score': 9.5,
    },
  ],
  'warnings': [],
});

void main() {
  test('searches the default version in Silo\'s language code', () async {
    final server = FixtureServer({
      '/api/v2/catalog/items/$_film': FixtureServer.file(
        'silo/catalog_item_movie.json',
      ),
      '/api/v2/subtitles/search': _search,
    });
    final results = await siloTestClient(
      server,
    ).itemsApi.searchRemoteSubtitles(_film, language: 'eng');
    final body = _body(
      server.requests.lastWhere((r) => r.path.endsWith('/search')),
    );
    expect(body, {
      'media_file_id': '4598',
      'languages': ['en'],
    });
    expect(siloSchemaErrors('SubtitleSearchBody', body), isEmpty);
    expect(results.single['Name'], 'xXx.2002.1080p.BluRay');
    expect(results.single['ProviderName'], 'opensubtitles');
    expect(results.single['DownloadCount'], 5120);
  });

  test('a result downloads as the result Silo found', () async {
    final server = FixtureServer({
      '/api/v2/subtitles/search': _search,
      '/api/v2/subtitles/download': _json({'subtitle': {}}),
    });
    final client = siloTestClient(server);
    client.itemsApi.notePlayingFile(
      _film,
      '4599',
      source: const {'Id': '4599'},
    );
    final result = (await client.itemsApi.searchRemoteSubtitles(
      _film,
      language: 'en',
    )).single;
    await client.itemsApi.downloadRemoteSubtitle(_film, '${result['Id']}');
    final download = _body(server.requests.last);
    expect(download, {
      'media_file_id': '4599',
      'subtitle_id': 'os-123',
      'provider': 'opensubtitles',
      'language': 'en',
      'release_name': 'xXx.2002.1080p.BluRay',
      'score': 9.5,
      'hearing_impaired': false,
    });
    expect(siloSchemaErrors('SubtitleDownloadBody', download), isEmpty);
  });

  test('an id Silo never gave is refused', () {
    final api = siloTestClient(FixtureServer({})).itemsApi;
    expect(
      api.downloadRemoteSubtitle(_film, 'not base64!'),
      throwsArgumentError,
    );
  });

  test('an item lists the subtitles downloaded for its file last', () async {
    final server = FixtureServer({
      '/api/v2/catalog/items/$_film': FixtureServer.file(
        'silo/catalog_item_movie.json',
      ),
      '/api/v2/subtitles/4598': _json({
        'subtitles': [
          for (final id in ['7', '9'])
            {
              'id': id,
              'media_file_id': '4598',
              'provider': 'opensubtitles',
              'language': 'en',
              'format': 'srt',
              'release_name': 'xXx $id',
              'score': 1,
              'hearing_impaired': false,
            },
        ],
      }),
    });
    final items = siloTestClient(server).itemsApi;
    final source =
        ((await items.getItem(_film))['MediaSources'] as List).first
            as Map<String, dynamic>;
    final own = siloSubtitleOrder(source);
    final next = siloNextStreamIndex(source);
    final streams = (source['MediaStreams'] as List).cast<Map>();
    expect(streams.map((s) => s['Index']).toList().sublist(streams.length - 2), [
      next,
      next + 1,
    ]);
    expect(streams.last['Title'], 'xXx 9 (opensubtitles)');
    expect(siloListedSubtitleIndex(source, next), own.length);
    expect(siloListedSubtitleIndex(source, next + 1), own.length + 1);
    expect(
      siloSubtitleCombinedIndex(source, next),
      isNull,
      reason: 'a series preference is never written for one',
    );
  });

  test('the list is read once per page and again after a download', () async {
    final server = FixtureServer({
      '/api/v2/catalog/items/$_film': FixtureServer.file(
        'silo/catalog_item_movie.json',
      ),
      '/api/v2/subtitles/4598': _json({'subtitles': []}),
      '/api/v2/subtitles/search': _search,
      '/api/v2/subtitles/download': _json({'subtitle': {}}),
    });
    final items = siloTestClient(server).itemsApi;
    int reads() =>
        server.requests.where((r) => r.path.endsWith('/4598')).length;
    await items.getItem(_film, fields: 'ProviderIds');
    expect(reads(), 0);
    await items.getItem(_film);
    await items.getItem(_film, mediaSourceId: '4598');
    expect(reads(), 1);
    final found = await items.searchRemoteSubtitles(
      _film,
      language: 'eng',
      mediaSourceId: '4598',
    );
    await items.downloadRemoteSubtitle(_film, found.single['Id'] as String);
    await items.getItem(_film, fields: 'MediaSources,MediaStreams');
    expect(reads(), 2);
  });

  test('the version picked is the one searched', () async {
    final server = FixtureServer({'/api/v2/subtitles/search': _search});
    await siloTestClient(server).itemsApi.searchRemoteSubtitles(
      _film,
      language: 'eng',
      mediaSourceId: '77',
    );
    expect(_body(server.requests.single)['media_file_id'], '77');
  });

  test('an item whose stored subtitles cannot be read still loads', () async {
    final server = FixtureServer({
      '/api/v2/catalog/items/$_film': FixtureServer.file(
        'silo/catalog_item_movie.json',
      ),
    });
    final item = await siloTestClient(server).itemsApi.getItem(_film);
    expect(item['MediaSources'], isNotEmpty);
  });
}
