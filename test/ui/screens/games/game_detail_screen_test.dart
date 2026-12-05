import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/retro_artwork/retro_artwork_activity_gate.dart';
import 'package:moonfin/data/services/retro_artwork/retro_artwork_cache.dart';
import 'package:moonfin/data/services/retro_artwork/retro_artwork_data_source.dart';
import 'package:moonfin/data/services/retro_artwork/retro_artwork_transport.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/games/game_detail_screen.dart';
import 'package:moonfin/ui/widgets/focus/focusable_button.dart';
import 'package:moonfin/ui/widgets/game/retro_artwork_image.dart';
import 'package:moonfin/util/game_cores.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _playerButton = ValueKey('gameDetailPlayer');

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _MockGamesApi extends Mock implements GamesApi {}

/// Fully controllable [RetroArtworkDataSource] fake. [notifyChanged] lets a
/// test simulate an async artwork update completing while the widget tree is
/// otherwise idle, without a real network round trip.
class _FakeArtworkDataSource implements RetroArtworkDataSource {
  @override
  bool reportsDimensions = false;

  final Map<String, RetroArtworkImageReference> _images =
      <String, RetroArtworkImageReference>{};
  final Set<RetroArtworkSnapshotListener> _listeners =
      <RetroArtworkSnapshotListener>{};
  RetroArtworkSystemSnapshot? _snapshot;

  void seedImage(String gameId, RetroArtworkSource source) {
    _images[gameId] = RetroArtworkImageReference.manifest(source);
  }

  void notifyChanged() {
    for (final listener
        in List<RetroArtworkSnapshotListener>.of(_listeners)) {
      listener();
    }
  }

  @override
  RetroArtworkProtocol get protocol => RetroArtworkProtocol.manifest;

  @override
  RetroArtworkSystemSnapshot? get snapshot => _snapshot;

  @override
  void addSnapshotListener(RetroArtworkSnapshotListener listener) =>
      _listeners.add(listener);

  @override
  void removeSnapshotListener(RetroArtworkSnapshotListener listener) =>
      _listeners.remove(listener);

  @override
  Future<RetroArtworkSystemSnapshot> refreshSystem({
    required String libraryId,
    required String systemId,
  }) async {
    return _snapshot ??= RetroArtworkSystemSnapshot(
      libraryId: libraryId,
      systemId: systemId,
      generation: 'gen-1',
    );
  }

  @override
  RetroArtworkImageReference? imageFor(
    String gameId, {
    String role = 'boxart',
  }) => _images[gameId];

  @override
  Future<void> submitActiveBandPriority(
    Iterable<String> orderedGameIds, {
    Iterable<String> roles = const <String>['boxart'],
    int? planGeneration,
  }) async {}

  @override
  void reportImageFailure(
    String gameId, {
    String role = 'boxart',
    int? statusCode,
  }) {}

  @override
  void reportImageLoaded(String gameId, {String role = 'boxart'}) {}

  @override
  void onRouteCovered() {}

  @override
  void onRouteReentered() {}

  @override
  void onAppResumed() {}

  @override
  void dispose() {}
}

/// A transport whose HTTP layer is entirely in-memory, so this widget test
/// never touches the network.
class _FakeArtworkHttpClient implements RetroArtworkHttpClient {
  @override
  Future<Uint8List> getBytes(
    Uri uri, {
    required RetroArtworkCancellationSignal cancellation,
  }) async => Uint8List(0);

  @override
  void close() {}
}

/// Registers a [PreferenceStore] with [installedCores] recorded as
/// downloaded, so [nativeCoreReachable] reports true for any core mapped to
/// one of them.
Future<void> _registerInstalledCores(List<String> installedCores) async {
  SharedPreferences.setMockInitialValues(const {});
  final store = PreferenceStore();
  await store.init();
  await store.setStringList(installedCoresPreferenceKey, installedCores);
  GetIt.instance.registerSingleton<PreferenceStore>(store);
  GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
}

