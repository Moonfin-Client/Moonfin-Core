import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/playback/media3_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _control = MethodChannel('moonfin/media3_video_control');
const _events = MethodChannel('moonfin/media3_video_events');

Future<void> _send(Map<String, dynamic> payload) {
  return TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        _events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(payload),
        (_) {},
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Media3PlayerBackend backend;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    for (final channel in [_control, _events]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (_) async => null);
    }
    backend = Media3PlayerBackend(UserPreferences(store));
  });

  tearDown(() {
    backend.dispose();
    for (final channel in [_control, _events]) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    }
  });

  Future<void> state([Map<String, dynamic> extra = const {}]) async {
    await _send(<String, dynamic>{
      'event': 'state',
      'positionMs': 10000,
      'durationMs': 7200000,
      'bufferedMs': 15000,
      ...extra,
    });
    await pumpEventQueue();
  }

  test('reads the disk ring from the state', () async {
    await state({
      'diskBufferCapacityBytes': 3186817024,
      'diskBufferAheadBytes': 1200000000,
      'diskBufferAheadMs': 105000,
    });

    final stats = backend.networkStats!;
    expect(stats.diskBufferCapacity, 3186817024);
    expect(stats.diskBufferedBytes, 1200000000);
    expect(stats.diskBufferAhead, const Duration(seconds: 105));
    // The memory buffer is read as before.
    expect(stats.bufferAhead, const Duration(seconds: 5));
  });

  test('has no disk ring without one', () async {
    await state();

    final stats = backend.networkStats!;
    expect(stats.diskBufferCapacity, isNull);
    expect(stats.diskBufferedBytes, isNull);
    expect(stats.diskBufferAhead, isNull);
  });
}
