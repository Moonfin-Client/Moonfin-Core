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

  Future<Media3PlayerBackend> media3Backend(
    List<MethodCall> calls, {
    Future<void> Function(MethodCall)? onCall,
    bool? previewAccepted = true,
  }) async {
    final prefs = await testPrefs();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const control = MethodChannel('moonfin/media3_video_control');
    const events = MethodChannel('moonfin/media3_video_events');
    messenger.setMockMethodCallHandler(control, (call) async {
      calls.add(call);
      await onCall?.call(call);
      if (call.method == 'setSource' &&
          (call.arguments as Map)['preview'] == true) {
        return previewAccepted;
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
    return backend;
  }

  test('Media3 dispatches a rapid Play and Pause in tap order', () async {
    final calls = <MethodCall>[];
    final backend = await media3Backend(calls);
    await backend.play({
      'url': 'https://server/book',
      'mediaType': 'audio',
      'autoPlay': false,
    });
    calls.clear();
    await Future.wait([backend.resume(), backend.pause()]);
    expect(calls.map((call) => call.method), ['play', 'pause']);
    calls.clear();
    await Future.wait([backend.pause(), backend.resume()]);
    expect(calls.map((call) => call.method), ['pause', 'play']);
  });

  test(
    'a dropped Media3 preview leaves no commands for the main player',
    () async {
      final calls = <MethodCall>[];
      final backend = await media3Backend(calls, previewAccepted: false);
      const trailer = 'https://server/preview';
      // Android Auto can own the audio host before Dart opens anything.
      expect(await backend.playPreview(trailer, volume: 15), isFalse);
      expect(calls.map((call) => call.method), [
        'setAllowUntrustedTls',
        'setClientCertificates',
        'setSource',
      ]);
      expect(calls.last.arguments, containsPair('previewVolume', 15.0));

      await backend.setVolume(65);
      await backend.play({
        'url': 'https://server/movie',
        'initialPlaybackSpeed': 2.0,
        'autoPlay': false,
      }, startPosition: const Duration(minutes: 4));
      calls.clear();
      expect(await backend.playPreview(trailer, volume: 15), isFalse);
      expect(backend.position, const Duration(minutes: 4));
      expect(backend.playbackSpeed, 2.0);
      // Android may already have released its view without a Dart stop.
      // It must still get the request so its slot policy can decide.
      expect(calls.last.method, 'setSource');
      expect(calls.last.arguments, containsPair('speed', 1.0));
      expect(calls.last.arguments, containsPair('preview', true));
      await backend.setPreviewVolume(20);
      expect(calls.last.method, 'setSource');
      await backend.play('https://server/next');
      final volume = calls.lastWhere((call) => call.method == 'setVolume');
      expect((volume.arguments as Map)['volume'], 65);
    },
  );

  test(
    'an accepted Media3 preview cannot change the next movie speed',
    () async {
      final calls = <MethodCall>[];
      final backend = await media3Backend(calls);
      await backend.setPlaybackSpeed(1.5);
      expect(
        await backend.playPreview('https://server/trailer', volume: 0),
        isTrue,
      );
      await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .handlePlatformMessage(
            'moonfin/media3_video_events',
            const StandardMethodCodec().encodeSuccessEnvelope({
              'event': 'state',
              'positionMs': 0,
              'playbackSpeed': 1.0,
              'preview': true,
            }),
            (_) {},
          );
      await pumpEventQueue();
      await backend.release(previewOnly: true);
      await backend.play('https://server/next');
      final source = calls.lastWhere((call) => call.method == 'setSource');
      expect(source.arguments, containsPair('speed', 1.5));
    },
  );

  test('Media3 honors a mute while the preview is opening', () async {
    final calls = <MethodCall>[];
    final entered = Completer<void>();
    final proceed = Completer<void>();
    final backend = await media3Backend(
      calls,
      onCall: (call) async {
        if (call.method == 'setClientCertificates') {
          entered.complete();
          await proceed.future;
        }
      },
    );
    addTearDown(() {
      if (!proceed.isCompleted) proceed.complete();
    });

    final opening = backend.playPreview('https://server/trailer', volume: 60);
    await entered.future;
    await backend.setPreviewVolume(0);
    proceed.complete();
    expect(await opening, isTrue);

    final source = calls.singleWhere((call) => call.method == 'setSource');
    expect(source.arguments, containsPair('previewVolume', 0.0));
    expect(calls.where((call) => call.method == 'setVolume'), isEmpty);

    await backend.setPreviewVolume(20);
    expect(calls.last.arguments, {'volume': 20.0, 'previewOnly': true});
  });

  test('an absent Media3 reply declines the preview', () async {
    final backend = await media3Backend([], previewAccepted: null);
    expect(
      await backend.playPreview('https://server/preview', volume: 0),
      isFalse,
    );
  });

  for (final previewFirst in [false, true]) {
    test(
      'Media3 keeps the main load when preview starts ${previewFirst ? "first" : "last"}',
      () async {
        final calls = <MethodCall>[];
        final entered = Completer<void>();
        final proceed = Completer<void>();
        final blocked = previewFirst
            ? 'setClientCertificates'
            : 'setDecoderPreferences';
        final backend = await media3Backend(
          calls,
          onCall: (call) async {
            if (call.method == blocked && !entered.isCompleted) {
              entered.complete();
              await proceed.future;
            }
          },
        );
        addTearDown(() {
          if (!proceed.isCompleted) proceed.complete();
        });

        const movie = {
          'url': 'https://server/movie',
          'initialPlaybackSpeed': 2.0,
          'autoPlay': false,
        };
        Future<bool> preview() =>
            backend.playPreview('https://server/preview', volume: 0);
        final first = previewFirst ? preview() : backend.play(movie);
        await entered.future;
        if (previewFirst) {
          await backend.play(movie);
        } else {
          expect(await preview(), isFalse);
          await backend.release(previewOnly: true);
          await backend.stop(previewOnly: true);
          for (final method in ['release', 'stop']) {
            final command = calls.singleWhere((call) => call.method == method);
            expect(command.arguments, {'previewOnly': true});
          }
        }
        proceed.complete();
        await first;

        final sources = calls.where((call) => call.method == 'setSource');
        expect(sources, hasLength(1));
        expect((sources.single.arguments as Map)['url'], movie['url']);
        expect((sources.single.arguments as Map)['speed'], 2.0);
        expect(calls.where((call) => call.method == 'play'), isEmpty);
        await backend.stop();
        expect(await preview(), isTrue);
        expect((sources.last.arguments as Map)['speed'], 1.0);
      },
    );
  }
}
