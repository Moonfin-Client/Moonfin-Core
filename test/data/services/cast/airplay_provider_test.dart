import 'dart:async';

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
  bool routePickerShown = false;

  @override
  Future<bool> isAirPlayRoutePickerAvailable() async => true;

  @override
  Future<void> showAirPlayRoutePicker() async {
    routePickerShown = true;
  }
}

class _FakeNativeAirPlayChannel extends Fake implements NativeAirPlayChannel {
  String? loadedUrl;
  String? loadedTitle;
  int? loadedPositionTicks;
  int? loadedTimelineOffsetTicks;

  @override
  Future<void> loadAirPlay({
    required String url,
    String? title,
    int positionTicks = 0,
    int timelineOffsetTicks = 0,
  }) async {
    loadedUrl = url;
    loadedTitle = title;
    loadedPositionTicks = positionTicks;
    loadedTimelineOffsetTicks = timelineOffsetTicks;
  }

  final calls = <String>[];

  @override
  Future<void> seekAirPlay({required int positionTicks}) async =>
      calls.add('seek ${positionTicks ~/ 10000000}');

  @override
  Future<void> stopAirPlay() async => calls.add('stop');

  @override
  Future<void> replaceAirPlayStream({
    required String url,
    int positionTicks = 0,
    int timelineOffsetTicks = 0,
  }) async => calls.add(
    'replace $url at ${positionTicks ~/ 10000000} '
    'from ${timelineOffsetTicks ~/ 10000000}',
  );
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
  final StreamResolutionResult result;
  int? lastStartTimeTicks;

  _FakeResolver(this.result);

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
    lastStartTimeTicks = startTimeTicks;
    return result;
  }
}

/// Starts each replanned stream two seconds before the point asked for, as a
/// remux cut at a keyframe does.
class _FakeReplanner extends _FakeResolver implements StreamReplanner {
  _FakeReplanner(super.result);

  Completer<void>? hold;

