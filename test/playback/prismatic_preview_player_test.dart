import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/appletv_preview_player.dart';
import 'package:moonfin/playback/prismatic_preview_player.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:prismatic_engine/mock.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../util/media_segment_fakes.dart';

/// Holds back the answer to a check for bars, which is the first picture.
class _Engine extends PrismaticMockEngine {
  @override
  void checkBars(int media) {}

  void showPicture() =>
      queueEvent(lastOpenedMedia, EngineEventKind.barsChecked);

  void fail() => queueEvent(lastOpenedMedia, EngineEventKind.failed);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const textures = MethodChannel('dev.prismaticengine/texture');
  const url = 'https://host/trailer.mp4';
  late _Engine api;
  late PrismaticController engine;
  late PrismaticPreviewPlayer player;
  var made = 0;

  Future<void> later() =>
      Future<void>.delayed(const Duration(milliseconds: 80));

  Future<void> show(PrismaticPreviewPlayer player, _Engine api) async {
    final opening = player.open(url);
    await later();
    api.showPicture();
    await opening;
  }

  setUp(() async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(textures, (call) async {
          expect(call.method, 'create');
          made++;
          return {'id': made, 'texture': 111, 'push': 222};
        });
    api = _Engine()
      ..checked = (
        width: 1280,
        height: 534,
        inside: (x: 0, y: 0, width: 1280, height: 534),
      );
    engine = PrismaticController(api);
    player = PrismaticPreviewPlayer(await testPrefs(), engine: engine);
  });

  tearDown(() async {
    await player.dispose();
    debugDefaultTargetPlatformOverride = null;
  });

  test('an open waits for the first picture and holds it', () async {
    var opened = false;
    final opening = player.open(url).then((_) => opened = true);
    await later();
    expect(opened, isFalse);
    expect(player.textureId, isNull);
    api.showPicture();
    await opening;
    expect(player.textureId, isNotNull);
    expect(player.pictureSize, const Size(1280, 534));
    expect(engine.isPaused, isTrue);
    await player.resume();
    expect(engine.isPaused, isFalse);
  });

  test('a silent preview opens the sound output once it gets a volume', () async {
    await show(player, api);
    expect(api.audioOutputs, 0);
    await player.setVolume(0);
    expect(api.audioOutputs, 0);
    await player.setVolume(60);
    await player.setVolume(80);
    expect(api.audioOutputs, 1);
  });

  test('a preview that fails to open throws', () async {
    final opening = expectLater(player.open(url), throwsStateError);
    final over = <void>[];
    player.completedStream.listen(over.add);
    await later();
    api.fail();
    await opening;
    expect(over, isEmpty);
  });

  test('one that breaks off while it plays is over', () async {
    await show(player, api);
    final over = <void>[];
    player.completedStream.listen(over.add);
    api.fail();
    await later();
    expect(over, hasLength(1));
  });

  test('a stop lets go of an open right away', () async {
    final opening = player.open(url);
    await later();
    await player.stop();
    await opening;
    expect(player.textureId, isNull);
  });

  test('a stop before the engine is asked keeps it closed', () async {
    final opening = player.open(url);
    await player.stop();
    await opening;
    await later();
    expect(engine.isOpen, isFalse);
  });

  test('a preview is held while the app is hidden', () async {
    await show(player, api);
    final binding = TestWidgetsFlutterBinding.instance;
    void go(List<AppLifecycleState> states) =>
        states.forEach(binding.handleAppLifecycleStateChanged);
    go([AppLifecycleState.inactive, AppLifecycleState.hidden]);
    go([AppLifecycleState.inactive, AppLifecycleState.resumed]);
    expect(engine.isPaused, isTrue, reason: 'it had not been started');
    await player.resume();
    go([AppLifecycleState.inactive, AppLifecycleState.hidden]);
    expect(engine.isPaused, isTrue);
    go([AppLifecycleState.inactive, AppLifecycleState.resumed]);
    expect(engine.isPaused, isFalse);
  });

  test('one on a computer plays on while the window is hidden', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    final otherApi = _Engine();
    final otherEngine = PrismaticController(otherApi);
    final other = PrismaticPreviewPlayer(await testPrefs(), engine: otherEngine);
    await show(other, otherApi);
    await other.resume();
    final binding = TestWidgetsFlutterBinding.instance;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    expect(otherEngine.isPaused, isFalse);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await other.dispose();
  });

  test('it tells its position, seeks and takes a subtitle file', () async {
    await player.seek(const Duration(seconds: 5));
    player.showSubtitles('https://host/captions', const {});
    expect(api.subtitleFiles, isEmpty, reason: 'nothing is open');
    await show(player, api);
    await player.seek(const Duration(seconds: 5));
    expect(await player.positionStream.first, const Duration(seconds: 5));
    player.showSubtitles('https://host/captions', const {});
    expect(api.subtitleFiles, hasLength(1));
  });

  test('two previews at once have a texture each, and one is used again', () async {
    final prefs = await testPrefs();
    final otherApi = _Engine();
    final other = PrismaticPreviewPlayer(
      prefs,
      engine: PrismaticController(otherApi),
    );
    await show(player, api);
    await show(other, otherApi);
    final second = other.textureId;
    expect(second, isNot(player.textureId));
    await other.dispose();
    final nextApi = _Engine();
    final next = PrismaticPreviewPlayer(
      prefs,
      engine: PrismaticController(nextApi),
    );
    await show(next, nextApi);
    expect(next.textureId, second);
    await next.dispose();
  });

  test('the engine plays previews once it is picked', () async {
    final prefs = await testPrefs();
    expect(enginePlaysPreviews(prefs), isFalse);
    expect(usesTexturePreviewPlayer(prefs), isTrue);
    expect(createTexturePreviewPlayer(prefs), isA<AppleTvPreviewPlayer>());
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    expect(usesTexturePreviewPlayer(prefs), isFalse);
    await prefs.set(
      UserPreferences.playbackEnginePreference,
      PlaybackEnginePreference.prismatic,
    );
    expect(enginePlaysPreviews(prefs), isTrue);
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(enginePlaysPreviews(prefs), isTrue);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(enginePlaysPreviews(prefs), isFalse);
  });

  testWidgets('the picture keeps its shape', (tester) async {
    debugDefaultTargetPlatformOverride = null;
    final avPlayer = AppleTvPreviewPlayer();
    expect(avPlayer.buildView(fit: BoxFit.cover), isA<SizedBox>());
    avPlayer.textureId = 3;
    await tester.pumpWidget(avPlayer.buildView(fit: BoxFit.contain));
    expect(tester.widget<Texture>(find.byType(Texture)).textureId, 3);
    expect(tester.getSize(find.byType(Texture)), const Size(1920, 1080));
  });
}
