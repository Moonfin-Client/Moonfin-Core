import 'package:dio/dio.dart';
import 'package:server_plex/src/api/plex_live_tv_api.dart';
import 'package:test/test.dart';

class _FakeServer extends Interceptor {
  final requests = <RequestOptions>[];
  bool failDvrs = false;

  Object? _answer(RequestOptions options) => switch (options.uri.path) {
    '/livetv/dvrs' => {
      'MediaContainer': {
        'Dvr': [
          {
            'key': '2',
            'epgIdentifier': 'tv.plex.providers.epg.xmltv:2',
            'lineupTitle': 'Dispatcharr',
          },
          {
            'key': '5',
            'epgIdentifier': 'tv.plex.providers.epg.xmltv:5',
            'Device': [
              {'model': 'HDHomeRun Prime'},
            ],
          },
        ],
      },
    },
    '/tv.plex.providers.epg.xmltv:2/lineups/dvr/channels' => {
      'MediaContainer': {
        'Channel': [
          {'id': '4', 'vcn': '4', 'title': 'USA Teletubbies'},
        ],
      },
    },
    '/tv.plex.providers.epg.xmltv:5/lineups/dvr/channels' => {
      'MediaContainer': {
        'Channel': [
          {'id': '7', 'vcn': '7', 'title': 'Local News'},
        ],
      },
    },
    '/lineups/plex/channels' => {
      'MediaContainer': {
        'Channel': [
          {
            'id': 'abc-1',
            'title': 'CW Forever',
            'category': 'Classics',
            'genres': ['Drama', ' '],
          },
        ],
      },
    },
    _ => {'MediaContainer': <String, dynamic>{}},
  };

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    requests.add(options);
    if (failDvrs && options.uri.path == '/livetv/dvrs') {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
        ),
      );
      return;
    }
    handler.resolve(Response(requestOptions: options, data: _answer(options)));
  }
}

(PlexLiveTvApi, _FakeServer) _api() {
  final server = _FakeServer();
  final dio = Dio()..interceptors.add(server);
  return (PlexLiveTvApi(dio), server);
}

Future<List<String>> _channelNames(PlexLiveTvApi api) async {
  final result = await api.getChannels();
  return [for (final c in result['Items'] as List) (c as Map)['Name'] as String];
}

void main() {
  test('every tuner and the free channels are offered as sources', () async {
    final (api, _) = _api();
    final sources = await api.getTunerSources();
    expect(sources.map((s) => s.id), [
      'plex:dvr:2',
      'plex:dvr:5',
      'plex:cloud',
    ]);
    expect(sources.map((s) => s.name), [
      'Dispatcharr',
      'HDHomeRun Prime',
      'Plex Live TV (Free)',
    ]);
    expect(sources.map((s) => s.kind), ['dvr', 'dvr', 'cloud']);
  });

  test('channels say which source they came from', () async {
    final (api, _) = _api();
    final items = (await api.getChannels())['Items'] as List;
    final byName = <String, Map>{
      for (final c in items) (c as Map)['Name'] as String: c,
    };
    expect(byName['USA Teletubbies']!['SourceId'], 'plex:dvr:2');
    expect(byName['USA Teletubbies']!['SourceName'], 'Dispatcharr');
    expect(byName['Local News']!['SourceId'], 'plex:dvr:5');
    expect(byName['CW Forever']!['SourceId'], 'plex:cloud');
    expect(byName['CW Forever']!['ChannelGroups'], ['Classics', 'Drama']);
    expect(byName['USA Teletubbies']!.containsKey('ChannelGroups'), isFalse);
  });

  test('a tuner that is switched off leaves the lineup and comes back when re-enabled', () async {
    final (api, server) = _api();
    api.setDisabledSourceIds({'plex:dvr:5'});
    expect(await _channelNames(api), ['USA Teletubbies', 'CW Forever']);
    expect(
      server.requests.map((r) => r.uri.path),
      isNot(contains('/tv.plex.providers.epg.xmltv:5/lineups/dvr/channels')),
    );
    api.setDisabledSourceIds(const {});
    expect(api.disabledSourceIds, isEmpty);
    expect(await _channelNames(api), hasLength(3));
  });

  test('the free channels can be switched off', () async {
    final (api, server) = _api();
    api.setDisabledSourceIds({'plex:cloud'});
    expect(await _channelNames(api), ['USA Teletubbies', 'Local News']);
    expect(
      server.requests.map((r) => r.uri.path),
      isNot(contains('/lineups/plex/channels')),
    );
  });

  test('a disabled tuner is left out of the guide too', () async {
    final (api, server) = _api();
    api.setDisabledSourceIds({'plex:dvr:2', 'plex:dvr:5'});
    final guide = await api.getGuide(
      startDate: DateTime.utc(2026, 9, 11, 10),
      endDate: DateTime.utc(2026, 9, 11, 13),
    );
    expect(guide['Items'], isEmpty);
    expect(
      server.requests.where((r) => r.uri.path.endsWith('/grid')),
      isEmpty,
    );
  });

  test('getTunerSources still offers free channels when /livetv/dvrs fails', () async {
    final (api, server) = _api();
    server.failDvrs = true;
    final sources = await api.getTunerSources();
    expect(sources.map((s) => s.id), ['plex:cloud']);
  });
}
