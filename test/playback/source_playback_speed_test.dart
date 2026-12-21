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
        messenger.setMockMethodCallHandler(control, (call) async {
          calls.add(call);
          if (name == 'media3_video' && call.method == 'setSource') {
            // Media3 can report the current rate before setSpeed is sent.
            final preview = (call.arguments as Map)['preview'] == true;
            await messenger.handlePlatformMessage(
              events.name,
              const StandardMethodCodec().encodeSuccessEnvelope({
                'event': 'state',
                'positionMs': 0,
                'playbackSpeed': preview ? 2.0 : 1.0,
              }),
              (_) {},
            );
            await pumpEventQueue();
            if ((call.arguments as Map)['url'] == 'https://server/manual') {
              await backend.setPlaybackSpeed(1.5);
            }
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

        final media3 = backend is Media3PlayerBackend;
        double sentSpeed() {
          final method = media3 ? 'setSpeed' : 'setSource';
          final call = calls.lastWhere((call) => call.method == method);
          return (call.arguments as Map)['speed'] as double;
        }

        await backend.play({
          'url': 'https://server/movie',
          'initialPlaybackSpeed': 2.0,
        });
        expect(sentSpeed(), 2.0);
        if (!media3) {
          expect(calls.where((call) => call.method == 'setSpeed'), isEmpty);
        }
        await backend.stop();
        await backend.play({
          'url': 'https://server/next',
          if (media3) 'preview': true else 'initialPlaybackSpeed': 1.0,
        });
        expect(sentSpeed(), 1.0);
        expect(backend.playbackSpeed, 1.0);
        if (media3) {
          await backend.play({
            'url': 'https://server/manual',
            'initialPlaybackSpeed': 2.0,
          });
          expect(sentSpeed(), 1.5);
          expect(backend.playbackSpeed, 1.5);
        }
      },
    );
  }
}
