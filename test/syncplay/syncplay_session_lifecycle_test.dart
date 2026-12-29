import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/syncplay/syncplay_manager.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

const _serverAheadMs = 5000;
const _driftInterval = Duration(seconds: 2);

class _FakeSyncPlayApi extends Fake implements SyncPlayApi {
  final List<String> calls = [];

  /// Each one, when set, holds its requests open until it completes.
  Completer<void>? clockGate, joinGate, leaveGate, ignoreWaitGate;

  /// The group reads still waiting for an answer, oldest first.
  final List<Completer<SyncPlayGroupInfo>> groupReads = [];

  /// Every group there is, or null when the server can't be reached.
  List<SyncPlayGroupInfo>? groups;

  @override
  Future<UtcTimeResponse> getUtcTime() async {
    await clockGate?.future;
    final now = DateTime.now().millisecondsSinceEpoch + _serverAheadMs;
    return UtcTimeResponse(
      requestReceptionTimeMs: now,
      responseTransmissionTimeMs: now,
    );
  }

  @override
  Future<void> createGroup(String groupName) async => joinGate?.future;

  @override
  Future<void> joinGroup(String groupId) async {
    calls.add('join');
    await joinGate?.future;
  }

  @override
  Future<void> leaveGroup() async {
    calls.add('leave');
    await leaveGate?.future;
  }

  @override
  Future<void> setIgnoreWait(bool ignore) async => ignoreWaitGate?.future;

  @override
  Future<SyncPlayGroupInfo> getGroup(String groupId) {
    final read = Completer<SyncPlayGroupInfo>();
    groupReads.add(read);
    return read.future;
  }

  @override
  Future<List<SyncPlayGroupInfo>> getGroups() async =>
      groups ?? (throw Exception('offline'));
}

class _MockClient extends Mock implements MediaServerClient {}

class _Prefs extends Fake with ChangeNotifier implements UserPreferences {
  @override
  T get<T>(Preference<T> preference) => preference.defaultValue;
}

SyncPlayGroupInfo _group(SyncPlayGroupState state) =>
    SyncPlayGroupInfo(groupId: 'g1', groupName: 'Group', state: state);

