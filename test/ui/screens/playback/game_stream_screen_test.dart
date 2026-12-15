import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/screens/playback/game_stream_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockGamesApi extends Mock implements GamesApi {}

class _AuthStore extends Fake implements AuthenticationStore {
  @override
  Future<void> putServer(Server server) async {}
}

class _ClientFactory extends Fake implements MediaServerClientFactory {}

/// A station that can't be reached over HTTP. The signaling socket keeps a
/// client of its own, which stays connecting in a widget test.
class _SilentStation extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _SilentHttpClient();
}

class _SilentHttpClient extends Fake implements HttpClient {
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) =>
      Future.error(const SocketException('no station'));
}

const _gamepadChannel = MethodChannel('org.moonfin.androidtv/gamepad');
const _webRtcChannel = MethodChannel('FlutterWebRTC.Method');
const _renderer = {'textureId': 7};
const _rendererEvents = EventChannel('FlutterWebRTC/Texture7');

const _session = GameStreamSession(sessionId: 'session', label: 'DuckStation');
const _ready = GameStreamState(
  state: 'ready',
  roomUrl: 'http://room.test/s1/',
);

/// The host of [_ready]'s room, which isn't a saved server.
const _station = 'room.test';

const _android = TargetPlatformVariant({TargetPlatform.android});
const _androidAndLinux = TargetPlatformVariant({
  TargetPlatform.android,
  TargetPlatform.linux,
});

final _l10n = AppLocalizationsEn();

/// Home, then the game page whose Play button opens the stream, with a video
/// player that can be pushed over it.
class _Harness {
  _Harness(this.tester);

  final WidgetTester tester;
  final games = _MockGamesApi();
  final arbiter = PlaybackArbiter();

  /// Every `active` the native gamepad channel was sent, in order.
  final gameActive = <bool>[];
  final playerKeys = <LogicalKeyboardKey>[];
  final playerFocus = FocusNode(debugLabel: 'video player');
  int playPresses = 0;

  /// RomM's answer to a starting stream, and the plugin's new video renderer.
  final claim = Completer<GameStreamSession>();
  final rendererCreated = Completer<Object?>();
  MockStreamHandlerEventSink? _rendererSink;

  /// When each heartbeat reached RomM.
  final beats = <DateTime>[];

  late final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(path: '/home', builder: (_, _) => const Text('HOME')),
      GoRoute(
        path: '/game',
        builder: (_, _) => Scaffold(
          body: TextButton(
            autofocus: true,
            onPressed: () => playPresses++,
            child: const Text('PLAY'),
          ),
        ),
      ),
      GoRoute(
        path: '/stream',
        builder: (_, _) =>
            const GameStreamScreen(libraryId: 'lib', gameId: 'game'),
      ),
      GoRoute(
        path: '/video',
        builder: (_, _) => Focus(
          focusNode: playerFocus,
          autofocus: true,
          onKeyEvent: (_, event) {
            if (event is KeyDownEvent) playerKeys.add(event.logicalKey);
            return KeyEventResult.handled;
          },
          child: const Scaffold(body: Text('VIDEO')),
        ),
      ),
    ],
  );

  /// Fixed pumps, since the stream's spinner never settles.
  Future<void> settle() async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> push(String location) async {
    unawaited(router.push(location));
    await settle();
  }

  /// Starts a movie over the stream: the route first, then the sound.
  Future<void> playerTakesOver() async {
    await push('/video');
    expect(playerFocus.hasPrimaryFocus, isTrue);
    await arbiter.acquire(AudioProducer.mainPlayback);
    await settle();
    expect(find.text('VIDEO'), findsOneWidget);
  }

  /// The plugin reports the room's first decoded picture.
  Future<void> showPicture() async {
    if (!rendererCreated.isCompleted) rendererCreated.complete(_renderer);
    await settle();
    _rendererSink!.success({'event': 'didFirstFrameRendered'});
    await settle();
    expectPlaying();
  }

  void expectPlaying() {
    expect(find.byType(RTCVideoView), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text(_l10n.back), findsNothing);
  }

  /// A movie takes the sound, which fails the stream with that message.
  Future<void> loseSound() async {
    await arbiter.acquire(AudioProducer.mainPlayback);
    await settle();
    expect(find.text(_l10n.streamEndedForOtherAudio), findsOneWidget);
  }

  Future<void> pumpFor(Duration time) async {
    const step = Duration(seconds: 5);
    for (var t = Duration.zero; t < time; t += step) {
      await tester.pump(step);
    }
  }

  bool get backButtonFocused =>
      Focus.of(tester.element(find.text(_l10n.back))).hasPrimaryFocus;
}