/// Builds a [GameDetail] fixture for these tests. Named defaults mirror
/// [GameDetail]'s own constructor defaults (null/const[]/false) for every
/// optional field EXCEPT the always-required identity fields, which default
/// to this file's common "BurgerTime" fixture purely for brevity.
///
/// Deliberately does NOT default `recommendedCore`/`availableCores` to
/// non-null values: several tests below rely on the server *omitting* those
/// fields (e.g. the "predates backend overrides" regression guard), and a
/// convenience default here would silently paper over exactly the kind of
/// default-value gap this builder replaced 7+ near-identical literals to
/// stop hiding (see Task B1).
GameDetail _gameDetail({
  String id = 'game',
  String title = 'BurgerTime',
  String system = 'MAME',
  String core = 'arcade',
  String fileName = 'btime2.zip',
  int sizeBytes = 1,
  List<GameBios> bios = const [],
  String? recommendedCore,
  List<String> availableCores = const [],
  bool? supportsCoreOverrides,
  bool supportsBackendOverrides = false,
  String? userCoreOverride,
  String? userBackendOverride,
  String? coreCompatibilityReason,
  GameStreamOffer? stream,
}) => GameDetail(
  id: id,
  title: title,
  system: system,
  core: core,
  fileName: fileName,
  sizeBytes: sizeBytes,
  bios: bios,
  recommendedCore: recommendedCore,
  availableCores: availableCores,
  supportsCoreOverrides: supportsCoreOverrides,
  supportsBackendOverrides: supportsBackendOverrides,
  userCoreOverride: userCoreOverride,
  userBackendOverride: userBackendOverride,
  coreCompatibilityReason: coreCompatibilityReason,
  stream: stream,
);

/// Stubs `setGameBackendOverride` to succeed with the detail already
/// carrying the EmulatorJS backend override, matching what picking a
/// non-native row commits server-side. Several picker tests below share this
/// exact response shape.
void _stubBackendOverrideToEmulatorJs(_MockGamesApi gamesApi) {
  when(
    () => gamesApi.setGameBackendOverride(
      'library',
      'game',
      backend: 'emulatorjs',
    ),
  ).thenAnswer(
    (_) async => _gameDetail(
      system: 'Arcade',
      recommendedCore: 'arcade',
      availableCores: const ['arcade', 'mame'],
      userBackendOverride: 'emulatorjs',
    ),
  );
}