void main() {
  late PlaybackManager player;
  late _FakeSyncPlayApi api;
  late SyncPlayManager manager;

  setUp(() {
    player = PlaybackManager();
    api = _FakeSyncPlayApi();
    final client = _MockClient();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.syncPlayApi).thenReturn(api);
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    manager = SyncPlayManager(player, _Prefs());
  });

  tearDown(() async {
    manager.leaveForSessionChange(notifyServer: false);
    player.dispose();
    await GetIt.instance.reset();
  });

  void update(
    SyncPlayGroupUpdateType type,
    SyncPlayGroupUpdatePayload payload,
  ) => manager.handleGroupUpdate(
    SyncPlayGroupUpdate(groupId: 'g1', type: type, payload: payload),
  );

  void announceState(SyncPlayGroupState state) => update(
    SyncPlayGroupUpdateType.stateUpdate,
    SyncPlayStateUpdatePayload(SyncPlayStateUpdate(state: state)),
  );

  void command(SyncPlayCommandType type) {
    final now = DateTime.now().millisecondsSinceEpoch;
    manager.handlePlaybackCommand(
      SyncPlayCommand(
        groupId: 'g1',
        command: type,
        positionTicks: 600000000,
        whenUtcMs: now,
        emittedAtUtcMs: now,
      ),
    );
  }

  Future<void> join() async {
    await manager.joinGroup('g1');
    update(
      SyncPlayGroupUpdateType.groupJoined,
      SyncPlayGroupJoinedPayload(_group(SyncPlayGroupState.idle)),
    );
    await pumpEventQueue();
  }

  group('a session change', () {
    test('leaves the group without waiting for the server', () async {
      await join();
      await manager.requestSetIgnoreWait(true);
      api.leaveGate = Completer<void>();

      manager.leaveForSessionChange();

      expect(api.calls, ['join', 'leave']);
      expect(manager.state.enabled, isFalse);
      expect(manager.ignoreWaitEnabled, isFalse);
      expect(manager.timeSyncManager, isNull);
      expect(player.hasTransportInterceptor, isFalse);
    });

    test('sends no Leave with a rejected token', () async {
      await join();
      manager.leaveForSessionChange(notifyServer: false);
      expect(api.calls, ['join']);
      expect(manager.state.enabled, isFalse);
    });

    test('sends no Leave outside a group', () {
      manager.leaveForSessionChange();
      expect(api.calls, isEmpty);
    });

    test('drops a create or a join that answers late', () async {
      for (final enter in [manager.createGroup, manager.joinGroup]) {
        for (final fails in [false, true]) {
          final gate = api.joinGate = Completer<void>();
          final entering = enter('g1');
          expect(manager.isLoading, isTrue);

          manager.leaveForSessionChange();
          expect(manager.isLoading, isFalse);
          fails ? gate.completeError(Exception('offline')) : gate.complete();
          await entering;

          expect(manager.state.enabled, isFalse);
          expect(manager.errorMessage, isNull);
          expect(player.hasTransportInterceptor, isFalse);
        }
      }
    });
  });

  test('a failed ignore-wait request does not undo a leave', () async {
    await join();
    await manager.requestSetIgnoreWait(true);
    api.ignoreWaitGate = Completer<void>();
    final request = manager.requestSetIgnoreWait(false);

    await manager.leaveGroup();
    api.ignoreWaitGate!.completeError(Exception('offline'));
    await request;

    expect(manager.ignoreWaitEnabled, isFalse);
    expect(manager.errorMessage, isNull);
  });

  test(
    'a restarted clock keeps the offset until the session changes',
    () async {
      await join();
      final measured = manager.timeSyncManager!.timeOffset;
      expect(measured, closeTo(_serverAheadMs, 100));

      // From here on the clock can't measure anything new.
      api.clockGate = Completer<void>();
      for (var i = 0; i < 2; i++) {
        manager.appDidEnterBackground();
        manager.appDidBecomeActive();
        expect(manager.timeSyncManager!.timeOffset, measured);
      }

      manager.leaveForSessionChange();
      await manager.joinGroup('g2');
      expect(manager.timeSyncManager!.timeOffset, 0);
    },
  );

  test('drift correction outlives the background, and a Seek there', () {
    fakeAsync((async) {
      bool scheduled() =>
          async.pendingTimers.any((t) => t.duration == _driftInterval);
      manager.joinGroup('g1');
      async.flushMicrotasks();
      announceState(SyncPlayGroupState.playing);
      manager.appDidEnterBackground();
      command(SyncPlayCommandType.seek);
      expect(scheduled(), isTrue);
      async.elapse(_driftInterval * 3);
      expect(scheduled(), isTrue);

      manager.appDidBecomeActive();
      async.elapse(_driftInterval * 3);
      expect(scheduled(), isTrue);
      manager.leaveForSessionChange();
    });
  });

  group('a group read', () {
    Future<SyncPlayGroupState> stateAfter(
      FutureOr<void> Function() meanwhile,
    ) async {
      await join();
      manager.handleRealtimeConnected();
      await meanwhile();
      api.groupReads.first.complete(_group(SyncPlayGroupState.playing));
      await pumpEventQueue();
      return manager.state.groupState;
    }

    test('applies when someone joined meanwhile', () async {
      final state = await stateAfter(
        () => update(
          SyncPlayGroupUpdateType.userJoined,
          const SyncPlayUserJoinedPayload('Beep'),
        ),
      );
      expect(state, SyncPlayGroupState.playing);
    });

    test('is dropped when the group changed meanwhile', () async {
      final state = await stateAfter(
        () => announceState(SyncPlayGroupState.paused),
      );
      expect(state, SyncPlayGroupState.paused);
    });

    test('is dropped when a command came meanwhile', () async {
      final state = await stateAfter(() => command(SyncPlayCommandType.pause));
      expect(state, SyncPlayGroupState.paused);
    });

    test('is dropped when a newer one was sent', () async {
      final state = await stateAfter(() async {
        manager.handleRealtimeConnected();
        api.groupReads.last.complete(_group(SyncPlayGroupState.paused));
        await pumpEventQueue();
      });
      expect(state, SyncPlayGroupState.paused);
    });

    test('is dropped after leaving', () async {
      final state = await stateAfter(manager.leaveGroup);
      expect(state, SyncPlayGroupState.idle);
      expect(manager.state.groupId, isNull);
    });

    test('that finds the group gone leaves it', () async {
      await join();
      api.groups = [];
      manager.handleRealtimeConnected();
      api.groupReads.single.completeError(Exception('not found'));
      await pumpEventQueue();
      expect(manager.state.enabled, isFalse);
    });

    test('that fails says so until one works', () async {
      await join();
      manager.handleRealtimeConnected();
      api.groupReads.single.completeError(Exception('offline'));
      await pumpEventQueue();
      expect(manager.errorMessage, isNotNull);

      manager.handleRealtimeConnected();
      api.groupReads.last.complete(_group(SyncPlayGroupState.idle));
      await pumpEventQueue();
      expect(manager.errorMessage, isNull);
    });
  });
}
