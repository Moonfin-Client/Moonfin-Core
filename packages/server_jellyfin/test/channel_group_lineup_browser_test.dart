@TestOn('browser')
library;

import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Jellyfin groups load directly and after a same-server browser redirect',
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
      final lineup = await api.getChannelGroups(userId: 'test-viewer');
      expect(lineup.groupsByChannelId, {
        'station': {'Local'},
      });
      expect(lineup.channels?.single['Id'], 'station');
      expect(lineup.channels?.single['Type'], 'TvChannel');

      client.baseUrl = '$origin/redirecting';
      final redirected = await api.getChannelGroups(userId: 'test-viewer');
      expect(redirected.groupsByChannelId, {
        'redirected-station': {'Local'},
      });
    },
  );
}