enum _Stream { starting, playing, failed }

/// Opens the stream over the game page and leaves it in [state].
Future<_Harness> _openStream(WidgetTester tester, _Stream state) async {
  final h = _Harness(tester);
  final client = _MockMediaServerClient();
  when(() => client.gamesApi).thenReturn(h.games);
  when(() => h.games.startStream(any(), any())).thenAnswer(
    (_) => switch (state) {
      _Stream.starting => h.claim.future,
      _Stream.playing => Future.value(_session),
      _Stream.failed => Future.error(const GameStreamException('busy')),
    },
  );
  when(
    () => h.games.streamState(any(), any(), any()),
  ).thenAnswer((_) async => _ready);
  when(
    () => h.games.heartbeatStream(any(), any(), any()),
  ).thenAnswer((_) async {
    h.beats.add(tester.binding.clock.now());
    return _ready;
  });
  when(
    () => h.games.endStream(any(), any(), any()),
  ).thenAnswer((_) async {});
  GetIt.instance
    ..registerSingleton<MediaServerClient>(client)
    ..registerSingleton<PlaybackArbiter>(h.arbiter);

  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(_gamepadChannel, (call) async {
    if (call.method == 'setActive') {
      h.gameActive.add((call.arguments as Map)['active'] as bool);
    }
    return null;
  });
  // A playing stream waits here until the test creates its renderer.
  messenger.setMockMethodCallHandler(
    _webRtcChannel,
    (call) async =>
        call.method == 'createVideoRenderer' ? h.rendererCreated.future : null,
  );
  messenger.setMockStreamHandler(
    _rendererEvents,
    MockStreamHandler.inline(
      onListen: (_, sink) {
        h._rendererSink = sink;
      },
    ),
  );
  PlatformDetection.setTvMode(PlatformDetection.isAndroid);
  addTearDown(() async {
    PlatformDetection.setTvMode(false);
    messenger.setMockMethodCallHandler(_gamepadChannel, null);
    messenger.setMockMethodCallHandler(_webRtcChannel, null);
    messenger.setMockStreamHandler(_rendererEvents, null);
    h.router.dispose();
    h.playerFocus.dispose();
    await GetIt.instance.reset();
  });

  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: h.router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  await h.push('/game');
  await h.push('/stream');
  expect(
    find.text(_l10n.streamStarting),
    state == _Stream.failed ? findsNothing : findsOneWidget,
  );
  expect(
    find.text(_l10n.streamBusy),
    state == _Stream.failed ? findsOneWidget : findsNothing,
  );
  return h;
}