  @override
  bool canReplan(StreamResolutionResult current) => true;

  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) async {
    await hold?.future;
    final seconds = request.position.inSeconds;
    return StreamResolutionResult(
      streamUrl: 'stream-$seconds',
      mediaSourceId: 'ms-1',
      playSessionId: 'ps-1',
      playMethod: StreamPlayMethod.directStream,
      timelineOffset: Duration(seconds: seconds - 2),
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

  group('AirPlayProvider.playToTarget resume positioning', () {
    test('Silo direct play / full-VOD HLS passes startTimeTicks to Silo and seeks natively', () async {
      final nativeCast = _FakeNativeCastChannel();
      final nativeAirPlay = _FakeNativeAirPlayChannel();
      final resolver = _FakeResolver(
        const StreamResolutionResult(
          streamUrl: 'https://silo.example/stream.mp4?token=abc',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.directPlay,
          timelineOffset: Duration.zero,
          seeksThroughServer: false,
        ),
      );
      final provider = AirPlayProvider(
        nativeCast,
        nativeAirPlay,
        _FakeClientFactory(_FakeClient(ServerType.silo)),
        resolverBuilder: (_) => resolver,
      );

      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(
          item: _item,
          startPositionTicks: tenMinutesTicks,
        ),
      );

      expect(resolver.lastStartTimeTicks, tenMinutesTicks);
      expect(nativeAirPlay.loadedPositionTicks, tenMinutesTicks);
      expect(nativeAirPlay.loadedTimelineOffsetTicks, 0);
      expect(nativeCast.routePickerShown, isTrue);
      final playback = provider.takeServerPlayback();
      expect(playback?.resolution.timelineOffset, Duration.zero);
      expect(playback?.positionsOnMediaTimeline, isTrue);
    });

    test('Silo growing-manifest HLS remux (seeksThroughServer) starts native at 0', () async {
      final nativeCast = _FakeNativeCastChannel();
      final nativeAirPlay = _FakeNativeAirPlayChannel();
      final resolver = _FakeResolver(
        const StreamResolutionResult(
          streamUrl: 'https://silo.example/hls/master.m3u8?token=abc',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.directStream,
          timelineOffset: Duration(seconds: 600),
          seeksThroughServer: true,
        ),
      );
      final provider = AirPlayProvider(
        nativeCast,
        nativeAirPlay,
        _FakeClientFactory(_FakeClient(ServerType.silo)),
        resolverBuilder: (_) => resolver,
      );

      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(
          item: _item,
          startPositionTicks: tenMinutesTicks,
        ),
      );

      expect(resolver.lastStartTimeTicks, tenMinutesTicks);
      expect(nativeAirPlay.loadedPositionTicks, 0);
      expect(nativeAirPlay.loadedTimelineOffsetTicks, tenMinutesTicks);
      final playback = provider.takeServerPlayback();
      expect(
        playback?.resolution.timelineOffset,
        const Duration(seconds: 600),
      );
      expect(playback?.positionsOnMediaTimeline, isTrue);
    });

    // A remux cut at the keyframe before the resume point starts early.
    test('Silo remux cut before the resume point seeks the difference natively', () async {
      final nativeCast = _FakeNativeCastChannel();
      final nativeAirPlay = _FakeNativeAirPlayChannel();
      final resolver = _FakeResolver(
        const StreamResolutionResult(
          streamUrl: 'https://silo.example/hls/master.m3u8?token=abc',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.directStream,
          timelineOffset: Duration(milliseconds: 593400),
          seeksThroughServer: true,
        ),
      );
      final provider = AirPlayProvider(
        nativeCast,
        nativeAirPlay,
        _FakeClientFactory(_FakeClient(ServerType.silo)),
        resolverBuilder: (_) => resolver,
      );

      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(
          item: _item,
          startPositionTicks: tenMinutesTicks,
        ),
      );

      expect(nativeAirPlay.loadedPositionTicks, 66000000);
      expect(nativeAirPlay.loadedTimelineOffsetTicks, 5934000000);
    });

    test('Silo stream with timelineOffset subtracts offset from native seek', () async {
      final nativeCast = _FakeNativeCastChannel();
      final nativeAirPlay = _FakeNativeAirPlayChannel();
      final resolver = _FakeResolver(
        const StreamResolutionResult(
          streamUrl: 'https://silo.example/hls/master.m3u8?token=abc',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.transcode,
          timelineOffset: Duration(seconds: 590),
          seeksThroughServer: false,
        ),
      );
      final provider = AirPlayProvider(
        nativeCast,
        nativeAirPlay,
        _FakeClientFactory(_FakeClient(ServerType.silo)),
        resolverBuilder: (_) => resolver,
      );

      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(
          item: _item,
          startPositionTicks: tenMinutesTicks,
        ),
      );

      expect(resolver.lastStartTimeTicks, tenMinutesTicks);
      expect(nativeAirPlay.loadedPositionTicks, 10 * 10000000);
      expect(nativeAirPlay.loadedTimelineOffsetTicks, 590 * 10000000);
    });

    for (final serverType in [
      ServerType.jellyfin,
      ServerType.emby,
      ServerType.plex,
    ]) {
      test('$serverType resolves at null and seeks natively to startPositionTicks', () async {
        final nativeCast = _FakeNativeCastChannel();
        final nativeAirPlay = _FakeNativeAirPlayChannel();
        final resolver = _FakeResolver(
          const StreamResolutionResult(
            streamUrl: 'https://media.example/video.mp4',
            mediaSourceId: 'ms-1',
            playSessionId: 'ps-1',
            playMethod: StreamPlayMethod.directPlay,
          ),
        );
        final provider = AirPlayProvider(
          nativeCast,
          nativeAirPlay,
          _FakeClientFactory(_FakeClient(serverType)),
          resolverBuilder: (_) => resolver,
        );

        await provider.playToTarget(
          _target,
          PlaybackSelection.serverDefaults(
            item: _item,
            startPositionTicks: tenMinutesTicks,
          ),
        );

        expect(resolver.lastStartTimeTicks, isNull);
        expect(nativeAirPlay.loadedPositionTicks, tenMinutesTicks);
        expect(nativeCast.routePickerShown, isTrue);
      });
    }

    test('null or zero startPositionTicks passes 0 to native', () async {
      final nativeCast = _FakeNativeCastChannel();
      final nativeAirPlay = _FakeNativeAirPlayChannel();
      final resolver = _FakeResolver(
        const StreamResolutionResult(
          streamUrl: 'https://silo.example/stream.mp4',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.directPlay,
        ),
      );
      final provider = AirPlayProvider(
        nativeCast,
        nativeAirPlay,
        _FakeClientFactory(_FakeClient(ServerType.silo)),
        resolverBuilder: (_) => resolver,
      );

      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(item: _item, startPositionTicks: null),
      );
      expect(nativeAirPlay.loadedPositionTicks, 0);
    });
  });

  group('AirPlayProvider.seek', () {
    late _FakeNativeAirPlayChannel native;
    late _FakeReplanner server;
    late AirPlayProvider provider;

    Future<void> cast({bool throughServer = false}) async {
      native = _FakeNativeAirPlayChannel();
      server = _FakeReplanner(
        StreamResolutionResult(
          streamUrl: 'stream-600',
          mediaSourceId: 'ms-1',
          playSessionId: 'ps-1',
          playMethod: StreamPlayMethod.directStream,
          timelineOffset: const Duration(seconds: 598),
          seeksThroughServer: throughServer,
        ),
      );
      provider = AirPlayProvider(
        _FakeNativeCastChannel(),
        native,
        _FakeClientFactory(_FakeClient(ServerType.jellyfin)),
        resolverBuilder: (_) => server,
      );
      await provider.playToTarget(
        _target,
        PlaybackSelection.serverDefaults(
          item: _item,
          startPositionTicks: tenMinutesTicks,
        ),
      );
    }

    Future<void> seek(int seconds) => provider.seek(
      CastTargetKind.airPlay,
      positionTicks: seconds * 10000000,
    );

    test('before the stream starts, asks the server for one there', () async {
      await cast();
      await seek(300);
      expect(native.calls, ['replace stream-300 at 2 from 298']);
    });

    test('within the stream, stays in the player', () async {
      await cast();
      await seek(700);
      expect(native.calls, ['seek 700']);
    });

    test('in a stream made as it plays, always asks the server', () async {
      await cast(throughServer: true);
      await seek(3000);
      expect(native.calls, ['replace stream-3000 at 2 from 2998']);
    });

    test('while one is served, only the latest follows', () async {
      await cast();
      server.hold = Completer<void>();
      final first = seek(300);
      await seek(200);
      await seek(100);
      server.hold!.complete();
      await first;
      expect(native.calls.last, 'replace stream-100 at 2 from 98');
      expect(native.calls, hasLength(2));
    });

    test('stopped while the server answers, replaces nothing', () async {
      await cast();
      server.hold = Completer<void>();
      final first = seek(300);
      await provider.stop(CastTargetKind.airPlay);
      server.hold!.complete();
      await first;
      expect(native.calls, ['stop']);
    });
  });
}
