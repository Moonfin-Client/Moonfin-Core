import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:media_kit/media_kit.dart';
import 'package:moonfin/playback/hdr_output_controller.dart';
import 'package:moonfin/playback/media_kit_player_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Native extends Fake implements NativePlayer {
  final properties = <String, String>{};

  @override
  Future<String> getProperty(
    String property, {
    bool waitForInitialization = true,
  }) async => properties[property] ?? '';

  @override
  Future<void> setProperty(
    String property,
    String value, {
    bool waitForInitialization = true,
  }) async {
    properties[property] = value;
  }

  @override
  Future<void> observeProperty(
    String property,
    Future<void> Function(String) listener, {
    bool waitForInitialization = true,
  }) async {}
}

class _Streams extends Fake implements PlayerStream {
  @override
  Stream<Tracks> get tracks => const Stream.empty();
  @override
  Stream<VideoParams> get videoParams => const Stream.empty();
  @override
  Stream<Duration> get position => const Stream.empty();
}

class _Player extends Fake implements Player {
  @override
  final PlatformPlayer platform = _Native();
  _Native get native => platform as _Native;
  @override
  final _Streams stream = _Streams();
  @override
  PlayerState get state => const PlayerState();
  @override
  Future<void> stop() async {}
  @override
  Future<void> dispose() async {}
}

Future<void> _flush() async {
  for (var n = 0; n < 5; n++) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Player player;
  late UserPreferences prefs;
  late MediaKitPlayerBackend backend;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    player = _Player();
    backend = MediaKitPlayerBackend.forTesting(player, prefs);
    await _flush();
  });

  tearDown(() {
    backend.dispose();
    prefs.dispose();
  });

  for (final (mode, panscan, keepaspect) in [
    (ZoomMode.fit, '0', 'yes'),
    (ZoomMode.autoCrop, '1', 'yes'),
    (ZoomMode.stretch, '0', 'no'),
  ]) {
    test('the native window shows ${mode.name}', () async {
      backend.hdrOutput.status.value = HdrOutputStatus.active;
      await backend.setNativeWindowZoom(mode);

      expect(player.native.properties['panscan'], panscan);
      expect(player.native.properties['keepaspect'], keepaspect);
    });
  }

  test('leaving the native window puts mpv back on Fit', () async {
    final presenter = Object();
    backend.hdrOutput.presenter = presenter;
    backend.hdrOutput.status.value = HdrOutputStatus.active;
    await backend.setNativeWindowZoom(ZoomMode.stretch);
    await backend.releaseNativeHdrPresenter(presenter);

    expect(player.native.properties['panscan'], '0');
    expect(player.native.properties['keepaspect'], 'yes');
  });

  test('the texture path leaves mpv alone', () async {
    await backend.setNativeWindowZoom(ZoomMode.stretch);

    expect(player.native.properties, isNot(contains('panscan')));
    expect(player.native.properties, isNot(contains('keepaspect')));
  });
}
