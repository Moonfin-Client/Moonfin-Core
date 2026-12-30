import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/data/services/iptv/iptv_models.dart';
import 'package:moonfin/data/services/iptv/iptv_source_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemoryCredentials implements CredentialStore {
  final values = <String, String>{};

  @override
  bool get secureStorageUnavailable => false;

  @override
  bool consumeSecureStorageUnavailable() => false;

  @override
  Future<void> saveToken(String serverId, String token) async =>
      values[serverId] = token;

  @override
  Future<String?> getToken(String serverId) async => values[serverId];

  @override
  Future<void> deleteToken(String serverId) async => values.remove(serverId);

  @override
  Future<void> clear() async => values.clear();
}

class _Panel extends Interceptor {
  final requests = <Uri>[];
  bool authorized = true;
  bool failXmltv = false;
  bool untaggedXmltv = false;

  static final _soon = DateTime.now().toUtc().subtract(
    const Duration(minutes: 10),
  );

  static String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year}${two(t.month)}${two(t.day)}${two(t.hour)}${two(t.minute)}00 +0000';
  }

  String get xmltv => untaggedXmltv
      ? '''<tv>
<channel id="espn.us"><display-name>ESPN</display-name></channel>
<channel id="cnn.us"><display-name>CNN</display-name></channel>
<programme start="${_stamp(_soon)}" stop="${_stamp(_soon.add(const Duration(hours: 2)))}" channel="espn.us">
<title>Studio Show</title></programme>
<programme start="${_stamp(_soon)}" stop="${_stamp(_soon.add(const Duration(hours: 2)))}" channel="cnn.us">
<title>Headline Hour</title></programme>
</tv>'''
      : '''<tv>
<channel id="espn.us"><display-name>ESPN</display-name></channel>
<programme start="${_stamp(_soon)}" stop="${_stamp(_soon.add(const Duration(hours: 2)))}" channel="espn.us">
<title>SportsCenter</title><category>Sports</category></programme>
<programme start="${_stamp(_soon.add(const Duration(hours: 2)))}" stop="${_stamp(_soon.add(const Duration(hours: 3)))}" channel="espn.us">
<title>Big Game</title><category>Sports</category></programme>
</tv>''';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    requests.add(options.uri);
    if (options.uri.host == 'nowhere.example') {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
        ),
      );
      return;
    }
    Object? data;
    switch (options.uri.path) {
      case '/player_api.php':
        data = switch (options.uri.queryParameters['action']) {
          null => jsonEncode({
            'user_info': {
              'auth': authorized ? 1 : 0,
              'status': authorized ? 'Active' : 'Disabled',
            },
          }),
          'get_live_categories' => jsonEncode([
            {'category_id': '1', 'category_name': 'US | Sports'},
            {'category_id': '2', 'category_name': 'US | News'},
          ]),
          'get_live_streams' => jsonEncode([
            {
              'num': 1,
              'name': 'ESPN',
              'stream_id': 11,
              'stream_icon': 'http://img/espn.png',
              'epg_channel_id': 'espn.us',
              'category_id': '1',
            },
            {
              'num': 2,
              'name': 'CNN',
              'stream_id': 12,
              'stream_icon': '',
              'epg_channel_id': 'cnn.us',
              'category_id': '2',
            },
          ]),
          _ => '[]',
        };
      case '/xmltv.php':
        if (failXmltv) {
          handler.reject(
            DioException(requestOptions: options, type: DioExceptionType.badResponse),
          );
          return;
        }
        data = utf8.encode(xmltv);
      case '/list.m3u':
        data =
            '#EXTM3U\n#EXTINF:-1 tvg-id="a" group-title="Movies",Alpha\nhttp://h/a.ts\n';
      default:
        handler.reject(
          DioException(requestOptions: options, type: DioExceptionType.connectionError),
        );
        return;
    }
    handler.resolve(Response(requestOptions: options, data: data));
  }
}

IptvPlaylistConfig _xtream({String id = 'p1', bool enabled = true}) =>
    IptvPlaylistConfig(
      id: id,
      name: 'Provider',
      type: IptvPlaylistType.xtreamCodes,
      enabled: enabled,
      serverUrl: 'http://panel.example:8080/',
      username: 'user',
      password: 'pa ss',
    );

Future<(IptvSourceService, _Panel, _MemoryCredentials)> _service({
  Map<String, Object> initial = const {},
}) async {
  SharedPreferences.setMockInitialValues(initial);
  final store = PreferenceStore();
  await store.init();
  final panel = _Panel();
  final credentials = _MemoryCredentials();
  final service = IptvSourceService(
    store,
    credentials: credentials,
    dio: Dio()..interceptors.add(panel),
  );
  await service.init();
  return (service, panel, credentials);
}

