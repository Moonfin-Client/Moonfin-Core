import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/authentication_preferences.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/data/services/socket_handler.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/cast/native_airplay_channel.dart';
import 'package:moonfin/data/services/cast/native_cast_channel.dart';
import 'package:moonfin/data/services/cast/native_dlna_channel.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/platform/pip_service.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/playback_lifecycle_handler.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/video_player_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/util/focus/gamepad/gamepad_connection_status.dart';
import 'package:moonfin/util/focus/gamepad/gamepad_key_synthesizer.dart';
import 'package:moonfin/ui/widgets/playback/next_up_overlay.dart';

class _AuthStore extends Fake implements AuthenticationStore {}

class _AuthPrefs extends Fake implements AuthenticationPreferences {}

class _Credentials extends Fake implements CredentialStore {}

class _Socket extends Fake implements SocketHandler {}

class _Servers extends Fake implements ServerRepository {}

class _PluginSync extends Fake implements PluginSyncService {}

class _Manager extends PlaybackManager {
  int pauses = 0;
  int resumes = 0;
  int advances = 0;
  int previousCalls = 0;
  final seeks = <Duration>[];
  @override
  Future<void> pause() async {
    pauses++;
    state.setPlaying(false);
  }
  @override
  Future<void> resume() async {
    resumes++;
    state.setPlaying(true);
  }
  @override
  Future<void> seekTo(Duration position) async => seeks.add(position);
  @override
  Future<void> nextInQueue() async => advances++;
  @override
  Future<void> nextInQueueAsFinished() => nextInQueue();
  @override
  Future<void> next() async => advances++;
  @override
  Future<void> previous() async => previousCalls++;
  @override
  Future<void> stop({bool userInitiated = true}) async {}
}

class _Client extends Fake implements MediaServerClient {
  @override
  ServerType get serverType => ServerType.emby;
  @override
  TrickplayApi? get trickplayApi => null;
}

class _Factory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String id) => null;
}

class _Cast extends Fake implements CastService {
  @override
  final activeKindNotifier = ValueNotifier<CastTargetKind?>(null);
  @override
  final remoteStateNotifier = ValueNotifier<String?>(null);
  @override
  final remotePositionNotifier = ValueNotifier<int>(0);
  @override
  CastTargetKind? get activeKind => null;
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  @override
  void setExternalAudioActive(bool active) {}
}

class _Screensaver extends Fake implements ScreensaverController {
  @override
  void setPlaybackActive(bool active) {}
}

class _Lifecycle extends Fake implements PlaybackLifecycleHandler {}

