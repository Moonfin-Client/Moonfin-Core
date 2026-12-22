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
    bool autoplay = true,
  }) async {
    calls.add(
      'load $streamUrl at ${(startPositionTicks ?? 0) ~/ _minute}'
      '${autoplay ? '' : ' paused'}',
    );
    await loadGate?.future;
    if (failLoads) throw StateError('no receiver');
  }

  bool failLoads = false;

  /// Holds each load until completed, when set.
  Completer<void>? loadGate;

  /// Holds each Pause until completed, when set.
  Completer<void>? pauseGate;

  final events = StreamController<Map<String, dynamic>>.broadcast();

  void receiver(String state) =>
      events.add({'kind': 'googleCast', 'state': state});

  @override
  Stream<Map<String, dynamic>> googleCastEventStream() => events.stream;

  @override
  Future<void> seekGoogleCast({required int positionTicks}) async =>
      calls.add('seek ${positionTicks ~/ _minute}');

  @override
  Future<void> pauseGoogleCast() async {
    calls.add('pause');
    await pauseGate?.future;
  }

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

class _SiloClient extends Fake implements MediaServerClient {
  @override
  ServerType get serverType => ServerType.silo;
}

class _SiloClientFactory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String serverId) => _SiloClient();
}

class _QuietService extends Fake implements PlayerService {}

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
    if (refuse) throw StateError('refused');
    return _stream(minute);
  }

  bool refuse = false;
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

  PlaybackSelection selectionOf(AggregatedItem item) => PlaybackSelection(
    item: item,
    startPositionTicks: 30 * _minute,
    mediaSourceId: null,
    pinMediaSource: false,
    audioStreamIndex: null,
    subtitleStreamIndex: null,
  );

  Future<void> cast({bool throughServer = true}) async {
    native = _FakeNative();
    server = _FakeReplanner(throughServer: throughServer);
    provider = GoogleCastProvider(
      native,
      _FakeClientFactory(),
      resolverBuilder: (_) => server,
    );
    await provider.playToTarget(_target, selectionOf(_film));
  }

  Future<void> settle() => Future<void>.delayed(Duration.zero);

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

  test('a paused cast loads the new stream paused', () async {
    await cast();
    await provider.pause(CastTargetKind.googleCast);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(native.calls.last, 'load stream-10 at 0 paused');
  });

  test('a cast paused and resumed from the TV follows the TV', () async {
    await cast();
    await provider.pause(CastTargetKind.googleCast);
    native.receiver('playing');
    await settle();
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(native.calls.last, 'load stream-10 at 0');

    native.receiver('paused');
    await settle();
    await provider.seek(CastTargetKind.googleCast, positionTicks: 20 * _minute);
    expect(native.calls.last, 'load stream-20 at 0 paused');
  });

  test('paused while the new stream loads: paused once it\'s in', () async {
    await cast();
    native.loadGate = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await settle();
    await provider.pause(CastTargetKind.googleCast);
    native.loadGate!.complete();
    await seek;
    expect(native.calls.sublist(native.calls.length - 3), [
      'load stream-10 at 0',
      'pause',
      'pause',
    ]);
  });

  test('played while the corrective Pause is on its way: plays', () async {
    await cast();
    native.loadGate = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await settle();
    native.pauseGate = Completer<void>();
    unawaited(provider.pause(CastTargetKind.googleCast));
    native.loadGate!.complete();
    await settle();
    await provider.play(CastTargetKind.googleCast);
    native.pauseGate!.complete();
    await seek;
    expect(native.calls.sublist(native.calls.length - 4), [
      'load stream-10 at 0',
      'pause',
      'pause',
      'play',
    ]);
  });

  test('played and seeked while the corrective Pause is on its way: later '
      'seeks play', () async {
    await cast();
    native.loadGate = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await settle();
    native.pauseGate = Completer<void>();
    unawaited(provider.pause(CastTargetKind.googleCast));
    native.loadGate!.complete();
    await settle();
    await provider.play(CastTargetKind.googleCast);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 20 * _minute);
    native.pauseGate!.complete();
    await seek;
    expect(native.calls.last, 'load stream-20 at 0');

    await provider.seek(CastTargetKind.googleCast, positionTicks: 30 * _minute);
    expect(native.calls.last, 'load stream-30 at 0');
  });

  test('a seek before the start of a stream the receiver can seek asks '
      'the server for one that starts there', () async {
    await cast(throughServer: false);
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(server.replans, [10]);
    expect(native.calls.last, 'load stream-10 at 0');
  });

  test('paused from the TV while the server answers: loads paused', () async {
    await cast();
    native.receiver('playing');
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    native.receiver('paused');
    await settle();
    server.hold!.complete();
    await seek;
    expect(native.calls.last, 'load stream-10 at 0 paused');
  });

  test('played from the TV while the server answers a paused seek: loads '
      'playing', () async {
    await cast();
    native.receiver('paused');
    await settle();
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    native.receiver('paused');
    native.receiver('playing');
    await settle();
    server.hold!.complete();
    await seek;
    expect(native.calls.last, 'load stream-10 at 0');
  });

  test('a late status from before the app\'s Pause doesn\'t undo it', () async {
    await cast();
    native.receiver('playing');
    await settle();
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await provider.pause(CastTargetKind.googleCast);
    native.receiver('playing');
    await settle();
    server.hold!.complete();
    await seek;
    expect(native.calls.last, 'load stream-10 at 0 paused');
  });

  test('a new stream the receiver can\'t load ends the cast, its session on '
      'the new stream', () async {
    native = _FakeNative();
    server = _FakeReplanner();
    provider = GoogleCastProvider(
      native,
      _SiloClientFactory(),
      resolverBuilder: (_) => server,
      sessionService: (_) => _QuietService(),
    );
    await provider.playToTarget(_target, selectionOf(_film));
    final playback = provider.takeServerPlayback()!;
    native.failLoads = true;
    await expectLater(
      provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute),
      throwsStateError,
    );
    expect(native.calls.last, 'stop');
    expect(playback.currentResolution!().streamUrl, 'stream-10');
  });

  test('a late status from before the app\'s Pause doesn\'t undo it, after a '
      'Play', () async {
    await cast();
    native.receiver('paused');
    await settle();
    await provider.play(CastTargetKind.googleCast);
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await provider.pause(CastTargetKind.googleCast);
    native.receiver('playing');
    await settle();
    server.hold!.complete();
    await seek;
    expect(native.calls.last, 'load stream-10 at 0 paused');
  });

  test('a load that fails, then a refused queued seek, ends the cast',
      () async {
    await cast();
    native.failLoads = true;
    native.loadGate = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    await settle();
    await provider.seek(CastTargetKind.googleCast, positionTicks: 5 * _minute);
    server.refuse = true;
    native.loadGate!.complete();
    await expectLater(seek, throwsStateError);
    expect(native.calls.last, 'stop');
  });

  test('a session ended while the server answers loads nothing', () async {
    await cast();
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    native.receiver('disconnected');
    await settle();
    server.hold!.complete();
    await seek;
    expect(native.calls.where((c) => c.contains('stream-10')), isEmpty);
  });

  test('a new cast while the last one\'s seek is served isn\'t replaced by '
      'it', () async {
    await cast();
    server.hold = Completer<void>();
    final seek = provider.seek(
      CastTargetKind.googleCast,
      positionTicks: 10 * _minute,
    );
    final episode = AggregatedItem(
      id: 'episode',
      serverId: 'srv',
      rawData: const {'Id': 'episode', 'Name': 'Episode', 'Type': 'Episode'},
    );
    native.loadGate = Completer<void>();
    final next = provider.playToTarget(_target, selectionOf(episode));
    await settle();
    server.hold!.complete();
    await seek;
    native.loadGate!.complete();
    await next;
    expect(native.calls.where((c) => c.contains('stream-10')), isEmpty);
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

  test('a new stream loading after a server seek counts as replacing until '
      'it plays', () async {
    native = _FakeNative();
    server = _FakeReplanner();
    provider = GoogleCastProvider(
      native,
      _SiloClientFactory(),
      resolverBuilder: (_) => server,
      sessionService: (_) => _QuietService(),
    );
    await provider.playToTarget(_target, selectionOf(_film));
    final playback = provider.takeServerPlayback()!;
    await provider.seek(CastTargetKind.googleCast, positionTicks: 10 * _minute);
    expect(playback.replacing!(), isTrue);
    // The old stream's last status, sent as the load went out.
    native.receiver('playing');
    await settle();
    expect(playback.replacing!(), isTrue);
    native.receiver('buffering');
    await settle();
    expect(playback.replacing!(), isTrue);
    native.receiver('playing');
    await settle();
    expect(playback.replacing!(), isFalse);
    expect(playback.currentResolution!().streamUrl, 'stream-10');
  });
}
