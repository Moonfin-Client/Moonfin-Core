import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/syncplay/syncplay_manager.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

const _serverAheadMs = 5000;

class _FakeSyncPlayApi extends Fake implements SyncPlayApi {
  final List<String> calls = [];

  /// Holds clock requests open, as an unreachable server would.
  Completer<void>? clockGate;

  @override
  Future<UtcTimeResponse> getUtcTime() async {
    calls.add('time');
    await clockGate?.future;
    final serverNow =
        DateTime.now().toUtc().millisecondsSinceEpoch + _serverAheadMs;
    return UtcTimeResponse(
      requestReceptionTimeMs: serverNow,
      responseTransmissionTimeMs: serverNow,
    );
  }

  /// Holds join requests open until completed.
  Completer<void>? joinGate;

  @override
  Future<void> joinGroup(String groupId) async {
    calls.add('join');
    await joinGate?.future;
  }

  /// Holds create requests open until completed.
  Completer<void>? createGate;

  @override
  Future<void> createGroup(String groupName) async {
    calls.add('create');
    await createGate?.future;
  }

  /// Holds leave requests open until completed.
  Completer<void>? leaveGate;

  @override
  Future<void> leaveGroup() async {
    calls.add('leave');
    await leaveGate?.future;
  }

  @override
  Future<void> sendPing(int ping) async {}

  /// Fails ignore-wait requests when completed with an error.
  Completer<void>? ignoreWaitGate;

  @override
  Future<void> setIgnoreWait(bool ignore) async => ignoreWaitGate?.future;

  /// Answers group reads when completed, oldest first.
  final List<Completer<SyncPlayGroupInfo>> groupReads = [];

  @override
  Future<SyncPlayGroupInfo> getGroup(String groupId) {
    final read = Completer<SyncPlayGroupInfo>();
    groupReads.add(read);
    return read.future;
  }
}

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _FakeUserPreferences extends Fake
    with ChangeNotifier
    implements UserPreferences {
  @override
  T get<T>(Preference<T> preference) {
    if (identical(preference, UserPreferences.syncPlayEnabled)) {
      return true as T;
    }
    return preference.defaultValue;
  }
}