void main() {
  late _Manager manager;
  late PipService pip;
  late SessionRepository repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    manager = _Manager();
    manager.state.setPlaying(true);
    manager.state.setDuration(const Duration(minutes: 30));
    GetIt.instance.registerSingleton<PlaybackManager>(manager);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    GetIt.instance.registerSingleton<UserRepository>(UserRepository());
    GetIt.instance.registerSingleton<MediaServerClient>(_Client());
    GetIt.instance.registerSingleton<MediaServerClientFactory>(_Factory());
    GetIt.instance.registerSingleton<CastService>(_Cast());
    GetIt.instance.registerSingleton<NativeCastChannel>(NativeCastChannel());
    GetIt.instance.registerSingleton<NativeDlnaChannel>(NativeDlnaChannel());
    GetIt.instance.registerSingleton<NativeAirPlayChannel>(
      NativeAirPlayChannel(),
    );
    pip = PipService();
    GetIt.instance.registerSingleton<PipService>(pip);
    GetIt.instance.registerSingleton<PlaybackLifecycleHandler>(_Lifecycle());
    GetIt.instance.registerSingleton<ThemeMusicService>(_ThemeMusic());
    GetIt.instance.registerSingleton<ScreensaverController>(_Screensaver());
    repository = SessionRepository(
      _AuthStore(),
      _AuthPrefs(),
      _Credentials(),
      _Factory(),
      _Socket(),
      _Servers(),
      GetIt.instance<UserRepository>(),
      _PluginSync(),
    );
  });

  tearDown(() async {
    repository.dispose();
    manager.dispose();
    pip.dispose();
    await GetIt.instance.reset();
  });

  Future<void> open(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();
  }

  Future<void> tap(WidgetTester tester, String command) async {
    await repository.handleRemoteCommandForTest(
      GeneralCommandMessage(name: command),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> showNextUp(WidgetTester tester) async {
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'one',
        serverId: 'server',
        rawData: {'Type': 'Episode', 'Name': 'One'},
      ),
      const AggregatedItem(
        id: 'two',
        serverId: 'server',
        rawData: {'Type': 'Episode', 'Name': 'Two'},
      ),
    ]);
    await tester.pump();
    manager.state.setPosition(
      const Duration(minutes: 29, seconds: 59, milliseconds: 800),
    );
    await tester.pump();
    await tester.pump();
  }

  testWidgets(
    'normal player remote reveals mounted controls and Select runs once',
    (tester) async {
      await open(tester);
      await tester.pump(const Duration(seconds: 10));
      await tap(tester, 'MoveDown');
      final primary = FocusManager.instance.primaryFocus;
      expect(primary?.context, isNotNull);
      expect(
        tester
            .widgetList<IconButton>(find.byType(IconButton))
            .where((button) => button.focusNode == primary),
        hasLength(1),
      );
      for (var i = 0; i < 2; i++) {
        await tap(tester, 'MoveRight');
        expect(FocusManager.instance.primaryFocus, isNot(primary));
        await tap(tester, 'MoveLeft');
        expect(FocusManager.instance.primaryFocus, primary);
      }
      expect(
        manager.seeks,
        isEmpty,
        reason: 'remote arrows navigate rather than seek',
      );
      await tap(tester, 'Select');
      expect(manager.pauses, 1);
      await tester.pumpWidget(const SizedBox());
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.windows,
    }),
  );

  testWidgets(
    'a controller instantly pauses with A, seeks with D-pad right/left, skips episodes with LB/RB, and opens OSD with Down',
    (tester) async {
      await open(tester);
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.gamepadNavigationEnabled, true);
      GamepadConnectionStatus.setConnected(true);
      addTearDown(() {
        GamepadConnectionStatus.setConnected(false);
        GamepadConnectionStatus.inputTick.value = 0;
      });
      await tester.pump(const Duration(seconds: 10));
      expect(find.byType(Slider), findsNothing);

      final pad = GamepadKeySynthesizer();

      // D-pad Right while OSD is hidden instantly skips forward.
      expect(pad.tap(GamepadNavKey.right), isTrue);
      await tester.pump();
      expect(manager.seeks, hasLength(1));

      // A while OSD is hidden instantly pauses playback (no second press).
      expect(pad.tap(GamepadNavKey.select), isTrue);
      await tester.pump();
      expect(manager.pauses, 1);

      // Resume playback and hide OSD so we can test direct OSD open via Down.
      expect(pad.tap(GamepadNavKey.select), isTrue);
      await tester.pump();
      expect(manager.resumes, 1);

      // RB advances to next episode/chapter, LB steps back.
      expect(pad.tap(GamepadNavKey.rightBumper), isTrue);
      await tester.pump();
      expect(manager.advances, 1);

      expect(pad.tap(GamepadNavKey.leftBumper), isTrue);
      await tester.pump();
      expect(manager.previousCalls, 1);

      // Dismiss OSD if visible, then press Down to reveal OSD & focus Play.
      if (find.byType(Slider).evaluate().isNotEmpty) {
        pad.tap(GamepadNavKey.back);
        await tester.pump(const Duration(milliseconds: 600));
      }
      expect(pad.tap(GamepadNavKey.down), isTrue);
      await tester.pump();
      await tester.pump();
      expect(find.byType(Slider), findsOneWidget);
      expect(
        FocusManager.instance.primaryFocus?.debugLabel,
        'video_player_primary_play',
      );

      final playFocus = FocusManager.instance.primaryFocus;
      pad.tap(GamepadNavKey.right);
      await tester.pump();
      await tester.pump();
      expect(FocusManager.instance.primaryFocus, isNot(playFocus));

      // Up from the button row puts focus on the seekbar; right seeks.
      pad.tap(GamepadNavKey.up);
      await tester.pump();
      await tester.pump();
      expect(
        FocusManager.instance.primaryFocus?.debugLabel,
        'video_player_tv_seekbar',
      );
      final seeksBefore = manager.seeks.length;
      pad.tap(GamepadNavKey.right);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(manager.seeks.length, greaterThan(seeksBefore));

      // Let timers settle cleanly before disposing.
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 10));
      await tester.pumpWidget(const SizedBox());
      await tester.pump();
    },
  );

  testWidgets(
    'Next Up owns remote focus ahead of normal playback controls',
    (tester) async {
      await open(tester);
      await tap(tester, 'MoveDown');
      await showNextUp(tester);
      expect(find.byType(NextUpOverlay), findsOneWidget);
      final nextUp = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
      expect(nextUp.focusNode?.hasFocus, isTrue);
      await tap(tester, 'MoveRight');
      await tester.pump(const Duration(milliseconds: 100));
      expect(nextUp.dismissFocusNode?.hasFocus, isTrue);
      await tap(tester, 'MoveLeft');
      expect(nextUp.focusNode?.hasFocus, isTrue);
      await tap(tester, 'Select');
      expect(manager.advances, 1);
      expect(manager.pauses, 0);
      await tester.pumpWidget(const SizedBox());
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.windows,
    }),
  );

  testWidgets(
    'Next Up close button dismisses the card and keeps the episode playing',
    (tester) async {
      await open(tester);
      await showNextUp(tester);
      expect(find.byType(NextUpOverlay), findsOneWidget);
      expect(manager.suppressAutoNext, isTrue);

      await tester.tap(
        find.descendant(
          of: find.byType(NextUpOverlay),
          matching: find.byIcon(Icons.close_rounded),
        ),
      );
      // On touch layouts the tap only lands once the double tap window ends.
      await tester.pump(kDoubleTapTimeout);
      await tester.pump();

      expect(find.byType(NextUpOverlay), findsNothing);
      expect(
        manager.suppressAutoNext,
        isFalse,
        reason: 'the episode ends on its own once the card is dismissed',
      );
      await tester.pumpWidget(const SizedBox());
    },
    variant: TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.iOS,
      TargetPlatform.windows,
    }),
  );

  testWidgets(
    'Play and Pause from Now Playing reach the engine-backed Flutter player',
    (tester) async {
      const control = MethodChannel('moonfin/ios_aether_control');
      const events = MethodChannel('moonfin/ios_aether_events');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(control, (_) async => null);
      messenger.setMockMethodCallHandler(events, (_) async => null);
      addTearDown(() {
        messenger.setMockMethodCallHandler(control, null);
        messenger.setMockMethodCallHandler(events, null);
      });
      final engine = AetherBackend(GetIt.instance<UserPreferences>());
      GetIt.instance.registerSingleton<AetherBackend>(engine);
      manager.setBackend(engine);
      await open(tester);

      Future<void> remote(String event) async {
        await messenger.handlePlatformMessage(
          events.name,
          const StandardMethodCodec().encodeSuccessEnvelope({'event': event}),
          (_) {},
        );
        await tester.pump();
      }

      await remote('pause');
      expect(manager.pauses, 1);
      manager.state.setPlaying(false);
      await remote('play');
      expect(manager.resumes, 1);
      manager.state.setPlaying(true);
      await remote('play');
      expect(manager.resumes, 1, reason: 'already playing');
      await tester.pumpWidget(const SizedBox());
    },
  );
}
