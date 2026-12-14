import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/cast_provider.dart';
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/cast/cast_session_reporter.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/cast/cast_transport_controls.dart';
import 'package:moonfin/data/services/cast/playback_selection.dart';
import 'package:moonfin/data/services/cast/remote_session_cast_provider.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:playback_core/playback_core.dart'
    show PlayerService, StreamPlayMethod, StreamResolutionResult, TransportAction;
import 'package:server_core/server_core.dart';

class _FakeSessionApi extends Fake implements SessionApi {
  final playStateCommands = <String>[];
  List<Map<String, dynamic>> sessions = const [];

  @override
  Future<List<Map<String, dynamic>>> getSessions({
    String? controllableByUserId,
    int? activeWithinSeconds,
  }) async => sessions;

  @override
  Future<void> sendPlayCommand(
    String sessionId, {
    required String playCommand,
    required List<String> itemIds,
    int? startPositionTicks,
    String? mediaSourceId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startIndex,
  }) async {}

  @override
  Future<void> sendPlayStateCommand(
    String sessionId,
    String command, {
    int? seekPositionTicks,
  }) async {
    playStateCommands.add('$sessionId:$command');
  }
}

class _FakeClient extends Fake implements MediaServerClient {
  @override
  final SessionApi sessionApi;

  _FakeClient(this.sessionApi);
}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  final MediaServerClient client;

  _FakeClientFactory(this.client);

  @override
  MediaServerClient? getClientIfExists(String serverId) => client;
}

class _FakeRemoteProvider
    implements
        CastProvider,
        CastTransportControls,
        CastTrackSkipControls,
        CastReceiverStop,
        PollableRemoteState {
  final commands = <String>[];
  RemotePlaybackSnapshot? snapshot;
  Future<RemotePlaybackSnapshot?> Function()? onFetchSnapshot;
  Future<void> Function()? onPause;

  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.jellyfinSession};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.jellyfinSession};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async => const [];

  @override
  Future<void> playToTarget(
    CastTarget target,
    PlaybackSelection selection,
  ) async {
    commands.add('playToTarget:${selection.item.id}');
  }

  @override
  Future<void> play(CastTargetKind kind) async => commands.add('play');

  @override
  Future<void> pause(CastTargetKind kind) async {
    commands.add('pause');
    if (onPause != null) await onPause!();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async =>
      commands.add('seek:$positionTicks');

  @override
  Future<void> stop(CastTargetKind kind) async => commands.add('stop');

  @override
  Future<void> stopReceiver(CastTarget target, AggregatedItem item) async =>
      commands.add('stopReceiver:${target.id}');

  @override
  Future<void> nextTrack(CastTargetKind kind) async =>
      commands.add('nextTrack');

  @override
  Future<void> previousTrack(CastTargetKind kind) async =>
      commands.add('previousTrack');

  @override
  Future<double?> getVolume(CastTargetKind kind) async => null;

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {}

  @override
  Future<RemotePlaybackSnapshot?> fetchRemoteSnapshot(
    CastTargetKind kind,
  ) async => onFetchSnapshot != null ? onFetchSnapshot!() : snapshot;
}

class _QuietPlayerService extends Fake implements PlayerService {}

/// A Silo cast whose server started the stream at the resume point.
class _ServerStartedProvider extends _FakeRemoteProvider
    implements CastServerPlaybackSource {
  CastServerPlayback? _playback;

  /// Holds each cast until completed, when set.
  Completer<void>? hold;

  /// Fails the next cast once it's released.
  bool failNext = false;

  @override
  Future<void> playToTarget(
    CastTarget target,
    PlaybackSelection selection,
  ) async {
    await super.playToTarget(target, selection);
    final gate = hold;
    if (gate != null) await gate.future;
    if (failNext) {
      failNext = false;
      throw StateError('refused');
    }
    _playback = CastServerPlayback(
      service: _QuietPlayerService(),
      item: selection.item,
      resolution: StreamResolutionResult(
        streamUrl: 'https://silo.example/stream',
        mediaSourceId: 'source',
        playMethod: StreamPlayMethod.directStream,
        timelineOffset: selection.startPosition,
      ),
    );
  }

  @override
  CastServerPlayback? takeServerPlayback() {
    final playback = _playback;
    _playback = null;
    return playback;
  }
}

