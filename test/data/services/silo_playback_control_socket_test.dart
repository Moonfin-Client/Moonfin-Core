import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/silo_playback_control_socket.dart';
import 'package:playback_silo/playback_silo.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';

/// Silo's control socket on the loopback, recording what the client sent.
class _FakeLane {
  late HttpServer _server;
  final sockets = <WebSocket>[];
  final offeredProtocols = <List<String>>[];
  final paths = <String>[];
  final received = <Map<String, dynamic>>[];
  final _frames = StreamController<Map<String, dynamic>>.broadcast();

  Uri uri(String sessionId) => Uri.parse(
    'ws://127.0.0.1:${_server.port}/api/v2/playback/sessions/$sessionId/control/ws',
  );

  Future<void> start() async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server.listen((request) async {
      paths.add(request.uri.path);
      final socket = await WebSocketTransformer.upgrade(
        request,
        protocolSelector: (protocols) {
          offeredProtocols.add(protocols);
          return SiloPlaybackControlApi.protocol;
        },
      );
      sockets.add(socket);
      socket.listen((data) {
        final frame = jsonDecode(data as String) as Map<String, dynamic>;
        frame['_on'] = sockets.indexOf(socket);
        received.add(frame);
        _frames.add(frame);
      });
    });
  }

  /// Sends a command frame on the newest connection.
  void command(
    String name, {
    String id = 'c1',
    String session = 's1',
    Map<String, Object?>? payload,
    String? reason,
    int? deadlineMs,
  }) => sockets.last.add(
    jsonEncode({
      'type': 'command',
      'command_id': id,
      'session_id': session,
      'name': name,
      'payload': ?payload,
      'reason': ?reason,
      'deadline_ms': ?deadlineMs,
    }),
  );

  Future<Map<String, dynamic>> next(bool Function(Map<String, dynamic>) test) {
    for (final frame in received) {
      if (test(frame)) return Future.value(frame);
    }
    return _frames.stream.firstWhere(test).timeout(const Duration(seconds: 5));
  }

  Iterable<Map<String, dynamic>> of(String type) =>
      received.where((frame) => frame['type'] == type);

  Future<void> close() async {
    for (final socket in sockets) {
      await socket.close();
    }
    await _server.close(force: true);
    await _frames.close();
  }
}

SiloEventsTicket _ticket(int n) => SiloEventsTicket.fromJson({
  'ticket': 'ticket$n',
  'expires_in': 30,
  'max_connection_seconds': 14400,
  'protocol': SiloPlaybackControlApi.protocol,
});

DioException _refused(int status) => DioException(
  requestOptions: RequestOptions(path: '/'),
  response: Response(
    requestOptions: RequestOptions(path: '/'),
    statusCode: status,
  ),
);

/// A server's client, as the lifecycle names it.
class _Server extends Fake implements MediaServerClient {
  _Server(this.name);

  final String name;
}

final _serverA = _Server('a');
final _serverB = _Server('b');

/// A client that isn't Silo's: no endpoint.
final _notSilo = _Server('jellyfin');

SiloPlaybackLifecycle _change(
  MediaServerClient client, {
  String session = 's1',
  bool playing = true,
}) => SiloPlaybackLifecycle(
  client: client,
  sessionId: session,
  installationId: 'inst',
  playing: playing,
);

final _playing = _change(_serverA);
final _ended = _change(_serverA, playing: false);

Future<void> _until(bool Function() done) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) fail('timed out');
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

