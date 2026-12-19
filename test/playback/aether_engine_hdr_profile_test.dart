import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _control = MethodChannel('moonfin/ios_aether_control');
const _events = MethodChannel('moonfin/ios_aether_events');

bool _refusesHdr10(Map<String, dynamic> profile, String codec) =>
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
              (c['Value'] as String).split('|').contains('HDR10'),
        );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late AetherBackend backend;

  Future<void> start(TargetPlatform platform) async {
    debugDefaultTargetPlatformOverride = platform;
    PlatformDetection.setMediaCodecCapabilities({});
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, (_) async => null);
    messenger.setMockMethodCallHandler(_events, (_) async => null);
    prefs = UserPreferences(store);
    backend = AetherBackend(prefs);
  }

  tearDown(() {
    backend.dispose();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, null);
    messenger.setMockMethodCallHandler(_events, null);
    PlatformDetection.setMediaCodecCapabilities(null);
    debugDefaultTargetPlatformOverride = null;
  });

  test('a Mac without an HDR display asks for HDR files as they are only '
      'with the engine picked', () async {
    await start(TargetPlatform.macOS);
    final before = backend.getDeviceProfile();
    expect(_refusesHdr10(before, 'hevc'), isTrue);
    expect(_refusesHdr10(before, 'av1'), isTrue);

    await prefs.set(
      UserPreferences.playbackEnginePreference,
      PlaybackEnginePreference.prismatic,
    );
    final picked = backend.getDeviceProfile();
    expect(_refusesHdr10(picked, 'hevc'), isFalse);
    expect(_refusesHdr10(picked, 'av1'), isFalse);
  });

  test('an iPhone keeps refusing HDR with the engine value saved', () async {
    await start(TargetPlatform.iOS);
    await prefs.set(
      UserPreferences.playbackEnginePreference,
      PlaybackEnginePreference.prismatic,
    );
    expect(_refusesHdr10(backend.getDeviceProfile(), 'hevc'), isTrue);
  });
}
