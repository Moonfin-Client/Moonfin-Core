import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/iptv/composite_live_tv_client.dart';
import 'package:moonfin/data/services/iptv/iptv_models.dart';
import 'package:moonfin/data/services/iptv/iptv_source_service.dart';
import 'package:moonfin/playback/iptv_media_stream_resolver.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _MockImageApi extends Mock implements ImageApi {}

class _MockResolver extends Mock implements MediaStreamResolver {}

class _MockPlayerService extends Mock implements PlayerService {}

class _FakePanel extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final data = switch (options.uri.queryParameters['action']) {
      'get_live_categories' => jsonEncode([
        {'category_id': '1', 'category_name': 'Sports'},
      ]),
      'get_live_streams' => jsonEncode([
        {
          'num': 10,
          'name': 'ESPN Direct',
          'stream_id': 99,
          'stream_icon': 'https://logo.example/espn.png',
          'epg_channel_id': 'espn.us',
          'category_id': '1',
        },
      ]),
      _ => '{}',
    };
    handler.resolve(Response(requestOptions: options, data: data));
  }
}

Future<IptvSourceService> _iptvService() async {
  SharedPreferences.setMockInitialValues({});
  final store = PreferenceStore();
  await store.init();
  final service = IptvSourceService(
    store,
    dio: Dio()..interceptors.add(_FakePanel()),
  );
  await service.init();
  await service.upsertPlaylist(
    const IptvPlaylistConfig(
      id: 'pl1',
      name: 'Dispatcharr',
      type: IptvPlaylistType.xtreamCodes,
      serverUrl: 'https://panel.example:47443',
      username: 'u',
      password: 'p',
    ),
  );
  return service;
}

void main() {
  test('merges server and IPTV channels and tags server source', () async {
    final server = _MockClient();
    final serverLiveTv = _MockLiveTvApi();
    final serverImages = _MockImageApi();
    when(() => server.serverType).thenReturn(ServerType.plex);
    when(() => server.liveTvApi).thenReturn(serverLiveTv);
    when(() => server.imageApi).thenReturn(serverImages);
    when(
      () => serverLiveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'srv-1', 'Name': 'Local NBC'},
        ],
      },
    );

    final iptv = await _iptvService();
    final composite = CompositeLiveTvMediaServerClient(server, iptv);
    final result = await composite.liveTvApi.getChannels();
    final items = (result['Items'] as List).cast<Map<String, dynamic>>();

    expect(items.map((c) => c['Name']), ['Local NBC', 'ESPN Direct']);
    expect(items.first['SourceId'], IptvSourceService.serverSourceId);
    expect(items.first['SourceName'], 'Plex');
    expect(items.last['SourceId'], 'iptv:pl1');
    expect(items.last['SourceName'], 'Dispatcharr');
    expect(items.last['ChannelGroups'], ['Sports']);

    // Turning off server Live TV hides server channels while keeping IPTV.
    await iptv.setServerSourceEnabled(IptvSourceService.serverSourceId, false);
    final onlyIptv = await composite.liveTvApi.getChannels();
    expect(
      (onlyIptv['Items'] as List).map((c) => (c as Map)['Name']),
      ['ESPN Direct'],
    );
  });

  test('IptvAwareImageApi returns direct URLs untouched', () {
    final inner = _MockImageApi();
    when(
      () => inner.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('http://server/Images/Primary');

    final api = IptvAwareImageApi(inner);
    expect(
      api.getPrimaryImageUrl(
        'iptv:pl1:99',
        tag: 'https://logo.example/espn.png',
      ),
      'https://logo.example/espn.png',
    );
    expect(
      api.getPrimaryImageUrl('srv-1', tag: 'abc123'),
      'http://server/Images/Primary',
    );
  });

  test('IptvMediaStreamResolver direct-plays IPTV channels only', () async {
    final iptv = await _iptvService();
    await iptv.getChannels();
    final inner = _MockResolver();
    const serverResult = StreamResolutionResult(
      streamUrl: 'http://server/stream',
      mediaSourceId: 'srv-1',
      playMethod: StreamPlayMethod.directPlay,
      container: 'ts',
      mediaType: 'Video',
    );
    when(
      () => inner.resolve(
        any(),
        deviceProfile: any(named: 'deviceProfile'),
        maxStreamingBitrate: any(named: 'maxStreamingBitrate'),
        audioStreamIndex: any(named: 'audioStreamIndex'),
        subtitleStreamIndex: any(named: 'subtitleStreamIndex'),
        startTimeTicks: any(named: 'startTimeTicks'),
        mediaSourceId: any(named: 'mediaSourceId'),
        pinMediaSource: any(named: 'pinMediaSource'),
        enableDirectPlay: any(named: 'enableDirectPlay'),
        enableDirectStream: any(named: 'enableDirectStream'),
        enableTranscoding: any(named: 'enableTranscoding'),
      ),
    ).thenAnswer((_) async => serverResult);

    final resolver = IptvMediaStreamResolver(inner: inner, iptv: iptv);
    final iptvItem = AggregatedItem(
      id: 'iptv:pl1:99',
      serverId: 'https://server',
      rawData: const {'Id': 'iptv:pl1:99'},
    );
    final res = await resolver.resolve(iptvItem);
    expect(res.streamUrl, 'https://panel.example:47443/live/u/p/99.ts');
    expect(res.playMethod, StreamPlayMethod.directPlay);
    expect(res.container, 'ts');
    expect(resolver.canReplan(res), isFalse);
    expect(await resolver.currentCredentials(res), isNull);

    final srvItem = AggregatedItem(
      id: 'srv-1',
      serverId: 'https://server',
      rawData: const {'Id': 'srv-1'},
    );
    expect((await resolver.resolve(srvItem)).streamUrl, 'http://server/stream');
  });

  test('IptvAwarePlayerService suppresses reports for IPTV channels', () async {
    final inner = _MockPlayerService();
    const res = StreamResolutionResult(
      streamUrl: 'https://panel.example/live/u/p/99.ts',
      mediaSourceId: 'iptv:pl1:99',
      playMethod: StreamPlayMethod.directPlay,
      container: 'ts',
      mediaType: 'Video',
    );
    final svc = IptvAwarePlayerService(inner);
    final iptvItem = AggregatedItem(
      id: 'iptv:pl1:99',
      serverId: 's',
      rawData: const {'Id': 'iptv:pl1:99'},
    );
    await svc.onPlaybackStart(iptvItem, res);
    await svc.onPlaybackProgress(iptvItem, res, const Duration(seconds: 5));
    await svc.onPlaybackStop(iptvItem, res, const Duration(seconds: 10));
    await svc.stopTranscoding(res);
    verifyZeroInteractions(inner);
  });
}
