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
  late _FakeSocketHandler socket;
  late _RecordingSyncPlay manager;
  late SyncPlayRuntimeCoordinator coordinator;

  setUp(() {
    socket = _FakeSocketHandler();
    manager = _RecordingSyncPlay();
    coordinator = SyncPlayRuntimeCoordinator(manager, socket)..start();
  });

  tearDown(() {
    coordinator.stop();
    socket.eventsController.close();
    socket.connectionsController.close();
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('each socket connect re-reads the group', () async {
    socket.connectionsController.add(null);
    socket.connectionsController.add(null);
    await settle();

    expect(manager.realtimeConnected, 2);
  });

  test('a stopped coordinator ignores connects', () async {
    coordinator.stop();
    socket.connectionsController.add(null);
    await settle();

    expect(manager.realtimeConnected, 0);
  });
}