void main() {
  setUpAll(() => HttpOverrides.global = _SilentStation());

  for (final state in [_Stream.starting, _Stream.playing]) {
    testWidgets('remote Back leaves a ${state.name} stream once', (
      tester,
    ) async {
      final h = await _openStream(tester, state);

      // Android only acts on a Back that Flutter leaves unhandled, down and up.
      // Flutter's key maps have no physical key for goBack, so the simulator
      // needs a stand-in. Only the logical key matters here.
      final down = await tester.sendKeyDownEvent(
        LogicalKeyboardKey.goBack,
        physicalKey: PhysicalKeyboardKey.escape,
      );
      final up = await tester.sendKeyUpEvent(
        LogicalKeyboardKey.goBack,
        physicalKey: PhysicalKeyboardKey.escape,
      );
      expect((down: down, up: up), (down: false, up: false));

      await tester.binding.handlePopRoute();
      await h.settle();
      expect(find.byType(GameStreamScreen), findsNothing);
      expect(find.text('PLAY'), findsOneWidget);
      if (state == _Stream.playing) {
        verify(() => h.games.endStream('lib', 'game', 'session')).called(1);
      }
    }, variant: _android);

    testWidgets('a ${state.name} stream holds every other key', (tester) async {
      final h = await _openStream(tester, state);

      for (final key in [
        LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.arrowDown,
        LogicalKeyboardKey.arrowLeft,
        LogicalKeyboardKey.arrowRight,
        LogicalKeyboardKey.select,
        LogicalKeyboardKey.enter,
      ]) {
        expect(await tester.sendKeyEvent(key), isTrue, reason: key.debugName);
      }
      await h.settle();
      expect(h.playPresses, 0);
      expect(find.byType(GameStreamScreen), findsOneWidget);
    }, variant: _android);

    testWidgets('a ${state.name} stream leaves the volume keys to Android', (
      tester,
    ) async {
      final h = await _openStream(tester, state);
      if (state == _Stream.playing) await h.showPicture();

      for (final key in [
        LogicalKeyboardKey.audioVolumeUp,
        LogicalKeyboardKey.audioVolumeDown,
        LogicalKeyboardKey.audioVolumeMute,
      ]) {
        final down = await tester.sendKeyDownEvent(key);
        final up = await tester.sendKeyUpEvent(key);
        expect(
          (down: down, up: up),
          (down: false, up: false),
          reason: key.debugName,
        );
      }
    }, variant: _android);
  }

  testWidgets('a starting stream says so while RomM unpacks the game', (
    tester,
  ) async {
    final h = await _openStream(tester, _Stream.starting);
    String? phase;
    when(
      () => h.games.streamState(any(), any(), any()),
    ).thenAnswer((_) async => GameStreamState(state: 'starting', phase: phase));
    h.claim.complete(_session);

    const unpacks = {
      'copying_rom': false,
      'extracting_archive': true,
      'extracting_pkg': true,
    };
    final shown = <String, bool>{};
    for (phase in unpacks.keys) {
      // Long enough for the next poll to bring the phase.
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();
      expect(find.textContaining(_l10n.streamStarting), findsOneWidget);
      shown[phase] = find
          .textContaining(_l10n.streamUnpacking)
          .evaluate()
          .isNotEmpty;
    }
    expect(shown, unpacks);

    // Leave, and let the last poll's wait run out.
    h.router.pop();
    await h.settle();
    await tester.pump(const Duration(seconds: 2));
  }, variant: _android);

  testWidgets('a player that takes over keeps its focus and keys', (
    tester,
  ) async {
    final h = await _openStream(tester, _Stream.playing);
    await h.playerTakesOver();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(h.playerKeys, [
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.space,
    ]);
    expect(h.playerFocus.hasPrimaryFocus, isTrue);
  }, variant: _androidAndLinux);

  for (final state in [_Stream.playing, _Stream.failed]) {
    testWidgets('a player over a ${state.name} stream gets the native input', (
      tester,
    ) async {
      final h = await _openStream(tester, state);
      expect(h.gameActive.last, isTrue);
      // Before it claims the sound: it takes keys while its movie loads too.
      await h.push('/video');
      expect(h.gameActive.last, isFalse);

      await h.arbiter.acquire(AudioProducer.mainPlayback);
      await h.settle();
      expect(h.gameActive.last, isFalse);

      h.router.pop();
      await h.settle();
      expect(h.gameActive.last, isTrue);
    }, variant: _android);
  }

  testWidgets('closing the player shows the ended stream, and Enter leaves', (
    tester,
  ) async {
    final h = await _openStream(tester, _Stream.playing);
    await h.playerTakesOver();

    h.router.pop();
    await h.settle();
    expect(find.text(_l10n.streamEndedForOtherAudio), findsOneWidget);
    expect(h.backButtonFocused, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await h.settle();
    expect(find.byType(GameStreamScreen), findsNothing);
    expect(find.text('PLAY'), findsOneWidget);
  }, variant: _androidAndLinux);

  testWidgets('a failed stream focuses Back, and Enter leaves', (tester) async {
    final h = await _openStream(tester, _Stream.failed);
    expect(h.backButtonFocused, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await h.settle();
    expect(find.byType(GameStreamScreen), findsNothing);
    expect(find.text('PLAY'), findsOneWidget);
  }, variant: _androidAndLinux);

  testWidgets('a ready room without a picture fails within two minutes', (
    tester,
  ) async {
    final h = await _openStream(tester, _Stream.playing);
    h.rendererCreated.complete(_renderer);

    await h.pumpFor(const Duration(minutes: 2));
    expect(h.beats, isNotEmpty);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text(_l10n.back), findsOneWidget);
    expect(find.text(_l10n.streamSetupFailed), findsOneWidget);

    await h.pumpFor(const Duration(minutes: 3));
    verify(() => h.games.endStream('lib', 'game', 'session')).called(1);
  }, variant: _android);

  testWidgets('a stream with a picture plays on', (tester) async {
    final h = await _openStream(tester, _Stream.playing);
    await h.showPicture();

    await h.pumpFor(const Duration(minutes: 6));
    h.expectPlaying();
    expect(h.beats.length, greaterThan(2));
    verifyNever(() => h.games.endStream(any(), any(), any()));
  }, variant: _android);

  group('a stream that lost the sound keeps saying so when', () {
    void expectFirstMessage() {
      expect(find.text(_l10n.streamEndedForOtherAudio), findsOneWidget);
      expect(find.text(_l10n.back), findsOneWidget);
    }

    testWidgets('the pending claim is refused', (tester) async {
      final h = await _openStream(tester, _Stream.starting);
      await h.loseSound();
      h.claim.completeError(const GameStreamException('busy'));
      await h.settle();
      expectFirstMessage();
    }, variant: _android);

    testWidgets('a pending heartbeat comes back ended', (tester) async {
      final h = await _openStream(tester, _Stream.playing);
      await h.showPicture();
      final pending = Completer<GameStreamState>();
      when(
        () => h.games.heartbeatStream(any(), any(), any()),
      ).thenAnswer((_) => pending.future);
      await h.pumpFor(const Duration(seconds: 30));
      verify(() => h.games.heartbeatStream(any(), any(), any())).called(1);

      await h.loseSound();
      pending.complete(const GameStreamState(state: 'ended'));
      await h.settle();
      expectFirstMessage();
      verify(() => h.games.endStream('lib', 'game', 'session')).called(1);
    }, variant: _android);
  });

  testWidgets('switching away and back keeps the heartbeats coming', (
    tester,
  ) async {
    final h = await _openStream(tester, _Stream.playing);
    final opened = tester.binding.clock.now();
    await h.showPicture();

    for (var i = 0; i < 12; i++) {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await h.pumpFor(const Duration(seconds: 20));
      for (final state in [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await h.pumpFor(const Duration(seconds: 20));
    }

    h.expectPlaying();
    final times = [opened, ...h.beats, tester.binding.clock.now()];
    final gaps = [
      for (var i = 1; i < times.length; i++) times[i].difference(times[i - 1]),
    ];
    expect(gaps, everyElement(lessThan(const Duration(minutes: 3))));
  }, variant: _android);

  group('a self-signed station', () {
    /// The user's saved servers, registered before the stream opens.
    Future<ServerRepository> savedServers({
      List<String> hosts = const [],
    }) async {
      final repo = ServerRepository(_AuthStore(), _ClientFactory());
      for (final host in hosts) {
        await repo.saveServer(
          Server(
            id: host,
            name: host,
            address: 'https://$host:8096',
            version: '1',
            serverType: ServerType.jellyfin,
            dateAdded: DateTime(2026),
          ),
        );
      }
      GetIt.instance.registerSingleton<ServerRepository>(repo);
      return repo;
    }

    tearDown(() {
      gAllowSelfSignedCertificates = false;
      gIsOwnServerHost = (_) => false;
    });

    testWidgets('is trusted while its stream plays, and not after Back', (
      tester,
    ) async {
      await savedServers(hosts: ['media.home.lan']);
      gAllowSelfSignedCertificates = true;
      expect(acceptsUntrustedCertificate(_station), isFalse);

      final h = await _openStream(tester, _Stream.playing);
      await h.showPicture();
      expect(gIsOwnServerHost(_station), isTrue);
      expect(acceptsUntrustedCertificate(_station), isTrue);

      await tester.binding.handlePopRoute();
      await h.settle();
      expect(find.byType(GameStreamScreen), findsNothing);
      expect(gIsOwnServerHost(_station), isFalse);
      expect(acceptsUntrustedCertificate(_station), isFalse);
      expect(acceptsUntrustedCertificate('media.home.lan'), isTrue);
    }, variant: _android);

    testWidgets('is not trusted once its stream fails', (tester) async {
      await savedServers();
      gAllowSelfSignedCertificates = true;

      final h = await _openStream(tester, _Stream.playing);
      h.rendererCreated.complete(_renderer);
      await h.settle();
      expect(acceptsUntrustedCertificate(_station), isTrue);

      // No picture in time fails the stream.
      await h.pumpFor(const Duration(minutes: 2));
      expect(find.text(_l10n.streamSetupFailed), findsOneWidget);
      expect(find.byType(GameStreamScreen), findsOneWidget);
      expect(gIsOwnServerHost(_station), isFalse);
      expect(acceptsUntrustedCertificate(_station), isFalse);
    }, variant: _android);
  });
}
