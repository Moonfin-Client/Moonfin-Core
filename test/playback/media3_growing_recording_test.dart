import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/media3_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _control = MethodChannel('moonfin/media3_video_control');
const _events = MethodChannel('moonfin/media3_video_events');

// The native player only knows a recording is still growing, and opens it at
// the start, when the declared length comes with the source.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Media3PlayerBackend backend;
  final calls = <MethodCall>[];

  setUp(() async {
    calls.clear();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_control, (call) async {
          calls.add(call);
          return null;
        });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_events, (_) async => null);
    backend = Media3PlayerBackend(UserPreferences(store));
  });

  tearDown(() {
    backend.dispose();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_control, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_events, null);
  });

  Map<dynamic, dynamic> sourceArguments() =>
      calls.singleWhere((call) => call.method == 'setSource').arguments as Map;

  test(
    'a growing recording sends its declared length with the source',
    () async {
      await backend.play(<String, dynamic>{
        'url': 'http://server/master.m3u8',
        'mediaType': 'video',
        'declaredDurationMs': 1800000,
      });

      expect(sourceArguments()['declaredDurationMs'], 1800000);
    },
  );

  test('anything else declares no length', () async {
    await backend.play(<String, dynamic>{
      'url': 'http://server/video.mkv',
      'mediaType': 'video',
    });

    expect(sourceArguments()['declaredDurationMs'], isNull);
  });

  test('a stream that reopens on connection loss says so', () async {
    await backend.play(<String, dynamic>{
      'url': 'http://server/stream/session',
      'mediaType': 'video',
      'reopenOnConnectionLoss': true,
    });

    expect(sourceArguments()['reopenOnConnectionLoss'], isTrue);
  });
}
