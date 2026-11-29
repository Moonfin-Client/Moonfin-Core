import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:media_kit/media_kit.dart';
import 'package:moonfin/playback/media_kit_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Native extends Fake implements NativePlayer {
  final properties = <String, String>{};
  final observers = <String, Future<void> Function(String)>{};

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
  }) async {
    observers[property] = listener;
  }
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

  group('saved audio delay helpers', () {
    test('picks the saved delay for the current output', () {
      expect(
        MediaKitPlayerBackend.savedAudioDelaySeconds(
          decodedMs: -120,
          passthroughMs: -300,
          bitstream: false,
        ),
        -0.12,
      );
      expect(
        MediaKitPlayerBackend.savedAudioDelaySeconds(
          decodedMs: -120,
          passthroughMs: -300,
          bitstream: true,
        ),
        -0.3,
      );
    });

    test('only spdif formats count as a bitstream', () {
      expect(MediaKitPlayerBackend.isBitstreamAudioFormat('spdif-ac3'), isTrue);
      expect(
        MediaKitPlayerBackend.isBitstreamAudioFormat('spdif-eac3'),
        isTrue,
      );
      expect(MediaKitPlayerBackend.isBitstreamAudioFormat('floatp'), isFalse);
      expect(MediaKitPlayerBackend.isBitstreamAudioFormat(''), isFalse);
      expect(MediaKitPlayerBackend.isBitstreamAudioFormat(null), isFalse);
    });
  });

  group('MediaKitPlayerBackend saved audio delay', () {
    late _Player player;
    late UserPreferences prefs;
    late MediaKitPlayerBackend backend;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      prefs = UserPreferences(store);
      await prefs.set(UserPreferences.audioDelayDecoded, -200);
      await prefs.set(UserPreferences.audioDelayPassthrough, -300);
      player = _Player();
      backend = MediaKitPlayerBackend.forTesting(player, prefs);
      await _flush();
    });

    tearDown(() {
      backend.dispose();
      prefs.dispose();
    });

    test('adds the decoded saved delay to the one set in the player', () async {
      await backend.setAudioDelay(0.05);

      expect(backend.audioDelayBaseSeconds, -0.2);
      expect(player.native.properties['audio-delay'], '-0.150');
    });

    test('switches to the passthrough saved delay for a bitstream', () async {
      await backend.setAudioDelay(0.05);
      final observer = player.native.observers['audio-params/format'];
      expect(observer, isNotNull);

      await observer!('spdif-ac3');
      expect(backend.audioDelayBaseSeconds, -0.3);
      expect(player.native.properties['audio-delay'], '-0.250');

      // Back to decoded audio, back to the decoded saved delay.
      await observer('floatp');
      expect(backend.audioDelayBaseSeconds, -0.2);
      expect(player.native.properties['audio-delay'], '-0.150');
    });

    test('applies a saved delay changed during playback', () async {
      await backend.setAudioDelay(0.05);

      await prefs.set(UserPreferences.audioDelayDecoded, -100);
      await _flush();
      expect(backend.audioDelayBaseSeconds, -0.1);
      expect(player.native.properties['audio-delay'], '-0.050');
    });
  });
}
