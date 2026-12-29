import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/airplay_provider.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/cast/native_airplay_channel.dart';
import 'package:moonfin/data/services/cast/native_cast_channel.dart';
import 'package:moonfin/data/services/cast/playback_selection.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class _FakeNativeCastChannel extends Fake implements NativeCastChannel {
  @override
  Future<bool> isAirPlayRoutePickerAvailable() async => true;

  @override
  Future<void> showAirPlayRoutePicker() async {}
}

class _FakeNativeAirPlayChannel extends Fake implements NativeAirPlayChannel {
  int? loadedPositionTicks;

  @override
  Future<void> loadAirPlay({
    required String url,
    String? title,
    int positionTicks = 0,
  }) async {
    loadedPositionTicks = positionTicks;
  }
}

class _FakeClient extends Fake implements MediaServerClient {
  @override
  final ServerType serverType;

  @override
  String? get accessToken => 'tok';

  _FakeClient(this.serverType);
}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  final MediaServerClient _client;

  _FakeClientFactory(this._client);

  @override
  MediaServerClient? getClientIfExists(String serverId) => _client;
}

class _FakeResolver extends MediaStreamResolver {
  String? asked;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    asked =
        'source=$mediaSourceId pinned=$pinMediaSource audio=$audioStreamIndex '
        'subtitle=$subtitleStreamIndex start=$startTimeTicks '
        'direct=$enableDirectPlay/$enableDirectStream';
    return const StreamResolutionResult(
      streamUrl: 'https://media.example/video.mp4',
      mediaSourceId: 'ms-1',
      playSessionId: 'ps-1',
      playMethod: StreamPlayMethod.directPlay,
    );
  }
}

const _target = CastTarget(
  id: 'airplay-system-picker',
  kind: CastTargetKind.airPlay,
  title: 'AirPlay',
);

final _item = AggregatedItem(
  id: 'item-1',
  serverId: 'srv-1',
  rawData: const {'Id': 'item-1', 'Name': 'Test Movie', 'Type': 'Movie'},
);

void main() {
  const tenMinutesTicks = 600 * 10000000;

  for (final serverType in [
    ServerType.jellyfin,
    ServerType.emby,
    ServerType.plex,
  ]) {
    group('AirPlay on $serverType', () {
      late _FakeNativeAirPlayChannel native;
      late _FakeResolver resolver;
      late AirPlayProvider provider;

      setUp(() {
        native = _FakeNativeAirPlayChannel();
        resolver = _FakeResolver();
        provider = AirPlayProvider(
          _FakeNativeCastChannel(),
          native,
          _FakeClientFactory(_FakeClient(serverType)),
          resolverBuilder: (_) => resolver,
        );
      });

      test('the picks go to the server and the start to the player', () async {
        await provider.playToTarget(
          _target,
          PlaybackSelection(
            item: _item,
            startPositionTicks: tenMinutesTicks,
            mediaSourceId: 'version-4k',
            pinMediaSource: true,
            audioStreamIndex: 2,
            subtitleStreamIndex: 5,
          ),
        );

        expect(
          resolver.asked,
          'source=version-4k pinned=true audio=2 subtitle=5 start=null '
          'direct=false/false',
        );
        expect(native.loadedPositionTicks, tenMinutesTicks);
      });

      test('subtitles off alone keeps direct play', () async {
        await provider.playToTarget(
          _target,
          PlaybackSelection(
            item: _item,
            startPositionTicks: null,
            mediaSourceId: null,
            pinMediaSource: false,
            audioStreamIndex: null,
            subtitleStreamIndex: -1,
          ),
        );

        expect(
          resolver.asked,
          'source=null pinned=false audio=null subtitle=-1 start=null '
          'direct=true/true',
        );
        expect(native.loadedPositionTicks, 0);
      });
    });
  }
}
