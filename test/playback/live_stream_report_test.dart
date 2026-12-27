import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

class _FakePlaybackApi extends Fake implements PlaybackApi {
  /// Each request, with the live stream id it carried.
  final List<(String, Object?)> requests = [];

  /// How many of the next stop reports fail.
  int failingStops = 0;

  @override
  Future<void> reportPlaybackStart(Map<String, dynamic> info) async =>
      requests.add(('start', info['LiveStreamId']));

  @override
  Future<void> reportPlaybackProgress(Map<String, dynamic> info) async =>
      requests.add(('progress', info['LiveStreamId']));

  @override
  Future<void> reportPlaybackStopped(Map<String, dynamic> info) async {
    requests.add(('stop', info['LiveStreamId']));
    if (failingStops > 0) {
      failingStops--;
      throw Exception('stop failed');
    }
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) async =>
      requests.add(('close', liveStreamId));
}

class _FakeClient extends Fake implements MediaServerClient {
  @override
  final _FakePlaybackApi playbackApi = _FakePlaybackApi();
}

const _channel = <String, dynamic>{'Id': 'channel-1', 'Type': 'TvChannel'};

StreamResolutionResult _resolution(StreamPlayMethod playMethod) =>
    StreamResolutionResult(
      streamUrl: 'https://example.test/stream',
      mediaSourceId: 'source-1',
      liveStreamId: 'live-1',
      playSessionId: 'session-1',
      playMethod: playMethod,
    );

void main() {
  for (final (server, newService)
      in <(String, PlayerService Function(MediaServerClient))>[
        ('Jellyfin', PlaySessionService.new),
        ('Emby', EmbyPlaySessionService.new),
      ]) {
    group(server, () {
      late _FakeClient client;
      late PlayerService service;

      setUp(() {
        client = _FakeClient();
        service = newService(client);
      });

      for (final method in [
        StreamPlayMethod.directStream,
        StreamPlayMethod.transcode,
      ]) {
        test(
          'a $method channel is released by its stop report alone',
          () async {
            final resolution = _resolution(method);
            await service.onPlaybackStart(_channel, resolution);
            await service.onPlaybackProgress(
              _channel,
              resolution,
              Duration.zero,
            );
            await service.onPlaybackStop(_channel, resolution, Duration.zero);

            expect(client.playbackApi.requests, [
              ('start', 'live-1'),
              ('progress', 'live-1'),
              ('stop', 'live-1'),
            ]);
          },
        );
      }

      test('a repeated stop does not release the channel again', () async {
        final resolution = _resolution(StreamPlayMethod.directStream);
        await service.onPlaybackStart(_channel, resolution);
        await service.onPlaybackStop(_channel, resolution, Duration.zero);
        await service.onPlaybackStop(
          _channel,
          resolution,
          Duration.zero,
          releaseLiveStream: false,
        );

        expect(client.playbackApi.requests, [
          ('start', 'live-1'),
          ('stop', 'live-1'),
          ('stop', null),
        ]);
      });

      test('a channel stopped before it started is closed directly', () async {
        final resolution = _resolution(StreamPlayMethod.directStream);
        await service.onPlaybackStop(_channel, resolution, Duration.zero);

        expect(client.playbackApi.requests, [
          ('stop', null),
          ('close', 'live-1'),
        ]);
      });

      test(
        'a direct-played channel still open at stop is closed directly',
        () async {
          final resolution = _resolution(StreamPlayMethod.directPlay);
          await service.onPlaybackStart(_channel, resolution);
          await service.onPlaybackStop(_channel, resolution, Duration.zero);

          expect(client.playbackApi.requests, [
            ('start', null),
            ('stop', null),
            ('close', 'live-1'),
          ]);
        },
      );

      test('a direct-played channel is never reported', () async {
        final resolution = _resolution(StreamPlayMethod.directPlay);
        await service.onPlaybackStart(_channel, resolution);
        await service.onPlaybackProgress(_channel, resolution, Duration.zero);
        await service.onPlaybackStop(
          _channel,
          resolution,
          Duration.zero,
          releaseLiveStream: false,
        );

        expect(client.playbackApi.requests, [
          ('start', null),
          ('progress', null),
          ('stop', null),
        ]);
      });

      if (server == 'Emby') {
        test('a failed stop is neither sent again nor closed', () async {
          final resolution = _resolution(StreamPlayMethod.directStream);
          await service.onPlaybackStart(_channel, resolution);
          client.playbackApi.failingStops = 1;
          await expectLater(
            service.onPlaybackStop(_channel, resolution, Duration.zero),
            throwsException,
          );

          expect(client.playbackApi.requests, [
            ('start', 'live-1'),
            ('stop', 'live-1'),
          ]);
        });
      } else {
        test('a failed stop that releases the channel is sent again', () async {
          final resolution = _resolution(StreamPlayMethod.directStream);
          await service.onPlaybackStart(_channel, resolution);
          client.playbackApi.failingStops = 1;
          await service.onPlaybackStop(_channel, resolution, Duration.zero);

          expect(client.playbackApi.requests, [
            ('start', 'live-1'),
            ('stop', 'live-1'),
            ('stop', 'live-1'),
          ]);
        });

        test('a failed stop is only sent again once', () async {
          final resolution = _resolution(StreamPlayMethod.directStream);
          await service.onPlaybackStart(_channel, resolution);
          client.playbackApi.failingStops = 2;
          await expectLater(
            service.onPlaybackStop(_channel, resolution, Duration.zero),
            throwsException,
          );

          expect(client.playbackApi.requests, [
            ('start', 'live-1'),
            ('stop', 'live-1'),
            ('stop', 'live-1'),
          ]);
        });
      }
    });
  }
}
