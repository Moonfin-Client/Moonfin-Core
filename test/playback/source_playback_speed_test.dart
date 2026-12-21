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
}
