import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/socket_handler.dart';
import 'package:moonfin/syncplay/syncplay_manager.dart';
import 'package:moonfin/syncplay/syncplay_runtime_coordinator.dart';
import 'package:server_core/server_core.dart';

class _FakeSocketHandler extends Fake implements SocketHandler {
  final eventsController = StreamController<ServerWebSocketMessage>.broadcast();
  final connectionsController = StreamController<void>.broadcast();

  @override
  Stream<ServerWebSocketMessage> get events => eventsController.stream;

  @override
  Stream<void> get connections => connectionsController.stream;
}

class _RecordingSyncPlay extends Fake implements SyncPlayManager {
  int realtimeConnected = 0;

  @override
  void handleRealtimeConnected() => realtimeConnected++;
}

void main() {
  test('each socket connect reads the group again', () async {
    final socket = _FakeSocketHandler();
    final manager = _RecordingSyncPlay();
    final coordinator = SyncPlayRuntimeCoordinator(manager, socket)..start();
    addTearDown(socket.eventsController.close);
    addTearDown(socket.connectionsController.close);

    socket.connectionsController.add(null);
    socket.connectionsController.add(null);
    await pumpEventQueue();
    expect(manager.realtimeConnected, 2);

    coordinator.stop();
    socket.connectionsController.add(null);
    await pumpEventQueue();
    expect(manager.realtimeConnected, 2);
  });
}
