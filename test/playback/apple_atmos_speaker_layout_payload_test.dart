import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

TestDefaultBinaryMessenger get _messenger =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

Future<Object?> _sentLayout(
  String prefix,
  PlayerBackend Function(UserPreferences) build, {
  String? layout,
}) async {
  final control = MethodChannel('moonfin/${prefix}_control');
  final events = MethodChannel('moonfin/${prefix}_events');
  final calls = <MethodCall>[];
  _messenger.setMockMethodCallHandler(control, (call) async {
    calls.add(call);
    return null;
  });
  _messenger.setMockMethodCallHandler(events, (_) async => null);
  SharedPreferences.setMockInitialValues({});
  final store = PreferenceStore();
  await store.init();
  final prefs = UserPreferences(store);
  if (layout != null) {
    await prefs.set(UserPreferences.atmosSpeakerLayout, layout);
  }
  final backend = build(prefs);
  try {
    await backend.play({
      'url': 'https://example.com/video',
      'mediaType': 'video',
    });
    final source = calls.lastWhere((call) => call.method == 'setSource');
    return (source.arguments as Map)['atmosSpeakerLayout'];
  } finally {
    backend.dispose();
    _messenger.setMockMethodCallHandler(control, null);
    _messenger.setMockMethodCallHandler(events, null);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final (prefix, build)
      in <(String, PlayerBackend Function(UserPreferences))>[
        ('native_apple_player', NativeApplePlayerBackend.new),
        ('ios_aether', AetherBackend.new),
      ]) {
    test('$prefix sends off by default and the chosen layout', () async {
      expect(await _sentLayout(prefix, build), 'off');
      expect(await _sentLayout(prefix, build, layout: '7.1.4'), '7.1.4');
    });
  }
}
