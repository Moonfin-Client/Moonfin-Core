import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/appletv_interruptions.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:playback_core/playback_core.dart';

class _RecordingManager extends PlaybackManager {
  final calls = <String>[];

  @override
  PlayerBackend? backend = _Prismatic();

  @override
  Future<void> resume() async {
    calls.add('resume');
    state.setPlaying(true);
  }

  @override
  Future<void> pause() async {
    calls.add('pause');
    state.setPlaying(false);
  }
}

class _Prismatic extends Fake implements PrismaticBackend {}

class _Aether extends Fake implements AetherBackend {}

const _channel = MethodChannel('moonfin/appletv_audio');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late _RecordingManager manager;

  Future<void> send(String method, [Object? arguments]) =>
      messenger.handlePlatformMessage(
        _channel.name,
        _channel.codec.encodeMethodCall(MethodCall(method, arguments)),
        (_) {},
      );

  setUp(() {
    manager = _RecordingManager()..state.setPlaying(true);
    messenger.setMockMethodCallHandler(
      _channel,
      (call) async => manager.calls.add(call.method),
    );
    AppleTvInterruptions(manager).start();
  });

  tearDown(() => messenger.setMockMethodCallHandler(_channel, null));

  test('an interruption pauses and its end resumes when tvOS allows', () async {
    await send('interruptionBegan');
    await send('interruptionEnded', true);

    expect(manager.calls, ['pause', 'activateSession', 'resume']);
  });

  test('an end that does not allow sound leaves playback paused', () async {
    await send('interruptionBegan');
    await send('interruptionEnded', false);

    expect(manager.calls, ['pause']);
  });

  test('a pause the viewer made is not undone', () async {
    manager.state.setPlaying(false);
    await send('interruptionBegan');
    await send('interruptionEnded', true);

    expect(manager.calls, isEmpty);
  });

  test('a late end leaves a later pause alone', () async {
    await send('interruptionBegan');
    manager.state.setPlaying(true);
    await pumpEventQueue();
    manager.state.setPlaying(false);
    await send('interruptionEnded', true);

    expect(manager.calls, ['pause']);
  });

  test('a player that handles interruptions itself is left alone', () async {
    manager.backend = _Aether();
    await send('interruptionBegan');
    await send('interruptionEnded', true);

    expect(manager.calls, isEmpty);
  });
}
