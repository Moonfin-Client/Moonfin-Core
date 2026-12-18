@TestOn('browser')
library;

import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Jellyfin groups accept only direct browser responses and retry after a redirected 404',
    () async {
      final server = spawnHybridUri(
        'support/channel_group_browser_server.dart',
      );
      final origin = await server.stream.first as String;
      final client = JellyfinMediaServerClient(
        baseUrl: '$origin/jellyfin',
        deviceInfo: const DeviceInfo(
          id: 'test',
          name: 'Test',
          appName: 'Moonfin',
          appVersion: '1',
        ),
      )..accessToken = 'test-token';
      addTearDown(client.dispose);

      final api = client.liveTvApi as ChannelGroupApi;
      Future<ChannelGroupLineup> groups() =>
          api.getChannelGroups(userId: 'test-viewer');
      final lineup = await groups();
      expect(lineup.groupsByChannelId, {
        'station': {'Local'},
      });
      expect(lineup.channels?.single['Id'], 'station');
      expect(lineup.channels?.single['Type'], 'TvChannel');

      for (final path in ['redirecting', 'other-server']) {
        client.baseUrl = '$origin/$path';
        final rejected = await groups();
        expect(rejected.endpointAvailable, isFalse, reason: path);
        expect(rejected.channels, isNull);
        expect(rejected.groupsByChannelId, isEmpty);
      }

      // A redirected 404 must not start the missing-plugin cache.
      client.baseUrl = '$origin/recovering';
      expect((await groups()).endpointAvailable, isFalse);
      expect((await groups()).channels?.single['Id'], 'station');
    },
  );
}
