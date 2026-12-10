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

  @override
  Future<void> leaveGroup() async => calls.add('leave');

  @override
  Future<void> sendPing(int ping) async {}

  @override
  Future<void> setIgnoreWait(bool ignore) async {}

  @override
  Future<SyncPlayGroupInfo> getGroup(String groupId) =>
      Completer<SyncPlayGroupInfo>().future;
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

  setUp(() {
    playbackManager = PlaybackManager();
    api = _FakeSyncPlayApi();
    client = _MockMediaServerClient();
    when(() => client.baseUrl).thenReturn('http://jf');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.syncPlayApi).thenReturn(api);
    manager = SyncPlayManager(playbackManager, _FakeUserPreferences());
    manager.setActiveClient(client);
  });

  tearDown(() async {
    api.clockGate?.complete();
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
}
