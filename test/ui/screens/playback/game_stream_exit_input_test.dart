import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/screens/playback/game_stream_screen.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockGamesApi extends Mock implements GamesApi {}

const _gamepadChannel = MethodChannel('org.moonfin.androidtv/gamepad');
const _padsChannel = MethodChannel('xyz.luan/gamepads');
const _webRtcChannel = MethodChannel('FlutterWebRTC.Method');
const _peerEvents = EventChannel('FlutterWebRTC/peerConnectionEventpc');
const _quietEvents = [
  EventChannel('FlutterWebRTC.Event'),
  EventChannel('FlutterWebRTC/Texture1'),
  EventChannel('FlutterWebRTC/dataChannelEventpcdc'),
];

final _l10n = AppLocalizationsEn();

/// The stream screen playing a game: a local station answers the signaling
/// socket, and a fake WebRTC plugin records what the input channel sends it.
class _Harness {
  _Harness(this.tester);

  final WidgetTester tester;
  final games = _MockGamesApi();

  /// RomM saving: [GamesApi.endStream] waits for it.
  final saved = Completer<void>();

  /// Every line the station's input channel received, in order.
  final sent = <String>[];

  /// Fixed pumps, since the stream's spinner never settles.
  Future<void> settle() async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// A raw Android pad event, as the `gamepads` plugin reports it.
  Future<void> pad(String key, double value, {String type = 'button'}) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      _padsChannel.name,
      _padsChannel.codec.encodeMethodCall(
        MethodCall('onGamepadEvent', {
          'gamepadId': 'pad1',
          'time': 0,
          'type': type,
          'key': key,
          'value': value,
        }),
      ),
      (_) {},
    );
    await tester.pump();
  }

  /// Holds Start and Select until the quit menu opens, then lets go.
  Future<void> openMenu() async {
    await pad('KEYCODE_BUTTON_START', 1);
    await pad('KEYCODE_BUTTON_SELECT', 1);
    await settle();
    expect(find.text(_l10n.streamQuitTitle), findsOneWidget);
    await pad('KEYCODE_BUTTON_START', 0);
    await pad('KEYCODE_BUTTON_SELECT', 0);
  }
}

/// Opens the stream over the game page and waits for its input channel.
Future<_Harness> _playStream(WidgetTester tester) async {
  final h = _Harness(tester);

  // The test binding blocks HTTP; the local station needs a real socket.
  final blocked = HttpOverrides.current;
  HttpOverrides.global = null;
  addTearDown(() => HttpOverrides.global = blocked);
  final station = (await tester.runAsync(() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.transform(WebSocketTransformer()).listen((socket) {
      socket.listen((line) {
        if ('$line'.startsWith('HELLO')) socket.add('HELLO');
        if (line == 'SESSION server') socket.add('SESSION_OK 1');
      });
    });
    return server;
  }))!;
  addTearDown(() => station.close(force: true));

  when(() => h.games.startStream(any(), any())).thenAnswer(
    (_) async => const GameStreamSession(sessionId: 'session', label: 'Duck'),
  );
  when(() => h.games.streamState(any(), any(), any())).thenAnswer(
    (_) async => GameStreamState(
      state: 'ready',
      roomUrl: 'http://127.0.0.1:${station.port}/s1/',
    ),
  );
  when(() => h.games.endStream(any(), any(), any()))
      .thenAnswer((_) => h.saved.future);
  final client = _MockMediaServerClient();
  when(() => client.gamesApi).thenReturn(h.games);
  GetIt.instance
    ..registerSingleton<MediaServerClient>(client)
    ..registerSingleton<PlaybackArbiter>(PlaybackArbiter());

  // Left in place afterwards: the screen still closes its channels once the
  // test is over, and the next test sets its own.
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(_gamepadChannel, (_) async => null);
  var peerCreated = false;
  messenger.setMockMethodCallHandler(_webRtcChannel, (call) async {
    switch (call.method) {
      case 'createVideoRenderer':
        return {'textureId': 1};
      case 'createPeerConnection':
        peerCreated = true;
        return {'peerConnectionId': 'pc'};
      case 'dataChannelSend':
        h.sent.add((call.arguments as Map)['data'] as String);
    }
    return null;
  });
  for (final channel in _quietEvents) {
    messenger.setMockStreamHandler(
      channel,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
  }
  late MockStreamHandlerEventSink peer;
  messenger.setMockStreamHandler(
    _peerEvents,
    MockStreamHandler.inline(
      onListen: (_, events) {
        peer = events;
      },
    ),
  );

  final router = GoRouter(
    initialLocation: '/game',
    routes: [
      GoRoute(path: '/game', builder: (_, _) => const Text('GAME PAGE')),
      GoRoute(
        path: '/stream',
        builder: (_, _) =>
            const GameStreamScreen(libraryId: 'lib', gameId: 'game'),
      ),
    ],
  );
  addTearDown(() async {
    router.dispose();
    await GetIt.instance.reset();
  });

  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  unawaited(router.push('/stream'));
  // The socket runs on real time and the screen on the test's clock, so they
  // take turns until the signaling has asked for a peer.
  for (var i = 0; i < 200 && !peerCreated; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(peerCreated, isTrue, reason: 'the signaling never got its peer');
  await tester.pump();

  // The station opens the input channel, and the game gets the pad.
  peer.success({
    'event': 'didOpenDataChannel',
    'id': 1,
    'label': 'input',
    'flutterId': 'dc',
  });
  await h.settle();
  await h.pad('KEYCODE_BUTTON_Y', 1);
  await h.pad('KEYCODE_BUTTON_Y', 0);
  expect(h.sent, ['js,c,0,cGFkMQ==,4,17', 'js,b,0,3,1', 'js,b,0,3,0']);
  return h;
}

void main() {
  testWidgets('no pad event reaches the game once Save is chosen', (
    tester,
  ) async {
    final h = await _playStream(tester);
    await h.openMenu();
    await h.pad('KEYCODE_DPAD_RIGHT', 1);
    await h.pad('KEYCODE_DPAD_RIGHT', 0);
    await h.pad('KEYCODE_BUTTON_A', 1);
    await h.settle();
    verify(() => h.games.endStream('lib', 'game', 'session')).called(1);
    expect(find.text(_l10n.gameSavingBeforeExit), findsOneWidget);
    h.sent.clear();

    await h.pad('KEYCODE_BUTTON_A', 0);
    await h.pad('KEYCODE_BUTTON_X', 1);
    await h.pad('AXIS_X', 1, type: 'analog');
    await h.settle();
    expect(find.text(_l10n.gameSavingBeforeExit), findsOneWidget);
    expect(h.sent, isEmpty);

    h.saved.complete();
    await h.settle();
    expect(find.byType(GameStreamScreen), findsNothing);
    expect(find.text('GAME PAGE'), findsOneWidget);
  });

  testWidgets("a keyboard's Select confirms the menu", (tester) async {
    final h = await _playStream(tester);
    await h.openMenu();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(
      LogicalKeyboardKey.select,
      physicalKey: PhysicalKeyboardKey.select,
    );
    await h.settle();
    verify(() => h.games.endStream('lib', 'game', 'session')).called(1);

    h.saved.complete();
    await h.settle();
  });
}