void main() {
  test('a playlist is saved, with its password kept apart', () async {
    final (service, _, credentials) = await _service();
    await service.upsertPlaylist(_xtream());

    expect(service.hasEnabledPlaylists, isTrue);
    expect(credentials.values['iptv_playlist_p1'], 'pa ss');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(IptvSourceService.playlistsKey), isNot(contains('pa ss')));

    // A fresh start reads it back, password and all.
    final store = PreferenceStore();
    await store.init();
    final again = IptvSourceService(store, credentials: credentials);
    await again.init();
    expect(again.playlists.single.password, 'pa ss');
    expect(again.playlists.single.username, 'user');
  });

  test('removing a playlist forgets its password and favorites', () async {
    final (service, _, credentials) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.setFavorite('iptv:p1:11', true);
    await service.removePlaylist('p1');
    expect(service.playlists, isEmpty);
    expect(credentials.values, isEmpty);
    expect(service.isFavorite('iptv:p1:11'), isFalse);
  });

  test('a playlist can be switched off and on', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.setPlaylistEnabled('p1', false);
    expect(service.hasEnabledPlaylists, isFalse);
    expect(await service.getChannels(), isEmpty);
    await service.setPlaylistEnabled('p1', true);
    expect(service.hasEnabledPlaylists, isTrue);
  });

  test('the server and its tuners can be switched off and on', () async {
    final (service, _, _) = await _service();
    expect(service.isServerSourceEnabled('plex:dvr:2'), isTrue);
    await service.setServerSourceEnabled('plex:dvr:2', false);
    expect(service.isServerSourceEnabled('plex:dvr:2'), isFalse);
    expect(service.disabledServerSources, {'plex:dvr:2'});

    final store = PreferenceStore();
    await store.init();
    final again = IptvSourceService(store);
    await again.init();
    expect(again.disabledServerSources, {'plex:dvr:2'});

    await service.setServerSourceEnabled('plex:dvr:2', true);
    expect(service.disabledServerSources, isEmpty);
  });

  test('Xtream channels come with their groups, logos and favorites', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.setFavorite('iptv:p1:11', true);

    final channels = await service.getChannels();
    expect(channels.map((c) => c['Name']), ['ESPN', 'CNN']);
    final espn = channels.first;
    expect(espn['Id'], 'iptv:p1:11');
    expect(espn['ChannelNumber'], '1');
    expect(espn['ChannelGroups'], ['US | Sports']);
    expect(espn['SourceId'], 'iptv:p1');
    expect(espn['SourceName'], 'Provider');
    expect(espn['ImageTags'], {'Primary': 'http://img/espn.png'});
    expect((espn['UserData'] as Map)['IsFavorite'], isTrue);
    expect(channels.last['ImageTags'], isEmpty);
    // The stream address, which holds the password, stays out of the data.
    expect(jsonEncode(channels), isNot(contains('pa%20ss')));
  });

  test('a channel plays from its live address, encoded', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    expect(
      await service.resolveStreamUrl('iptv:p1:11'),
      'http://panel.example:8080/live/user/pa%20ss/11.ts',
    );
    expect(await service.resolveStreamUrl('iptv:p1:999'), isNull);
    expect(await service.resolveStreamUrl('iptv:nope:1'), isNull);
    expect(await service.resolveStreamUrl('plain-id'), isNull);
  });

  test('HLS is asked for when the playlist wants it', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(
      _xtream().copyWith(streamFormat: IptvStreamFormat.m3u8),
    );
    expect(
      await service.resolveStreamUrl('iptv:p1:11'),
      endsWith('/11.m3u8'),
    );
  });

  test('an M3U playlist is read and its channels grouped', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(
      const IptvPlaylistConfig(
        id: 'm1',
        name: 'Plain',
        type: IptvPlaylistType.m3u,
        m3uUrl: 'http://lists.example/list.m3u',
      ),
    );
    final channels = await service.getChannels();
    expect(channels.single['Name'], 'Alpha');
    expect(channels.single['ChannelGroups'], ['Movies']);
    expect(await service.resolveStreamUrl('iptv:m1:a'), 'http://h/a.ts');
  });

  test('one playlist failing leaves the others', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.upsertPlaylist(
      const IptvPlaylistConfig(
        id: 'bad',
        name: 'Broken',
        type: IptvPlaylistType.m3u,
        m3uUrl: 'http://nowhere.example/missing.m3u',
      ),
    );
    final channels = await service.getChannels();
    expect(channels.map((c) => c['SourceId']).toSet(), {'iptv:p1'});
  });

  test('the guide lists a channel its programs by its guide id', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();

    final now = DateTime.now();
    final programs = await service.getGuide(
      channelIds: ['iptv:p1:11', 'iptv:p1:12'],
      startDate: now.subtract(const Duration(hours: 1)),
      endDate: now.add(const Duration(hours: 4)),
    );
    expect(programs.map((p) => p['Name']), ['SportsCenter', 'Big Game']);
    expect(programs.every((p) => p['ChannelId'] == 'iptv:p1:11'), isTrue);
    expect(programs.first['IsSports'], isTrue);
    expect(isIptvProgramId(programs.first['Id'] as String), isTrue);
    expect(service.getCachedProgram(programs.first['Id'] as String), isNotNull);
  });

  test('a genre flag keeps only that genre', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    final now = DateTime.now();
    final news = await service.getGuide(
      channelIds: ['iptv:p1:11'],
      startDate: now.subtract(const Duration(hours: 1)),
      endDate: now.add(const Duration(hours: 4)),
      isNews: true,
    );
    expect(news, isEmpty);
  });

  test(
    'isSports keeps untagged programs on sports-grouped channels and drops non-sports channels',
    () async {
      final (service, panel, _) = await _service();
      panel.untaggedXmltv = true;
      await service.upsertPlaylist(_xtream());
      await service.getChannels();
      final now = DateTime.now();
      final sports = await service.getGuide(
        channelIds: ['iptv:p1:11', 'iptv:p1:12'],
        startDate: now.subtract(const Duration(hours: 1)),
        endDate: now.add(const Duration(hours: 4)),
        isSports: true,
      );
      expect(sports.map((p) => p['Name']), ['Studio Show']);
      expect(sports.single['ChannelId'], 'iptv:p1:11');
      expect(sports.single['IsSports'], isTrue);
    },
  );

  test('showings outside the window are left out', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    final now = DateTime.now();
    final later = await service.getGuide(
      channelIds: ['iptv:p1:11'],
      startDate: now.add(const Duration(hours: 2, minutes: 5)),
      endDate: now.add(const Duration(hours: 2, minutes: 30)),
    );
    expect(later.map((p) => p['Name']), ['Big Game']);
  });

  test('a guide that cannot be fetched is an empty guide', () async {
    final (service, panel, _) = await _service();
    panel.failXmltv = true;
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    expect(await service.getGuide(channelIds: ['iptv:p1:11']), isEmpty);
  });

  test('loaded guides can be searched by title', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    final now = DateTime.now();
    await service.getGuide(
      channelIds: ['iptv:p1:11'],
      startDate: now,
      endDate: now.add(const Duration(hours: 1)),
    );
    final found = service.searchCachedPrograms(
      'big gam',
      from: now.subtract(const Duration(hours: 1)),
      to: now.add(const Duration(hours: 6)),
    );
    expect(found.map((p) => p['Name']), ['Big Game']);
    expect(
      service.searchCachedPrograms('', from: now, to: now),
      isEmpty,
    );
  });

  test('testing an Xtream login counts channels and groups', () async {
    final (service, _, _) = await _service();
    final result = await service.testPlaylist(_xtream());
    expect(result.success, isTrue);
    expect(result.channelCount, 2);
    expect(result.groupCount, 2);
    expect(result.accountStatus, 'Active');
  });

  test('a refused login is reported as one', () async {
    final (service, panel, _) = await _service();
    panel.authorized = false;
    final result = await service.testPlaylist(_xtream());
    expect(result.success, isFalse);
    expect(result.failure, IptvTestFailure.authFailed);
  });

  test('an unreachable server and a bad address are told apart', () async {
    final (service, _, _) = await _service();
    final unreachable = await service.testPlaylist(
      _xtream().copyWith(serverUrl: 'http://nowhere.example'),
    );
    expect(unreachable.failure, IptvTestFailure.network);
    final invalid = await service.testPlaylist(
      _xtream().copyWith(serverUrl: 'not a url'),
    );
    expect(invalid.failure, IptvTestFailure.invalidAddress);
  });

  test('an M3U link is tested by reading it', () async {
    final (service, _, _) = await _service();
    final result = await service.testPlaylist(
      const IptvPlaylistConfig(
        id: 'm1',
        name: 'Plain',
        type: IptvPlaylistType.m3u,
        m3uUrl: 'http://lists.example/list.m3u',
      ),
    );
    expect(result.success, isTrue);
    expect(result.channelCount, 1);
    expect(result.groupCount, 1);
  });

  test('loading XMLTV does not notify config listeners', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    var notifications = 0;
    service.addListener(() => notifications++);
    final now = DateTime.now();
    final programs = await service.getGuide(
      channelIds: ['iptv:p1:11'],
      startDate: now.subtract(const Duration(hours: 1)),
      endDate: now.add(const Duration(hours: 4)),
    );
    expect(programs, isNotEmpty);
    expect(notifications, 0);
  });

  test('resolveStreamUrl returns null after disabling a playlist', () async {
    final (service, _, _) = await _service();
    await service.upsertPlaylist(_xtream());
    await service.getChannels();
    expect(await service.resolveStreamUrl('iptv:p1:11'), isNotNull);
    await service.setPlaylistEnabled('p1', false);
    expect(await service.resolveStreamUrl('iptv:p1:11'), isNull);
  });

  test('IptvPlaylistConfig.isValid rejects non-http(s) URLs', () {
    const base = IptvPlaylistConfig(
      id: 'x',
      name: 'Test',
      type: IptvPlaylistType.m3u,
      m3uUrl: 'https://example.com/list.m3u',
    );
    expect(base.isValid, isTrue);
    expect(base.copyWith(m3uUrl: 'file:///etc/passwd').isValid, isFalse);
    expect(base.copyWith(m3uUrl: 'ftp://example.com/list.m3u').isValid, isFalse);
    expect(base.copyWith(xmltvUrl: 'javascript:alert(1)').isValid, isFalse);
  });
}
