import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/theme_audio_player.dart';
import 'package:prismatic_engine/mock.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../../util/media_segment_fakes.dart';

class _Engine extends PrismaticMockEngine {
  final opened = <String>[];
  final volumes = <double>[];

  @override
  int openMedia(MediaSource source, {int startUs = 0, int audioTrack = -1}) {
    opened.add((source as HttpMediaSource).url);
    return super.openMedia(source, startUs: startUs, audioTrack: audioTrack);
  }

  @override
  void setVolume(int media, double volume) {
    super.setVolume(media, volume);
    volumes.add(volume);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const url = 'https://host/theme.mp3';
  late _Engine api;
  late PrismaticThemeAudioPlayer player;
  late Future<String?> Function() nextUrl;

  Future<void> tell(EngineEventKind kind) {
    api.queueEvent(api.lastOpenedMedia, kind);
    return Future<void>.delayed(const Duration(milliseconds: 80));
  }

  setUp(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    api = _Engine();
    nextUrl = () async => '$url?play=${api.opened.length + 1}';
    player = PrismaticThemeAudioPlayer(
      () => nextUrl(),
      engine: PrismaticController(api),
    );
  });

  tearDown(() async {
    await player.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  test('a repeat plays a fresh link, as loud as it was', () async {
    await player.setVolume(0);
    await player.open(url, loop: true);
    expect(api.volumes, [0]);
    await player.setVolume(30);
    await tell(EngineEventKind.ended);
    await tell(EngineEventKind.ended);
    expect(api.opened, [url, '$url?play=2', '$url?play=3']);
    expect(api.volumes, [0, 0.3, 0.3, 0.3]);
  });

  test('a song without another link stops there', () async {
    await player.open(url, loop: true);
    nextUrl = () async => null;
    await tell(EngineEventKind.ended);
    expect(api.opened, hasLength(1));
  });

  test('a link that comes after the player closed is left alone', () async {
    final link = Completer<String?>();
    nextUrl = () => link.future;
    await player.open(url, loop: true);
    await tell(EngineEventKind.ended);
    await player.dispose();
    link.complete(url);
    await Future<void>.delayed(Duration.zero);
    expect(api.opened, hasLength(1));
  });

  test('a song plays once without the loop', () async {
    await player.open(url, loop: false);
    await tell(EngineEventKind.ended);
    expect(api.opened, hasLength(1));
  });

  test('a song that fails is not tried again', () async {
    await player.open(url, loop: true);
    await tell(EngineEventKind.failed);
    expect(api.opened, hasLength(1));
  });

  test('the volume follows the curve libmpv has elsewhere', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await player.open(url, loop: false);
    await player.setVolume(50);
    expect(api.volumes.last, 0.125);
  });

  test('the system player is told whether to loop', () async {
    final loops = <Object?>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('moonfin/appletv_theme_music'),
          (call) async {
            if (call.method == 'open') loops.add((call.arguments as Map)['loop']);
            return null;
          },
        );
    final system = ThemeAudioPlayer.create(
      await testPrefs(),
      nextUrl: nextUrl,
    );
    expect(system, isA<AppleTvThemeAudioPlayer>());
    await system.open(url, loop: false);
    await system.open(url, loop: true);
    expect(loops, [false, true]);
  });
}
