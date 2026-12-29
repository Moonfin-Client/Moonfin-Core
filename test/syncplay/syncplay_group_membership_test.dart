import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/syncplay/syncplay_manager.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _MockClient extends Mock implements MediaServerClient {}

class _MockSyncPlayApi extends Mock implements SyncPlayApi {}

class _Prefs extends Fake with ChangeNotifier implements UserPreferences {
  bool syncPlay = true;

  void turnSyncPlayOff() {
    syncPlay = false;
    notifyListeners();
  }

  @override
  T get<T>(Preference<T> preference) =>
      identical(preference, UserPreferences.syncPlayEnabled)
      ? syncPlay as T
      : preference.defaultValue;
}

const _stop = SyncPlayCommand(
  groupId: 'g1',
  command: SyncPlayCommandType.stop,
  positionTicks: 0,
  whenUtcMs: 0,
  emittedAtUtcMs: 0,
);

void main() {
  late _MockPlaybackManager player;
  late _MockSyncPlayApi api;
  late _Prefs prefs;
  late SyncPlayManager manager;

  setUp(() {
    player = _MockPlaybackManager();
    when(() => player.state).thenReturn(PlayerState());
    when(() => player.queueService).thenReturn(QueueService());
    when(
      () => player.stop(userInitiated: any(named: 'userInitiated')),
    ).thenAnswer((_) async {});

    api = _MockSyncPlayApi();
    when(() => api.createGroup(any())).thenAnswer((_) async {});
    when(() => api.joinGroup(any())).thenAnswer((_) async {});
    when(() => api.leaveGroup()).thenAnswer((_) async {});
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://jf');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.syncPlayApi).thenReturn(api);

    GetIt.instance.registerSingleton<MediaServerClient>(client);

    prefs = _Prefs();
    manager = SyncPlayManager(player, prefs);
  });

  tearDown(() async {
    manager.dispose();
    await GetIt.instance.reset();
  });

  void verifyStopped() =>
      verify(() => player.stop(userInitiated: false)).called(1);

  test('turning SyncPlay off leaves the group', () async {
    await manager.createGroup('Group');
    expect(manager.state.enabled, isTrue);

    prefs.turnSyncPlayOff();

    expect(manager.state.enabled, isFalse);
    verify(() => player.setTransportInterceptor(null)).called(1);
    verify(() => api.leaveGroup()).called(1);
  });

  test('creating a group keeps the video that is still loading', () async {
    await manager.createGroup('Group');
    manager.handlePlaybackCommand(_stop);
    verifyNever(() => player.stop(userInitiated: false));
  });

  test('a new queue ends the idle group, and a stop lands again', () async {
    await manager.createGroup('Group');
    manager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:00.000Z',
            playlist: [],
            playingItemIndex: -1,
            startPositionTicks: 0,
            isPlaying: false,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    expect(manager.state.groupState, SyncPlayGroupState.waiting);
    manager.handlePlaybackCommand(_stop);
    verifyStopped();
  });

  test('joining an idle group still stops the player', () async {
    await manager.joinGroup('g1');
    manager.handlePlaybackCommand(_stop);
    verifyStopped();
  });

  test('a create that fails says so, and a stop lands again', () async {
    when(() => api.createGroup(any())).thenThrow(Exception('offline'));
    await manager.createGroup('Group');
    expect(manager.errorMessage, 'Failed to create group');
    expect(manager.isLoading, isFalse);

    await manager.joinGroup('g1');
    manager.handlePlaybackCommand(_stop);
    verifyStopped();
  });

  test('a stop lands again after a session change cut a create off', () async {
    final answer = Completer<void>();
    when(() => api.createGroup(any())).thenAnswer((_) => answer.future);
    final creating = manager.createGroup('Group');
    manager.leaveForSessionChange();
    answer.complete();
    await creating;

    await manager.joinGroup('g1');
    manager.handlePlaybackCommand(_stop);
    verifyStopped();
  });

  test('creating a group sends our queue, joining one does not', () async {
    when(() => player.queueService).thenReturn(
      QueueService()..setQueue([
        const AggregatedItem(id: 'ep1', serverId: 's1', rawData: {}),
      ]),
    );
    Future<void> sendQueue() =>
        api.setNewQueue(itemIds: ['ep1'], startIndex: 0, startPositionTicks: 0);
    when(sendQueue).thenAnswer((_) async {});

    await manager.joinGroup('g1');
    verifyNever(sendQueue);
    await manager.createGroup('Group');
    verify(sendQueue).called(1);
  });
}