class _NoSkipProvider implements CastProvider, CastTransportControls {
  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.googleCast};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.googleCast};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async => const [];

  @override
  Future<void> playToTarget(
    CastTarget target,
    PlaybackSelection selection,
  ) async {}

  @override
  Future<void> play(CastTargetKind kind) async {}

  @override
  Future<void> pause(CastTargetKind kind) async {}

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {}

  @override
  Future<void> stop(CastTargetKind kind) async {}

  @override
  Future<double?> getVolume(CastTargetKind kind) async => null;

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {}
}

PlaybackSelection _selection(AggregatedItem item) =>
    PlaybackSelection.serverDefaults(item: item, startPositionTicks: null);

void main() {
  const target = CastTarget(
    id: 'tv-session-1',
    kind: CastTargetKind.jellyfinSession,
    title: 'Living Room TV',
    subtitle: 'Moonfin for webOS',
  );

  final track1 = AggregatedItem(
    id: 'track-1',
    serverId: 'srv-1',
    rawData: const {
      'Id': 'track-1',
      'Name': 'Money',
      'Type': 'Audio',
      'RunTimeTicks': 3890000000,
      'MediaStreams': [
        {'Type': 'Audio', 'Codec': 'flac'},
      ],
    },
  );

  final track2 = AggregatedItem(
    id: 'track-2',
    serverId: 'srv-1',
    rawData: const {
      'Id': 'track-2',
      'Name': 'Us and Them',
      'Type': 'Audio',
      'RunTimeTicks': 4690000000,
    },
  );

  final video = AggregatedItem(
    id: 'movie-1',
    serverId: 'srv-1',
    rawData: const {
      'Id': 'movie-1',
      'Name': 'The Matrix',
      'Type': 'Movie',
      'RunTimeTicks': 81600000000,
    },
  );

  test('polling preserves richer item when id matches and switches on item change',
      () async {
    final provider = _FakeRemoteProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);

    // Same track id with sparser snapshot payload should keep the richer item.
    provider.snapshot = RemotePlaybackSnapshot(
      state: 'playing',
      positionTicks: 1010000000,
      item: AggregatedItem(
        id: 'track-1',
        serverId: 'srv-1',
        rawData: const {'Id': 'track-1', 'Name': 'Money', 'Type': 'Audio'},
      ),
    );

    await service.playToTarget(target, _selection(track1));
    await Future<void>.delayed(Duration.zero);

    expect(service.remoteStateNotifier.value, 'playing');
    expect(service.remotePositionNotifier.value, 1010000000);
    expect(service.castItemNotifier.value, same(track1));

    // When the TV switches to a different item (e.g. a video), castItemNotifier updates.
    provider.snapshot = RemotePlaybackSnapshot(
      state: 'playing',
      positionTicks: 500000000,
      item: video,
    );
    await service.nextTrack(CastTargetKind.jellyfinSession);
    await Future<void>.delayed(Duration.zero);

    expect(provider.commands, contains('nextTrack'));
    expect(service.castItemNotifier.value?.id, 'movie-1');
    expect(service.castItemNotifier.value?.name, 'The Matrix');
    expect(service.remotePositionNotifier.value, 500000000);
  });

  // Bug #373: a Silo stream started at the resume point counts from there.
  test('a stream the server started at the resume point reads and seeks on '
      'the item\'s timeline', () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    provider.snapshot = RemotePlaybackSnapshot(
      state: 'playing',
      positionTicks: minute,
    );

    await service.playToTarget(
      target,
      PlaybackSelection(
        item: video,
        startPositionTicks: 30 * minute,
        mediaSourceId: null,
        pinMediaSource: false,
        audioStreamIndex: null,
        subtitleStreamIndex: null,
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(service.remotePositionNotifier.value, 31 * minute);

    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 35 * minute);
    expect(provider.commands.last, 'seek:${5 * minute}');

    // Before the stream's start: cast again from there.
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 10 * minute);
    expect(provider.commands.last, 'playToTarget:${video.id}');
    expect(service.remotePositionNotifier.value, 10 * minute);
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 15 * minute);
    expect(provider.commands.last, 'seek:${5 * minute}');

  });

  test('rewinds while a cast-again loads keep only the latest', () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);

    provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 20 * minute);
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 10 * minute);
    expect(service.remotePositionNotifier.value, 10 * minute);
    provider.hold!.complete();
    provider.hold = null;
    await first;

    // The first cast-again, then one more for the latest seek only.
    expect(
      provider.commands.where((c) => c.startsWith('playToTarget')),
      hasLength(3),
    );
    expect(service.remotePositionNotifier.value, 10 * minute);
  });

  test('a stop while a cast-again loads drops the queued seek', () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    await service.playToTarget(
      target,
      PlaybackSelection(
        item: video,
        startPositionTicks: 40 * minute,
        mediaSourceId: null,
        pinMediaSource: false,
        audioStreamIndex: null,
        subtitleStreamIndex: null,
      ),
    );
    provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 10 * minute);
    await service.stop(CastTargetKind.jellyfinSession);
    provider.hold!.complete();
    provider.hold = null;
    await first;
    expect(
      provider.commands.where((c) => c.startsWith('playToTarget')),
      hasLength(2),
    );
    // The cast that finished loading after the Stop doesn't come back, and
    // its receiver is stopped by name (the provider let go of it on Stop).
    expect(service.activeKindNotifier.value, isNull);
    expect(provider.commands.last, 'stopReceiver:tv-session-1');
  });

  test('a cast-again discarded after a Stop leaves a newer cast playing',
      () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.stop(CastTargetKind.jellyfinSession);
    final second = service.playToTarget(target, selection);
    await Future<void>.delayed(Duration.zero);
    provider.hold!.complete();
    provider.hold = null;
    await first;
    await second;
    // Only the user's Stop reached the receiver; the new cast stays on.
    expect(provider.commands.where((c) => c == 'stop'), hasLength(1));
    expect(
      provider.commands.where((c) => c.startsWith('stopReceiver')),
      isEmpty,
    );
    expect(service.activeKindNotifier.value, CastTargetKind.jellyfinSession);
  });

  test('a cast-again discarded after a Stop still stops the receiver when '
      'the newer cast failed', () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    final gate = provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.stop(CastTargetKind.jellyfinSession);
    provider.hold = null;
    provider.failNext = true;
    await expectLater(service.playToTarget(target, selection), throwsStateError);
    gate.complete();
    await first;
    // The user's Stop, then the discarded cast-again's receiver by name.
    expect(provider.commands.where((c) => c == 'stop'), hasLength(1));
    expect(provider.commands.last, 'stopReceiver:tv-session-1');
    expect(service.activeKindNotifier.value, isNull);
  });

  test('a cast-again discarded after a Stop stops its own receiver, not a '
      'newer cast on another one', () async {
    const minute = 60 * 10000000;
    const otherTarget = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    final gate = provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.stop(CastTargetKind.jellyfinSession);
    provider.hold = null;
    await service.playToTarget(otherTarget, selection);
    gate.complete();
    await first;

    // The provider is on the other receiver now, so the cleanup goes to the
    // first one by name and the user's Stop is the only plain one.
    expect(provider.commands, contains('stopReceiver:tv-session-1'));
    expect(provider.commands.where((c) => c == 'stop'), hasLength(1));
    expect(service.activeTargetNotifier.value?.id, 'tv-session-2');
  });

  test('a seek for a cast started during a cast-again goes straight to it',
      () async {
    const minute = 60 * 10000000;
    const otherTarget = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    final gate = provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    provider.hold = null;
    await service.playToTarget(otherTarget, selection);
    await service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 50 * minute,
    );
    expect(provider.commands.where((c) => c.startsWith('seek:')), hasLength(1));

    // The cast-again failing afterwards leaves the new cast's position be.
    provider.failNext = true;
    gate.complete();
    await expectLater(first, throwsStateError);
    expect(service.remotePositionNotifier.value, 50 * minute);
  });

  test('an older cast-again landing after a newer cast leaves the newer one '
      'in charge, its own cast-again included', () async {
    const minute = 60 * 10000000;
    const otherTarget = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    final gate = provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    provider.hold = null;
    await service.playToTarget(otherTarget, selection);
    // Before the new cast's stream start, so it casts again itself.
    await service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 20 * minute,
    );
    expect(
      provider.commands.where((c) => c.startsWith('playToTarget')),
      hasLength(4),
    );

    gate.complete();
    await first;
    expect(service.activeTargetNotifier.value?.id, 'tv-session-2');
    expect(service.remotePositionNotifier.value, 20 * minute);
    expect(provider.commands.last, 'stopReceiver:tv-session-1');
  });

  test('a seek queued behind a cast-again that a newer cast replaced is not '
      'replayed on the newer cast', () async {
    const minute = 60 * 10000000;
    const otherTarget = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);
    final gate = provider.hold = Completer<void>();
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 10 * minute,
    );
    provider.hold = null;
    await service.playToTarget(otherTarget, selection);
    gate.complete();
    await first;

    expect(service.activeTargetNotifier.value?.id, 'tv-session-2');
    expect(provider.commands.where((c) => c.startsWith('seek:')), isEmpty);
    expect(
      provider.commands.where((c) => c.startsWith('playToTarget')),
      hasLength(3),
    );
  });

  test('a failed cast-again forgets the seek queued behind it', () async {
    const minute = 60 * 10000000;
    final provider = _ServerStartedProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    final selection = PlaybackSelection(
      item: video,
      startPositionTicks: 40 * minute,
      mediaSourceId: null,
      pinMediaSource: false,
      audioStreamIndex: null,
      subtitleStreamIndex: null,
    );
    await service.playToTarget(target, selection);

    provider.hold = Completer<void>();
    provider.failNext = true;
    final first = service.seek(
      CastTargetKind.jellyfinSession,
      positionTicks: 30 * minute,
    );
    await Future<void>.delayed(Duration.zero);
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 35 * minute);
    provider.hold!.complete();
    provider.hold = null;
    await expectLater(first, throwsStateError);
    // The old cast still plays, so the bar goes back to where it was.
    expect(service.remotePositionNotifier.value, 40 * minute);

    // The next cast-again runs alone; the stale 35 min isn't replayed.
    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 20 * minute);
    expect(
      provider.commands.where((c) => c.startsWith('playToTarget')),
      hasLength(3),
    );
    expect(service.remotePositionNotifier.value, 20 * minute);
  });

  test('nextTrack and previousTrack forward to CastTrackSkipControls and no-op otherwise',
      () async {
    final remote = _FakeRemoteProvider()
      ..snapshot = RemotePlaybackSnapshot(
        state: 'playing',
        positionTicks: 0,
        item: track2,
      );
    final noSkip = _NoSkipProvider();
    final service = CastService([remote, noSkip]);
    addTearDown(service.dispose);

    await service.playToTarget(target, _selection(track1));
    await service.nextTrack(CastTargetKind.jellyfinSession);
    await service.previousTrack(CastTargetKind.jellyfinSession);

    expect(
      remote.commands,
      ['playToTarget:track-1', 'nextTrack', 'previousTrack'],
    );

    // Non-skipping providers (e.g. Google Cast) must safely no-op.
    await service.nextTrack(CastTargetKind.googleCast);
    await service.previousTrack(CastTargetKind.googleCast);
  });

  test('play, pause, and seek optimistically update remote notifiers', () async {
    final provider = _FakeRemoteProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);

    await service.playToTarget(target, _selection(track1));

    await service.pause(CastTargetKind.jellyfinSession);
    expect(service.remoteStateNotifier.value, 'paused');

    await service.play(CastTargetKind.jellyfinSession);
    expect(service.remoteStateNotifier.value, 'playing');

    await service.seek(CastTargetKind.jellyfinSession, positionTicks: 420000000);
    expect(service.remotePositionNotifier.value, 420000000);
  });

  test('a player transport action reaches the receiver, but stop stays local',
      () async {
    final provider = _FakeRemoteProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);
    await service.playToTarget(target, _selection(track1));
    Future<void> run(Future<void> Function(CastTargetKind kind) action) =>
        action(CastTargetKind.jellyfinSession);

    for (final action in [
      TransportAction.pause,
      TransportAction.resume,
      TransportAction.next,
      TransportAction.nextAsFinished,
      TransportAction.previous,
    ]) {
      expect(await runCastTransport(service, action, run), isTrue);
    }
    expect(
      await runCastTransport(
        service,
        TransportAction.seek,
        run,
        position: const Duration(seconds: 42),
      ),
      isTrue,
    );
    expect(
      await runCastTransport(service, TransportAction.stop, run),
      isFalse,
    );

    expect(provider.commands, [
      'playToTarget:track-1',
      'pause',
      'play',
      'nextTrack',
      'nextTrack',
      'previousTrack',
      'seek:420000000',
    ]);
  });

  test('RemoteSessionCastProvider sends NextTrack/PreviousTrack and parses NowPlayingItem',
      () async {
    final sessionApi = _FakeSessionApi()
      ..sessions = [
        {
          'Id': target.id,
          'PlayState': {
            'IsPaused': false,
            'PositionTicks': 1230000000,
            'VolumeLevel': 65,
          },
          'NowPlayingItem': {
            'Id': 'track-2',
            'Name': 'Us and Them',
            'Type': 'Audio',
            'RunTimeTicks': 4690000000,
          },
        },
      ];
    final provider = RemoteSessionCastProvider(
      _FakeClientFactory(_FakeClient(sessionApi)),
    );

    await provider.playToTarget(target, _selection(track1));
    await provider.nextTrack(CastTargetKind.jellyfinSession);
    await provider.previousTrack(CastTargetKind.jellyfinSession);

    expect(sessionApi.playStateCommands, [
      '${target.id}:NextTrack',
      '${target.id}:PreviousTrack',
    ]);

    final snap = await provider.fetchRemoteSnapshot(
      CastTargetKind.jellyfinSession,
    );
    expect(snap, isNotNull);
    expect(snap!.state, 'playing');
    expect(snap.positionTicks, 1230000000);
    expect(snap.volume, closeTo(0.65, 0.001));
    expect(snap.item?.id, 'track-2');
    expect(snap.item?.name, 'Us and Them');
    expect(snap.item?.serverId, 'srv-1');
  });

  test('polling merges missing RunTimeTicks into same-ID item without losing metadata',
      () async {
    final provider = _FakeRemoteProvider();
    final service = CastService([provider]);
    addTearDown(service.dispose);

    final partial = AggregatedItem(
      id: 'track-1',
      serverId: 'srv-1',
      rawData: const {
        'Id': 'track-1',
        'Name': 'Money',
        'Type': 'Audio',
        'MediaStreams': [
          {'Type': 'Audio', 'Codec': 'flac'},
        ],
      },
    );
    provider.snapshot = RemotePlaybackSnapshot(
      state: 'playing',
      positionTicks: 100000000,
      item: AggregatedItem(
        id: 'track-1',
        serverId: 'srv-1',
        rawData: const {
          'Id': 'track-1',
          'Name': 'Money',
          'Type': 'Audio',
          'RunTimeTicks': 3890000000,
        },
      ),
    );

    await service.playToTarget(target, _selection(partial));
    await Future<void>.delayed(Duration.zero);

    expect(service.castItemNotifier.value?.runTimeTicks, 3890000000);
    expect(service.castItemNotifier.value?.mediaStreams, hasLength(1));
  });

  test('stale in-flight poll from previous cast target is ignored after switch',
      () async {
    final completerA = Completer<RemotePlaybackSnapshot?>();
    var calls = 0;
    final provider = _FakeRemoteProvider();
    provider.onFetchSnapshot = () {
      calls++;
      if (calls == 1) return completerA.future;
      return Future.value(
        RemotePlaybackSnapshot(
          state: 'playing',
          positionTicks: 200000000,
          item: track2,
        ),
      );
    };
    final service = CastService([provider]);
    addTearDown(service.dispose);

    const targetB = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );

    await service.playToTarget(target, _selection(track1));
    await service.playToTarget(targetB, _selection(track2));
    await Future<void>.delayed(Duration.zero);

    // The stale poll from target A resolves now and mustn't overwrite target B.
    completerA.complete(
      RemotePlaybackSnapshot(
        state: 'paused',
        positionTicks: 999000000,
        item: track1,
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(service.activeTargetNotifier.value?.id, 'tv-session-2');
    expect(service.castItemNotifier.value?.id, 'track-2');
    expect(service.remoteStateNotifier.value, 'playing');
    expect(service.remotePositionNotifier.value, 200000000);
  });

  test('older overlapping same-target poll does not overwrite newer poll result',
      () async {
    final firstPoll = Completer<RemotePlaybackSnapshot?>();
    var calls = 0;
    final provider = _FakeRemoteProvider();
    provider.onFetchSnapshot = () {
      calls++;
      if (calls == 1) return firstPoll.future;
      return Future.value(
        RemotePlaybackSnapshot(
          state: 'playing',
          positionTicks: 50000000,
          item: track2,
        ),
      );
    };
    final service = CastService([provider]);
    addTearDown(service.dispose);

    await service.playToTarget(target, _selection(track1));
    // Trigger a newer poll via nextTrack while the initial poll is still in flight.
    await service.nextTrack(CastTargetKind.jellyfinSession);
    await Future<void>.delayed(Duration.zero);

    expect(service.castItemNotifier.value?.id, 'track-2');
    expect(service.remotePositionNotifier.value, 50000000);

    // The older poll resolves late with track1, so it's discarded.
    firstPoll.complete(
      RemotePlaybackSnapshot(
        state: 'paused',
        positionTicks: 900000000,
        item: track1,
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(service.castItemNotifier.value?.id, 'track-2');
    expect(service.remoteStateNotifier.value, 'playing');
    expect(service.remotePositionNotifier.value, 50000000);
  });

  test('earlier poll still applies while a newer poll is still pending',
      () async {
    final firstPoll = Completer<RemotePlaybackSnapshot?>();
    final secondPoll = Completer<RemotePlaybackSnapshot?>();
    var calls = 0;
    final provider = _FakeRemoteProvider();
    provider.onFetchSnapshot = () {
      calls++;
      return calls == 1 ? firstPoll.future : secondPoll.future;
    };
    final service = CastService([provider]);
    addTearDown(service.dispose);

    await service.playToTarget(target, _selection(track1));
    // Start a second poll while the first is still pending.
    await service.nextTrack(CastTargetKind.jellyfinSession);

    // The first poll finishes before the second and still applies.
    firstPoll.complete(
      RemotePlaybackSnapshot(
        state: 'playing',
        positionTicks: 150000000,
        item: track1,
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(service.remoteStateNotifier.value, 'playing');
    expect(service.remotePositionNotifier.value, 150000000);

    // Second poll finishes later and advances state cleanly.
    secondPoll.complete(
      RemotePlaybackSnapshot(
        state: 'playing',
        positionTicks: 250000000,
        item: track2,
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(service.castItemNotifier.value?.id, 'track-2');
    expect(service.remotePositionNotifier.value, 250000000);
  });

  test('pending pause from previous cast session does not overwrite new session',
      () async {
    final pauseCompleter = Completer<void>();
    final provider = _FakeRemoteProvider();
    provider.onPause = () => pauseCompleter.future;
    provider.snapshot = RemotePlaybackSnapshot(
      state: 'playing',
      positionTicks: 100000000,
      item: track2,
    );
    final service = CastService([provider]);
    addTearDown(service.dispose);

    const targetB = CastTarget(
      id: 'tv-session-2',
      kind: CastTargetKind.jellyfinSession,
      title: 'Bedroom TV',
      subtitle: 'Moonfin for Android TV',
    );

    await service.playToTarget(target, _selection(track1));
    final pendingPause = service.pause(CastTargetKind.jellyfinSession);
    await service.playToTarget(targetB, _selection(track2));
    await Future<void>.delayed(Duration.zero);
    expect(service.remoteStateNotifier.value, 'playing');

    pauseCompleter.complete();
    await pendingPause;

    expect(service.remoteStateNotifier.value, 'playing');
  });

  test('in-flight poll started before pause does not overwrite paused state',
      () async {
    final stalePoll = Completer<RemotePlaybackSnapshot?>();
    final provider = _FakeRemoteProvider();
    provider.onFetchSnapshot = () => stalePoll.future;
    final service = CastService([provider]);
    addTearDown(service.dispose);

    await service.playToTarget(target, _selection(track1));
    await service.pause(CastTargetKind.jellyfinSession);
    expect(service.remoteStateNotifier.value, 'paused');

    // Poll started before pause resolves late with stale 'playing' state.
    stalePoll.complete(
      RemotePlaybackSnapshot(
        state: 'playing',
        positionTicks: 300000000,
        item: track1,
      ),
    );
    await Future<void>.delayed(Duration.zero);

    expect(service.remoteStateNotifier.value, 'paused');
  });
}
