import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/log_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/platform/pip_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/playback/playback_info_sections.dart';
import 'package:moonfin/playback/sleep_timer_controller.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_player_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel.dart';
import 'package:moonfin/util/platform_detection.dart';

class _Client extends Mock implements MediaServerClient {}

class _LiveTvApi extends Mock implements LiveTvApi {}

class _SessionApi extends Mock implements SessionApi {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _Log extends Fake implements LogService {
  @override
  void playback(
    String message, {
    LogLevel level = LogLevel.debug,
    Object? error,
  }) {}
}

class _Screensaver extends Fake implements ScreensaverController {
  @override
  void setPlaybackActive(bool active) {}
}

class _Backend extends Fake implements PlayerBackend {
  LiveSeekWindow? window;
  final volumes = <double>[];

  @override
  LiveSeekWindow? get liveSeekWindow => window;

  @override
  Future<void> setVolume(double volume) async => volumes.add(volume);

  @override
  Stream<void> get tracksChangedStream => const Stream.empty();

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => const [];

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    double? strokeScale,
    int? shadowColor,
    double? shadowOffset,
    double? shadowBlur,
    String? fontFamily,
  }) async {}
}

class _Manager extends PlaybackManager {
  _Manager(this.fakeBackend);

  final _Backend fakeBackend;
  final seeks = <Duration>[];
  final playedChannelIds = <String>[];
  final resumes = <bool>[];
  var stops = 0;
  final _bringup = StreamController<PlaybackBringupState>.broadcast();

  @override
  PlayerBackend? get backend => fakeBackend;

  @override
  Stream<PlaybackBringupState> get bringupStateStream => Stream.multi((c) {
    final sub = _bringup.stream.listen(c.add);
    // A null cancel future completes outside the fake clock and stalls the tune.
    c.onCancel = () {
      sub.cancel();
      return Future<void>.value();
    };
  }, isBroadcast: true);

  @override
  Future<void> playItems(
    List<dynamic> items, {
    int startIndex = 0,
    Duration startPosition = Duration.zero,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool autoPlay = true,
    bool carryTrackSelections = false,
    bool stopCurrentAsFinished = false,
  }) async {
    final id = (items.first as AggregatedItem).id;
    playedChannelIds.add(id);
    _bringup
      ..add(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.opening,
          sessionToken: 1,
          itemId: id,
        ),
      )
      ..add(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.ready,
          sessionToken: 1,
          itemId: id,
        ),
      );
    state.setPlaying(true);
  }

  @override
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
    state.setPosition(position);
  }

  @override
  Future<void> resume() async {
    resumes.add(true);
    state.setPlaying(true);
  }

  @override
  Future<void> pause() async => state.setPlaying(false);

  @override
  Future<void> stop({bool userInitiated = true}) async {
    stops++;
    await stopping?.future;
  }

  /// Holds a stop open until it's completed.
  Completer<void>? stopping;
  StreamResolutionResult? resolution;

  @override
  StreamResolutionResult? get currentResolution => resolution;
}

