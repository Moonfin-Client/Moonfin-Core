import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _channels = [
  MethodChannel('moonfin/ios_aether_control'),
  MethodChannel('moonfin/ios_aether_events'),
  MethodChannel('moonfin/native_apple_player_control'),
  MethodChannel('moonfin/native_apple_player_events'),
];

bool _offersTtml(Map<String, dynamic> profile) =>
    (profile['SubtitleProfiles'] as List<dynamic>)
        .cast<Map<dynamic, dynamic>>()
        .any((p) => p['Format'] == 'ttml');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;

  setUp(() async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in _channels) {
      messenger.setMockMethodCallHandler(channel, (_) async => null);
    }
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
  });

  tearDown(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in _channels) {
      messenger.setMockMethodCallHandler(channel, null);
    }
  });

  test('neither Apple player asks the server for TTML', () {
    final aether = AetherBackend(prefs);
    final native = NativeApplePlayerBackend(prefs);
    addTearDown(aether.dispose);
    addTearDown(native.dispose);

    expect(_offersTtml(aether.getDeviceProfile()), isFalse);
    expect(_offersTtml(native.getDeviceProfile()), isFalse);
  });
}
