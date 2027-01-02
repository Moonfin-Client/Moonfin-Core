import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:gamepads/gamepads.dart';
// Transitive via gamepads; inject raw events through the real normalizer.
// ignore: depend_on_referenced_packages
import 'package:gamepads_platform_interface/gamepads_platform_interface.dart';
import 'package:playback_core/playback_core.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/retro_artwork/retro_artwork_activity_gate.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/native_game_player.dart';
import 'package:moonfin/ui/screens/playback/native_controller_mapping_screen.dart';
import 'package:moonfin/ui/screens/playback/native_game_player_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/util/core_input_descriptors.dart';
import 'package:moonfin/util/game_cores.dart';
import 'package:moonfin/util/native_controller_mapping.dart';
import 'package:moonfin/util/platform_detection.dart';
// Transitive via path_provider; not worth promoting to a direct pubspec.yaml
// dependency just for this test-only fake.
// ignore: depend_on_referenced_packages
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:server_core/server_core.dart';
import 'package:wakelock_plus_platform_interface/wakelock_plus_platform_interface.dart';

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _FakeScreensaverController extends Fake implements ScreensaverController {
  final gameActive = <bool>[];

  @override
  void setGameActive(bool value) => gameActive.add(value);
}

/// Real wakelock plugins talk to a native platform channel that has no
/// handler in the widget-test harness. See the identical stub in
/// game_emulator_screen_test.dart for why this is needed rather than a
/// channel mock.
class _FakeWakelockPlatform extends WakelockPlusPlatformInterface {
  @override
  Future<void> toggle({required bool enable}) async {}

  @override
  Future<bool> get enabled async => false;
}

/// GameStorage resolves its directories through path_provider, which has no
/// real platform implementation in a widget test. Routes everything into a
/// throwaway temp directory instead of throwing MissingPluginException.
class _FakePathProviderPlatform extends PathProviderPlatform {
  _FakePathProviderPlatform(this._root);

  final Directory _root;

  @override
  Future<String?> getApplicationSupportPath() async => '${_root.path}/support';

  @override
  Future<String?> getApplicationCachePath() async => '${_root.path}/cache';
}

/// Minimal GamesApi: only the calls _prepare() makes on the way to a live
/// texture are implemented meaningfully. downloadRom actually writes the ROM
/// bytes to disk so the "already downloaded" check that follows it succeeds.
class _FakeGamesApi extends GamesApi {
  @override
  Future<List<GameLibrary>> getLibraries() async => const [];

  @override
  Future<List<GameSystem>> getSystems(String libraryId) async => const [];

  @override
  Future<List<GameSummary>> getGames(
    String libraryId, {
    String? system,
  }) async => const [];

  @override
  Future<List<RecentGame>> getRecentGames(
    String libraryId, {
    bool released = false,
    int limit = 16,
  }) async => const [];

  /// What getGame answers and downloadRom writes, so a test can swap in
  /// another system's game.
  GameDetail detail = const GameDetail(
    id: 'game1',
    title: 'Test Game',
    system: 'snes',
    core: 'snes',
    fileName: 'game.sfc',
    sizeBytes: 3,
    bios: [],
  );
  List<int> romBytes = const [1, 2, 3];

  @override
  Future<GameDetail?> getGame(String libraryId, String gameId) async => detail;

  @override
  Future<GameDetail?> setGameCoreOverride(
    String libraryId,
    String gameId, {
    String? core,
  }) async => null;

  @override
  Future<GameDetail?> setGameBackendOverride(
    String libraryId,
    String gameId, {
    String? backend,
  }) async => null;

  @override
  String thumbUrl({
    required String libraryId,
    required String gameId,
    String kind = 'boxart',
  }) => '';

  @override
  String playerUrl({
    required String libraryId,
    required String gameId,
    required String core,
    String? romFileName,
    String? biosId,
    String? gameName,
    bool includeSaveUrl = false,
    String? saveId,
    bool includeSramUrl = false,
  }) => '';

  @override
  Future<void> downloadRom(
    String libraryId,
    String gameId,
    String destPath, {
    void Function(int received, int total)? onProgress,
  }) async {
    await File(destPath).writeAsBytes(romBytes);
  }

  @override
  Future<void> downloadBios(
    String libraryId,
    String biosId,
    String destPath,
  ) async {}

  /// Server-side saves, so a test can seed what a previous session stored and
  /// then read back what this session wrote.
  final Map<String, List<int>> saves = <String, List<int>>{};

  @override
  Future<List<int>?> getSave(String gameId, {String kind = 'state'}) async {
    if (kind == 'state') stateReads++;
    return saves[gameId];
  }

  int stateReads = 0;

  @override
  Future<void> putSave(
    String gameId,
    List<int> data, {
    String kind = 'state',
  }) async {
    saves[gameId] = data;
  }
}

/// Fake native player: lets the test drive _prepare() to a live texture and
/// then simulate a mid-game core crash by pushing an 'error' event, without a
/// native runner behind a method/event channel.
class _FakeNativeGamePlayer implements NativeGamePlayer {
  final _eventsController = StreamController<Map<String, dynamic>>.broadcast();
  int stopCount = 0;
  int pauseCount = 0;
  int resumeCount = 0;
  int analogPorts = 0;
  int analogPortQueries = 0;
  final padStates = <List<int>>[];
  final inputMasks = <int>[];

  @override
  Stream<Map<String, dynamic>> get events => _eventsController.stream;

  @override
  Future<void> setPadState(
    int port,
    int lx,
    int ly,
    int rx,
    int ry, {
    int l2 = 0,
    int r2 = 0,
  }) async {
    padStates.add([port, lx, ly, rx, ry]);
  }

  @override
  Future<int> analogStickPorts() async {
    analogPortQueries++;
    return analogPorts;
  }

  @override
  Future<void> setPointer(int port, bool pressed, int x, int y) async {}

  void emitError(String message) {
    _eventsController.add({'event': 'error', 'message': message});
  }

  void emitMenuPressed() {
    _eventsController.add({'event': 'menuPressed'});
  }

  void emitControllersChanged(int count, {bool navigationOnly = false}) {
    _eventsController.add({
      'event': 'controllersChanged',
      'count': count,
      'navigationOnly': navigationOnly,
    });
  }

  void emitCoreMessage(String message) {
    _eventsController.add({'event': 'coreMessage', 'message': message});
  }

  void emitButton(int index, bool pressed) {
    _eventsController.add({
      'event': 'button',
      'index': index,
      'pressed': pressed,
    });
  }

  void dispose() => _eventsController.close();

  /// The settings the screen resolved for this game and handed to the core.
  Map<String, String>? loadOptions;
  bool? hardwareRenderingEnabled;
  String? romPath;
  List<GameCoreOption> options = const [];

  @override
  Future<GameLoadInfo> load({
    required String core,
    String? corePath,
    required String romPath,
    required String systemDir,
    required String saveDir,
    required String gameId,
    Map<String, String>? options,
    bool hardwareRenderingEnabled = true,
  }) async {
    loadOptions = options;
    this.hardwareRenderingEnabled = hardwareRenderingEnabled;
    this.romPath = romPath;
    return const GameLoadInfo(
      textureId: 7,
      width: 256,
      height: 224,
      aspect: 4 / 3,
      fps: 60,
      sampleRate: 44100,
    );
  }

  @override
  Future<void> start() async {}
  @override
  Future<void> pause() async {
    pauseCount++;
  }

  @override
  Future<void> resume() async {
    resumeCount++;
  }

