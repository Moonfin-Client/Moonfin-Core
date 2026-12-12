import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/native_stream_room.dart';

/// A stand-in station: upgrades one socket and hands the test the frames the
/// client sends, so the wire is checked as bytes rather than through a fake.
class _Station {
  _Station._(this._server);

  final HttpServer _server;
  final List<Map<String, Object?>> frames = [];
  final StreamController<Map<String, Object?>> _received =
      StreamController<Map<String, Object?>>.broadcast();
  WebSocket? socket;
  final Completer<void> _connected = Completer<void>();

  /// Completes once the client's socket is upgraded and [socket] is set.
  Future<void> get connected => _connected.future;

  static Future<_Station> start() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final station = _Station._(server);
    server.listen((request) async {
      final upgraded = await WebSocketTransformer.upgrade(request);
      station.socket = upgraded;
      if (!station._connected.isCompleted) station._connected.complete();
      upgraded.listen((message) {
        final frame = jsonDecode(message as String) as Map<String, Object?>;
        station.frames.add(frame);
        station._received.add(frame);
      });
    });
    return station;
  }

  String get roomUrl => 'http://${_server.address.host}:${_server.port}/s1/';

  /// Waits until the client has sent [count] frames, including any already
  /// received.
  Future<void> waitFor(int count) async {
    while (frames.length < count) {
      await _received.stream.first;
    }
  }

  /// Sends the room state the broker broadcasts.
  void state({
    Object? controllerSlots = 1,
    Object? viewerSlots,
    String controllerName = 'Ben',
  }) {
    socket!.add(jsonEncode({
      'type': 'state_update',
      'viewers': [
        {
          'publicId': 'controller-id',
          'username': controllerName,
          'permission': 'controller',
          'slot': controllerSlots,
          'online': true,
        },
        if (viewerSlots != null)
          {
            'publicId': 'viewer-id',
            'username': 'Viewer',
            'permission': 'participant',
            'slot': viewerSlots,
            'online': true,
          },
      ],
    }));
  }

  Future<void> close() async {
    await socket?.close();
    await _received.close();
    await _server.close(force: true);
  }
}

void main() {
  test('the socket is the room route of the station page', () {
    expect(
      NativeStreamRoom('https://box.example/s1/', 'abc123').socketUrl.toString(),
      'wss://box.example/s1/ws/room?token=abc123',
    );
    expect(
      NativeStreamRoom('http://box.example:8080/s1', 'abc').socketUrl.toString(),
      'ws://box.example:8080/s1/ws/room?token=abc',
    );
    // A recorded port of 0 is the proxy's default port.
    expect(
      stationSocketUri('https://box.example:0/s1/', '/stream/x/').toString(),
      'wss://box.example/s1/stream/x/',
    );
  });

  test('a seat with a slot per pad asks for nothing', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(station.roomUrl, 'token');
    addTearDown(room.close);

    final held = room.widenTo(2);
    await station.connected;
    station.state(controllerSlots: [1, 2]);
    expect(await held, [1, 2]);
    expect(station.frames, isEmpty);
  });

  test('a second pad gets the lowest slot nobody holds', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(station.roomUrl, 'token');
    addTearDown(room.close);

    final held = room.widenTo(3);
    await station.connected;
    // Slot 3 belongs to a viewer, so the seat takes 2 and 4, not 2 and 3.
    station.state(controllerSlots: 1, viewerSlots: 3);
    await station.waitFor(2);
    expect(station.frames, [
      {'action': 'assign_slot', 'viewer_public_id': 'controller-id', 'slot': 2},
      {'action': 'assign_slot', 'viewer_public_id': 'controller-id', 'slot': 4},
    ]);
    station.state(controllerSlots: [1, 2, 4], viewerSlots: 3);
    expect(await held, [1, 2, 4]);
  });

  test('with every other slot taken the seat answers at once', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(station.roomUrl, 'token');
    addTearDown(room.close);

    final held = room.widenTo(2);
    await station.connected;
    station.state(controllerSlots: 1, viewerSlots: [2, 3, 4]);
    // Nothing is free, so nothing is asked and nothing waited on.
    expect(await held.timeout(const Duration(seconds: 2)), [1]);
    expect(station.frames, isEmpty);
  });

  test('a seat gets what is free when that is fewer slots than pads', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(station.roomUrl, 'token');
    addTearDown(room.close);

    final held = room.widenTo(3);
    await station.connected;
    station.state(controllerSlots: 1, viewerSlots: [2, 3]);
    await station.waitFor(1);
    expect(station.frames, [
      {'action': 'assign_slot', 'viewer_public_id': 'controller-id', 'slot': 4},
    ]);
    station.state(controllerSlots: [1, 4], viewerSlots: [2, 3]);
    expect(await held.timeout(const Duration(seconds: 2)), [1, 4]);
  });

  test('a room that never answers gives up instead of hanging', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(
      station.roomUrl,
      'token',
      timeout: const Duration(milliseconds: 300),
    );
    addTearDown(room.close);

    expect(await room.widenTo(2), isNull);
  });

  test('a socket the station closes answers at once', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(
      station.roomUrl,
      'token',
      timeout: const Duration(seconds: 30),
    );
    addTearDown(room.close);

    final held = room.widenTo(2);
    await station.connected;
    await station.socket!.close();
    expect(await held.timeout(const Duration(seconds: 5)), isNull);
  });

  test('a URL without a token never opens a socket', () async {
    final station = await _Station.start();
    addTearDown(station.close);
    final room = NativeStreamRoom(station.roomUrl, null);
    addTearDown(room.close);

    expect(await room.widenTo(2), isNull);
    expect(station.socket, isNull);
  });
}