void main() {
  late _FakeLane lane;
  late StreamController<SiloPlaybackLifecycle> lifecycle;
  late List<ServerWebSocketMessage> handled;
  late Future<void> Function(ServerWebSocketMessage) handler;
  late bool usable;
  late List<String> ticketsFor;
  late List<String> ticketServers;
  late Object? ticketError;
  late SiloPlaybackControlSocket socket;
  late bool playedHere;
  late List<String> terminated;
  late List<String> stoppedWithReason;

  SiloPlaybackControlSocket build({
    SiloPlaybackLifecycle? playingNow,
    SiloStreamIndexResolver? streamIndex,
    Duration commandTimeout = const Duration(seconds: 45),
  }) =>
      SiloPlaybackControlSocket(
        lifecycle: lifecycle.stream,
        playingNow: playingNow,
        streamIndex: streamIndex,
        endpointFor: (change) {
          final server = change.client as _Server;
          if (identical(server, _notSilo)) return null;
          return SiloControlEndpoint(
            capabilities: () async => SiloPlaybackControlCapabilities(
              available: usable,
              allowed: true,
            ),
            ticket: (sessionId, installationId) async {
              ticketsFor.add('$sessionId/$installationId');
              ticketServers.add(server.name);
              final error = ticketError;
              if (error != null) throw error;
              return _ticket(ticketsFor.length);
            },
            uri: lane.uri,
            clientVersion: '1.2.3',
          );
        },
        handle: (message) => handler(message),
        terminate: (sessionId, reason) async =>
            terminated.add('$sessionId|$reason'),
        stopWithReason: (sessionId, reason) async =>
            stoppedWithReason.add('$sessionId|$reason'),
        playedHere: (_) => playedHere,
        closeGrace: const Duration(seconds: 2),
        retryDelay: (_) => const Duration(milliseconds: 20),
        commandTimeout: commandTimeout,
      );

  setUp(() async {
    lane = _FakeLane();
    await lane.start();
    lifecycle = StreamController<SiloPlaybackLifecycle>.broadcast();
    handled = [];
    handler = (message) async => handled.add(message);
    usable = true;
    ticketsFor = [];
    ticketServers = [];
    ticketError = null;
    playedHere = true;
    terminated = [];
    stoppedWithReason = [];
    socket = build();
  });

  tearDown(() async {
    socket.dispose();
    await lifecycle.close();
    await lane.close();
  });

  test(
    'a playing session opens its lane with a ticket and says hello',
    () async {
      lifecycle.add(_playing);
      final hello = await lane.next((f) => f['type'] == 'hello');

      expect(ticketsFor, ['s1/inst']);
      expect(lane.paths.single, '/api/v2/playback/sessions/s1/control/ws');
      expect(lane.offeredProtocols.single, [
        SiloPlaybackControlApi.protocol,
        'silo.ticket.ticket1',
      ]);
      expect(hello['session_id'], 's1');
      expect(hello['client'], {'name': 'Moonfin', 'version': '1.2.3'});
      expect(
        (hello['capabilities'] as Map)['commands'],
        containsAll([
          'display_message',
          'pause',
          'unpause',
          'stop',
          'seek',
          'set_volume',
          'set_audio_track',
          'set_subtitle_track',
        ]),
      );
    },
  );

  test('a message is acknowledged, shown and completed', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command(
      'display_message',
      payload: {'title': 'Heads up', 'message': 'Restarting at 9'},
    );
    final result = await lane.next((f) => f['type'] == 'result');

    expect(Map.of(lane.of('ack').single)..remove('_on'), {
      'type': 'ack',
      'command_id': 'c1',
      'session_id': 's1',
      'status': 'accepted',
    });
    expect(result['status'], 'completed');
    final message = handled.single as GeneralCommandMessage;
    expect(message.name, 'DisplayMessage');
    expect(message.arguments, {
      'Text': 'Restarting at 9',
      'Header': 'Heads up',
    });
  });

  test('pause and resume reach the player as Playstate commands', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'p');
    lane.command('unpause', id: 'u');
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'u');

    expect(handled.map((m) => (m as PlaystateMessage).command), [
      'Pause',
      'Unpause',
    ]);
  });

  test(
    'a command Moonfin does not run is rejected without being run',
    () async {
      lifecycle.add(_playing);
      await lane.next((f) => f['type'] == 'hello');

      lane.command('play_media', payload: {'item_id': 'x'});
      final result = await lane.next((f) => f['type'] == 'result');

      expect(result['status'], 'rejected');
      expect(result['error'], 'unsupported');
      expect(lane.of('ack'), isEmpty);
      expect(handled, isEmpty);
    },
  );

  test('a seek reaches the player as a Playstate seek', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('seek', payload: {'position_seconds': 12.5});
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'completed');
    final message = handled.single as PlaystateMessage;
    expect(message.command, 'Seek');
    expect(message.seekPositionTicks, 125000000);
  });

  test('a track pick goes to the stream the session plays', () async {
    socket.dispose();
    final asked = <String>[];
    socket = build(
      streamIndex: (following, kind, index) {
        asked.add('${following.sessionId}/${kind.name}/$index');
        return index == 1 ? 7 : null;
      },
    );
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('set_audio_track', id: 'a', payload: {'index': 1});
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'a');
    lane.command(
      'set_subtitle_track',
      id: 'b',
      payload: {'subtitle_track_index': 3},
    );
    final missing = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'b',
    );

    // Checked on arrival, then numbered again when it runs.
    expect(asked, ['s1/audio/1', 's1/audio/1', 's1/subtitle/3']);
    final message = handled.single as GeneralCommandMessage;
    expect(message.name, 'SetAudioStreamIndex');
    expect(message.arguments, {'Index': '7'});
    expect(missing['status'], 'rejected');
    expect(missing['error'], 'invalid_payload');
  });

  test('a track pick waiting behind another command is numbered against '
      'the source playing when it runs', () async {
    socket.dispose();
    var stream = 7;
    socket = build(streamIndex: (_, _, _) => stream);
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if (message is PlaystateMessage) await stuck.future;
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    lane.command('set_audio_track', id: 'a', payload: {'index': 1});
    await lane.next((f) => f['type'] == 'ack' && f['command_id'] == 'a');
    // A replan swaps in a source that numbers the track differently.
    stream = 9;
    stuck.complete();
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'a');

    final message = handled.whereType<GeneralCommandMessage>().single;
    expect(message.arguments, {'Index': '9'});
  });

  test('a track pick whose track the new source lacks is rejected when it '
      'runs', () async {
    socket.dispose();
    int? stream = 7;
    socket = build(streamIndex: (_, _, _) => stream);
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if (message is PlaystateMessage) await stuck.future;
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    lane.command('set_audio_track', id: 'a', payload: {'index': 1});
    await lane.next((f) => f['type'] == 'ack' && f['command_id'] == 'a');
    stream = null;
    stuck.complete();
    final result = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'a',
    );

    expect(result['status'], 'rejected');
    expect(result['error'], 'invalid_payload');
    expect(handled.whereType<GeneralCommandMessage>(), isEmpty);
  });

  test('a command for another session is ignored', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', session: 'other');
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(handled, isEmpty);
    expect(lane.of('ack'), isEmpty);
  });

  test('a command that fails is rejected', () async {
    handler = (_) async => throw StateError('no player');
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'rejected');
  });

  test('a terminate ends the session with the admin\'s reason', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('terminate', reason: 'Bandwidth');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(lane.of('ack').single['status'], 'accepted');
    expect(result['status'], 'completed');
    expect(terminated, ['s1|Bandwidth']);
    expect(handled, isEmpty);
  });

  test('a stop with a reason stops the session and keeps the reason', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('stop', reason: 'Maintenance');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'completed');
    expect(stoppedWithReason, ['s1|Maintenance']);
    expect(handled, isEmpty);
  });

  test('a stop without a reason goes the Jellyfin remote\'s way', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('stop');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'completed');
    expect(stoppedWithReason, isEmpty);
    expect(handled.single, isA<PlaystateMessage>());
  });

  test(
    'a command for a session the player has moved on from is rejected',
    () async {
      lifecycle.add(_playing);
      await lane.next((f) => f['type'] == 'hello');
      playedHere = false;

      lane.command('pause');
      final result = await lane.next((f) => f['type'] == 'result');

      expect(result['status'], 'rejected');
      expect(result['error'], 'not_playing');
      expect(handled, isEmpty);
    },
  );

  test('commands run one at a time in the order they came', () async {
    final pausing = Completer<void>();
    final started = <String>[];
    handler = (message) async {
      final command = (message as PlaystateMessage).command;
      started.add(command);
      if (command == 'Pause') await pausing.future;
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    lane.command('unpause', id: 'u');
    await _until(() => started.isNotEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(started, ['Pause'], reason: 'the resume waits for the pause');

    pausing.complete();
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'u');
    expect(handled.map((m) => (m as PlaystateMessage).command), [
      'Pause',
      'Unpause',
    ]);
  });

  test('a command is acknowledged while the one before it runs', () async {
    final pausing = Completer<void>();
    handler = (message) async {
      if ((message as PlaystateMessage).command == 'Pause') {
        await pausing.future;
      }
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    lane.command('unpause', id: 'u');
    await lane.next((f) => f['type'] == 'ack' && f['command_id'] == 'u');
    expect(lane.of('result'), isEmpty);

    pausing.complete();
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'u');
  });

  test('a stop doesn\'t wait behind a command still running', () async {
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if ((message as PlaystateMessage).command == 'Pause') {
        await stuck.future;
      }
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p');
    lane.command('stop', id: 's', reason: 'Maintenance');
    final result = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 's',
    );

    expect(result['status'], 'completed');
    expect(stoppedWithReason, ['s1|Maintenance']);
  });

  test('a command that can\'t finish by its deadline is answered timeout, '
      'and the next one runs', () async {
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if ((message as PlaystateMessage).command == 'Pause') {
        await stuck.future;
      }
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'p', deadlineMs: 1000);
    lane.command('unpause', id: 'u');
    final timedOut = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'p',
    );
    expect(timedOut['status'], 'rejected');
    expect(timedOut['error'], 'timeout');

    final next = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'u',
    );
    expect(next['status'], 'completed');

    stuck.complete();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(
      lane.of('result').where((f) => f['command_id'] == 'p'),
      hasLength(1),
      reason: 'a command is answered once',
    );
  });

  test('a command that expires behind a running one lets nothing overtake '
      'it', () async {
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if ((message as PlaystateMessage).command == 'Pause') {
        await stuck.future;
      }
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'a');
    lane.command('seek', id: 'b', payload: {'position_seconds': 5},
        deadlineMs: 1000);
    lane.command('unpause', id: 'c');
    final expired = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'b',
    );
    expect(expired['error'], 'timeout');
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(handled, isEmpty, reason: 'the resume waits for the pause');

    stuck.complete();
    await lane.next((f) => f['type'] == 'result' && f['command_id'] == 'c');
    expect(
      handled.map((m) => (m as PlaystateMessage).command),
      ['Pause', 'Unpause'],
      reason: 'the expired seek never runs',
    );
  });

  test('a command with no deadline is answered timeout after the '
      'client\'s limit', () async {
    socket.dispose();
    socket = build(commandTimeout: const Duration(milliseconds: 200));
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (_) => stuck.future;
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['error'], 'timeout');
  });

  test('a handler\'s rejection names its error', () async {
    handler = (_) async => throw const SiloCommandRejected('not_playing');
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'rejected');
    expect(result['error'], 'not_playing');
  });

  test('a command stuck in an ended session holds up none of the next '
      'session\'s', () async {
    final stuck = Completer<void>();
    addTearDown(() {
      if (!stuck.isCompleted) stuck.complete();
    });
    handler = (message) async {
      if ((message as PlaystateMessage).command == 'Pause') {
        await stuck.future;
      }
      handled.add(message);
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');
    lane.command('pause', id: 'p');
    await lane.next((f) => f['type'] == 'ack' && f['command_id'] == 'p');

    lifecycle.add(_ended);
    await _until(() => !socket.connected && socket.sessionId == null);
    lifecycle.add(_change(_serverA, session: 's2'));
    await lane.next((f) => f['type'] == 'hello' && f['session_id'] == 's2');

    lane.command('unpause', id: 'u', session: 's2');
    final result = await lane.next(
      (f) => f['type'] == 'result' && f['command_id'] == 'u',
    );
    expect(result['status'], 'completed');
  });

  test('a stop that ends the session still sends its result', () async {
    handler = (message) async {
      handled.add(message);
      // The player's stop ends the Silo session before the handler returns.
      lifecycle.add(_ended);
      await Future<void>.delayed(const Duration(milliseconds: 50));
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('stop');
    final result = await lane.next((f) => f['type'] == 'result');

    expect(result['status'], 'completed');
    expect((handled.single as PlaystateMessage).command, 'Stop');
    await _until(() => !socket.connected && socket.sessionId == null);
  });

  test('an ended session closes the lane; a replan keeps it', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(ticketsFor, hasLength(1));

    lifecycle.add(_ended);
    await _until(() => lane.sockets.single.closeCode != null);
    expect(socket.connected, isFalse);
  });

  test('a session on another server opens its lane on that server, '
      'and lets the first one go', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    // Played from a second server mid-session (not the signed-in one).
    lifecycle.add(_change(_serverB, session: 's2'));
    final hello = await lane.next(
      (f) => f['type'] == 'hello' && f['session_id'] == 's2',
    );
    expect(hello['_on'], 1);
    expect(ticketServers, ['a', 'b']);
    await _until(() => lane.sockets.first.closeCode != null);

    // The same session id on the other server is another session.
    lifecycle.add(_change(_serverA, session: 's2', playing: false));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(socket.connected, isTrue);

    lane.command('pause', session: 's2');
    await lane.next((f) => f['type'] == 'result');
    expect(handled.single, isA<PlaystateMessage>());

    lifecycle.add(_change(_serverB, session: 's2', playing: false));
    await _until(() => lane.sockets.last.closeCode != null);
    expect(socket.connected, isFalse);
  });

  test('signing out of a server lets only its session\'s lane go', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    socket.forget(_serverB);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(socket.connected, isTrue);

    socket.forget(_serverA);
    await _until(() => lane.sockets.single.closeCode != null);
    expect(socket.sessionId, isNull);
  });

  test('a session on a server that isn\'t Silo gets no lane', () async {
    lifecycle.add(_change(_notSilo));
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(ticketsFor, isEmpty);
    expect(socket.sessionId, isNull);
  });

  test('a server without the lane gets no ticket', () async {
    usable = false;
    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(ticketsFor, isEmpty);
    expect(lane.sockets, isEmpty);
  });

  test('a session Silo has ended is not asked about again', () async {
    ticketError = _refused(410);
    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(ticketsFor, hasLength(1));
    expect(lane.sockets, isEmpty);
  });

  test('a session the server is still rebuilding is tried again', () async {
    ticketError = _refused(503);
    lifecycle.add(_playing);
    await _until(() => ticketsFor.length >= 2);

    ticketError = null;
    await lane.next((f) => f['type'] == 'hello');
  });

  test('a dropped connection comes back with a fresh ticket', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    await lane.sockets.single.close();
    await _until(() => lane.sockets.length == 2);

    expect(lane.offeredProtocols.last.last, 'silo.ticket.ticket2');
  });

  test('a renewal opens the new connection before letting the old one go, '
      'and a command running on the old one still answers', () async {
    final release = Completer<void>();
    handler = (message) async {
      handled.add(message);
      await release.future;
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');

    lane.command('pause', id: 'slow');
    await lane.next((f) => f['type'] == 'ack');
    socket.renewNow();
    await _until(() => lane.sockets.length == 2);
    await lane.next(
      (f) => f['type'] == 'hello' && lane.received.indexOf(f) > 0,
    );
    expect(lane.sockets.first.closeCode, isNull);

    release.complete();
    final result = await lane.next((f) => f['type'] == 'result');
    expect(result['command_id'], 'slow');
    expect(result['status'], 'completed');
    // Silo takes answers only from the connection holding the lane.
    expect(result['_on'], 1);
    await _until(() => lane.sockets.first.closeCode != null);
    expect(socket.connected, isTrue);
  });

  test('a socket made while a session plays opens its lane', () async {
    socket.dispose();
    socket = build(playingNow: _playing);
    await lane.next((f) => f['type'] == 'hello');

    expect(ticketsFor, ['s1/inst']);
  });

  test(
    'a lane given up on gets another try on the session\'s replan',
    () async {
      ticketError = _refused(503);
      lifecycle.add(_playing);
      await _until(
        () => ticketsFor.length == SiloPlaybackControlSocket.maxAttempts + 1,
      );
      await Future<void>.delayed(const Duration(milliseconds: 100));

      ticketError = null;
      lifecycle.add(_playing);
      await lane.next((f) => f['type'] == 'hello');
    },
  );

  test(
    'a renewal that fails tries again while the old connection holds',
    () async {
      lifecycle.add(_playing);
      await lane.next((f) => f['type'] == 'hello');
      ticketError = _refused(503);
      socket.renewNow();
      await _until(() => ticketsFor.length >= 3);
      expect(lane.sockets.single.closeCode, isNull);

      ticketError = null;
      await lane.next((f) => f['type'] == 'hello' && f['_on'] == 1);
      await _until(() => lane.sockets.first.closeCode != null);
    },
  );

  test('a renewal Silo refuses for good asks no more tickets', () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');
    ticketError = _refused(410);
    socket.renewNow();
    await _until(() => ticketsFor.length == 2);

    await lane.sockets.single.close();
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(ticketsFor, hasLength(2));
  });

  test('a renewal refused for its token reconnects when the old one closes',
      () async {
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');
    ticketError = _refused(401);
    socket.renewNow();
    await _until(() => ticketsFor.length == 2);

    ticketError = null;
    await lane.sockets.single.close();
    await lane.next((f) => f['type'] == 'hello' && f['_on'] == 1);
  });

  test('a lane Silo refused is not asked for again on a replan', () async {
    ticketError = _refused(409);
    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(ticketsFor, hasLength(1));
  });

  test('a lane refused for its token is asked for again on a replan',
      () async {
    ticketError = _refused(401);
    lifecycle.add(_playing);
    await _until(() => ticketsFor.length == 1);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(ticketsFor, hasLength(1));

    ticketError = null;
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');
  });

  test('a connection being let go takes no new command', () async {
    final release = Completer<void>();
    handler = (message) async {
      handled.add(message);
      await release.future;
    };
    lifecycle.add(_playing);
    await lane.next((f) => f['type'] == 'hello');
    lane.command('pause', id: 'first');
    await lane.next((f) => f['type'] == 'ack');

    // The session ends; its connection stays open for the running pause.
    lifecycle.add(_ended);
    lane.sockets.single.add(
      jsonEncode({
        'type': 'command',
        'command_id': 'late',
        'session_id': 's1',
        'name': 'stop',
      }),
    );
    await Future<void>.delayed(const Duration(milliseconds: 100));
    release.complete();
    await lane.next((f) => f['type'] == 'result');

    expect(handled, hasLength(1));
    expect(lane.received.where((f) => f['command_id'] == 'late'), isEmpty);
  });

  test('a session the app\'s own player is not playing gets no lane', () async {
    playedHere = false;
    lifecycle.add(_playing);
    await Future<void>.delayed(const Duration(milliseconds: 100));

    expect(ticketsFor, isEmpty);
    expect(socket.sessionId, isNull);
  });

  test('a lane that keeps failing is given up on', () async {
    ticketError = _refused(503);
    lifecycle.add(_playing);
    await _until(
      () => ticketsFor.length == SiloPlaybackControlSocket.maxAttempts + 1,
    );
    await Future<void>.delayed(const Duration(milliseconds: 200));

    expect(ticketsFor, hasLength(SiloPlaybackControlSocket.maxAttempts + 1));
  });

  group('renewalDelay', () {
    final now = DateTime.utc(2026, 11, 23, 12);
    Duration delay(DateTime? expires) => SiloPlaybackControlSocket.renewalDelay(
      maxConnection: const Duration(hours: 4),
      accessExpiresAt: expires,
      now: now,
      margin: const Duration(minutes: 1),
    );

    test('the ticket\'s limit when the token lasts longer', () {
      expect(
        delay(now.add(const Duration(hours: 8))),
        const Duration(hours: 3, minutes: 59),
      );
      expect(delay(null), const Duration(hours: 3, minutes: 59));
    });

    test('before the token expires, since Silo closes the lane then', () {
      expect(
        delay(now.add(const Duration(hours: 2))),
        const Duration(hours: 1, minutes: 59),
      );
    });

    test('a token about to expire renews at the floor', () {
      expect(
        delay(now.add(const Duration(seconds: 30))),
        const Duration(seconds: 5),
      );
    });

    test('never sooner than five seconds', () {
      expect(
        SiloPlaybackControlSocket.renewalDelay(
          maxConnection: const Duration(seconds: 30),
          accessExpiresAt: null,
          now: now,
          margin: const Duration(minutes: 1),
        ),
        const Duration(seconds: 5),
      );
    });
  });

  group('commandMessage', () {
    test('a restart notice is shown like a message', () {
      final message = SiloPlaybackControlSocket.commandMessage(
        'server_restarting',
        {'title': 'Server restarting', 'message': 'Back in a minute'},
      ) as GeneralCommandMessage;
      expect(message.arguments, {
        'Text': 'Back in a minute',
        'Header': 'Server restarting',
      });
    });

    test('an untitled message has no header', () {
      final message = SiloPlaybackControlSocket.commandMessage(
        'display_message',
        {'message': 'Hello'},
      ) as GeneralCommandMessage;
      expect(message.arguments, {'Text': 'Hello'});
    });

    test('a notice with only a title shows the title', () {
      final message = SiloPlaybackControlSocket.commandMessage(
        'server_shutting_down',
        {'title': 'Shutting down'},
      ) as GeneralCommandMessage;
      expect(message.arguments, {'Text': 'Shutting down'});
    });

    test('a seek takes any of Silo\'s spellings in seconds', () {
      for (final key in ['position_seconds', 'position', 'seconds']) {
        final message = SiloPlaybackControlSocket.commandMessage('seek', {
          key: 90,
        }) as PlaystateMessage;
        expect(message.command, 'Seek');
        expect(message.seekPositionTicks, 900000000);
      }
      final start = SiloPlaybackControlSocket.commandMessage('seek', {
        'position': 0,
      }) as PlaystateMessage;
      expect(start.seekPositionTicks, 0);
    });

    test('a seek without a usable position is not run', () {
      for (final payload in <Map<String, Object?>>[
        {},
        {'position': '90'},
        {'position': -1},
        {'position': 1e300},
        {'position_seconds': 900719925.5},
      ]) {
        expect(
          SiloPlaybackControlSocket.commandMessage('seek', payload),
          isNull,
        );
      }
    });

    test('a volume level becomes a percent', () {
      String? volume(Object? level) =>
          (SiloPlaybackControlSocket.commandMessage('set_volume', {
            'volume': level,
          }) as GeneralCommandMessage?)?.arguments['Volume'];
      expect(volume(0.5), '50');
      expect(volume(1), '100');
      expect(volume(1.4), '100');
      expect(volume(0), '0');
      expect(volume('0.5'), isNull);
      expect(volume(-0.1), '0');
      final level = SiloPlaybackControlSocket.commandMessage('set_volume', {
        'level': 0.25,
      }) as GeneralCommandMessage;
      expect(level.name, 'SetVolume');
      expect(level.arguments, {'Volume': '25'});
    });

    test('a track pick is mapped to Moonfin\'s stream index', () {
      int? resolve(SiloTrackKind kind, int index) =>
          kind == SiloTrackKind.audio ? index + 10 : index + 20;

      final audio = SiloPlaybackControlSocket.commandMessage(
        'set_audio_track',
        {'audio_track_index': 2},
        streamIndex: resolve,
      ) as GeneralCommandMessage;
      expect(audio.name, 'SetAudioStreamIndex');
      expect(audio.arguments, {'Index': '12'});

      final subtitle = SiloPlaybackControlSocket.commandMessage(
        'set_subtitle_track',
        {'index': 1},
        streamIndex: resolve,
      ) as GeneralCommandMessage;
      expect(subtitle.name, 'SetSubtitleStreamIndex');
      expect(subtitle.arguments, {'Index': '21'});
    });

    test('subtitles off needs no mapping', () {
      final off = SiloPlaybackControlSocket.commandMessage(
        'set_subtitle_track',
        {'subtitle_track_index': -1},
      ) as GeneralCommandMessage;
      expect(off.arguments, {'Index': '-1'});
    });

    test('a track pick that cannot be mapped is not run', () {
      expect(
        SiloPlaybackControlSocket.commandMessage('set_audio_track', {
          'index': 0,
        }),
        isNull,
      );
      expect(
        SiloPlaybackControlSocket.commandMessage('set_subtitle_track', {
          'index': 4,
        }, streamIndex: (_, _) => null),
        isNull,
      );
      expect(
        SiloPlaybackControlSocket.commandMessage('set_audio_track', {
          'index': -2,
        }, streamIndex: (_, index) => index),
        isNull,
      );
    });

    test('an empty message is not run', () {
      expect(
        SiloPlaybackControlSocket.commandMessage('display_message', {}),
        isNull,
      );
    });
  });
}
