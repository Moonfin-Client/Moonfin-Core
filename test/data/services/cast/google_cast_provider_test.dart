import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/cast/google_cast_provider.dart';
import 'package:moonfin/data/services/cast/native_cast_channel.dart';
import 'package:moonfin/data/services/cast/playback_selection.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

const _minute = 60 * 10000000;

/// Records what the provider asks the receiver to do.
class _FakeNative extends Fake implements NativeCastChannel {
  final calls = <String>[];

  @override
  Future<void> startGoogleCastSession({
    required String targetId,
    required String streamUrl,
    required String title,
    String? contentType,
    String? subtitle,
    String? posterUrl,
    List<Map<String, dynamic>>? queueItems,
    int? startPositionTicks,
  }) async {
    calls.add('load $streamUrl at ${(startPositionTicks ?? 0) ~/ _minute}');
  }

  @override
  Future<void> seekGoogleCast({required int positionTicks}) async =>
      calls.add('seek ${positionTicks ~/ _minute}');

  @override
  Future<void> pauseGoogleCast() async => calls.add('pause');

  @override
  Future<void> playGoogleCast() async => calls.add('play');

  @override
  Future<void> stopGoogleCastSession() async => calls.add('stop');
}

class _FakeClient extends Fake implements MediaServerClient {
  @override
  ServerType get serverType => ServerType.jellyfin;
}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String serverId) => _FakeClient();
}

StreamResolutionResult _stream(int startMinute, {bool throughServer = true}) =>
    StreamResolutionResult(
      streamUrl: 'stream-$startMinute',
      mediaSourceId: 'source',
      playMethod: StreamPlayMethod.directStream,
      timelineOffset: Duration(minutes: startMinute),
      seeksThroughServer: throughServer,
    );

/// A server that starts each stream where it's asked (Silo's remux).
class _FakeReplanner extends MediaStreamResolver implements StreamReplanner {
  _FakeReplanner({this.throughServer = true});

  final bool throughServer;
  final replans = <int>[];

  /// Holds each replan until completed, when set.
  Completer<void>? hold;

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
  }) async => _stream(30, throughServer: throughServer);

  @override
  bool canReplan(StreamResolutionResult current) => true;

  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) async {
    final minute = request.position.inMinutes;
    replans.add(minute);
    await hold?.future;
    return _stream(minute);
  }
}

const _target = CastTarget(
  id: 'tv',
  kind: CastTargetKind.googleCast,
  title: 'Google TV',
);

final _film = AggregatedItem(
  id: 'film',
  serverId: 'srv',
  rawData: const {'Id': 'film', 'Name': 'Film', 'Type': 'Movie'},
);

void main() {
  late _FakeNative native;
  late _FakeReplanner server;
  late GoogleCastProvider provider;

  Future<void> cast({bool throughServer = true}) async {
    native = _FakeNative();
    server = _FakeReplanner(throughServer: throughServer);
    provider = GoogleCastProvider(
      native,
      _FakeClientFactory(),
      resolverBuilder: (_) => server,
    );
    await provider.playToTarget(
      _target,
      PlaybackSelection(
        item: _film,
        startPositionTicks: 30 * _minute,
        mediaSourceId: null,
        pinMediaSource: false,
        audioStreamIndex: null,
        subtitleStreamIndex: null,
      ),
    );
  }

  test('a stream the server started at the resume point starts there',
      () async {
    await cast();
    expect(native.calls, ['load stream-30 at 0']);
  });

  test('a seek in a stream the receiver can\'t seek asks the server for one '
      'that starts there, back before the resume point too', () async {
    await cast();
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(server.replans, [10]);
    expect(native.calls.last, 'load stream-10 at 0');
  });

  test('a stream the receiver can seek is seeked there, on its own timeline',
      () async {
    await cast(throughServer: false);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 40 * _minute);
    expect(server.replans, isEmpty);
    expect(native.calls.last, 'seek 10');
  });

  test('seeks while the server answers keep only the latest', () async {
    await cast();
    server.hold = Completer<void>();
    final first = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await provider.seek(CastTargetKind.googleCast, positionTicks: 20 * _minute);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 5 * _minute);
    server.hold!.complete();
    await first;
    expect(server.replans, [10, 5]);
    expect(native.calls.last, 'load stream-5 at 0');
  });

  test('a paused cast stays paused on the new stream', () async {
    await cast();
    await provider.pause(CastTargetKind.googleCast);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(native.calls.sublist(native.calls.length - 2), [
      'load stream-10 at 0',
      'pause',
    ]);
  });

  test('a cast stopped while the server answers loads nothing', () async {
    await cast();
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    native.calls.clear();
    await provider.stop(CastTargetKind.googleCast);
    server.hold!.complete();
    await seek;
    expect(native.calls.where((c) => c.startsWith('load')), isEmpty);
  });
}
