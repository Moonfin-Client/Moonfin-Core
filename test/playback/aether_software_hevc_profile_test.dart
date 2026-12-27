import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _control = MethodChannel('moonfin/ios_aether_control');
const _events = MethodChannel('moonfin/ios_aether_events');

bool _blocksHevc(Map<String, dynamic> profile) =>
    (profile['CodecProfiles'] as List<dynamic>)
        .cast<Map<dynamic, dynamic>>()
        .where((p) => p['Type'] == 'Video' && p['Codec'] == 'hevc')
        .expand(
          (p) =>
              (p['Conditions'] as List<dynamic>).cast<Map<dynamic, dynamic>>(),
        )
        .any(
          (c) =>
              c['Property'] == 'VideoProfile' &&
              c['Condition'] == 'Equals' &&
              c['Value'] == 'none',
        );

bool _hlsOffersHevc(Map<String, dynamic> profile) =>
    (profile['TranscodingProfiles'] as List<dynamic>)
        .cast<Map<dynamic, dynamic>>()
        .where((p) => p['Type'] == 'Video')
        .any((p) => (p['VideoCodec'] as String).split(',').contains('hevc'));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late AetherBackend backend;

  setUp(() async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    PlatformDetection.setMediaCodecCapabilities({
      'supportsHevc': false,
      'supportsHevcMain10': false,
      'offersHevcSoftwareDecode': true,
    });
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, (_) async => null);
    messenger.setMockMethodCallHandler(_events, (_) async => null);
    prefs = UserPreferences(store);
    backend = AetherBackend(prefs);
  });

  tearDown(() {
    backend.dispose();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, null);
    messenger.setMockMethodCallHandler(_events, null);
    PlatformDetection.setMediaCodecCapabilities(null);
    debugDefaultTargetPlatformOverride = null;
  });

  test(
    'the software HEVC setting lets HEVC direct play only when on',
    () async {
      expect(backend.decodesHevcOnlyFromOriginalFile, isFalse);
      expect(_blocksHevc(backend.getDeviceProfile()), isTrue);

      await prefs.set(UserPreferences.hevcSoftwareDirectPlay, true);
      expect(backend.decodesHevcOnlyFromOriginalFile, isTrue);
      final on = backend.getDeviceProfile();
      expect(_blocksHevc(on), isFalse);
      expect(_hlsOffersHevc(on), isFalse);
    },
  );
}
