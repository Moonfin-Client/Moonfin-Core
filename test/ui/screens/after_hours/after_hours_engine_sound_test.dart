import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/after_hours/after_hours_engine_sound.dart';
import 'package:prismatic_engine/mock.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

/// Writes down what it's told, by [name].
class _Engine extends PrismaticMockEngine {
  _Engine(this.name, this.calls);

  final String name;
  final List<String> calls;
  Duration at = Duration.zero;
  bool soundOpen = true;

  void tell(EngineEventKind kind) => queueEvent(lastOpenedMedia, kind);

  @override
  int positionUs(int media) => at.inMicroseconds;

  @override
  bool isPaused(int media) => soundOpen && super.isPaused(media);

  @override
  int openMedia(MediaSource source, {int startUs = 0, int audioTrack = -1}) {
    calls.add('$name open');
    return super.openMedia(source, startUs: startUs, audioTrack: audioTrack);
  }

  @override
  void play(int media) {
    calls.add('$name play');
    super.play(media);
  }

  @override
  void pause(int media) {
    calls.add('$name pause');
    super.pause(media);
  }

  @override
  int seek(int media, int targetUs) {
    calls.add('$name seek $targetUs');
    return super.seek(media, targetUs);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const frame = Duration(milliseconds: 40);
  // Made inside each test, so it completes on that test's clock.
  Future<MediaSource?> source() async => const LocalMediaSource('jump.wav');
  late List<String> calls;
  late List<_Engine> engines;

  ArcadeClip makeClip() {
    final engine = _Engine('ab'[engines.length], calls);
    engines.add(engine);
    return ArcadeClip(engine: PrismaticController(engine));
  }

  List<String> taken() {
    final all = [...calls];
    calls.clear();
    return all;
  }

  setUp(() {
    calls = [];
    engines = [];
  });

  test('a clip waits at its start and goes back there once it ended', () {
    fakeAsync((time) {
      final clip = makeClip()..load(source());
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause']);

      clip.play();
      expect(taken(), ['a play']);
      engines.single.tell(EngineEventKind.ended);
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause']);
      clip.dispose();
    });
  });

  test('a clip triggered while it plays starts over', () {
    fakeAsync((time) {
      final clip = makeClip()..load(source());
      time.elapse(frame);
      clip.play();
      taken();

      clip.play();
      expect(taken(), ['a seek 0']);
      engines.single
        ..tell(EngineEventKind.seekSettled)
        ..tell(EngineEventKind.ended);
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause']);

      clip
        ..play()
        ..play();
      taken();
      engines.single.tell(EngineEventKind.ended);
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause', 'a play']);
      clip.dispose();
    });
  });

  test('a clip triggered while it loads plays once it has', () {
    fakeAsync((time) {
      final clip = makeClip()
        ..load(source())
        ..play();
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause', 'a play']);
      clip.dispose();
    });
  });

  test('a clip that failed is only opened again by a trigger', () {
    fakeAsync((time) {
      final clip = makeClip()..load(source());
      time.elapse(frame);
      taken();
      engines.single.tell(EngineEventKind.failed);
      time.elapse(frame);
      expect(taken(), isEmpty);
      clip.play();
      expect(taken(), ['a open', 'a pause', 'a play']);
      clip.dispose();
    });
  });

  test('a clip without its file, or closed before it came, stays quiet', () {
    fakeAsync((time) {
      final missing = makeClip()..load(Future.value());
      final closed = makeClip()
        ..load(source())
        ..dispose();
      time.elapse(frame);
      missing.play();
      closed.play();
      expect(taken(), isEmpty);
      missing.dispose();
    });
  });

  test('the music takes turns a round apart and keeps its place', () {
    fakeAsync((time) {
      final music = ArcadeMusic(rounds: [makeClip(), makeClip()]);
      engines.first.soundOpen = false;
      music.load(source());
      time.elapse(frame);
      taken();
      music.play();
      expect(taken(), isEmpty, reason: 'its sound output has yet to open');
      engines.first.soundOpen = true;
      time.elapse(frame);

      music.play();
      music.play();
      expect(taken(), ['a play']);
      time.elapse(ArcadeMusic.length - const Duration(milliseconds: 1));
      expect(taken(), isEmpty);
      time.elapse(const Duration(milliseconds: 1));
      expect(taken(), ['b play']);
      engines.first.tell(EngineEventKind.ended);
      time.elapse(frame);
      expect(taken(), ['a open', 'a pause']);

      const played = Duration(seconds: 3);
      engines.last.at = played;
      music.pause();
      time.elapse(ArcadeMusic.length * 2);
      expect(taken(), ['b pause']);
      music.play();
      time.elapse(ArcadeMusic.length - played);
      expect(taken(), ['b play', 'a play']);

      music.dispose();
      time.elapse(ArcadeMusic.length * 2);
      expect(taken(), isEmpty);
    });
  });

  test('the engine gets each sound as a file of its own', () async {
    final temp = Directory.systemTemp.createTempSync('arcade');
    addTearDown(() => temp.deleteSync(recursive: true));
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => temp.path,
        );
    const asset = 'assets/after_hours/jump.wav';
    final written = await arcadeSource(asset) as LocalMediaSource;
    expect(
      File(written.path).readAsBytesSync(),
      File(asset).readAsBytesSync(),
    );
    expect(await arcadeSource('assets/after_hours/none.wav'), isNull);
  });
}
