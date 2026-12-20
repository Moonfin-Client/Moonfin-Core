import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/platform/pip_service.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/audio_handler.dart';
import 'package:moonfin/playback/last_playback_session_store.dart';
import 'package:moonfin/playback/media_browse_service.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:playback_core/playback_core.dart';

// On iOS the Prismatic Engine leaves calls and other apps' sound to the app,
// so the handler pauses it and decides whether it may start again.

class _RecordingManager extends PlaybackManager {
  final calls = <String>[];

  @override
  PlayerBackend? backend;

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

class _FakeClientFactory extends Fake implements MediaServerClientFactory {}

class _FakeBrowse extends Fake implements MediaBrowseService {
  @override
  List<String> dropRecents() => const [];
}

class _FakeSessionStore extends Fake implements LastPlaybackSessionStore {}

final _began = AudioInterruptionEvent(true, AudioInterruptionType.unknown);
final _endedMayResume = AudioInterruptionEvent(
  false,
  AudioInterruptionType.pause,
);
final _endedStayQuiet = AudioInterruptionEvent(
  false,
  AudioInterruptionType.unknown,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _RecordingManager manager;
  late MoonfinAudioHandler handler;

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    GetIt.instance.registerSingleton<PipService>(PipService());
    manager = _RecordingManager()..backend = _Prismatic();
    handler = MoonfinAudioHandler(
      manager,
      _FakeClientFactory(),
      _FakeBrowse(),
      _FakeSessionStore(),
    );
    manager.state.setPlaying(true);
  });

  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  test('an interruption pauses and its end resumes when iOS allows', () async {
    await handler.onInterruption(_began);
    await handler.onInterruption(_endedMayResume);

    expect(manager.calls, ['pause', 'resume']);
  });

  test('an end that does not allow sound leaves playback paused', () async {
    await handler.onInterruption(_began);
    await handler.onInterruption(_endedStayQuiet);

    expect(manager.calls, ['pause']);
  });

  test('a pause the viewer made is not undone', () async {
    manager.state.setPlaying(false);
    await handler.onInterruption(_began);
    await handler.onInterruption(_endedMayResume);

    expect(manager.calls, isEmpty);
  });

  test('a late end leaves a later pause alone', () async {
    await handler.onInterruption(_began);
    manager.state.setPlaying(true);
    await pumpEventQueue();
    manager.state.setPlaying(false);
    await handler.onInterruption(_endedMayResume);

    expect(manager.calls, ['pause']);
  });

  test('a player that handles interruptions itself is left alone', () async {
    manager.backend = _Aether();
    await handler.onInterruption(_began);

    expect(manager.calls, isEmpty);
  });
}