  @override
  Future<void> restart() async {}
  @override
  Future<void> stop() async {
    stopCount++;
  }

  /// Null captures nothing; a completer lets a test hold the save in flight.
  Completer<Uint8List?>? pendingSaveState;
  int saveStateCount = 0;

  @override
  Future<Uint8List?> saveState() {
    saveStateCount++;
    return pendingSaveState?.future ?? Future.value(null);
  }
  @override
  Future<bool> loadState(Uint8List data) async {
    loadedStates.add(data);
    return false;
  }

  final loadedStates = <List<int>>[];
  @override
  Future<void> setFastForward(int factor) async {}
  @override
  Future<void> pulseButton(int index, {int durationMs = 150}) async {}
  @override
  Future<void> setInput(int port, int mask) async {
    inputMasks.add(mask);
  }
  @override
  Future<List<GameCoreOption>> getOptions() async => options;
  @override
  Future<List<GameCoreOption>> probeOptions(
    String corePath,
    String systemDir,
  ) async => const [];
  @override
  Future<void> setOption(String id, String value) async {}

  /// What the loaded game currently has set. Cores publish per-game options
  /// (FBNeo's dipswitches are per driver), so this is deliberately NOT every
  /// option stored for the core.
  Map<String, String> currentOptions = const {};

  @override
  Future<Map<String, String>> getCurrentOptions() async => currentOptions;
  @override
  Future<int> controllerCount() async => 1;
  @override
  Future<List<CoreControllerType>> getControllerTypes() async => const [
    // Keep this non-empty: real cores expose capability lists, and the player
    // must preserve their nested generic type when publishing its snapshot.
    CoreControllerType(port: 0, id: 5, label: 'Classic'),
  ];
  @override
  Future<void> setControllerType(int port, int deviceType) async {}
  @override
  Future<CoreInputDescriptors> getInputDescriptors() async =>
      CoreInputDescriptors.empty;

  /// What the core reports; a single-disc game unless a test says otherwise.
  DiscInfo discs = DiscInfo.none;
  int diskInfoCount = 0;
  final insertedDiscs = <int>[];
  bool refuseDisc = false;

  @override
  Future<DiscInfo> diskInfo() async {
    diskInfoCount++;
    return discs;
  }

  @override
  Future<void> insertDisc(int index) async {
    if (refuseDisc) throw PlatformException(code: 'insert_disc_failed');
    insertedDiscs.add(index);
    discs = DiscInfo(count: discs.count, current: index);
  }
}

/// Counts actual Navigator pops, distinct from pop *attempts* -- the bug
/// under test is a stranded route, not merely a call that never reaches it.
class _PopCountingObserver extends NavigatorObserver {
  int pops = 0;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pops++;
    super.didPop(route, previousRoute);
  }
}