/// Stubs `setGameCoreOverride` to succeed with the detail carrying both the
/// MAME core override and the EmulatorJS backend override set by
/// [_stubBackendOverrideToEmulatorJs], matching the "picking MAME forces
/// EmulatorJS" flow used by several picker tests.
void _stubCoreOverrideToMame(_MockGamesApi gamesApi) {
  when(
    () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
  ).thenAnswer(
    (_) async => _gameDetail(
      system: 'Arcade',
      core: 'mame',
      recommendedCore: 'arcade',
      userCoreOverride: 'mame',
      userBackendOverride: 'emulatorjs',
      availableCores: const ['arcade', 'mame'],
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockMediaServerClient client;
  late _MockGamesApi gamesApi;

  setUp(() async {
    await GetIt.instance.reset();
    client = _MockMediaServerClient();
    gamesApi = _MockGamesApi();

    when(() => client.gamesApi).thenReturn(gamesApi);
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        recommendedCore: 'arcade',
        availableCores: const ['arcade', 'mame'],
      ),
    );
    when(() => gamesApi.getSave(any())).thenAnswer((_) async => null);
    when(
      () => gamesApi.getGames(any(), system: any(named: 'system')),
    ).thenAnswer((_) async => const []);
    when(
      () => gamesApi.thumbUrl(
        libraryId: any(named: 'libraryId'),
        gameId: any(named: 'gameId'),
        kind: any(named: 'kind'),
      ),
    ).thenReturn('https://example.invalid/game-art');

    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  Future<void> pumpDetailScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const GameDetailScreen(libraryId: 'library', gameId: 'game'),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> openPlayerPicker(WidgetTester tester) async {
    await tester.ensureVisible(find.byKey(_playerButton));
    await tester.tap(find.byKey(_playerButton));
    await tester.pumpAndSettle();
  }

  testWidgets('the headline drops No-Intro tags and the region moves to the facts', (
    tester,
  ) async {
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => const GameDetail(
        id: 'game',
        title: 'Super Mario World (USA)',
        system: 'SNES',
        core: 'snes',
        fileName: 'Super Mario World (USA).sfc',
        sizeBytes: 524288,
        bios: [],
        region: 'USA',
        year: 1990,
        genre: 'Platform',
        players: 2,
      ),
    );

    await pumpDetailScreen(tester);

    expect(find.text('Super Mario World'), findsOneWidget);
    expect(find.text('1990 · Platform · 2 players'), findsOneWidget);
    expect(find.text('USA'), findsOneWidget);
    expect(find.text('512 KB'), findsOneWidget);
    expect(find.text('Super Mario World (USA).sfc'), findsOneWidget);
    expect(find.text('No save on this server yet'), findsOneWidget);
  });

  testWidgets('related art stays on the detail screen legacy adapter', (
    tester,
  ) async {
    await _registerInstalledCores(const []);
    when(() => gamesApi.getGames('library', system: 'MAME')).thenAnswer(
      (_) async => const [
        GameSummary(
          id: 'related',
          title: 'Tapper',
          system: 'MAME',
          core: 'arcade',
          fileName: 'tapper.zip',
        ),
      ],
    );

    await pumpDetailScreen(tester);
    await tester.pump();

    expect(find.text('More in MAME'), findsOneWidget);
    verify(
      () => gamesApi.thumbUrl(
        libraryId: 'library',
        gameId: 'related',
        kind: 'boxart',
      ),
    ).called(greaterThan(0));
  });

  testWidgets('opening a game focuses the primary action once it loads', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1280, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpDetailScreen(tester);

    final playButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Play'),
    );
    expect(playButton.focusNode?.hasFocus, isTrue);
  });

  testWidgets('launch stays disabled until the save check completes', (
    tester,
  ) async {
    final save = Completer<List<int>?>();
    when(() => gamesApi.getSave(any())).thenAnswer((_) => save.future);
    await _registerInstalledCores(const []);

    await pumpDetailScreen(tester);

    final checkingButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Checking for save…'),
    );
    expect(checkingButton.onPressed, isNull);
    expect(find.text('Play'), findsNothing);

    save.complete([1, 2, 3]);
    await tester.pump();
    await tester.pump();

    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('a failed save check offers a retry before launch', (
    tester,
  ) async {
    var calls = 0;
    when(() => gamesApi.getSave(any())).thenAnswer((_) async {
      calls++;
      if (calls == 1) throw StateError('offline');
      return null;
    });
    await _registerInstalledCores(const []);

    await pumpDetailScreen(tester);

    expect(find.text('Retry save check'), findsOneWidget);
    expect(find.text('Play'), findsNothing);

    await tester.tap(find.text('Retry save check'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Play'), findsOneWidget);
  });

  testWidgets(
    'Android native games expose a clear persisted rendering switch',
    (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      tester.view.physicalSize = const Size(1600, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await _registerInstalledCores(['mupen64plus_next']);
      when(() => gamesApi.getGame('library', 'game')).thenAnswer(
        (_) async => _gameDetail(
          system: 'Nintendo 64',
          core: 'n64',
          recommendedCore: 'n64',
          availableCores: const ['n64'],
        ),
      );

      await pumpDetailScreen(tester);

      expect(find.text('Hardware rendering'), findsOneWidget);
      expect(find.text('ON'), findsOneWidget);
      final labelBounds = tester.getRect(find.text('Hardware rendering'));
      final switchBounds = tester.getRect(find.byType(Switch));
      expect(switchBounds.left - labelBounds.right, lessThanOrEqualTo(12));
      expect(
        find.text(
          'EXPERIMENTAL · OFF disables the EGL hardware path. Hardware-only cores may not start.',
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('ON'));
      await tester.pump();

      expect(find.text('OFF'), findsOneWidget);
      expect(
        GetIt.instance<UserPreferences>().get(
          UserPreferences.useHardwareRendering,
        ),
        isFalse,
      );
      debugDefaultTargetPlatformOverride = null;
    },
  );

  testWidgets('a RomM game that streams offers RomM in the player picker', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _registerInstalledCores(const []);
    final psx = _gameDetail(
      title: 'Vagrant Story',
      system: 'PlayStation',
      core: 'psx',
      fileName: 'Vagrant Story.chd',
      supportsBackendOverrides: true,
      stream: const GameStreamOffer(label: 'DuckStation'),
    );
    when(() => gamesApi.getGame('library', 'game')).thenAnswer((_) async => psx);
    when(
      () => gamesApi.setGameBackendOverride('library', 'game', backend: 'stream'),
    ).thenAnswer(
      (_) async => _gameDetail(
        title: 'Vagrant Story',
        system: 'PlayStation',
        core: 'psx',
        supportsBackendOverrides: true,
        userBackendOverride: 'stream',
        stream: const GameStreamOffer(label: 'DuckStation'),
      ),
    );

    await pumpDetailScreen(tester);
    await openPlayerPicker(tester);

    final dialog = find.byType(AlertDialog);
    expect(
      find.descendant(of: dialog, matching: find.text('Stream from RomM')),
      findsOneWidget,
    );
    await tester.tap(
      find.descendant(of: dialog, matching: find.text('DuckStation')),
    );
    await tester.pumpAndSettle();

    verify(
      () => gamesApi.setGameBackendOverride('library', 'game', backend: 'stream'),
    ).called(1);
    verifyNever(
      () => gamesApi.setGameCoreOverride(any(), any(), core: any(named: 'core')),
    );
    // The player button says it streams rather than naming EmulatorJS.
    final player = find.byKey(const ValueKey('gameDetailPlayer'));
    expect(
      find.descendant(of: player, matching: find.text('Streaming')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: player, matching: find.text('EmulatorJS')),
      findsNothing,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a stream-only game defaults to streaming, not EmulatorJS', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _registerInstalledCores(const []);
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        title: 'Tears of the Kingdom',
        system: 'Switch',
        core: '',
        fileName: 'zelda.nsp',
        supportsBackendOverrides: true,
        stream: const GameStreamOffer(label: 'Eden'),
      ),
    );

    await pumpDetailScreen(tester);

    // There is no native core and EmulatorJS has none for Switch, so the only
    // player is the RomM stream.
    expect(find.text('Streaming'), findsOneWidget);
    expect(find.text('Eden'), findsOneWidget);
    expect(find.text('EmulatorJS'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a stream with progress in RomM offers Continue, not a fresh start',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _registerInstalledCores(const []);
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        title: 'Vagrant Story',
        system: 'PlayStation',
        core: 'psx',
        fileName: 'Vagrant Story.chd',
        supportsBackendOverrides: true,
        userBackendOverride: 'stream',
        stream: const GameStreamOffer(label: 'DuckStation', hasSave: true),
      ),
    );

    await pumpDetailScreen(tester);
    await tester.pumpAndSettle();

    // The stream's saves live in RomM, so the page must not ask the plugin's
    // save store (this game has no core to key one with).
    verifyNever(() => gamesApi.getSave(any()));
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Save found. Continue picks up from it.'), findsOneWidget);
    expect(find.text('Start fresh'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a stream with no progress in RomM offers a plain Play', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _registerInstalledCores(const []);
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        title: 'Vagrant Story',
        system: 'PlayStation',
        core: 'psx',
        fileName: 'Vagrant Story.chd',
        supportsBackendOverrides: true,
        userBackendOverride: 'stream',
        stream: const GameStreamOffer(label: 'DuckStation'),
      ),
    );

    await pumpDetailScreen(tester);
    await tester.pumpAndSettle();

    expect(find.text('Play'), findsOneWidget);
    expect(find.text('Continue'), findsNothing);
    expect(find.text('Start fresh'), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a RomM link from before streaming asks to link again', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    tester.view.physicalSize = const Size(1600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _registerInstalledCores(const []);
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        system: 'PlayStation',
        core: 'psx',
        supportsBackendOverrides: true,
        stream: const GameStreamOffer(needsRelink: true),
      ),
    );

    await pumpDetailScreen(tester);
    await openPlayerPicker(tester);

    expect(find.text('Link RomM to stream this game'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Down from the app bar focuses the primary play action', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(1280, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await pumpDetailScreen(tester);

    // The screen now opens with the primary action focused, so clear that
    // first to reach the app bar the way traversal from nothing used to.
    expect(find.byType(BackButton), findsOneWidget);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(
      FocusManager.instance.primaryFocus!.context!
          .findAncestorWidgetOfExactType<BackButton>(),
      isNotNull,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    final playButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Play'),
    );
    expect(playButton.focusNode, isNotNull);
    expect(playButton.focusNode!.hasFocus, isTrue);
  });

  testWidgets('on TV the d-pad moves from Play to the player and opens the picker', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    tester.view.physicalSize = const Size(960, 540);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpDetailScreen(tester);
    await tester.pumpAndSettle();
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'gameDetailPrimaryAction',
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(
      FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<FocusableButton>()
          ?.key,
      _playerButton,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text('Choose player'), findsOneWidget);
  });

  testWidgets('selecting a core stores the override and updates the detail', (
    tester,
  ) async {
    // No PreferenceStore is registered, so neither 'arcade' nor 'mame' is a
    // reachable native core here — both rows land on EmulatorJS, matching
    // the picker's "only genuinely reachable outcomes" rule.
    _stubBackendOverrideToEmulatorJs(gamesApi);
    _stubCoreOverrideToMame(gamesApi);

    await pumpDetailScreen(tester);

    await openPlayerPicker(tester);
    expect(find.text('Choose player'), findsOneWidget);
    final mameOption = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('MAME'),
    );
    expect(mameOption, findsOneWidget);

    await tester.tap(mameOption);
    await tester.pump();

    // Picking the MAME row must force both the backend and the core.
    verify(
      () => gamesApi.setGameBackendOverride(
        'library',
        'game',
        backend: 'emulatorjs',
      ),
    ).called(1);
    verify(
      () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
    ).called(1);
    expect(find.text('MAME'), findsAtLeastNWidgets(1));
  });

  testWidgets('keeps the detail current when core update fails after backend', (
    tester,
  ) async {
    _stubBackendOverrideToEmulatorJs(gamesApi);
    when(
      () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
    ).thenThrow(StateError('core update failed'));

    await pumpDetailScreen(tester);
    await openPlayerPicker(tester);
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('MAME'),
      ),
    );
    await tester.pump();

    expect(find.text('EmulatorJS'), findsOneWidget);
    expect(find.textContaining('Could not change player'), findsOneWidget);
  });

  testWidgets(
    "selecting a core from the phone layout's player card stores the override",
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      _stubBackendOverrideToEmulatorJs(gamesApi);
      _stubCoreOverrideToMame(gamesApi);

      await pumpDetailScreen(tester);

      expect(find.text('Change'), findsOneWidget);
      await openPlayerPicker(tester);

      expect(find.text('Choose player'), findsOneWidget);
      final mameOption = find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('MAME'),
      );
      expect(mameOption, findsOneWidget);

      await tester.tap(mameOption);
      await tester.pump();

      verify(
        () => gamesApi.setGameBackendOverride(
          'library',
          'game',
          backend: 'emulatorjs',
        ),
      ).called(1);
      verify(
        () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
      ).called(1);
      expect(find.text('MAME'), findsAtLeastNWidgets(1));
    },
  );

  testWidgets('core picker shows the server coreCompatibilityReason when present', (
    tester,
  ) async {
    when(() => gamesApi.getGame('library', 'game')).thenAnswer(
      (_) async => _gameDetail(
        recommendedCore: 'arcade',
        availableCores: const ['arcade', 'mame'],
        coreCompatibilityReason:
            'Validated against both installed FBNeo and MAME DATs; FBNeo is preferred.',
      ),
    );

    await pumpDetailScreen(tester);

    await openPlayerPicker(tester);

    expect(find.text('Choose player'), findsOneWidget);
    expect(
      find.text(
        'Validated against both installed FBNeo and MAME DATs; FBNeo is preferred.',
      ),
      findsOneWidget,
    );
  });

  group('generic (player, core) row generation', () {
    testWidgets('1943 (arcade): native FBNeo installed produces three distinct, '
        'unambiguous rows', (tester) async {
      await _registerInstalledCores(['fbneo']);

      when(() => gamesApi.getGame('library', 'game')).thenAnswer(
        (_) async => _gameDetail(
          title: '1943',
          fileName: '1943.zip',
          recommendedCore: 'mame',
          availableCores: const ['mame'],
        ),
      );
      when(
        () => gamesApi.setGameBackendOverride(
          'library',
          'game',
          backend: 'emulatorjs',
        ),
      ).thenAnswer(
        (_) async => _gameDetail(
          title: '1943',
          core: 'mame',
          recommendedCore: 'mame',
          userCoreOverride: 'mame',
          userBackendOverride: 'emulatorjs',
          availableCores: const ['mame'],
          fileName: '1943.zip',
        ),
      );
      when(
        () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
      ).thenAnswer(
        (_) async => _gameDetail(
          title: '1943',
          core: 'mame',
          recommendedCore: 'mame',
          userCoreOverride: 'mame',
          userBackendOverride: 'emulatorjs',
          availableCores: const ['mame'],
          fileName: '1943.zip',
        ),
      );

      await pumpDetailScreen(tester);

      await openPlayerPicker(tester);

      final dialog = find.byType(AlertDialog);
      expect(dialog, findsOneWidget);

      // Exactly three rows: Native/FBNeo, EmulatorJS/MAME, EmulatorJS/FBNeo.
      expect(
        find.descendant(of: dialog, matching: find.text('Native core')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: dialog,
          matching: find.text('EmulatorJS (WebView)'),
        ),
        findsNWidgets(2),
      );

      // Not validated against FBNeo (only MAME is in availableCores).
      expect(
        find.descendant(
          of: dialog,
          matching: find.text(
            'This archive is not validated for FBNeo and may not launch correctly.',
          ),
        ),
        findsNWidgets(2),
      );

      // MAME has no native mapping, so its recommendation lands on
      // EmulatorJS only.
      expect(
        find.descendant(of: dialog, matching: find.text('MAME (Recommended)')),
        findsOneWidget,
      );

      // Native FBNeo is the current effective outcome.
      expect(
        find.descendant(
          of: dialog,
          matching: find.byIcon(Icons.radio_button_checked),
        ),
        findsOneWidget,
      );

      // Selecting the MAME row must set backend to EmulatorJS explicitly.
      await tester.tap(
        find.descendant(of: dialog, matching: find.text('MAME (Recommended)')),
      );
      await tester.pump();

      verify(
        () => gamesApi.setGameBackendOverride(
          'library',
          'game',
          backend: 'emulatorjs',
        ),
      ).called(1);
      verify(
        () => gamesApi.setGameCoreOverride('library', 'game', core: 'mame'),
      ).called(1);
    });

    testWidgets(
      'Joust (MAME-only arcade game): FBNeo installed but not validated '
      'still produces a native FBNeo row and shows the picker',
      (tester) async {
        // MAME is the only core the server validated for this game.
        await _registerInstalledCores(['fbneo']);

        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async => _gameDetail(
            title: 'Joust',
            core: 'mame',
            fileName: 'joustr.zip',
            recommendedCore: 'mame',
            availableCores: const ['mame'],
          ),
        );

        await pumpDetailScreen(tester);

        expect(find.text('Choose player'), findsNothing);
        await openPlayerPicker(tester);

        final dialog = find.byType(AlertDialog);
        expect(dialog, findsOneWidget);

        // Three rows: Native/FBNeo, EmulatorJS/MAME, EmulatorJS/FBNeo.
        expect(
          find.descendant(of: dialog, matching: find.text('Native core')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('EmulatorJS (WebView)'),
          ),
          findsNWidgets(2),
        );

        // Only MAME was validated, so both FBNeo rows carry the warning and
        // neither is tagged Recommended.
        expect(
          find.descendant(
            of: dialog,
            matching: find.text(
              'This archive is not validated for FBNeo and may not launch correctly.',
            ),
          ),
          findsNWidgets(2),
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('FBNeo (Recommended)'),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('MAME (Recommended)'),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Atari 2600: backend support produces native and EmulatorJS rows '
      'without writing an arcade core override',
      (tester) async {
        await _registerInstalledCores(['stella']);

        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async => _gameDetail(
            title: 'Adventure',
            system: 'Atari 2600',
            core: 'atari2600',
            fileName: 'adventure.a26',
            supportsBackendOverrides: true,
          ),
        );
        when(
          () => gamesApi.setGameBackendOverride(
            'library',
            'game',
            backend: 'emulatorjs',
          ),
        ).thenAnswer(
          (_) async => _gameDetail(
            title: 'Adventure',
            system: 'Atari 2600',
            core: 'atari2600',
            fileName: 'adventure.a26',
            userBackendOverride: 'emulatorjs',
            supportsBackendOverrides: true,
          ),
        );

        await pumpDetailScreen(tester);

        await openPlayerPicker(tester);

        final dialog = find.byType(AlertDialog);
        expect(dialog, findsOneWidget);

        // Exactly two rows: one native, one EmulatorJS.
        expect(
          find.descendant(of: dialog, matching: find.text('Native core')),
          findsOneWidget,
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('EmulatorJS (WebView)'),
          ),
          findsOneWidget,
        );

        // availableCores is empty, so neither row carries a warning.
        expect(find.textContaining('not validated'), findsNothing);

        // Stella is mapped and installed, so native is Recommended. No
        // friendly display name for 'atari2600', so the subtitle is the raw
        // core id.
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('atari2600 (Recommended)'),
          ),
          findsOneWidget,
        );
        expect(
          find.descendant(of: dialog, matching: find.text('atari2600')),
          findsOneWidget,
        );

        // Exactly one row is selected overall.
        expect(
          find.descendant(
            of: dialog,
            matching: find.byIcon(Icons.radio_button_checked),
          ),
          findsOneWidget,
        );

        await tester.tap(
          find.descendant(
            of: dialog,
            matching: find.text('EmulatorJS (WebView)'),
          ),
        );
        await tester.pump();

        verify(
          () => gamesApi.setGameBackendOverride(
            'library',
            'game',
            backend: 'emulatorjs',
          ),
        ).called(1);
        verifyNever(
          () => gamesApi.setGameCoreOverride(
            any(),
            any(),
            core: any(named: 'core'),
          ),
        );
      },
    );

    testWidgets(
      'EmulatorJS row is offered when the server predates backend overrides '
      '(non-arcade, availableCores only)',
      (tester) async {
        // Regression guard: supportsBackendOverrides defaults to false with
        // no fallback (unlike supportsCoreOverrides, which falls back to
        // availableCores.isNotEmpty). A legacy server that has not rolled
        // out backendOverrideSupported must still surface the EmulatorJS
        // row wherever the core-override channel is usable.
        await _registerInstalledCores(['stella']);

        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async => _gameDetail(
            title: 'Adventure',
            system: 'Atari 2600',
            core: 'atari2600',
            fileName: 'adventure.a26',
            availableCores: const ['atari2600'],
            // supportsBackendOverrides intentionally omitted (defaults to
            // false, same as GameDetail's own constructor default) to
            // simulate a server that predates backendOverrideSupported.
          ),
        );

        await pumpDetailScreen(tester);

        await openPlayerPicker(tester);

        final dialog = find.byType(AlertDialog);
        expect(dialog, findsOneWidget);

        expect(
          find.descendant(
            of: dialog,
            matching: find.text('EmulatorJS (WebView)'),
          ),
          findsOneWidget,
          reason: 'a legacy server must not hide the browser backend',
        );
      },
    );

    testWidgets(
      'legacy game details do not expose unsupported core override actions',
      (tester) async {
        await _registerInstalledCores(['fbneo']);
        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async =>
              _gameDetail(title: 'Legacy arcade game', fileName: 'legacy.zip'),
        );

        await pumpDetailScreen(tester);

        expect(find.byKey(_playerButton), findsNothing);
        expect(find.text('Choose player'), findsNothing);
        verifyNever(
          () => gamesApi.setGameBackendOverride(
            any(),
            any(),
            backend: any(named: 'backend'),
          ),
        );
        verifyNever(
          () => gamesApi.setGameCoreOverride(
            any(),
            any(),
            core: any(named: 'core'),
          ),
        );
      },
    );

    testWidgets(
      'without EmulatorJS (tvOS/Linux-like), a single reachable option keeps '
      'the picker hidden',
      (tester) async {
        // Reset before the test body returns rather than via tearDown():
        // TestWidgetsFlutterBinding asserts debug variables are back to
        // default before any tearDown callback runs.
        debugDefaultTargetPlatformOverride = TargetPlatform.linux;
        await _registerInstalledCores(['fbneo']);

        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async => _gameDetail(
            title: '1943',
            fileName: '1943.zip',
            recommendedCore: 'mame',
            availableCores: const ['mame'],
          ),
        );

        await pumpDetailScreen(tester);

        // Only FBNeo is natively reachable, so the picker button is hidden.
        expect(find.byKey(_playerButton), findsNothing);
        expect(find.text('Choose player'), findsNothing);

        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'without EmulatorJS (tvOS/Linux-like), the picker still appears with '
      'multiple reachable native options and renders only native rows',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.linux;
        // Synthetic: two unrelated cores both installed, to exercise the
        // "more than one native row" path with no WebView backend.
        await _registerInstalledCores(['fceumm', 'snes9x']);

        when(() => gamesApi.getGame('library', 'game')).thenAnswer(
          (_) async => _gameDetail(
            title: 'Test Game',
            system: 'NES',
            core: 'nes',
            fileName: 'test.nes',
            recommendedCore: 'snes',
            availableCores: const ['nes', 'snes'],
          ),
        );

        await pumpDetailScreen(tester);

        await openPlayerPicker(tester);

        final dialog = find.byType(AlertDialog);
        expect(dialog, findsOneWidget, reason: 'more than one reachable row');

        // Both reachable rows are native; no EmulatorJS row at all since
        // emulatorJsAvailable is false on this platform.
        expect(
          find.descendant(of: dialog, matching: find.text('Native core')),
          findsNWidgets(2),
        );
        expect(
          find.descendant(
            of: dialog,
            matching: find.text('EmulatorJS (WebView)'),
          ),
          findsNothing,
        );

        debugDefaultTargetPlatformOverride = null;
      },
    );
  });

  testWidgets('artwork completing while idle still repaints the poster', (
    tester,
  ) async {
    final fakeDataSource = _FakeArtworkDataSource();
    final fakeTransport = RetroArtworkTransport(
      httpClient: _FakeArtworkHttpClient(),
      cache: RetroArtworkByteLruCache(),
      activityGate: RetroArtworkActivityGate(),
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: GameDetailScreen(
          libraryId: 'library',
          gameId: 'game',
          debugArtworkDataSource: fakeDataSource,
          debugArtworkTransport: fakeTransport,
          debugArtworkActivityGate: RetroArtworkActivityGate(),
        ),
      ),
    );
    await tester
        .pumpAndSettle(); // settle: no frames pending, poster on fallback

    expect(
      find.byType(RetroArtworkImage),
      findsNothing,
      reason: 'no artwork is seeded yet, so the fallback is shown',
    );

    // Seed the image the fake now has available, then fire the snapshot
    // listener exactly as an async artwork completion would while the app
    // is otherwise idle (no animation, nothing else pending).
    fakeDataSource.seedImage(
      'game',
      RetroArtworkSource(
        serverIdentity: 'srv',
        libraryId: 'library',
        gameId: 'game',
        role: 'boxart',
        revision: 'r1',
        state: RetroArtworkReadyState.thumbnailReady,
        uri: Uri.parse('https://example.test/art/game.png'),
      ),
    );
    fakeDataSource.notifyChanged();
    await tester.pumpAndSettle();

    expect(
      find.byType(RetroArtworkImage),
      findsWidgets,
      reason:
          'scheduleFrame() must wake the idle binding so the queued '
          'postFrameCallback actually runs and repaints the poster',
    );
  });
}
