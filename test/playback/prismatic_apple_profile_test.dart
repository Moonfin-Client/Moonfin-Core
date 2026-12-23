import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/playback/prismatic_device_profile.dart';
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
    test('on ${platform.name} without an HDR display $player leaves HDR files '
        'to the server and the engine does not', () async {
      await start(platform, create);
      await prefs.set(
        UserPreferences.playbackEnginePreference,
        PlaybackEnginePreference.prismatic,
      );
      final aether = backend.getDeviceProfile();
      final engine = prismaticHardwareDeviceProfile(
        prefs,
        mapsDolbyVision: true,
      );
      expect(
        _refuses(prismaticHardwareDeviceProfile(prefs), 'hevc', 'DOVI'),
        isTrue,
      );
      for (final (codec, range) in [
        ('hevc', 'HDR10'),
        ('hevc', 'HDR10Plus'),
        ('hevc', 'DOVI'),
        ('av1', 'HDR10'),
      ]) {
        expect(_refuses(aether, codec, range), isTrue, reason: '$codec $range');
        expect(_refuses(engine, codec, range), isFalse, reason: '$codec $range');
      }
    });
  }

  test('the engine is sent sound AVPlayer has no decoder for', () async {
    await start(TargetPlatform.iOS, AetherBackend.new);
    List<String> streamed(Map<String, dynamic> profile) => [
      for (final offer
          in (profile['TranscodingProfiles'] as List).cast<Map>())
        if (offer['Type'] == 'Video') ...'${offer['AudioCodec']}'.split(','),
    ];
    expect(streamed(backend.getDeviceProfile()), isNot(contains('dts')));
    expect(streamed(prismaticHardwareDeviceProfile(prefs)), contains('dts'));
  });

  test('profile 7 follows the viewer\'s setting', () async {
    await start(TargetPlatform.iOS, AetherBackend.new);
    for (final behavior in DolbyVisionProfile7DirectPlayBehavior.values) {
      await prefs.set(
        UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
        behavior,
      );
      expect(
        _refuses(prismaticHardwareDeviceProfile(prefs), 'hevc', 'DOVIWithEL'),
        behavior == DolbyVisionProfile7DirectPlayBehavior.disabled,
        reason: behavior.name,
      );
    }
  });
}