// Issue #1189: a live stream that keeps a window, like an internet channel's
// HLS playlist, can be rewound through it and brought back to live.
void main() {
  late _Manager manager;
  late _Backend backend;
  late _UserLibraryApi userLibrary;
  late _Client client;
  late AppLocalizations l10n;

  const twoHours = Duration(hours: 2);

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() async {
    PlatformDetection.setTvMode(true);
    userDataSync.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final liveTv = _LiveTvApi();
    when(
      () => liveTv.getGuide(
        channelIds: any(named: 'channelIds'),
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async => const <String, dynamic>{'Items': []});
    when(liveTv.getTimers).thenAnswer((_) async => const <String, dynamic>{});
    userLibrary = _UserLibraryApi();
    when(() => userLibrary.markFavorite(any())).thenAnswer((_) async {});
    when(() => userLibrary.unmarkFavorite(any())).thenAnswer((_) async {});
    client = _Client();
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    when(() => client.liveTvApi).thenReturn(liveTv);

    backend = _Backend();
    manager = _Manager(backend);
    GetIt.instance
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<SleepTimerController>(SleepTimerController(manager))
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<ScreensaverController>(_Screensaver())
      ..registerSingleton<PipService>(PipService())
      ..registerSingleton<LogService>(_Log())
      ..registerSingleton<UserRepository>(
        UserRepository()..setCurrentUser(
          PrivateUser(
            id: 'u1',
            name: 'Viewer',
            serverId: 's1',
            accessToken: 't',
            lastUsed: DateTime(2026),
            canManageLiveTv: true,
          ),
        ),
      );
  });

  tearDown(() async {
    PlatformDetection.setTvMode(false);
    userDataSync.reset();
    manager.dispose();
    await GetIt.instance.reset();
  });

  Future<void> pumpPlayer(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const LiveTvPlayerScreen(
          channels: [
            GuideChannel(id: 'ard', name: 'Das Erste', rawData: {}),
            GuideChannel(id: 'zdf', name: 'ZDF', rawData: {}),
          ],
          startIndex: 0,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  Future<void> hideControls(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 6));
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsNothing);
  }

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
  }

  testWidgets('favorite control toggles the channel and follows tuning', (
    tester,
  ) async {
    await pumpPlayer(tester);
    final favorite = find.byTooltip(l10n.favoriteChannel);
    expect(favorite, findsOneWidget);
    expect(tester.widget<Icon>(find.descendant(
      of: favorite, matching: find.byIcon(Icons.favorite_border),
    )).color, Colors.white);

    await tester.tap(favorite);
    await tester.pump();
    verify(() => userLibrary.markFavorite('ard')).called(1);
    final unfavorite = find.byTooltip(l10n.unfavoriteChannel);
    expect(unfavorite, findsOneWidget);
    expect(tester.widget<Icon>(find.descendant(
      of: unfavorite, matching: find.byIcon(Icons.favorite),
    )).color, Theme.of(tester.element(unfavorite)).colorScheme.error);

    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
    // Two channels: Channel Up wraps back to the favorited first one.
    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.unfavoriteChannel), findsOneWidget);
    await tester.tap(find.byTooltip(l10n.unfavoriteChannel));
    await tester.pump();
    verify(() => userLibrary.unmarkFavorite('ard')).called(1);
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
  });

  testWidgets('Channel Up works off TV too', (tester) async {
    PlatformDetection.setTvMode(false);
    await pumpPlayer(tester);
    await tester.tap(find.byTooltip(l10n.favoriteChannel));
    await tester.pump();

    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  /// The player pushed over [from], as the guide and Home open it.
  Future<GoRouter> pumpRoutedPlayer(WidgetTester tester, String from) async {
    // Leaving the player resets orientation, which waits on the platform.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: from,
      routes: [
        for (final path in [Destinations.home, Destinations.liveTvGuide])
          GoRoute(path: path, builder: (_, _) => Text('page $path')),
        GoRoute(
          path: Destinations.liveTvPlayer,
          builder: (_, _) => const LiveTvPlayerScreen(
            channels: [GuideChannel(id: 'ard', name: 'Das Erste', rawData: {})],
            startIndex: 0,
          ),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        routerConfig: router,
      ),
    );
    unawaited(router.push(Destinations.liveTvPlayer));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    return router;
  }

  // The test key maps have no physical key for Guide or Audio.
  Future<void> pressUnmapped(
    WidgetTester tester,
    LogicalKeyboardKey key,
  ) async {
    await tester.sendKeyEvent(key, physicalKey: PhysicalKeyboardKey.f12);
    await tester.pump();
  }

  String topLocation(GoRouter router) =>
      router.routerDelegate.currentConfiguration.matches.last.matchedLocation;

  testWidgets("Guide opens the full guide in the player's place", (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.home);
    await pressUnmapped(tester, LogicalKeyboardKey.guide);
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.liveTvGuide);
    router.pop();
    await tester.pump(const Duration(milliseconds: 500));
    expect(topLocation(router), Destinations.home);
  });

  testWidgets('Guide from a player the guide opened goes back to it', (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await pressUnmapped(tester, LogicalKeyboardKey.guide);
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.liveTvGuide);
    expect(router.canPop(), isFalse);
  });

  testWidgets('Stop ends the stream and goes back to the guide', (
    tester,
  ) async {
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    expect(topLocation(router), Destinations.liveTvPlayer);

    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.pump(const Duration(milliseconds: 500));

    expect(manager.stops, 1);
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('Stop leaves even with the channel list open', (tester) async {
    final liveTv = GetIt.instance<MediaServerClient>().liveTvApi;
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => const <String, dynamic>{
        'Items': [
          {'Id': 'ard', 'Name': 'Das Erste'},
        ],
      },
    );
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(ChannelCarousel), findsOneWidget);

    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.pump(const Duration(milliseconds: 500));

    expect(manager.stops, 1);
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('sleep timer offers lengths but no end on a channel', (
    tester,
  ) async {
    await pumpPlayer(tester);
    final sleepButton = find.byTooltip(l10n.audiobookSleepTimer);
    expect(sleepButton, findsOneWidget);
    expect(find.byIcon(Icons.bedtime_outlined), findsOneWidget);

    await tester.tap(sleepButton);
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(l10n.playerSleepEndOfItem), findsNothing);
    expect(find.text(l10n.audiobookSleepCustom), findsOneWidget);

    await tester.tap(find.text(l10n.audiobookSleepMinutes(30)));
    await tester.pump(const Duration(milliseconds: 500));
    final sleep = GetIt.instance<SleepTimerController>();
    expect(sleep.mode, SleepTimerMode.duration);
    expect(sleep.totalRequested, const Duration(minutes: 30));
    expect(find.byIcon(Icons.bedtime), findsOneWidget);
    sleep.cancel();
  });

  testWidgets('a group takes the sleep timer button away', (tester) async {
    await pumpPlayer(tester);
    final sleep = GetIt.instance<SleepTimerController>();
    final manager = GetIt.instance<PlaybackManager>()
      ..onTransportInterceptorChanged = sleep.transportChanged;
    expect(find.byTooltip(l10n.audiobookSleepTimer), findsOneWidget);

    manager.setTransportInterceptor((_, {position}) async => true);
    await tester.pump();
    expect(find.byTooltip(l10n.audiobookSleepTimer), findsNothing);
  });

  testWidgets('changing channel keeps the sleep timer', (tester) async {
    await pumpPlayer(tester);
    final sleep = GetIt.instance<SleepTimerController>()
      ..startDuration(const Duration(minutes: 30));

    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.pump(const Duration(milliseconds: 100));

    expect(manager.playedChannelIds, hasLength(2));
    expect(sleep.isActive, isTrue);
    sleep.cancel();
  });

  testWidgets('closing the player turns the sleep timer off', (tester) async {
    final router = await pumpRoutedPlayer(tester, Destinations.home);
    final sleep = GetIt.instance<SleepTimerController>()
      ..startDuration(const Duration(minutes: 30));

    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump();

    expect(topLocation(router), Destinations.home);
    expect(sleep.isActive, isFalse);
  });

  testWidgets('a sleep timer running out closes the player', (tester) async {
    final router = await pumpRoutedPlayer(tester, Destinations.home);
    GetIt.instance<SleepTimerController>().startDuration(
      const Duration(seconds: 1),
    );
    manager.state.setPlaying(true);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.home);
  });

  testWidgets('playback information still loading when the timer runs out '
      'does not keep the player open', (tester) async {
    // Asks the platform, which only answers in real time, as does the
    // future kept from it.
    await tester.runAsync(playbackDeviceLabel);
    final sessions = Completer<List<Map<String, dynamic>>>();
    final sessionApi = _SessionApi();
    when(sessionApi.getSessions).thenAnswer((_) => sessions.future);
    when(() => client.sessionApi).thenReturn(sessionApi);
    manager
      ..stopping = Completer<void>()
      ..resolution = const StreamResolutionResult(
        streamUrl: 'http://server/live',
        mediaSourceId: 'source',
        playMethod: StreamPlayMethod.transcode,
      );
    final router = await pumpRoutedPlayer(tester, Destinations.home);
    await tester.tap(find.byTooltip(l10n.playbackInformation));
    await tester.pump();

    GetIt.instance<SleepTimerController>().startDuration(
      const Duration(seconds: 1),
    );
    manager.state.setPlaying(true);
    await tester.pump(const Duration(seconds: 1));
    expect(manager.stops, 1);
    sessions.complete(const []);
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 100));
    manager.stopping!.complete();
    await tester.pump(const Duration(milliseconds: 500));

    expect(topLocation(router), Destinations.home);
  });

  testWidgets('every control stays on a narrow phone\'s screen', (
    tester,
  ) async {
    PlatformDetection.setTvMode(false);
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    await pumpPlayer(tester);
    tester.view.physicalSize = const Size(360, 740);
    await tester.pump(const Duration(milliseconds: 100));

    expect(tester.takeException(), isNull);
    final screen = Offset.zero & const Size(360, 740);
    for (final tooltip in [
      l10n.playerTooltipSeekBack,
      l10n.guide,
      l10n.audiobookSleepTimer,
      l10n.favoriteChannel,
      l10n.playbackInformation,
    ]) {
      final button = tester.getRect(find.byTooltip(tooltip));
      expect(screen.expandToInclude(button), screen, reason: tooltip);
    }
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Audio with one track or none says so', (tester) async {
    await pumpPlayer(tester);
    await pressUnmapped(tester, LogicalKeyboardKey.mediaAudioTrack);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(l10n.noOtherAudioTracks), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Record with nothing airing says so', (tester) async {
    await pumpPlayer(tester);
    await pressUnmapped(tester, LogicalKeyboardKey.mediaRecord);
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(l10n.noProgramData), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('failed favorite request leaves the channel unchanged', (
    tester,
  ) async {
    when(() => userLibrary.markFavorite('ard')).thenThrow(Exception('failed'));
    await pumpPlayer(tester);
    await tester.tap(find.byTooltip(l10n.favoriteChannel));
    await tester.pump();
    expect(find.byTooltip(l10n.favoriteChannel), findsOneWidget);
    expect(find.text(l10n.failedToUpdateFavoriteChannel), findsOneWidget);
  });

  testWidgets('a long window shows the rewind controls at live', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);

    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsOneWidget);
    expect(find.byTooltip(l10n.playerTooltipSeekForward), findsOneWidget);
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsOneWidget);
    expect(find.text(l10n.liveBadge), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('presses add up into one seek back', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(find.text('-0:20'), findsOneWidget);
    expect(manager.seeks, isEmpty);

    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 20)]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Jump to Live goes back to the edge and plays', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(const Duration(minutes: 30));
    await pumpPlayer(tester);
    await manager.pause();
    await tester.pump();

    await tester.tap(find.byTooltip(l10n.liveTvJumpToLive));
    await tester.pump();

    expect(manager.seeks, [twoHours]);
    expect(manager.resumes, isNotEmpty);
    expect(find.text(l10n.liveBadge), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a rewind never goes past the oldest kept moment', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(const Duration(seconds: 5));
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));

    expect(manager.seeks, [Duration.zero]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('set to seek with the controls up, a press first shows them', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.appleTvClickpadSeekMode,
      AppleTvClickpadSeekMode.controlsVisible,
    );
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, isEmpty);
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsOneWidget);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('set to seek only while paused, playback never seeks', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.appleTvClickpadSeekMode,
      AppleTvClickpadSeekMode.pausedOnly,
    );
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    manager.state.setPlaying(true);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, isEmpty);

    await manager.pause();
    await tester.pump();
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    // Resumed before the step lands, the next press drops it.
    await press(tester, LogicalKeyboardKey.arrowLeft);
    manager.state.setPlaying(true);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    expect(manager.seeks, hasLength(1));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('once in the buttons, left and right move between them', (
    tester,
  ) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);
    await hideControls(tester);

    await press(tester, LogicalKeyboardKey.arrowLeft);
    await tester.pump(const Duration(milliseconds: 700));
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvPlayPause');

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'LiveTvSkipForward',
    );
    expect(manager.seeks, hasLength(1));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the buttons join the row when the window turns up', (
    tester,
  ) async {
    await pumpPlayer(tester);
    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsNothing);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvPlayPause');

    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsOneWidget);

    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'LiveTvSkipForward',
    );

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the buttons join the row while paused', (tester) async {
    await pumpPlayer(tester);
    await manager.pause();
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsNothing);

    // A paused stream's window keeps growing without a position update.
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byTooltip(l10n.playerTooltipSeekBack), findsOneWidget);
    expect(find.byTooltip(l10n.liveTvJumpToLive), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the remote rewind key steps back', (tester) async {
    backend.window = const LiveSeekWindow(start: Duration.zero, edge: twoHours);
    manager.state.setPosition(twoHours);
    await pumpPlayer(tester);

    await press(tester, LogicalKeyboardKey.mediaRewind);
    await tester.pump(const Duration(milliseconds: 700));

    expect(manager.seeks, [twoHours - const Duration(seconds: 10)]);

    await tester.pumpWidget(const SizedBox());
  });

  // Issue #1880: the remote's play and pause buttons work on live channels.
  testWidgets('the remote play and pause buttons pause and resume', (
    tester,
  ) async {
    await pumpPlayer(tester);

    await press(tester, LogicalKeyboardKey.mediaPlayPause);
    expect(manager.state.isPlaying, isFalse);
    await press(tester, LogicalKeyboardKey.mediaPlayPause);
    expect(manager.state.isPlaying, isTrue);
    await press(tester, LogicalKeyboardKey.mediaPause);
    expect(manager.state.isPlaying, isFalse);
    await press(tester, LogicalKeyboardKey.mediaPlay);
    expect(manager.state.isPlaying, isTrue);

    await tester.pumpWidget(const SizedBox());
  });

  for (final window in [
    null,
    const LiveSeekWindow(start: Duration.zero, edge: Duration(seconds: 30)),
  ]) {
    testWidgets('no rewind without a window to rewind through ($window)', (
      tester,
    ) async {
      backend.window = window;
      await pumpPlayer(tester);

      expect(find.byTooltip(l10n.playerTooltipSeekBack), findsNothing);
      expect(find.byTooltip(l10n.liveTvJumpToLive), findsNothing);
      await hideControls(tester);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await tester.pump(const Duration(milliseconds: 700));
      expect(manager.seeks, isEmpty);

      await tester.pumpWidget(const SizedBox());
    });
  }

  // Issue #1921: Live TV on desktop gets a volume slider and mute button.
  group('volume', () {
    Slider slider(WidgetTester tester) =>
        tester.widget<Slider>(find.byType(Slider));

    testWidgets(
      'desktop starts at the saved level and keeps a new one',
      (tester) async {
        PlatformDetection.setTvMode(false);
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.playerVolume, 40.0);
        await pumpPlayer(tester);

        expect(backend.volumes, [40]);
        expect(slider(tester).value, 0.4);

        slider(tester).onChanged!(0.75);
        await tester.pump(const Duration(milliseconds: 500));
        expect(backend.volumes.last, 75);
        expect(prefs.get(UserPreferences.playerVolume), 75);

        manager.reportVolumeState(volume: 20, isMuted: false);
        await tester.pump();
        expect(slider(tester).value, 0.2);

        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'desktop mute goes back to the level it left',
      (tester) async {
        PlatformDetection.setTvMode(false);
        await pumpPlayer(tester);
        slider(tester).onChanged!(0.6);
        await tester.pump();

        await tester.tap(find.byTooltip(l10n.mute));
        await tester.pump();
        expect(backend.volumes.last, 0);

        await tester.tap(find.byTooltip(l10n.unmute));
        await tester.pump();
        expect(backend.volumes.last, 60);

        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets('TV leaves the volume to the remote', (tester) async {
      await pumpPlayer(tester);

      expect(find.byType(Slider), findsNothing);
      expect(find.byTooltip(l10n.mute), findsNothing);
      expect(backend.volumes, isEmpty);

      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('the fullscreen button follows the window and leaves on close', (
    tester,
  ) async {
    PlatformDetection.setTvMode(false);
    const window = MethodChannel('window_manager');
    var fullscreen = false;
    final changes = <bool>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(window, (
      call,
    ) async {
      switch (call.method) {
        case 'isFullScreen':
          return fullscreen;
        case 'isMaximized':
          return false;
        case 'setFullScreen':
          fullscreen = (call.arguments as Map)['isFullScreen'] as bool;
          changes.add(fullscreen);
      }
      return null;
    });
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        window,
        null,
      ),
    );

    await pumpPlayer(tester);
    expect(find.byTooltip(l10n.playerTooltipEnterFullscreen), findsOneWidget);

    // F11 is handled outside the player.
    fullscreen = true;
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      window.name,
      window.codec.encodeMethodCall(
        const MethodCall('onEvent', {'eventName': 'enter-full-screen'}),
      ),
      (_) {},
    );
    await tester.pump();
    await tester.tap(find.byTooltip(l10n.playerTooltipExitFullscreen));
    await tester.pump();
    expect(changes, [false]);

    await tester.tap(find.byTooltip(l10n.playerTooltipEnterFullscreen));
    await tester.pump();
    expect(changes, [false, true]);
    expect(find.byTooltip(l10n.playerTooltipExitFullscreen), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    expect(changes, [false, true, false]);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