void main() {
  late PlaybackManager playbackManager;
  late _FakeSyncPlayApi api;
  late SyncPlayManager manager;
  late MediaServerClient client;
  late String token;

  setUp(() {
    playbackManager = PlaybackManager();
    api = _FakeSyncPlayApi();
    client = _MockMediaServerClient();
    when(() => client.baseUrl).thenReturn('http://jf');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.syncPlayApi).thenReturn(api);
    token = 'token-a';
    when(() => client.accessToken).thenAnswer((_) => token);
    manager = SyncPlayManager(playbackManager, _FakeUserPreferences());
    manager.setActiveClient(client);
  });

  tearDown(() async {
    api.clockGate?.complete();
    for (final gate in [api.joinGate, api.createGate, api.leaveGate]) {
      if (gate != null && !gate.isCompleted) gate.complete();
    }
    await manager.leaveForSessionChange(notifyServer: false);
    playbackManager.dispose();
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Future<void> join() async {
    await manager.joinGroup('g1');
    await settle();
  }

  test('a session change leaves the group and drops its state', () async {
    await join();
    await manager.requestSetIgnoreWait(true);
    expect(manager.state.enabled, isTrue);
    expect(playbackManager.hasTransportInterceptor, isTrue);

    await manager.leaveForSessionChange();

    expect(api.calls.last, 'leave');
    expect(manager.state.enabled, isFalse);
    expect(manager.ignoreWaitEnabled, isFalse);
    expect(manager.timeSyncManager, isNull);
    expect(playbackManager.hasTransportInterceptor, isFalse);
  });

  test('a rejected token leaves without a request', () async {
    await join();
    api.calls.clear();

    await manager.leaveForSessionChange(notifyServer: false);

    expect(api.calls, isEmpty);
    expect(manager.state.enabled, isFalse);
  });

  test('a join that finishes after a session change is dropped', () async {
    api.joinGate = Completer<void>();
    final joining = manager.joinGroup('g1');
    await settle();

    await manager.leaveForSessionChange();
    api.joinGate!.complete();
    await joining;

    expect(manager.state.enabled, isFalse);
    expect(playbackManager.hasTransportInterceptor, isFalse);
  });

  test('a session change outside a group sends nothing', () async {
    await manager.leaveForSessionChange();
    expect(api.calls, isEmpty);
  });

  test('the clock offset carries over a trip to the background', () async {
    await join();
    final measured = manager.timeSyncManager!.timeOffset;
    expect(measured, closeTo(_serverAheadMs, 100));

    manager.appDidEnterBackground();
    api.clockGate = Completer<void>();
    manager.appDidBecomeActive();

    expect(manager.timeSyncManager!.timeOffset, measured);
  });

  test('the clock offset carries over to the next group', () async {
    await join();
    final measured = manager.timeSyncManager!.timeOffset;
    await manager.leaveGroup();

    api.clockGate = Completer<void>();
    unawaited(manager.joinGroup('g2'));
    await settle();

    expect(manager.timeSyncManager!.timeOffset, measured);
  });

  test('a session change forgets the clock offset', () async {
    await join();
    await manager.leaveForSessionChange();
    manager.setActiveClient(client);

    api.clockGate = Completer<void>();
    unawaited(manager.joinGroup('g2'));
    await settle();

    expect(manager.timeSyncManager!.timeOffset, 0);
  });

  test('drift correction restarts after a trip to the background', () {
    fakeAsync((async) {
      manager.joinGroup('g1');
      async.flushMicrotasks();
      manager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.stateUpdate,
          payload: SyncPlayStateUpdatePayload(
            SyncPlayStateUpdate(state: SyncPlayGroupState.playing),
          ),
        ),
      );
      manager.appDidBecomeActive();
      expect(manager.driftCorrectionScheduled, isTrue);

      manager.appDidEnterBackground();
      async.elapse(const Duration(seconds: 3));
      expect(manager.driftCorrectionScheduled, isFalse);

      manager.appDidBecomeActive();
      expect(manager.driftCorrectionScheduled, isTrue);
      manager.leaveForSessionChange(notifyServer: false);
      async.flushMicrotasks();
    });
  });

  test('a Seek handled in the background keeps drift correction on', () {
    fakeAsync((async) {
      manager.joinGroup('g1');
      async.flushMicrotasks();
      manager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.stateUpdate,
          payload: SyncPlayStateUpdatePayload(
            SyncPlayStateUpdate(state: SyncPlayGroupState.playing),
          ),
        ),
      );

      manager.appDidEnterBackground();
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      manager.handlePlaybackCommand(
        SyncPlayCommand(
          groupId: 'g1',
          command: SyncPlayCommandType.seek,
          positionTicks: 600000000,
          whenUtcMs: now,
          emittedAtUtcMs: now,
        ),
      );
      manager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.stateUpdate,
          payload: SyncPlayStateUpdatePayload(
            SyncPlayStateUpdate(state: SyncPlayGroupState.playing),
          ),
        ),
      );
      manager.appDidBecomeActive();
      async.elapse(const Duration(seconds: 3));

      expect(manager.driftCorrectionScheduled, isTrue);
      manager.leaveForSessionChange(notifyServer: false);
      async.flushMicrotasks();
    });
  });

  test('a session change can return before the Leave is answered', () {
    fakeAsync((async) {
      manager.joinGroup('g1');
      async.flushMicrotasks();
      api.leaveGate = Completer<void>();

      var returned = false;
      manager
          .leaveForSessionChange(waitForServer: false)
          .then((_) => returned = true);
      async.flushMicrotasks();

      expect(returned, isTrue);
      expect(api.calls.last, 'leave');
      api.leaveGate!.complete();
      async.flushMicrotasks();
    });
  });

  test('a join finished for the previous session leaves its group', () async {
    api.joinGate = Completer<void>();
    final joining = manager.joinGroup('g1');
    await settle();
    await manager.leaveForSessionChange();
    manager.setActiveClient(client);

    api.joinGate!.complete();
    await joining;

    expect(api.calls, ['join', 'leave']);
    expect(manager.state.enabled, isFalse);
  });

  test('a join finished after the token changed sends no Leave', () async {
    api.joinGate = Completer<void>();
    final joining = manager.joinGroup('g1');
    await settle();
    await manager.leaveForSessionChange();
    token = 'token-b';
    manager.setActiveClient(client);

    api.joinGate!.complete();
    await joining;

    expect(api.calls, ['join']);
  });

  test('a joined message for the previous session is ignored', () async {
    api.joinGate = Completer<void>();
    final joining = manager.joinGroup('g1');
    await settle();
    await manager.leaveForSessionChange();
    manager.setActiveClient(client);

    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(groupId: 'g1', groupName: 'Group'),
        ),
      ),
    );

    expect(manager.state.enabled, isFalse);
    api.joinGate!.complete();
    await joining;
  });

  test(
    'a create for the previous session leaves a newer one loading',
    () async {
      api.createGate = Completer<void>();
      final first = manager.createGroup('A');
      await settle();
      await manager.leaveForSessionChange();
      manager.setActiveClient(client);

      final firstGate = api.createGate!;
      api.createGate = Completer<void>();
      final second = manager.createGroup('B', withCurrentQueueSnapshot: false);
      await settle();
      firstGate.complete();
      await first;

      expect(manager.isLoading, isTrue);
      api.createGate!.complete();
      await second;
      expect(manager.isLoading, isFalse);
      expect(manager.state.enabled, isTrue);
      expect(api.calls, ['create', 'create']);
    },
  );

  test('a group read is dropped when a newer update arrives first', () async {
    await join();
    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(
            groupId: 'g1',
            groupName: 'Group',
            state: SyncPlayGroupState.idle,
          ),
        ),
      ),
    );
    manager.handleRealtimeConnected();
    await settle();

    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.stateUpdate,
        payload: SyncPlayStateUpdatePayload(
          SyncPlayStateUpdate(state: SyncPlayGroupState.paused),
        ),
      ),
    );
    api.groupReads.single.complete(
      const SyncPlayGroupInfo(
        groupId: 'g1',
        groupName: 'Group',
        state: SyncPlayGroupState.playing,
      ),
    );
    await settle();

    expect(manager.state.groupState, SyncPlayGroupState.paused);
  });

  test('a failed ignore-wait request does not undo a leave', () async {
    await join();
    await manager.requestSetIgnoreWait(true);
    api.ignoreWaitGate = Completer<void>();
    final request = manager.requestSetIgnoreWait(false);
    await settle();

    await manager.leaveGroup();
    api.ignoreWaitGate!.completeError(Exception('offline'));
    await request;

    expect(manager.ignoreWaitEnabled, isFalse);
    expect(manager.errorMessage, isNull);
  });

  test(
    'a joined message after the old request is answered is ignored',
    () async {
      api.joinGate = Completer<void>();
      final joining = manager.joinGroup('g1');
      await settle();
      await manager.leaveForSessionChange();
      manager.setActiveClient(client);
      api.joinGate!.complete();
      await joining;

      manager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.groupJoined,
          payload: SyncPlayGroupJoinedPayload(
            SyncPlayGroupInfo(groupId: 'g1', groupName: 'Group'),
          ),
        ),
      );

      expect(manager.state.enabled, isFalse);
    },
  );

  test('an older group read does not overwrite a newer one', () async {
    await join();
    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(
            groupId: 'g1',
            groupName: 'Group',
            state: SyncPlayGroupState.idle,
          ),
        ),
      ),
    );
    manager.handleRealtimeConnected();
    manager.handleRealtimeConnected();
    await settle();
    expect(api.groupReads, hasLength(2));

    api.groupReads[1].complete(
      const SyncPlayGroupInfo(
        groupId: 'g1',
        groupName: 'Group',
        state: SyncPlayGroupState.paused,
      ),
    );
    await settle();
    api.groupReads[0].complete(
      const SyncPlayGroupInfo(
        groupId: 'g1',
        groupName: 'Group',
        state: SyncPlayGroupState.playing,
      ),
    );
    await settle();

    expect(manager.state.groupState, SyncPlayGroupState.paused);
  });

  test('a group read still applies when a newer one fails', () async {
    await join();
    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(
            groupId: 'g1',
            groupName: 'Group',
            state: SyncPlayGroupState.idle,
          ),
        ),
      ),
    );
    manager.handleRealtimeConnected();
    manager.handleRealtimeConnected();
    await settle();

    api.groupReads[1].completeError(Exception('offline'));
    await settle();
    api.groupReads[0].complete(
      const SyncPlayGroupInfo(
        groupId: 'g1',
        groupName: 'Group',
        state: SyncPlayGroupState.paused,
      ),
    );
    await settle();

    expect(manager.state.groupState, SyncPlayGroupState.paused);
    expect(manager.errorMessage, isNull);
  });

  test(
    'a join for the previous server leaves when the next one joins',
    () async {
      api.joinGate = Completer<void>();
      final joining = manager.joinGroup('g1');
      await settle();
      await manager.leaveForSessionChange();

      final otherApi = _FakeSyncPlayApi();
      final other = _MockMediaServerClient();
      when(() => other.baseUrl).thenReturn('http://other');
      when(() => other.serverType).thenReturn(ServerType.jellyfin);
      when(() => other.syncPlayApi).thenReturn(otherApi);
      when(() => other.accessToken).thenReturn('token-b');
      manager.setActiveClient(other);
      otherApi.joinGate = Completer<void>();
      final joiningOther = manager.joinGroup('g2');
      await settle();

      api.joinGate!.complete();
      await joining;

      expect(api.calls, ['join', 'leave']);
      expect(otherApi.calls, ['join']);
      otherApi.joinGate!.complete();
      await joiningOther;
      await manager.leaveForSessionChange(notifyServer: false);
    },
  );
}
