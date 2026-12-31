import 'dart:convert';
import 'dart:io';

import 'package:playback_core/playback_core.dart';
import 'package:playback_silo/playback_silo.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import 'silo_test_server.dart';

const _session = '5d1b6a0e-7f3c-4a7e-9a51-2f0c9e8b7a11';

final _profile =
    jsonDecode(File('test/fixtures/device_profile_mpv.json').readAsStringSync())
        as Map<String, dynamic>;

/// The remux decision with its stream at [url].
SiloRoute _decisionWithStream(String url) {
  final decision = fixtureJson('decision_remux.json');
  ((decision['playback_plan'] as Map)['stream'] as Map)['url'] = url;
  return SiloTestServer.json(decision, status: 201);
}

SiloTestServer _server(SiloRoute start) => SiloTestServer({
  capabilitiesPath: SiloTestServer.file('silo/playback_capabilities.json'),
  startPath: start,
  '/api/v2/auth/refresh': SiloTestServer.json({
    'access_token': 'fresh',
    'refresh_token': 'refresh-2',
    'expires_in': 3600,
  }),
});

void main() {
  test(
    'a stream on the server: headers, and the token for the player',
    () async {
      final server = _server(
        SiloTestServer.file('decision_remux.json', status: 201),
      );
      final result = await SiloPlugin(siloTestClient(server))
          .createStreamResolver()
          .resolve(
            siloTestItem('silo/watch_movie.json'),
            deviceProfile: _profile,
          );
      expect(result.requestHeaders, {
        'User-Agent': serverUserAgent,
        'Authorization': 'Bearer access-1',
        'X-Profile-Id': 'p1',
      });
      // The signed reference and the seek stay as Silo wrote them.
      expect(
        result.streamUrl,
        'https://silo.example/api/v2/stream/$_session'
        '?seek=593.4&st=c2lnbmVk&token=access-1',
      );
    },
  );

  test('HLS goes by headers alone', () async {
    final server = _server(
      _decisionWithStream(
        '/api/v2/playback/transcode/$_session/master.m3u8?st=c2lnbmVk',
      ),
    );
    final result = await SiloPlugin(siloTestClient(server))
        .createStreamResolver()
        .resolve(
          siloTestItem('silo/watch_movie.json'),
          deviceProfile: _profile,
        );
    expect(
      result.streamUrl,
      'https://silo.example/api/v2/playback/transcode/$_session/master.m3u8'
      '?st=c2lnbmVk',
    );
    expect(result.requestHeaders['Authorization'], 'Bearer access-1');
  });

  test('a player without headers gets the token on HLS too', () async {
    final server = _server(
      _decisionWithStream(
        '/api/v2/playback/transcode/$_session/master.m3u8?st=c2lnbmVk',
      ),
    );
    final result =
        await SiloPlugin(
          siloTestClient(server),
          environment: () => const SiloPlaybackEnvironment(
            formFactor: 'web',
            platform: 'web',
            traits: SiloPlayerTraits.web,
          ),
        ).createStreamResolver().resolve(
          siloTestItem('silo/watch_movie.json'),
          deviceProfile: _profile,
        );
    expect(
      result.streamUrl,
      'https://silo.example/api/v2/playback/transcode/$_session/master.m3u8'
      '?st=c2lnbmVk&token=access-1',
    );
  });

  test('a proxy node gets no credentials', () async {
    const proxy = 'https://edge.example/stream/v3/$_session?st=c2lnbmVk';
    final server = _server(_decisionWithStream(proxy));
    final result = await SiloPlugin(siloTestClient(server))
        .createStreamResolver()
        .resolve(
          siloTestItem('silo/watch_movie.json'),
          deviceProfile: _profile,
        );
    expect(result.streamUrl, proxy);
    expect(result.requestHeaders, isEmpty);
  });

  test(
    'a token past half its life is refreshed before the stream opens',
    () async {
      final server = _server(
        SiloTestServer.file('decision_remux.json', status: 201),
      );
      final client = siloTestClient(server)
        ..session.setTokens(
          SiloTokens(
            accessToken: 'access-1',
            refreshToken: 'refresh-1',
            expiresAt: siloTestNow.add(const Duration(minutes: 20)),
            lifetime: const Duration(hours: 1),
          ),
        )
        // New tokens are a new login, which drops the profile.
        ..profileId = 'p1';
      final result = await SiloPlugin(client).createStreamResolver().resolve(
        siloTestItem('silo/watch_movie.json'),
        deviceProfile: _profile,
      );
      expect(server.to('/api/v2/auth/refresh'), hasLength(1));
      expect(result.requestHeaders['Authorization'], 'Bearer fresh');
      expect(result.streamUrl, endsWith('&token=fresh'));
    },
  );

  test('only a DLNA renderer goes by the stream reference alone', () async {
    Future<String> urlFor(
      String streamUrl, [
      SiloPlayerTraits traits = SiloPlayerTraits.dlnaRenderer,
    ]) async {
      final server = _server(_decisionWithStream(streamUrl));
      final result =
          await SiloPlugin(
            siloTestClient(server),
            environment: () => SiloPlaybackEnvironment(
              formFactor: 'tv',
              platform: 'dlna',
              traits: traits,
            ),
          ).createStreamResolver().resolve(
            siloTestItem('silo/watch_movie.json'),
            deviceProfile: _profile,
          );
      return result.streamUrl;
    }

    const hls = '/api/v2/playback/transcode/$_session/master.m3u8?st=c2lnbmVk';
    expect(
      await urlFor(hls),
      'https://silo.example/api/v2/playback/transcode/$_session/master.m3u8'
      '?st=c2lnbmVk',
    );
    // Chromecast and AirPlay keep the token, which older Silo servers need.
    expect(
      await urlFor(hls, SiloPlayerTraits.castReceiver),
      endsWith('&token=access-1'),
    );
    // Without a reference it still needs the token.
    expect(
      await urlFor('/api/v2/stream/$_session'),
      'https://silo.example/api/v2/stream/$_session?token=access-1',
    );
  });

  test('a cast receiver gets a nearly fresh token', () async {
    Future<int> refreshesWith(Duration left, SiloPlayerTraits traits) async {
      final server = _server(
        SiloTestServer.file('decision_remux.json', status: 201),
      );
      final client = siloTestClient(server)
        ..session.setTokens(
          SiloTokens(
            accessToken: 'access-1',
            refreshToken: 'refresh-1',
            expiresAt: siloTestNow.add(left),
            lifetime: const Duration(hours: 1),
          ),
        )
        ..profileId = 'p1';
      await SiloPlugin(
        client,
        environment: () => SiloPlaybackEnvironment(traits: traits),
      ).createStreamResolver().resolve(
        siloTestItem('silo/watch_movie.json'),
        deviceProfile: _profile,
      );
      return server.to('/api/v2/auth/refresh').length;
    }

    // 45 minutes left: kept for the phone, renewed for a receiver.
    const left = Duration(minutes: 45);
    expect(await refreshesWith(left, SiloPlayerTraits.aether), 0);
    expect(await refreshesWith(left, SiloPlayerTraits.castReceiver), 1);
    // 57 minutes left is fresh enough for both.
    const fresh = Duration(minutes: 57);
    expect(await refreshesWith(fresh, SiloPlayerTraits.castReceiver), 0);
  });

  group('renewed credentials', () {
    const base = 'https://silo.example';
    StreamResolutionResult stream(String url, Map<String, String> headers) =>
        StreamResolutionResult(
          streamUrl: url,
          mediaSourceId: 'f1',
          playMethod: StreamPlayMethod.directStream,
          requestHeaders: headers,
        );
    const renewed = SiloStreamAuth(
      accessToken: 'access-2',
      profileId: 'p1',
      profileToken: 'pin-2',
    );

    test('replace the account headers and the URL token, nothing else', () {
      final credentials = siloRenewedCredentials(
        stream('$base/api/v2/stream/s?seek=12&st=c2ln&token=access-1#t', {
          'Authorization': 'Bearer access-1',
          'X-Profile-Id': 'p1',
          'X-Profile-Token': 'pin-1',
          'X-Silo-Route': 'r1',
        }),
        renewed,
      );
      expect(
        credentials.streamUrl,
        '$base/api/v2/stream/s?seek=12&st=c2ln&token=access-2#t',
      );
      expect(credentials.requestHeaders, {
        'Authorization': 'Bearer access-2',
        'X-Profile-Id': 'p1',
        'X-Profile-Token': 'pin-2',
        'X-Silo-Route': 'r1',
      });
    });

    test('leave an HLS URL that carries no token as it is', () {
      const url = '$base/api/v2/playback/transcode/s/master.m3u8?st=c2ln';
      final credentials = siloRenewedCredentials(
        stream(url, {'Authorization': 'Bearer access-1'}),
        renewed,
      );
      expect(credentials.streamUrl, url);
      expect(credentials.requestHeaders['Authorization'], 'Bearer access-2');
    });

    test('give a proxy node\'s signed URL nothing', () {
      const url = 'https://edge.example/stream/v3/s?st=c2ln';
      final credentials = siloRenewedCredentials(stream(url, {}), renewed);
      expect(credentials.streamUrl, url);
      expect(credentials.requestHeaders, isEmpty);
    });

    test('encode the new token the way the URL was built', () {
      final credentials = siloRenewedCredentials(
        stream('$base/api/v2/stream/s?token=access-1', {}),
        const SiloStreamAuth(accessToken: 'a+b/c='),
      );
      expect(credentials.streamUrl, '$base/api/v2/stream/s?token=a%2Bb%2Fc%3D');
    });

    test('come from the resolver with the session\'s current token', () async {
      final server = _server(
        SiloTestServer.file('decision_remux.json', status: 201),
      );
      final client = siloTestClient(server);
      final resolver = SiloPlugin(client).createStreamResolver();
      final refresher = resolver as StreamCredentialRefresher;
      final result = await resolver.resolve(
        siloTestItem('silo/watch_movie.json'),
        deviceProfile: _profile,
      );

      // The app renewed its own token since the stream opened.
      client.session.setTokens(
        SiloTokens(
          accessToken: 'access-7',
          refreshToken: 'refresh-7',
          expiresAt: siloTestNow.add(const Duration(minutes: 50)),
          lifetime: const Duration(hours: 1),
        ),
      );
      client.profileId = 'p1';
      final current = await refresher.currentCredentials(result);
      expect(current!.requestHeaders['Authorization'], 'Bearer access-7');
      expect(current.streamUrl, endsWith('&token=access-7'));
      expect(current.expiresAt, siloTestNow.add(const Duration(minutes: 50)));
      expect(server.to('/api/v2/auth/refresh'), isEmpty);

      // A refusal renews it even with time left.
      final forced = await refresher.currentCredentials(result, refresh: true);
      expect(server.to('/api/v2/auth/refresh'), hasLength(1));
      expect(forced!.requestHeaders['Authorization'], 'Bearer fresh');

      // A stream that isn't one of its sessions gets none.
      expect(
        await refresher.currentCredentials(
          stream('$base/api/v2/stream/other', {}),
        ),
        isNull,
      );
    });
  });

  group('siloAuthorizeUrl', () {
    const base = 'https://silo.example';

    test('only Silo\'s stream routes on its own origin', () {
      expect(
        siloAuthorizeUrl(
          '$base/api/v2/stream/s/subtitles/0.vtt?file_id=1',
          base,
          't',
        ),
        '$base/api/v2/stream/s/subtitles/0.vtt?file_id=1&token=t',
      );
      expect(
        siloAuthorizeUrl('$base/api/v2/stream/s', base, 't'),
        '$base/api/v2/stream/s?token=t',
      );
      for (final url in [
        '$base/api/v2/artwork/tmdb/poster/1/w342.abc.webp?exp=1&sig=2',
        '$base/api/v2/playback/transcode/s/master.m3u8?st=x',
        'https://edge.example/api/v2/stream/s?st=x',
      ]) {
        expect(siloAuthorizeUrl(url, base, 't'), url, reason: url);
      }
    });

    test('every media route for a player without headers, never artwork', () {
      expect(
        siloAuthorizeUrl(
          '$base/api/v2/playback/transcode/s/master.m3u8?st=x',
          base,
          't',
          allMedia: true,
        ),
        '$base/api/v2/playback/transcode/s/master.m3u8?st=x&token=t',
      );
      for (final url in [
        '$base/api/v2/artwork/tmdb/poster/1/w342.abc.webp?exp=1&sig=2',
        'https://edge.example/api/v2/playback/transcode/s/master.m3u8',
      ]) {
        expect(
          siloAuthorizeUrl(url, base, 't', allMedia: true),
          url,
          reason: url,
        );
      }
    });

    test('none for a receiver when the URL carries a reference', () {
      for (final url in [
        '$base/api/v2/playback/transcode/s/master.m3u8?st=x',
        '$base/api/v2/stream/s/subtitles/0.vtt?st=x',
      ]) {
        expect(
          siloAuthorizeUrl(url, base, 't', allMedia: true, referenceOnly: true),
          url,
          reason: url,
        );
      }
      expect(
        siloAuthorizeUrl(
          '$base/api/v2/stream/s',
          base,
          't',
          allMedia: true,
          referenceOnly: true,
        ),
        '$base/api/v2/stream/s?token=t',
      );
    });

    test('a URL that has one keeps it; the token is encoded', () {
      expect(
        siloAuthorizeUrl('$base/api/v2/stream/s?token=old', base, 'new'),
        '$base/api/v2/stream/s?token=old',
      );
      expect(
        siloAuthorizeUrl('$base/api/v2/stream/s', base, 'a+b/c='),
        '$base/api/v2/stream/s?token=a%2Bb%2Fc%3D',
      );
    });
  });
}
