import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/native_stream_session.dart';

const _webRtcChannel = MethodChannel('FlutterWebRTC.Method');
const _textureId = 7;

const _peerEvents = EventChannel('FlutterWebRTC/peerConnectionEventpeer');

/// A Selkies station on loopback, up to the point where it would send its
/// offer. Until [answer] is set, its WebRTC settings stay pending.
class _Station {
  _Station._(this._server) {
    _server.listen((request) => unawaited(_serve(request)));
  }

  static Future<_Station> open() async =>
      _Station._(await HttpServer.bind(InternetAddress.loopbackIPv4, 0));

  final HttpServer _server;
  final answer = Completer<void Function(HttpResponse)>();

  /// Whether signaling refuses the WebSocket, as it does with WebRTC off.
  bool refusesSignaling = false;

  /// Every request in order, with the token it came with.
  final requests = <String>[];
  final asked = Completer<void>();

  String get origin => 'http://127.0.0.1:${_server.port}';

  Future<void> close() => _server.close(force: true);

  Future<void> _serve(HttpRequest request) async {
    requests.add(
      '${request.method} ${request.uri} '
      '${request.headers.value('authorization')}',
    );
    if (!asked.isCompleted) asked.complete();
    if (request.uri.path.endsWith('/turn')) {
      (await answer.future)(request.response);
    } else if (refusesSignaling) {
      _webRtcOff(request.response);
    } else {
      final socket = await WebSocketTransformer.upgrade(request);
      socket.listen((line) {
        if ('$line'.startsWith('HELLO client')) socket.add('HELLO');
        if (line == 'SESSION server') socket.add('SESSION_OK 1');
      });
    }
  }
}

void Function(HttpResponse) _reply(int status, String body) =>
    (response) => unawaited(
      (response
            ..statusCode = status
            ..headers.contentType = ContentType.json
            ..write(body))
          .close()
          // The session may have hung up already.
          .then((_) {}, onError: (Object _) {}),
    );

/// What a station in its default mode answers.
final _webRtcOff = _reply(409, '{"error":"WebRTC mode is inactive"}');

const _iceServers = [
  {
    'urls': ['stun:stun.example:3478'],
  },
  {
    'credential': 'c',
    'urls': ['turn:turn.example:443?transport=udp'],
    'username': 'u',
  },
];
final _settings = _reply(
  200,
  jsonEncode({
    'blockStatus': 'NOT_BLOCKED',
    'iceServers': _iceServers,
    'iceTransportPolicy': 'all',
    'lifetimeDuration': '86400s',
  }),
);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  // The binding's own answers every request with a 400.
  HttpOverrides.global = null;

  late Completer<Object?> creation;
  late int creations;
  late List<Object?> released;
  late Completer<Object?> peerIceServers;
  late _Station station;

  setUp(() async {
    station = await _Station.open();
    addTearDown(station.close);
    peerIceServers = Completer();
    creation = Completer<Object?>();
    creations = 0;
    released = [];
    messenger.setMockMethodCallHandler(_webRtcChannel, (call) async {
      switch (call.method) {
        case 'createVideoRenderer':
          creations++;
          return creation.future;
        case 'videoRendererDispose':
          released.add((call.arguments as Map)['textureId']);
        case 'createPeerConnection':
          final configuration = (call.arguments as Map)['configuration'] as Map;
          peerIceServers.complete(configuration['iceServers']);
          return {'peerConnectionId': 'peer'};
      }
      return null;
    });
    const events = EventChannel('FlutterWebRTC/Texture$_textureId');
    messenger.setMockStreamHandler(
      events,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
    messenger.setMockStreamHandler(
      _peerEvents,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(_webRtcChannel, null);
      messenger.setMockStreamHandler(events, null);
      messenger.setMockStreamHandler(_peerEvents, null);
    });
  });

  for (final duringCreation in [true, false]) {
    test('disposing ${duringCreation ? 'while the renderer is created' : 'a '
        'started session'} releases the renderer once', () async {
      final session = NativeStreamSession('${station.origin}/s1/');
      final errors = <Object>[];
      void run(Future<void> work) =>
          unawaited(work.then((_) {}, onError: errors.add));

      run(session.start());
      await pumpEventQueue();
      expect(creations, 1);

      if (!duringCreation) {
        creation.complete({'textureId': _textureId});
        await pumpEventQueue();
      }
      expect(released, isEmpty);
      run(session.dispose());
      await pumpEventQueue();
      if (duringCreation) {
        creation.complete({'textureId': _textureId});
        await pumpEventQueue();
      }

      // Compared together, so a failure shows the leak and the error.
      expect(
        {'released': released, 'errors': errors},
        {
          'released': [_textureId],
          'errors': isEmpty,
        },
      );
    });
  }

  /// Starts a session whose renderer is ready at once.
  NativeStreamSession open(
    String room, {
    void Function(StreamFailure)? onError,
  }) {
    creation.complete({'textureId': _textureId});
    final session = NativeStreamSession(
      '${station.origin}$room',
      onError: onError,
    );
    addTearDown(session.dispose);
    unawaited(session.start());
    return session;
  }

  /// Long enough for anything still under way on loopback to show up.
  Future<void> quiet() =>
      Future<void>.delayed(const Duration(milliseconds: 300));

  const turnRequest = 'GET /streaming/stream/api/turn Bearer abc';

  test("a peer gets the station's ICE servers", () async {
    station.answer.complete(_settings);
    open('/streaming/#token=abc');

    expect(await peerIceServers.future, _iceServers);
    expect(station.requests.first, turnRequest);
  });

  test('a station with WebRTC off fails the session once', () async {
    station
      ..answer.complete(_webRtcOff)
      ..refusesSignaling = true;
    final failures = <StreamFailure>[];
    open('/streaming/#token=abc', onError: failures.add);

    await station.asked.future;
    await quiet();
    expect(failures, [StreamFailure.webRtcOff]);
  });

  for (final MapEntry(key: name, value: answer) in {
    'a 404': _reply(404, '{}'),
    'a body that is not JSON': _reply(200, 'nope'),
    'a dropped connection': (HttpResponse response) => unawaited(
      response
          .detachSocket(writeHeaders: false)
          .then((socket) => socket.destroy()),
    ),
  }.entries) {
    test('a peer is still made after $name', () async {
      station.answer.complete(answer);
      final failures = <StreamFailure>[];
      open('/streaming/#token=abc', onError: failures.add);

      expect(await peerIceServers.future, isEmpty);
      expect(failures, isEmpty);
    });
  }

  for (final MapEntry(key: name, value: answer) in {
    'the ICE servers': _settings,
    'WebRTC off': _webRtcOff,
  }.entries) {
    test('a closed session ignores a late answer of $name', () async {
      final failures = <StreamFailure>[];
      final session = open('/streaming/#token=abc', onError: failures.add);
      await station.asked.future;
      await session.dispose();

      station.answer.complete(answer);
      await quiet();
      expect(station.requests, [turnRequest]);
      expect(failures, isEmpty);
    });
  }
}
