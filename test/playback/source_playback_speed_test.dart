import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/media3_player_backend.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:playback_core/playback_core.dart';

import '../util/media_segment_fakes.dart' show testPrefs;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final (name, create)
      in <(String, PlayerBackend Function(UserPreferences))>[
        ('ios_aether', AetherBackend.new),
        ('native_apple_player', NativeApplePlayerBackend.new),
        ('media3_video', Media3PlayerBackend.new),
      ]) {
    test(
      '$name opens at the source rate and returns to normal speed',
      () async {
        final prefs = await testPrefs();
        final calls = <MethodCall>[];
        late final PlayerBackend backend;
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        final control = MethodChannel('moonfin/${name}_control');
        final events = MethodChannel('moonfin/${name}_events');
        final media3 = name == 'media3_video';
        var changeDuringSetup = false;

        Future<void> reportRate(double speed) async {
          await messenger.handlePlatformMessage(
            events.name,
            const StandardMethodCodec().encodeSuccessEnvelope({
              'event': 'state',
              'positionMs': 0,
              'playbackSpeed': speed,
            }),
            (_) {},
          );
          await pumpEventQueue();
        }

        messenger.setMockMethodCallHandler(control, (call) async {
          calls.add(call);
          if (media3 && call.method == 'setDecoderPreferences') {
            if (changeDuringSetup) await backend.setPlaybackSpeed(1.5);
            // A state tick can still describe the old player.
            await reportRate(1.0);
          }
          return null;
        });
        messenger.setMockMethodCallHandler(events, (_) async => null);
        backend = create(prefs);
        addTearDown(() {
          backend.dispose();
          prefs.dispose();
          messenger.setMockMethodCallHandler(control, null);
          messenger.setMockMethodCallHandler(events, null);
        });

        double sentSpeed() {
          final call = calls.lastWhere((call) => call.method == 'setSource');
          return (call.arguments as Map)['speed'] as double;
        }

        await backend.play({
          'url': 'https://server/movie',
          'initialPlaybackSpeed': 2.0,
        });
        expect(sentSpeed(), 2.0);
        await backend.stop();
        await backend.play({
          'url': 'https://server/next',
          if (media3) 'preview': true else 'initialPlaybackSpeed': 1.0,
        });
        expect(sentSpeed(), 1.0);
        // A rejected preview must never send a speed change to the audio host.
        expect(calls.where((call) => call.method == 'setSpeed'), isEmpty);
        if (media3) {
          changeDuringSetup = true;
          await backend.play({
            'url': 'https://server/manual',
            'initialPlaybackSpeed': 2.0,
          });
          expect(sentSpeed(), 1.5);
          expect(
            calls.where((call) => call.method == 'setSpeed'),
            hasLength(1),
          );
        }
      },
    );
  }

  test('Media3 dispatches a rapid Play and Pause in tap order', () async {
    final prefs = await testPrefs();
    final calls = <String>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const control = MethodChannel('moonfin/media3_video_control');
    const events = MethodChannel('moonfin/media3_video_events');
    messenger.setMockMethodCallHandler(control, (call) async {
      if (call.method == 'play' || call.method == 'pause') {
        calls.add(call.method);
      }
      return null;
    });
    messenger.setMockMethodCallHandler(events, (_) async => null);
    final backend = Media3PlayerBackend(prefs);
    addTearDown(() {
      backend.dispose();
      prefs.dispose();
      messenger.setMockMethodCallHandler(control, null);
      messenger.setMockMethodCallHandler(events, null);
    });
    await backend.play({
      'url': 'https://server/book',
      'mediaType': 'audio',
      'autoPlay': false,
    });
    calls.clear();
    await Future.wait([backend.resume(), backend.pause()]);
    expect(calls, ['play', 'pause']);
    calls.clear();
    await Future.wait([backend.pause(), backend.resume()]);
    expect(calls, ['pause', 'play']);
  });

  test('only an accepted Media3 preview can change the player', () async {
    final prefs = await testPrefs();
    final calls = <MethodCall>[];
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const control = MethodChannel('moonfin/media3_video_control');
    const events = MethodChannel('moonfin/media3_video_events');
    var allowPreview = false;
    messenger.setMockMethodCallHandler(control, (call) async {
      calls.add(call);
      if (call.method == 'setSource' &&
          (call.arguments as Map)['preview'] == true) {
        return allowPreview;
      }
      return null;
    });
    messenger.setMockMethodCallHandler(events, (_) async => null);
    final backend = Media3PlayerBackend(prefs);
    addTearDown(() {
      backend.dispose();
      prefs.dispose();
      messenger.setMockMethodCallHandler(control, null);
      messenger.setMockMethodCallHandler(events, null);
    });

    const trailer = {'url': 'https://server/preview', 'preview': true};
    // Android Auto can own the audio host before Dart opens anything.
    await backend.play(trailer);
    expect(calls.map((call) => call.method), isNot(contains('play')));
    expect(calls.map((call) => call.method), isNot(contains('setVolume')));

    await backend.setVolume(65);
    await backend.play({
      'url': 'https://server/movie',
      'initialPlaybackSpeed': 2.0,
      'autoPlay': false,
    }, startPosition: const Duration(minutes: 4));
    calls.clear();
    await backend.play(trailer);
    expect(backend.position, const Duration(minutes: 4));
    expect(backend.playbackSpeed, 2.0);
    expect(calls.map((call) => call.method), isNot(contains('play')));

    // The native view can go away without a Dart stop.
    allowPreview = true;
    calls.clear();
    await backend.play(trailer);
    final source = calls.singleWhere((call) => call.method == 'setSource');
    expect((source.arguments as Map)['speed'], 1.0);
    await backend.release(previewOnly: true);
    await backend.play('https://server/next');
    final volume = calls.lastWhere((call) => call.method == 'setVolume');
    expect((volume.arguments as Map)['volume'], 65);
  });

  for (final previewFirst in [false, true]) {
    test(
      'Media3 keeps the main load when preview starts ${previewFirst ? "first" : "last"}',
      () async {
        final prefs = await testPrefs();
        final calls = <MethodCall>[];
        final entered = Completer<void>();
        final proceed = Completer<void>();
        final messenger =
            TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
        const control = MethodChannel('moonfin/media3_video_control');
        const events = MethodChannel('moonfin/media3_video_events');
        messenger.setMockMethodCallHandler(control, (call) async {
          calls.add(call);
          if (call.method == 'setDecoderPreferences' && !entered.isCompleted) {
            entered.complete();
            await proceed.future;
          }
          return null;
        });
        messenger.setMockMethodCallHandler(events, (_) async => null);
        final backend = Media3PlayerBackend(prefs);
        addTearDown(() {
          if (!proceed.isCompleted) proceed.complete();
          backend.dispose();
          prefs.dispose();
          messenger.setMockMethodCallHandler(control, null);
          messenger.setMockMethodCallHandler(events, null);
        });

        const movie = {
          'url': 'https://server/movie',
          'initialPlaybackSpeed': 2.0,
          'autoPlay': false,
        };
        const preview = {'url': 'https://server/preview', 'preview': true};
        final first = backend.play(previewFirst ? preview : movie);
        await entered.future;
        await backend.play(previewFirst ? movie : preview);
        await backend.release(previewOnly: true);
        await backend.stop(previewOnly: true);
        proceed.complete();
        await first;

        final sources = calls.where((call) => call.method == 'setSource');
        expect(sources, hasLength(1));
        expect((sources.single.arguments as Map)['url'], movie['url']);
        expect((sources.single.arguments as Map)['speed'], 2.0);
        expect(calls.where((call) => call.method == 'play'), isEmpty);
        expect(calls.where((call) => call.method == 'release'), isEmpty);
        expect(calls.where((call) => call.method == 'stop'), isEmpty);
        expect(backend.canPlayPreview, isFalse);
        await backend.stop();
        expect(backend.canPlayPreview, isTrue);
        await backend.play(preview);
        expect((sources.last.arguments as Map)['speed'], 1.0);
      },
    );
  }
}