String? _highlightedOverlayRowLabel(WidgetTester tester) {
  for (final container in tester.widgetList<Container>(find.byType(Container))) {
    final decoration = container.decoration;
    if (decoration is BoxDecoration && decoration.color == Colors.white) {
      final labels = find.descendant(
        of: find.byWidget(container),
        matching: find.byType(Text),
      );
      if (labels.evaluate().isNotEmpty) {
        return (labels.first.evaluate().single.widget as Text).data;
      }
    }
  }
  return null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempRoot;
  late _MockMediaServerClient client;
  late _FakeNativeGamePlayer player;
  late _FakeGamesApi gamesApi;

  setUp(() async {
    tempRoot = await Directory.systemTemp.createTemp('native_game_player_test');
    PathProviderPlatform.instance = _FakePathProviderPlatform(tempRoot);
    WakelockPlusPlatformInterface.instance = _FakeWakelockPlatform();
    // _backOut() awaits _restoreSystemUi()'s SystemChrome calls before
    // popping; without a handler these unmocked platform-channel calls would
    // throw and block the pop this test checks for.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          SystemChannels.platform,
          (call) async => null,
        );

    await GetIt.instance.reset();
    client = _MockMediaServerClient();
    gamesApi = _FakeGamesApi();
    when(() => client.gamesApi).thenReturn(gamesApi);
    // Emulator settings are keyed per device, so the screen reads this.
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'device-1',
        name: 'Test Device',
        appName: 'Moonfin',
        appVersion: '0.0.0',
      ),
    );
    // Both game screens mix in GameAudioOwner, which resolves this.
    GetIt.instance.registerSingleton<PlaybackArbiter>(PlaybackArbiter());
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<RetroArtworkActivityGate>(
      RetroArtworkActivityGate(),
    );
    player = _FakeNativeGamePlayer();
  });

  tearDown(() async {
    await GetIt.instance.reset();
    player.dispose();
    await tempRoot.delete(recursive: true);
    // A couple of tests flip this to reach the TV-only notice gate; reset
    // unconditionally so it never leaks into a later test in this file.
    PlatformDetection.setTvMode(false);
  });

  group('Windows native sticks', () {
    Future<void> withWindowsPlayer(
      WidgetTester tester,
      Future<void> Function() check, {
      TargetPlatform target = TargetPlatform.windows,
      GamepadPlatform gamepads = GamepadPlatform.windows,
    }) async {
      debugDefaultTargetPlatformOverride = target;
      final previousNormalizer = Gamepads.normalizer;
      Gamepads.normalizer = GamepadNormalizer.forPlatform(gamepads);
      const channel = MethodChannel('xyz.luan/gamepads');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            if (call.method == 'listGamepads') return <Object?>[];
            return null;
          });
      try {
        // Exercise Windows _prepare(), including capability discovery. The
        // fake player never loads this placeholder binary or the ROM bytes.
        await tester.runAsync(() async {
          final dir = await coresDirectory();
          await dir.create(recursive: true);
          await File('${dir.path}/${coreFileName('mupen64plus_next')}')
              .writeAsBytes([0]);
        });
        gamesApi.detail = const GameDetail(
          id: 'game1',
          title: 'Test N64 Game',
          system: 'n64',
          core: 'n64',
          fileName: 'game.z64',
          sizeBytes: 3,
          bios: [],
        );
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'n64',
              startFresh: true,
              player: player,
            ),
          ),
        );
        for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump();
        }
        expect(find.byType(Texture), findsOneWidget);
        await check();
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 1));
        Gamepads.normalizer = previousNormalizer;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      }
    }

    Future<void> axis(
      WidgetTester tester,
      String pad,
      String key,
      double value,
    ) async {
      GamepadsPlatformInterface.instance.emitGamepadEvent(
        GamepadEvent(
          gamepadId: pad,
          timestamp: 0,
          type: KeyType.analog,
          key: key,
          value: value,
        ),
      );
      await tester.pump();
    }

    testWidgets('startup discovers analog input and forwards both sticks', (
      tester,
    ) async {
      player.analogPorts = 1;
      await withWindowsPlayer(tester, () async {
        expect(player.analogPortQueries, 1);
        // The first pad can become active with a small analog movement.
        await axis(tester, '0', 'leftThumbstickX', .1);
        expect(player.padStates.last, [0, 2675, 0, 0, 0]);
        await axis(tester, '0', 'leftThumbstickX', 0);
        await axis(tester, '0', 'leftThumbstickY', 1);
        await axis(tester, '0', 'rightThumbstickX', .5);
        expect(player.padStates.last, [0, 0, -32767, 16049, 0]);
        expect(player.inputMasks.last, 0);

        await axis(tester, '0', 'leftThumbstickY', 0);
        expect(player.padStates.last, [0, 0, 0, 16049, 0]);
        await tester.tap(find.byIcon(Icons.menu));
        await tester.pump();
        expect(player.padStates.last, [0, 0, 0, 0, 0]);
        expect(player.inputMasks.last, 0);
      });
    });

    testWidgets('Linux forwards the left stick as analog input', (
      tester,
    ) async {
      player.analogPorts = 1;
      await withWindowsPlayer(
        tester,
        () async {
          // Linux reports up as negative on raw axis 1.
          await axis(tester, '0', '1', -32768);
          expect(player.padStates.last, [0, 0, -32767, 0, 0]);
          expect(player.inputMasks.last, 0);
        },
        target: TargetPlatform.linux,
        gamepads: GamepadPlatform.linux,
      );
    });

    testWidgets('a centered idle pad does not claim the sticks', (
      tester,
    ) async {
      player.analogPorts = 1;
      await withWindowsPlayer(
        tester,
        () async {
          // A pad plugged in mid-game reports its resting axes, and Linux
          // turns a raw 0 into a tiny non-zero value.
          await axis(tester, '0', '0', 0);
          await axis(tester, '1', '0', 6553);
          expect(player.padStates.last, [0, 6018, 0, 0, 0]);
        },
        target: TargetPlatform.linux,
        gamepads: GamepadPlatform.linux,
      );
    });

    testWidgets('retry converts a held D-pad fallback to analog input', (
      tester,
    ) async {
      await withWindowsPlayer(tester, () async {
        expect(player.analogPortQueries, 1);
        await axis(tester, '0', 'leftThumbstickY', 1);
        expect(player.padStates.last, [0, 0, 0, 0, 0]);
        expect(player.inputMasks.last, 1 << 4);

        // Real hosts learn this after the core starts reading its sticks.
        player.analogPorts = 1;
        await tester.pump(const Duration(seconds: 1));
        expect(player.analogPortQueries, 2);
        expect(player.padStates.last, [0, 0, -32767, 0, 0]);
        expect(player.inputMasks.last, 0);
      });
    });

    for (final analog in [true, false]) {
      testWidgets('idle pads preserve active input (analog: $analog)', (
        tester,
      ) async {
        player.analogPorts = analog ? 1 : 0;
        await withWindowsPlayer(tester, () async {
          await axis(tester, '0', 'leftThumbstickX', 1);
          await axis(tester, '0', 'rightThumbstickY', 1);
          final held = [0, analog ? 32767 : 0, 0, 0, -32767];
          expect(player.padStates.last, held);
          expect(player.inputMasks.last, analog ? 0 : 1 << 7);
          final count = player.padStates.length;
          for (final key in [
            'leftThumbstickX',
            'leftThumbstickY',
            'rightThumbstickX',
            'rightThumbstickY',
          ]) {
            for (final drift in [.004, .03, .1, -.1, .49, 0.0]) {
              await axis(tester, '1', key, drift);
              expect(player.padStates.length, count);
              expect(player.padStates.last, held);
              expect(player.inputMasks.last, analog ? 0 : 1 << 7);
            }
          }

          // The active pad must still be able to release its own stick.
          await axis(tester, '0', 'leftThumbstickX', 0);
          expect(player.padStates.last, [0, 0, 0, 0, -32767]);
          expect(player.inputMasks.last, 0);

          // Exactly 50% movement can take port 0 without mixing pad axes.
          await axis(tester, '1', 'leftThumbstickY', -.5);
          final switched = [0, 0, analog ? 16049 : 0, 0, 0];
          expect(player.padStates.last, switched);
          expect(player.inputMasks.last, analog ? 0 : 1 << 5);
          await axis(tester, '0', 'rightThumbstickY', 0);
          expect(player.padStates.last, switched);
          expect(player.inputMasks.last, analog ? 0 : 1 << 5);
        });
      });
    }
  });

  // The warning exists to point at a BETTER option going unused, not at an
  // empty slot: a remote really does feed port 0, so with no gamepad connected
  // there is nothing to suggest and nothing worth interrupting for.
  group('Player 1 exit warning', () {
    const remote = NativeControllerDevice(
      id: 'remote',
      name: 'Remote',
      supported: false,
      assignable: false,
      deviceClass: NativeControllerDeviceClass.remote,
    );
    const keyboardOnPlayerOne = NativeControllerDevice(
      id: 'keyboard',
      name: 'Keyboard',
      port: 0,
      deviceClass: NativeControllerDeviceClass.keyboard,
    );
    const playerOneGamepad = NativeControllerDevice(
      id: 'pad',
      name: 'Gamepad',
      port: 0,
    );
    const playerTwoGamepad = NativeControllerDevice(
      id: 'pad2',
      name: 'Gamepad 2',
      port: 1,
    );

    test('a gamepad on Player 1 is silent', () {
      expect(playerOneWarningFor([playerOneGamepad]), isNull);
      expect(playerOneWarningFor([playerOneGamepad, remote]), isNull);
    });

    test('a keyboard deliberately pinned to Player 1 is silent', () {
      expect(playerOneWarningFor([keyboardOnPlayerOne]), isNull);
      expect(
        playerOneWarningFor([keyboardOnPlayerOne, playerTwoGamepad]),
        isNull,
      );
    });

    test('a remote with no gamepad to suggest is silent', () {
      expect(playerOneWarningFor([remote]), isNull);
      expect(playerOneWarningFor(const []), isNull);
    });

    test(
      'gamepads pinned past Player 1 warn, even with a remote connected',
      () {
        // The reported bug: pinning pads to Players 2-4 left port 0 without a
        // gamepad, and the connected remote silently satisfied the old check.
        expect(
          playerOneWarningFor([playerTwoGamepad, remote]),
          PlayerOneWarning.gamepadNotAssigned,
        );
        expect(
          playerOneWarningFor([playerTwoGamepad]),
          PlayerOneWarning.gamepadNotAssigned,
        );
      },
    );

    test("Player 1's pinned pad missing while another is connected warns", () {
      expect(
        playerOneWarningFor([
          playerTwoGamepad,
          remote,
        ], pinnedPlayerOneProfileId: 'gone'),
        PlayerOneWarning.assignedControllerMissing,
      );
    });

    test("Player 1's pinned pad missing with nothing to suggest is silent", () {
      expect(
        playerOneWarningFor([remote], pinnedPlayerOneProfileId: 'gone'),
        isNull,
      );
    });
  });

  // Windows and Linux read gamepads in Dart, and their triggers arrive as AXES
  // while the mapping stores them as BUTTONS (codes 1006/1007). These cover the
  // resolution both paths share, which is what stopped an analog trigger on
  // desktop from ever honouring its binding.
  test(
    'an unbound trigger resolves to no binding, so the caller keeps L2/R2',
    () {
      const empty = NativeControllerMapping.empty;
      expect(desktopBoundBit(empty, GamepadButton.leftTrigger), isNull);
      expect(desktopBoundBit(empty, GamepadButton.rightTrigger), isNull);
      expect(desktopBoundBit(null, GamepadButton.leftTrigger), isNull);
    },
  );

  group('the table handed to the native side', () {
    // This payload IS what the core plays with. The mapping menu resolves the
    // same way, so a regression here is invisible in the UI -- the menu would
    // still show the right buttons while the game used the wrong ones.
    const pad = 'android-p1';
    const gameId = 'hydro-thunder';
    final mapping = NativeControllerMapping.empty
        .withBinding(96, RetroPadButton.a)
        .withBindingForGame(gameId, 190, RetroPadButton.a)
        .withControllerType('fbneo', 5)
        .withSnap(gameId, StickSnapMode.fourWay);

    test('sends the current game own table, not the default', () {
      final sent =
          jsonDecode(controllerMappingsPayload({pad: mapping}, gameId))
              as Map<String, dynamic>;

      expect(sent[pad], {'190': RetroPadButton.a.retroPadIndex});
    });

    test('sends the default for a game that has not diverged', () {
      final sent =
          jsonDecode(controllerMappingsPayload({pad: mapping}, 'burgertime'))
              as Map<String, dynamic>;

      expect(sent[pad], {'96': RetroPadButton.a.retroPadIndex});
    });

    test('sends a table for every connected profile', () {
      final sent =
          jsonDecode(
                controllerMappingsPayload({
                  pad: mapping,
                  'android-p2': NativeControllerMapping.empty
                      .withBindingForGame(gameId, 191, RetroPadButton.b),
                }, gameId),
              )
              as Map<String, dynamic>;

      expect(sent.keys, containsAll(<String>[pad, 'android-p2']));
      expect(sent['android-p2'], {'191': RetroPadButton.b.retroPadIndex});
    });

    test('emits keycodes only, no metadata the parser would skip', () {
      final sent =
          jsonDecode(controllerMappingsPayload({pad: mapping}, gameId))
              as Map<String, dynamic>;

      final keys = (sent[pad] as Map<String, dynamic>).keys;
      expect(keys.every((key) => int.tryParse(key) != null), isTrue);
      expect(keys, isNot(contains('controllerTypes')));
      expect(keys, isNot(contains('snapByGame')));
    });
  });

  test('a rebound trigger resolves to the button it was bound to', () {
    final mapping = NativeControllerMapping(const {
      1006: RetroPadButton.a,
      1007: RetroPadButton.b,
    });

    expect(
      desktopBoundBit(mapping, GamepadButton.leftTrigger),
      1 << RetroPadButton.a.retroPadIndex,
    );
    expect(
      desktopBoundBit(mapping, GamepadButton.rightTrigger),
      1 << RetroPadButton.b.retroPadIndex,
    );
    // Not the hardwired L2/R2 bits the axis path used to send regardless.
    expect(desktopBoundBit(mapping, GamepadButton.leftTrigger), isNot(1 << 12));
    expect(
      desktopBoundBit(mapping, GamepadButton.rightTrigger),
      isNot(1 << 13),
    );
  });

  test('a default stops firing once another key is bound to its button', () {
    // Bindings are 1:1: binding the left trigger to RetroPad A must stop the
    // physical A from firing A as well.
    final mapping = NativeControllerMapping(const {1006: RetroPadButton.a});
    const aBit = 1 << 0;
    expect(
      desktopBitForButton(mapping, GamepadButton.leftTrigger, 1 << 12),
      aBit,
    );
    expect(desktopBitForButton(mapping, GamepadButton.a, aBit), isNull);
    // An unrelated button keeps its default.
    expect(desktopBitForButton(mapping, GamepadButton.b, 1 << 8), 1 << 8);
  });

  test('with no bindings every default is left alone', () {
    expect(desktopBitForButton(null, GamepadButton.a, 1 << 0), 1 << 0);
    expect(
      desktopBitForButton(
        NativeControllerMapping.empty,
        GamepadButton.a,
        1 << 0,
      ),
      1 << 0,
    );
  });

  test(
    'a rebound face button still resolves, and one binding does not move another',
    () {
      final mapping = NativeControllerMapping(const {1000: RetroPadButton.y});

      expect(
        desktopBoundBit(mapping, GamepadButton.a),
        1 << RetroPadButton.y.retroPadIndex,
      );
      expect(desktopBoundBit(mapping, GamepadButton.b), isNull);
      expect(desktopBoundBit(mapping, GamepadButton.leftTrigger), isNull);
    },
  );

  testWidgets(
    'back button escapes the error screen after a mid-game fatal error',
    (tester) async {
      // macOS bundles its cores, so _prepare() skips the download-manager/ABI
      // path entirely and goes straight from a resolved GamesApi through to
      // _player.load() -- the shortest real route to a live texture. Reset in
      // a finally block rather than addTearDown/tearDown: the binding's
      // "foundation debug var" invariant check runs directly after this test
      // body returns, before any package:test tearDown hook fires.
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        final observer = _PopCountingObserver();
        final router = GoRouter(
          initialLocation: '/home',
          observers: [observer],
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const Scaffold(body: Text('home')),
            ),
            GoRoute(
              path: '/game',
              builder: (context, state) => NativeGamePlayerScreen(
                libraryId: 'lib1',
                gameId: 'game1',
                core: 'snes',
                startFresh: true,
                hardwareRenderingEnabled: false,
                player: player,
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        );
        await tester.pumpAndSettle();

        router.push('/game');
        await tester.pump();
        // Not pumpAndSettle(): the loading screen's CircularProgressIndicator
        // animates indefinitely, so it never "settles" on its own. _prepare()
        // also does real (temp-dir-backed) file IO, which completes on the
        // real event loop rather than flutter_test's fake clock -- runAsync()
        // lets it actually progress between pumps that pick up the resulting
        // setState calls, and the explicit duration on pump() lets the
        // Cupertino-style route transition (macOS) finish too.
        for (
          var i = 0;
          i < 60 && find.byType(Texture).evaluate().isEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 20));
        }
        expect(find.byType(NativeGamePlayerScreen), findsOneWidget);

        // Reached a live-texture state through the real _prepare() flow
        // (backed by the fake GamesApi/player above). Now fail the session
        // the way a core crash does.
        expect(find.byType(Texture), findsOneWidget);
        expect(player.hardwareRenderingEnabled, isFalse);

        player.emitError('core crashed');
        await tester.pump();

        expect(find.text('core crashed'), findsOneWidget);
        expect(find.byType(Texture), findsNothing);

        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        expect(
          observer.pops,
          1,
          reason: 'a fatal error must not strand the user on the error screen',
        );
        expect(find.byType(NativeGamePlayerScreen), findsNothing);
        expect(find.text('home'), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  group('PlayStation discs', () {
    // Opens a zipped PlayStation game through the real _prepare() flow and
    // waits until it either starts or shows an error.
    Future<void> openZippedDisc(
      WidgetTester tester,
      Map<String, List<int>> files, {
      bool startFresh = true,
      String fileName = 'Crash Bandicoot (USA).zip',
    }) async {
      final zip = Archive();
      files.forEach((name, bytes) => zip.add(ArchiveFile.bytes(name, bytes)));
      gamesApi.romBytes = ZipEncoder().encodeBytes(zip);
      gamesApi.detail = GameDetail(
        id: 'game1',
        title: 'Crash Bandicoot (USA)',
        system: 'PlayStation',
        core: 'psx',
        fileName: fileName,
        sizeBytes: 0,
        bios: const [],
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: NativeGamePlayerScreen(
            libraryId: 'lib1',
            gameId: 'game1',
            core: 'psx',
            startFresh: startFresh,
            hardwareRenderingEnabled: false,
            player: player,
          ),
        ),
      );
      // Plenty of turns, since a busy machine unpacks slowly.
      for (
        var i = 0;
        i < 500 &&
            find.byType(Texture).evaluate().isEmpty &&
            find.textContaining('PlayStation disc image').evaluate().isEmpty;
        i++
      ) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
    }

    testWidgets('a cue/bin zip unpacks every track and loads the .cue', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'Crash Bandicoot (USA).cue': utf8.encode(
            'FILE "Crash Bandicoot (USA).bin" BINARY\n',
          ),
          'Crash Bandicoot (USA).bin': List<int>.filled(4096, 7),
        });

        expect(find.byType(Texture), findsOneWidget);
        expect(player.romPath, endsWith('Crash Bandicoot (USA).cue'));
        final bin = File(
          '${File(player.romPath!).parent.path}/Crash Bandicoot (USA).bin',
        );
        expect(await tester.runAsync(bin.length), 4096);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a multi-disc zip boots its .m3u, not the largest disc', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'Game (Disc 1).chd': List<int>.filled(1024, 1),
          'Game (Disc 2).chd': List<int>.filled(4096, 2),
          'Game.m3u': utf8.encode('Game (Disc 1).chd\r\nGame (Disc 2).chd\r\n'),
        });

        expect(find.byType(Texture), findsOneWidget);
        expect(player.romPath, endsWith('Game.m3u'));
        final disc2 = File(
          '${File(player.romPath!).parent.path}/Game (Disc 2).chd',
        );
        expect(await tester.runAsync(disc2.length), 4096);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a playlist naming discs in subfolders is not used, since '
        'the discs are unpacked flat', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'Game/Game (Disc 1).chd': List<int>.filled(1024, 1),
          'Game/Game (Disc 2).chd': List<int>.filled(4096, 2),
          'Game.m3u': utf8.encode(
            'Game/Game (Disc 1).chd\nGame/Game (Disc 2).chd\n',
          ),
        });

        expect(find.byType(Texture), findsOneWidget);
        expect(player.romPath, endsWith('Game (Disc 2).chd'));
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    group('whose largest disc booted before playlists were read', () {
      final files = {
        'Game (Disc 1).chd': List<int>.filled(1024, 1),
        'Game (Disc 2).chd': List<int>.filled(4096, 2),
        'Game.m3u': utf8.encode('Game (Disc 1).chd\nGame (Disc 2).chd\n'),
      };
      // Read inside a test, since the key depends on the platform.
      String stateKey() => gameStateKey('game1', 'psx');

      Future<void> launch(WidgetTester tester, {bool startFresh = false}) async {
        await tester.pumpWidget(const SizedBox.shrink());
        player.romPath = null;
        player.loadedStates.clear();
        await openZippedDisc(tester, files, startFresh: startFresh);
      }

      Future<void> tapInMenu(WidgetTester tester, String action) async {
        player.emitMenuPressed();
        await tester.pumpAndSettle();
        await tester.tap(find.text(action));
        await tester.pumpAndSettle();
      }

      void onMac(String description, WidgetTesterCallback body) =>
          testWidgets(description, (tester) async {
            debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
            try {
              await body(tester);
            } finally {
              debugDefaultTargetPlatformOverride = null;
            }
          });

      onMac('a game already downloaded then boots its playlist', (
        tester,
      ) async {
        await launch(tester);
        // The one disc is still what the download is filed under, as it was
        // before, so the choice is made again on every start.
        final marker = File('${File(player.romPath!).parent.path}/.extracted');
        expect(marker.readAsStringSync(), endsWith('Game (Disc 2).chd'));

        await launch(tester);

        expect(player.romPath, endsWith('Game.m3u'));
      });

      onMac('a state from back then boots that disc, on a new download too', (
        tester,
      ) async {
        gamesApi.saves[stateKey()] = [1, 2, 3];
        for (final _ in ['new download', 'already downloaded']) {
          await launch(tester);

          expect(player.romPath, endsWith('Game (Disc 2).chd'));
          expect(player.loadedStates, [
            [1, 2, 3],
          ]);
        }

        // Still that one disc, so its next state is no different.
        player.pendingSaveState = Completer()
          ..complete(Uint8List.fromList([7, 8]));
        await tapInMenu(tester, 'Save state');
        expect(gamesApi.saves[stateKey()], [7, 8]);
      });

      onMac('a fresh start boots the playlist and leaves that state alone', (
        tester,
      ) async {
        gamesApi.saves[stateKey()] = [1, 2, 3];
        await launch(tester, startFresh: true);

        expect(player.romPath, endsWith('Game.m3u'));
        await tapInMenu(tester, 'Load state');
        expect(player.loadedStates, isEmpty);
        expect(find.text('Could not load state.'), findsOneWidget);

        await launch(tester);
        expect(player.romPath, endsWith('Game (Disc 2).chd'));
      });

      onMac('a state saved from the playlist boots it again, tag removed', (
        tester,
      ) async {
        gamesApi.saves[stateKey()] = [1, 2, 3];
        await launch(tester, startFresh: true);
        player.pendingSaveState = Completer()
          ..complete(Uint8List.fromList([4, 5, 6]));
        await tapInMenu(tester, 'Save state');
        expect(gamesApi.saves[stateKey()], withDiscSetTag([4, 5, 6]));

        gamesApi.stateReads = 0;
        await launch(tester);

        expect(player.romPath, endsWith('Game.m3u'));
        expect(player.loadedStates, [
          [4, 5, 6],
        ]);
        // The state that chose the disc is the one that is loaded.
        expect(gamesApi.stateReads, 1);
      });

      onMac('a playlist state from another device is not loaded into the one '
          'disc', (tester) async {
        gamesApi.saves[stateKey()] = [1, 2, 3];
        await launch(tester);
        expect(player.romPath, endsWith('Game (Disc 2).chd'));
        player.loadedStates.clear();
        gamesApi.saves[stateKey()] = withDiscSetTag([4, 5, 6]);

        await tapInMenu(tester, 'Load state');
        expect(player.loadedStates, isEmpty);

        await launch(tester);
        expect(player.romPath, endsWith('Game.m3u'));
        expect(player.loadedStates, [
          [4, 5, 6],
        ]);
      });
    });

    testWidgets('an older state still loads when Disc 1 booted all along', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        gamesApi.saves[gameStateKey('game1', 'psx')] = [1, 2, 3];
        await openZippedDisc(tester, {
          'Game (Disc 1).chd': List<int>.filled(4096, 1),
          'Game (Disc 2).chd': List<int>.filled(1024, 2),
          'Game.m3u': utf8.encode('Game (Disc 1).chd\nGame (Disc 2).chd\n'),
        }, startFresh: false);

        expect(player.romPath, endsWith('Game.m3u'));
        expect(player.loadedStates, [
          [1, 2, 3],
        ]);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a playlist of .cd1 and .cd2 cue sheets is used', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'Game (Disc 1).cd1': utf8.encode('FILE "Game (Disc 1).bin" BINARY\n'),
          'Game (Disc 1).bin': List<int>.filled(1024, 1),
          'Game (Disc 2).cd2': utf8.encode('FILE "Game (Disc 2).bin" BINARY\n'),
          'Game (Disc 2).bin': List<int>.filled(4096, 2),
          'Game.m3u': utf8.encode('Game (Disc 1).cd1\nGame (Disc 2).cd2\n'),
        });

        expect(player.romPath, endsWith('Game.m3u'));
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    // Each of these would leave the core with a disc it can't open, so the
    // largest disc boots instead, as it did before playlists were read.
    for (final (what, playlist) in [
      ('names a text file', utf8.encode('README.txt\n')),
      ('names itself', utf8.encode('Game.m3u\n')),
      (
        'has a space after a disc name',
        utf8.encode('Game (Disc 1).chd \nGame (Disc 2).chd\n'),
      ),
      (
        'starts with a byte order mark',
        [
          0xEF,
          0xBB,
          0xBF,
          ...utf8.encode('Game (Disc 1).chd\nGame (Disc 2).chd\n'),
        ],
      ),
      (
        'is far too large',
        utf8.encode('Game (Disc 1).chd\nGame (Disc 2).chd\n${'#\n' * 40000}'),
      ),
    ]) {
      testWidgets('a playlist that $what is not used', (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
        try {
          await openZippedDisc(tester, {
            'Game (Disc 1).chd': List<int>.filled(1024, 1),
            // Bigger than any playlist here, as a real disc is.
            'Game (Disc 2).chd': List<int>.filled(256 * 1024, 2),
            'README.txt': utf8.encode('hello'),
            'Game.m3u': playlist,
          });

          expect(find.byType(Texture), findsOneWidget);
          expect(player.romPath, endsWith('Game (Disc 2).chd'));
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }

    testWidgets('a .pbp boots itself when the playlist only names it, so the '
        'core finds the discs inside', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'Game.pbp': List<int>.filled(4096, 1),
          'Game.m3u': utf8.encode('Game.pbp\n'),
        });

        expect(player.romPath, endsWith('Game.pbp'));
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    for (final (what, playlist, fileName) in [
      (
        "isn't UTF-8",
        [0x50, 0x6F, 0x6B, 0xE9, 0x2E, 0x63, 0x68, 0x64, 0x0A],
        'Game.zip',
      ),
      ('names the archive', utf8.encode('Game.zip\n'), 'Game.zip'),
      ('names an archive called .chd', utf8.encode('Game.chd\n'), 'Game.chd'),
    ]) {
      testWidgets('a cached game whose playlist $what still starts', (
        tester,
      ) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
        try {
          final files = {
            'Game (Disc 1).chd': List<int>.filled(1024, 1),
            'Game (Disc 2).chd': List<int>.filled(4096, 2),
            'Game.m3u': playlist,
          };
          await openZippedDisc(tester, files, fileName: fileName);
          expect(player.romPath, endsWith('Game (Disc 2).chd'));
          await tester.pumpWidget(const SizedBox.shrink());
          player.romPath = null;

          await openZippedDisc(tester, files, fileName: fileName);

          expect(find.byType(Texture), findsOneWidget);
          expect(player.romPath, endsWith('Game (Disc 2).chd'));
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }

    testWidgets('a zip with no disc image says so instead of starting', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'GZnkJzlCwmDBOkwvDBGq.pkg': List<int>.filled(4096, 7),
        });

        expect(find.textContaining('PlayStation disc image'), findsOneWidget);
        expect(player.romPath, isNull);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a game that fails to start lets the TV sleep', (
      tester,
    ) async {
      final screensaver = _FakeScreensaverController();
      GetIt.instance.registerSingleton<ScreensaverController>(screensaver);
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openZippedDisc(tester, {
          'GZnkJzlCwmDBOkwvDBGq.pkg': List<int>.filled(4096, 7),
        });
        expect(screensaver.gameActive, [true, false]);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });

  group('Change disc', () {
    // A PlayStation game through the real _prepare() flow, with the native
    // side reporting [discs].
    Future<void> openGame(WidgetTester tester, DiscInfo discs) async {
      player.discs = discs;
      gamesApi.detail = const GameDetail(
        id: 'game1',
        title: 'Final Fantasy VII (USA)',
        system: 'PlayStation',
        core: 'psx',
        fileName: 'Final Fantasy VII (USA).chd',
        sizeBytes: 3,
        bios: [],
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: NativeGamePlayerScreen(
            libraryId: 'lib1',
            gameId: 'game1',
            core: 'psx',
            gameName: 'Final Fantasy VII',
            startFresh: true,
            hardwareRenderingEnabled: false,
            player: player,
          ),
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(Texture), findsOneWidget);
    }

    // The Fire TV remote and a gamepad both arrive as these button events.
    Future<void> press(WidgetTester tester, int button) async {
      player.emitButton(button, true);
      await tester.pumpAndSettle();
    }

    const down = 5;
    const confirm = 0;
    const back = 8;

    testWidgets('a single-disc game has no Change disc row', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openGame(tester, const DiscInfo(count: 1, current: 0));

        player.emitMenuPressed();
        await tester.pumpAndSettle();

        expect(find.text('Resume'), findsOneWidget);
        expect(find.textContaining('Change disc'), findsNothing);
        await press(tester, down);
        expect(_highlightedOverlayRowLabel(tester), 'Press Start');
        // Read once at load, not again for every menu.
        expect(player.diskInfoCount, 1);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('the remote puts Disc 2 in and the game resumes', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openGame(tester, const DiscInfo(count: 2, current: 0));

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        await press(tester, down);
        expect(
          _highlightedOverlayRowLabel(tester),
          'Change disc (Disc 1 of 2)',
        );

        await press(tester, confirm);
        expect(find.text('Change disc'), findsOneWidget);
        expect(find.text('Disc 1'), findsOneWidget);
        expect(find.text('Disc 2'), findsOneWidget);
        expect(_highlightedOverlayRowLabel(tester), 'Disc 1');
        expect(
          find.descendant(
            of: find.ancestor(
              of: find.text('Disc 1'),
              matching: find.byType(Row),
            ),
            matching: find.byIcon(Icons.check),
          ),
          findsOneWidget,
        );

        final resumesBefore = player.resumeCount;
        await press(tester, down);
        await press(tester, confirm);

        expect(player.insertedDiscs, [1]);
        expect(find.text('Disc 2 inserted'), findsOneWidget);
        expect(find.text('Resume'), findsNothing);
        expect(player.resumeCount, greaterThan(resumesBefore));

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        expect(find.text('Change disc (Disc 2 of 2)'), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('Back leaves the disc list for the menu, cursor kept', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openGame(tester, const DiscInfo(count: 2, current: 0));

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        await press(tester, down);
        await press(tester, confirm);
        await press(tester, down);
        await press(tester, back);

        expect(find.text('Final Fantasy VII'), findsOneWidget);
        expect(
          _highlightedOverlayRowLabel(tester),
          'Change disc (Disc 1 of 2)',
        );
        expect(player.insertedDiscs, isEmpty);

        // The disc already in is not swapped for itself.
        await press(tester, confirm);
        await press(tester, confirm);
        expect(player.insertedDiscs, isEmpty);
        expect(
          _highlightedOverlayRowLabel(tester),
          'Change disc (Disc 1 of 2)',
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('the menu shows the disc a loaded state put back, and never '
        'waits for the core to open', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openGame(tester, const DiscInfo(count: 2, current: 0));
        gamesApi.saves[gameStateKey('game1', 'psx')] = [1];
        // The state was made on disc 2.
        player.discs = const DiscInfo(count: 2, current: 1);

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        expect(player.diskInfoCount, 1);
        await tester.tap(find.text('Load state'));
        await tester.pumpAndSettle();
        player.emitMenuPressed();
        await tester.pumpAndSettle();

        expect(find.text('Change disc (Disc 2 of 2)'), findsOneWidget);
        expect(player.diskInfoCount, 2);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('a disc the core refuses says so and keeps playing', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await openGame(tester, const DiscInfo(count: 2, current: 0));
        player.refuseDisc = true;

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        await press(tester, down);
        await press(tester, confirm);
        await press(tester, down);
        await press(tester, confirm);

        expect(find.text('Could not change the disc.'), findsOneWidget);
        expect(find.text('Resume'), findsNothing);
        player.emitMenuPressed();
        await tester.pumpAndSettle();
        expect(find.text('Change disc (Disc 1 of 2)'), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });
  });

  testWidgets('Save & exit keeps the game running when the save fails', (
    tester,
  ) async {
    // macOS bundles its cores, so _prepare() skips the download-manager/ABI
    // path entirely and goes straight from a resolved GamesApi through to
    // _player.load() -- the shortest real route to a live texture. Reset in
    // a finally block rather than addTearDown/tearDown: the binding's
    // "foundation debug var" invariant check runs directly after this test
    // body returns, before any package:test tearDown hook fires.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final observer = _PopCountingObserver();
      final router = GoRouter(
        initialLocation: '/home',
        observers: [observer],
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const Scaffold(body: Text('home')),
          ),
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      await tester.pumpAndSettle();

      router.push('/game');
      await tester.pump();
      // Not pumpAndSettle(): the loading screen's CircularProgressIndicator
      // animates indefinitely, so it never "settles" on its own. _prepare()
      // also does real (temp-dir-backed) file IO, which completes on the
      // real event loop rather than flutter_test's fake clock -- runAsync()
      // lets it actually progress between pumps that pick up the resulting
      // setState calls, and the explicit duration on pump() lets the
      // Cupertino-style route transition (macOS) finish too.
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(NativeGamePlayerScreen), findsOneWidget);

      // Reached a live-texture state through the real _prepare() flow
      // (backed by the fake GamesApi/player above). Now fail the session
      // the way a core crash does.
      expect(find.byType(Texture), findsOneWidget);

      // Open the in-game overlay the way the Menu button does.
      player.emitMenuPressed();
      await tester.pumpAndSettle();

      // Exit sits below the fold in the action list at the test window size.
      await tester.scrollUntilVisible(
        find.text('Exit'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Exit'), findsOneWidget);

      await tester.tap(find.text('Exit'));
      await tester.pumpAndSettle();
      expect(find.text('Keep playing'), findsOneWidget);
      expect(find.text('Save & exit'), findsOneWidget);

      // The fake player's saveState() returns null, i.e. nothing was
      // captured, so the save cannot have landed.
      await tester.tap(find.text('Save & exit'));
      await tester.pumpAndSettle();

      expect(
        observer.pops,
        0,
        reason:
            'a failed save must not exit and discard the progress the '
            'warning is about',
      );
      expect(find.byType(NativeGamePlayerScreen), findsOneWidget);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('Save & exit shows a saving indicator and saves the state once', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const Scaffold(body: Text('home')),
          ),
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      await tester.pumpAndSettle();

      router.push('/game');
      await tester.pump();
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(Texture), findsOneWidget);

      player.emitMenuPressed();
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Exit'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Exit'));
      await tester.pumpAndSettle();

      final pending = Completer<Uint8List?>();
      player.pendingSaveState = pending;
      await tester.tap(find.text('Save & exit'));
      await tester.pump();

      expect(find.text('Saving…'), findsOneWidget);
      expect(find.byType(NativeGamePlayerScreen), findsOneWidget);

      pending.complete(Uint8List.fromList([1, 2, 3]));
      // The indicator's spinner never settles, so pump in steps.
      for (var i = 0; i < 20 && find.text('home').evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }

      expect(find.text('home'), findsOneWidget);
      expect(player.saveStateCount, 1);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('returning from an emulator option keeps and centers its cursor',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      player.options = [
        for (var i = 0; i < 8; i++)
          GameCoreOption(
            id: 'option-$i',
            label: 'Option $i',
            current: 'Default',
            choices: const ['Default', 'Alternate'],
          ),
      ];
      final router = GoRouter(
        initialLocation: '/game',
        routes: [
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(Texture), findsOneWidget);

      player.emitMenuPressed();
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Emulator settings'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Emulator settings'));
      await tester.pumpAndSettle();

      for (var i = 0; i < 6; i++) {
        player.emitButton(5, true);
        await tester.pump();
      }
      expect(_highlightedOverlayRowLabel(tester), startsWith('Option 6:'));

      player.emitButton(0, true);
      await tester.pumpAndSettle();
      expect(find.text('Alternate'), findsOneWidget);

      player.emitButton(8, true);
      await tester.pumpAndSettle();

      expect(_highlightedOverlayRowLabel(tester), startsWith('Option 6:'));
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable).last)
          .position;
      final expected = (6 * 58 - (position.viewportDimension - 58) / 2)
          .clamp(position.minScrollExtent, position.maxScrollExtent)
          .toDouble();
      expect(position.pixels, closeTo(expected, 1));
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets(
    'exiting one game keeps another game\'s options for the same core',
    (tester) async {
      // Reproduces a confirmed on-device report: BurgerTime's lives reverted
      // after merely loading and exiting Spy Hunter, having changed nothing
      // there. Settings used to live under one save id per core, so a write
      // built from the loaded game's options deleted every other game's.
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        final coreId = libretroCoreId('snes')!;
        final legacyId = 'moonfin-native-$coreId';
        final gameId = 'moonfin-native-$coreId-game1-device-1';
        gamesApi.saves[legacyId] = 'other-game-lives=5'.codeUnits;
        // This session's game knows nothing about the other game's option.
        player.currentOptions = const {'this-game-difficulty': 'Hard'};

        final router = GoRouter(
          initialLocation: '/home',
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const Scaffold(body: Text('home')),
            ),
            GoRoute(
              path: '/game',
              builder: (context, state) => NativeGamePlayerScreen(
                libraryId: 'lib1',
                gameId: 'game1',
                core: 'snes',
                startFresh: true,
                player: player,
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        );
        await tester.pumpAndSettle();

        router.push('/game');
        await tester.pump();
        for (
          var i = 0;
          i < 60 && find.byType(Texture).evaluate().isEmpty;
          i++
        ) {
          await tester.runAsync(
            () => Future<void>.delayed(const Duration(milliseconds: 20)),
          );
          await tester.pump(const Duration(milliseconds: 20));
        }
        expect(find.byType(Texture), findsOneWidget);

        player.emitMenuPressed();
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(
          find.text('Exit'),
          200,
          scrollable: find.byType(Scrollable).last,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Exit'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Exit game'));
        await tester.pumpAndSettle();

        expect(
          String.fromCharCodes(gamesApi.saves[legacyId]!),
          'other-game-lives=5',
          reason: 'exiting this game must not touch another game\'s options',
        );
        expect(
          String.fromCharCodes(gamesApi.saves[gameId]!),
          'this-game-difficulty=Hard',
          reason: 'this game\'s settings belong under its own id',
        );
        // A game with no document of its own still starts from what the
        // core-wide document held, so upgrading does not reset anyone.
        expect(player.loadOptions, {'other-game-lives': '5'});
        // The pre-per-device document must not be written to either.
        expect(
          gamesApi.saves.containsKey('moonfin-native-$coreId-game1'),
          isFalse,
          reason: 'writes belong under the per-device id only',
        );
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  testWidgets('a game\'s own settings win over the core-wide ones', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final coreId = libretroCoreId('snes')!;
      gamesApi.saves['moonfin-native-$coreId'] = 'lives=3'.codeUnits;
      gamesApi.saves['moonfin-native-$coreId-game1-device-1'] =
          'lives=5'.codeUnits;

      final router = GoRouter(
        initialLocation: '/game',
        routes: [
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }

      // The core-wide document is a fallback, not a merge: once this game has
      // its own settings, that is what it plays with.
      expect(player.loadOptions, {'lives': '5'});
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('backgrounding the app stops emulating, returning resumes it', (
    tester,
  ) async {
    // The system Home button used to leave the emulation thread running: the
    // native pause hook is wired to SurfaceProducer.Callback, whose
    // setCallback is a no-op for this producer type, so nothing fired.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final router = GoRouter(
        initialLocation: '/game',
        routes: [
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(Texture), findsOneWidget);

      final pausesBefore = player.pauseCount;
      final resumesBefore = player.resumeCount;

      // Transient: a system dialog or the volume panel must not pause.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(player.pauseCount, pausesBefore, reason: 'inactive is transient');

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(player.pauseCount, pausesBefore + 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(player.resumeCount, resumesBefore + 1);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('backgrounding never saves state', (tester) async {
    // A save is destructive, so it stays a deliberate choice; a Home button
    // press is not one.
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    try {
      final router = GoRouter(
        initialLocation: '/game',
        routes: [
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }

      final savesBefore = gamesApi.saves.length;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(gamesApi.saves.length, savesBefore);
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets(
    'a navigationOnly controllersChanged event shows the remote notice once',
    (tester) async {
      // The notice is gated on !usesKeyboardInput && !usesOnScreenControls,
      // which only both read false on Android TV/tvOS. setTvMode(true) under
      // an Android platform override reaches that combination without a live
      // texture: the notice's render condition
      // (`_inputNotice != null && _error == null`) never consults
      // _textureId, and _prepare()'s real disk I/O never advances without
      // tester.runAsync(), so _error stays null for the whole test regardless
      // of platform.
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setTvMode(true);
      expect(usesKeyboardInput, isFalse);
      expect(usesOnScreenControls, isFalse);
      try {
        final router = GoRouter(
          initialLocation: '/game',
          routes: [
            GoRoute(
              path: '/game',
              builder: (context, state) => NativeGamePlayerScreen(
                libraryId: 'lib1',
                gameId: 'game1',
                core: 'snes',
                startFresh: true,
                player: player,
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        );
        await tester.pump();

        player.emitControllersChanged(0, navigationOnly: true);
        await tester.pump();

        expect(find.textContaining('playing with the remote'), findsOneWidget);

        // Still up at two seconds, gone after its own three-second timer.
        await tester.pump(const Duration(seconds: 2));
        expect(find.textContaining('playing with the remote'), findsOneWidget);
        await tester.pump(const Duration(seconds: 2));
        expect(find.textContaining('playing with the remote'), findsNothing);

        // A second navigationOnly event (e.g. the remote's Bluetooth link
        // napping and waking) must not re-show the notice for this session.
        player.emitControllersChanged(1, navigationOnly: false);
        await tester.pump();
        player.emitControllersChanged(0, navigationOnly: true);
        await tester.pump();

        expect(find.textContaining('playing with the remote'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  testWidgets(
    'the remote notice and a core message can be visible at the same time',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setTvMode(true);
      try {
        final router = GoRouter(
          initialLocation: '/game',
          routes: [
            GoRoute(
              path: '/game',
              builder: (context, state) => NativeGamePlayerScreen(
                libraryId: 'lib1',
                gameId: 'game1',
                core: 'snes',
                startFresh: true,
                player: player,
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        );
        await tester.pump();

        player.emitControllersChanged(0, navigationOnly: true);
        player.emitCoreMessage('SET_ROTATION rot=1');
        await tester.pump();

        expect(find.textContaining('playing with the remote'), findsOneWidget);
        expect(find.text('SET_ROTATION rot=1'), findsOneWidget);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  testWidgets(
    'a navigationOnly event shows no remote notice on a platform with '
    'on-screen controls',
    (tester) async {
      // Regression guard: Android phones ship the same native code as
      // Android TV and can report navigationOnly too, but usesOnScreenControls
      // already explains how to play there, so the notice must stay gated
      // off. setTvMode(false) is the default, but set it explicitly since
      // this is the case the gate exists for.
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setTvMode(false);
      expect(usesOnScreenControls, isTrue);
      try {
        final router = GoRouter(
          initialLocation: '/game',
          routes: [
            GoRoute(
              path: '/game',
              builder: (context, state) => NativeGamePlayerScreen(
                libraryId: 'lib1',
                gameId: 'game1',
                core: 'snes',
                startFresh: true,
                player: player,
              ),
            ),
          ],
        );

        await tester.pumpWidget(
          MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        );
        await tester.pump();

        player.emitControllersChanged(0, navigationOnly: true);
        await tester.pump();

        expect(find.textContaining('playing with the remote'), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    },
  );

  testWidgets('a press while confirming the controller-mapping exit drives the '
      'confirmation instead of vanishing into the unmounted mapping screen', (
    tester,
  ) async {
    // The Player 1-vacant confirmation only exists on Android:
    // _requestControllerMappingClose gates it behind PlatformDetection
    // .isAndroid and reads live device state through AndroidGamepadChannel.
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    const gamepadChannel = MethodChannel('org.moonfin.androidtv/gamepad');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(gamepadChannel, (call) async {
          if (call.method == 'getNativeGamepadDevices') {
            // One connected pad, but not on port 0: nothing satisfies
            // hasConnectedPlayerOneInput, so closing the mapping screen must
            // ask for confirmation instead of leaving silently.
            return [
              {'id': 'pad-1', 'name': 'Pad', 'supported': false},
            ];
          }
          return null;
        });
    try {
      final coreId = libretroCoreId('snes')!;
      final coresDir = await coresDirectory();
      final coreFile = File('${coresDir.path}/${coreFileName(coreId)}');
      // Real filesystem work has to leave the fake-async zone: its
      // completion is delivered by the real event loop, which the zone
      // never runs, so awaiting it here directly hangs for ever.
      await tester.runAsync(() async {
        await coreFile.parent.create(recursive: true);
        await coreFile.writeAsBytes([0]);
      });

      final router = GoRouter(
        initialLocation: '/game',
        routes: [
          GoRoute(
            path: '/game',
            builder: (context, state) => NativeGamePlayerScreen(
              libraryId: 'lib1',
              gameId: 'game1',
              core: 'snes',
              startFresh: true,
              player: player,
            ),
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      for (var i = 0; i < 60 && find.byType(Texture).evaluate().isEmpty; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(find.byType(Texture), findsOneWidget);

      player.emitMenuPressed();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      for (var i = 0; i < 7; i++) {
        player.emitButton(5, true);
        await tester.pump();
      }
      player.emitButton(0, true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // RetroPad index 8 (B / cancel) at the mapping list's top level asks
      // to close, which kicks off the async Player 1 check.
      player.emitButton(8, true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Keep editing'), findsOneWidget);
      expect(find.text('Leave with Player 1 vacant'), findsOneWidget);

      // The regression under test: the mapping screen is unmounted while
      // confirming (see _buildOverlayBody), so routing these presses to it
      // would reach a null currentState and do nothing. They must instead
      // fall through to _nav and drive the confirmation's own rows.
      player.emitButton(5, true); // down: Keep editing -> Leave with...
      await tester.pump();
      player.emitButton(0, true); // confirm the highlighted row
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();

      expect(
        find.text('Leave with Player 1 vacant'),
        findsNothing,
        reason: 'confirming must resolve the dialog, not leave it stranded',
      );
      expect(
        tester.widget<Text>(find.text('Controller mapping')).style?.color,
        Colors.black,
      );
      final position = tester
          .state<ScrollableState>(find.byType(Scrollable).last)
          .position;
      final expected = (7 * 58 - (position.viewportDimension - 58) / 2)
          .clamp(position.minScrollExtent, position.maxScrollExtent)
          .toDouble();
      expect(position.pixels, closeTo(expected, 1));
      expect(
        find.byType(Texture),
        findsOneWidget,
        reason: 'leaving the mapping screen must not end the session',
      );
    } finally {
      debugDefaultTargetPlatformOverride = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(gamepadChannel, null);
    }
  });
}
