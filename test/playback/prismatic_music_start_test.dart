import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../util/media_segment_fakes.dart';

class _Engine extends Fake implements EngineApi {
  bool asked = false;

  @override
  List<String> takeLog() => const [];

  @override
  void shutdown() {}

  @override
  int openMedia(MediaSource source, {int startUs = 0, int audioTrack = -1}) {
    asked = true;
    throw StateError('nothing to play');
  }
}

// In a file of its own, since the engine loads once for all tests in one.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('on Android music waits for the engine to load', () async {
    final loaded = Completer<void>();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.prismaticengine/window'),
          (call) => loaded.future,
        );
    final engine = _Engine();
    final backend = PrismaticBackend(
      await testPrefs(),
      controller: PrismaticController(engine),
      inSurfaceView: true,
    );
    addTearDown(backend.dispose);

    final played = backend.play({
      'url': 'https://host/song.flac',
      'mediaType': 'audio',
    });
    final failed = expectLater(played, throwsStateError);
    await pumpEventQueue();
    expect(engine.asked, isFalse);
    loaded.complete();
    await failed;
    expect(engine.asked, isTrue);
  });
}
