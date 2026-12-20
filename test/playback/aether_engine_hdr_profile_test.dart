import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _channels = [
  MethodChannel('moonfin/ios_aether_control'),
  MethodChannel('moonfin/ios_aether_events'),
  MethodChannel('moonfin/native_apple_player_control'),
  MethodChannel('moonfin/native_apple_player_events'),
];

bool _refuses(Map<String, dynamic> profile, String codec, String range) =>
    (profile['CodecProfiles'] as List<dynamic>)
        .cast<Map<dynamic, dynamic>>()
        .where((p) => p['Type'] == 'Video' && p['Codec'] == codec)
        .expand(
          (p) =>
              (p['Conditions'] as List<dynamic>).cast<Map<dynamic, dynamic>>(),
        )
        .any(
          (c) =>
              c['Property'] == 'VideoRangeType' &&
              c['Condition'] == 'NotEquals' &&
              (c['Value'] as String).split('|').contains(range),
        );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late PlayerBackend backend;

  Future<void> start(
    TargetPlatform platform,
    PlayerBackend Function(UserPreferences) create,
  ) async {
    debugDefaultTargetPlatformOverride = platform;
    PlatformDetection.setMediaCodecCapabilities({});
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in _channels) {
      messenger.setMockMethodCallHandler(channel, (_) async => null);
    }
    prefs = UserPreferences(store);
    backend = create(prefs);
  }

  tearDown(() {
    backend.dispose();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in _channels) {
      messenger.setMockMethodCallHandler(channel, null);
    }
    PlatformDetection.setMediaCodecCapabilities(null);
    debugDefaultTargetPlatformOverride = null;
  });

  for (final (platform, player, create)
      in <(TargetPlatform, String, PlayerBackend Function(UserPreferences))>[
    (TargetPlatform.macOS, 'the Flutter player', AetherBackend.new),
    (TargetPlatform.iOS, 'the Flutter player', AetherBackend.new),
    (TargetPlatform.iOS, 'the native player', NativeApplePlayerBackend.new),
  ]) {
    test('$player on ${platform.name} without an HDR display asks for HDR '
        'files as they are only with the engine picked', () async {
      await start(platform, create);
      final before = backend.getDeviceProfile();
      expect(_refuses(before, 'hevc', 'HDR10'), isTrue);
      expect(_refuses(before, 'hevc', 'DOVI'), isTrue);
      expect(_refuses(before, 'av1', 'HDR10'), isTrue);

      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.prismatic,
      );
      final picked = backend.getDeviceProfile();
      expect(_refuses(picked, 'hevc', 'HDR10'), isFalse);
      expect(_refuses(picked, 'hevc', 'DOVI'), isFalse);
      expect(_refuses(picked, 'av1', 'HDR10'), isFalse);
    });
  }
}
