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
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/epg/widgets/epg_channel_cell.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_filter_picker.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_player_screen.dart';
import 'package:moonfin/ui/screens/playback/appletv_livetv_player_host_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel_card.dart';
import 'package:moonfin/ui/widgets/live_tv/channel_carousel_overlay.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/util/platform_detection.dart';

class _Client extends Mock implements MediaServerClient {}

class _ImageApi extends Mock implements ImageApi {}

class _LiveTvApi extends Mock implements LiveTvApi {}

class _GroupedLiveTvApi extends _LiveTvApi implements ChannelGroupApi {}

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

  @override
  void setNativePlayerPresented(bool presented) {}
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
  final bitrates = <int?>[];
  var stops = 0;
  String? failedChannel;
  Completer<void>? nextTuneReady;
  Completer<void>? nextTuneTeardown;
  Completer<void>? stopTeardown;
  bool failNextStop = false;
  void Function()? onReadyPublished;
  bool fallbackOpensNewSession = false;
  bool failedBeforeReady = false;
  bool readyBeforeFailure = false;
  bool throwAfterFailure = false;
  int _session = 0;
  int _requestRevision = 0;
  PlaybackBringupState _latest = const PlaybackBringupState.idle();
  final _bringup = StreamController<PlaybackBringupState>.broadcast();

  @override
  PlayerBackend? get backend => fakeBackend;

  @override
  PlaybackBringupState get bringupState => _latest;

  @override
  int get playbackSessionToken => _session;

  @override
  int get playbackRequestRevision => _requestRevision;

  void publishBringup(PlaybackBringupState state) {
    final token = state.sessionToken;
    if (token != null && token > _session) _session = token;
    _latest = state;
    _bringup.add(state);
  }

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
    final request = ++_requestRevision;
    final teardown = nextTuneTeardown;
    nextTuneTeardown = null;
    if (teardown != null) {
      publishBringup(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.stoppingPrevious,
          itemId: id,
        ),
      );
      await teardown.future;
    }
    var session = ++_session;
    void publish(PlaybackBringupPhase phase) {
      publishBringup(
        PlaybackBringupState(
          phase: phase,
          sessionToken: session,
          itemId: id,
        ),
      );
    }

    publish(PlaybackBringupPhase.opening);
    final ready = nextTuneReady;
    nextTuneReady = null;
    if (ready != null) await ready.future;
    if (request != _requestRevision || session != _session) return;
    if (failedBeforeReady) {
      failedBeforeReady = false;
      publish(PlaybackBringupPhase.failed);
    }
    if (fallbackOpensNewSession) {
      fallbackOpensNewSession = false;
      session = ++_session;
      publish(PlaybackBringupPhase.opening);
    }
    if (id != failedChannel || readyBeforeFailure) {
      publish(PlaybackBringupPhase.ready);
      onReadyPublished?.call();
    }
    if (request != _requestRevision || session != _session) return;
    if (id == failedChannel) {
      publish(PlaybackBringupPhase.failed);
      if (throwAfterFailure) throw StateError('resolver failed');
    }
    state.setPlaying(id != failedChannel);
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
  Future<void> changeBitrate(int? mbps) async => bitrates.add(mbps);

  @override
  Future<void> stop({bool userInitiated = true}) async {
    stops++;
    _session++;
    await stopTeardown?.future;
    if (failNextStop) {
      failNextStop = false;
      throw StateError('stop failed');
    }
  }
}

// Native callbacks can publish a replacement lineup after a late tune.
class _NativeControls {
  List<Map> cards = [];
  Map metadata = {};
  final messages = <Object?>[];
  Completer<void>? pendingResume;
  bool resuming = false;

  Future<void> record(MethodCall call) async {
    if (call.method == 'setUiMetadata') {
      metadata = call.arguments as Map;
      cards = (metadata['channelList'] as List).cast<Map>();
    } else if (call.method == 'showMessage') {
      messages.add((call.arguments as Map)['actionLabel']);
    } else if (call.method == 'resume' && pendingResume != null) {
      resuming = true;
      await pendingResume!.future;
    }
  }

  Iterable<Object?> get lineup => cards.map((card) => card['id']);
  Object? get selected => cards.singleWhere((card) => card['selected'] == true)['id'];
}

// Issue #1189: a live stream that keeps a window, like an internet channel's
// HLS playlist, can be rewound through it and brought back to live.
void main() {
  late _Manager manager;
  late _Backend backend;
  late _UserLibraryApi userLibrary;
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
    final client = _Client();
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user');
    when(() => client.liveTvApi).thenReturn(liveTv);

    backend = _Backend();
    manager = _Manager(backend);
    GetIt.instance
      ..registerSingleton<PlaybackManager>(manager)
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

  const ard = GuideChannel(id: 'ard', name: 'Das Erste', rawData: {});
  const zdf = GuideChannel(id: 'zdf', name: 'ZDF', rawData: {});

  Future<void> pumpPlayer(WidgetTester tester, {Widget? home}) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: home ?? const LiveTvPlayerScreen(
          channels: [
            GuideChannel(id: 'ard', name: 'Das Erste', rawData: {}),
            GuideChannel(id: 'zdf', name: 'ZDF', rawData: {}),
          ],
          startIndex: 0,
        ),
      ),
    );
    await tester.pump();
    if (home is AppleTvLiveTvPlayerHostScreen) return;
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

  const sports = (GuideFilter.all, 'Sports');
  const news = (GuideFilter.all, 'News');
  const news24 = GuideChannel(id: 'news24', name: 'News 24', rawData: {});
  const ardRow = {'Id': 'ard', 'Name': 'Das Erste', 'ChannelNumber': '1'};
  const zdfRow = {'Id': 'zdf', 'Name': 'ZDF', 'ChannelNumber': '2'};
  const newsRow = {'Id': 'news24', 'Name': 'News 24', 'ChannelNumber': '3'};

  void useTvLayout() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));
  }

  void testTvPlayer(String name, WidgetTesterCallback run) {
    testWidgets(name, (tester) async {
      useTvLayout();
      await run(tester);
      await tester.pumpWidget(const SizedBox());
    });
  }

  String lastChannel() => GetIt.instance<UserPreferences>().get(UserPreferences.liveTvLastChannelId);

  PlaybackBringupState zdfState(PlaybackBringupPhase phase, int? token) =>
      PlaybackBringupState(phase: phase, itemId: zdf.id, sessionToken: token);

  Future<void> playReplacement(String id) => manager.playItems([
    AggregatedItem(id: id, serverId: 'test', rawData: {}),
  ]);

  void publishArdFailure() => manager.publishBringup(PlaybackBringupState(
    phase: PlaybackBringupPhase.failed,
    itemId: ard.id,
    sessionToken: manager.playbackSessionToken,
  ));

  Completer<void> holdNextTune() => manager.nextTuneReady = Completer<void>();
  Completer<void> holdStop() => manager.stopTeardown = Completer<void>();

  const nativeControl = MethodChannel('moonfin/native_apple_player_control');
  const nativeEvents = MethodChannel('moonfin/native_apple_player_events');

  Future<void> sendNativeAction(WidgetTester tester, String event, {String? channelId, int? mbps}) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      nativeEvents.name,
      const StandardMethodCodec().encodeSuccessEnvelope({
        'event': event,
        'channelId': ?channelId,
        'mbps': ?mbps,
      }),
      (_) {},
    );
    await tester.pump();
  }

  Future<LiveTvGuideScreen> openGuide(WidgetTester tester, {bool native = false}) async {
    if (native) {
      await sendNativeAction(tester, 'openGuide');
    } else {
      await tester.tap(find.byTooltip(l10n.guide));
    }
    await tester.pumpAndSettle();
    return tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
  }

  Future<void> openNews(WidgetTester tester, {bool native = false, bool fromSports = true}) async {
    final guide = await openGuide(tester, native: native);
    if (fromSports) expect(guide.initialFilter, sports);
    await tester.tap(find.descendant(of: find.byType(LiveTvGuideScreen), matching: find.byTooltip(l10n.filters)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<GuideFilterChoice>(news)));
    await tester.pumpAndSettle();
  }

  Future<void> tapZdf(WidgetTester tester) =>
      tester.tap(find.widgetWithText(EpgChannelCell, 'ZDF'));

  Future<void> tuneZdf(WidgetTester tester, {bool native = true}) async {
    await openNews(tester, native: native);
    await tapZdf(tester);
    await tester.pump();
  }

  Future<void> expireTune(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 36));
    await tester.pump();
  }

  Future<void> ignoreOldReady(WidgetTester tester, int? token) async {
    manager.publishBringup(zdfState(PlaybackBringupPhase.ready, token));
    await tester.pump();
    expect(lastChannel(), 'ard');
  }

  When<Future<Map<String, dynamic>>> guideRequest(LiveTvApi api, {bool sports = false, bool overview = false}) =>
      when(() => api.getGuide(
        fields: overview ? 'Overview' : any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: overview ? null : any(named: 'enableImages'),
        enableUserData: overview ? null : any(named: 'enableUserData'),
        channelIds: any(named: 'channelIds'),
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        isSports: sports ? any(named: 'isSports') : null,
        userId: any(named: 'userId'),
      ));

  _GroupedLiveTvApi stubGuideGroups({
    List<Map<String, dynamic>>? carouselChannels,
    Set<String> news24Groups = const {'News'},
  }) {
    final client = GetIt.instance<MediaServerClient>();
    final api = _GroupedLiveTvApi();
    when(() => client.liveTvApi).thenReturn(api);
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final includeNews24 = news24Groups.isNotEmpty;
    when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async => ChannelGroupLineup({
      'ard': {'Sports'}, 'zdf': {'News'}, if (includeNews24) 'news24': news24Groups,
    }, channels: [ardRow, zdfRow, if (includeNews24) newsRow]));
    if (carouselChannels != null) {
      when(() => api.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: false,
      )).thenAnswer((_) async => {'Items': carouselChannels});
    }
    guideRequest(api).thenAnswer((_) async => const {'Items': []});
    when(api.getTimers).thenAnswer((_) async => const {});
    return api;
  }

  void stubNativeBackend(WidgetTester tester, [_NativeControls? controls]) {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(nativeEvents, (_) async => null);
    messenger.setMockMethodCallHandler(nativeControl, controls?.record ?? (_) async => null);
    final native = NativeApplePlayerBackend(GetIt.instance<UserPreferences>());
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(native);
    addTearDown(() {
      native.dispose();
      messenger.setMockMethodCallHandler(nativeEvents, null);
      messenger.setMockMethodCallHandler(nativeControl, null);
    });
  }

  Future<_NativeControls> pumpGroupPlayer(
    WidgetTester tester, {
    GuideFilterChoice guideFilter = sports,
    List<GuideChannel> channels = const [ard],
    List<Map<String, dynamic>>? carouselChannels,
    bool presented = true,
    bool native = true,
  }) async {
    stubGuideGroups(carouselChannels: carouselChannels);
    final controls = _NativeControls();
    if (native) stubNativeBackend(tester, controls);
    await pumpPlayer(
      tester,
      home: native
          ? AppleTvLiveTvPlayerHostScreen(channels: channels, startIndex: 0, guideFilter: guideFilter)
          : LiveTvPlayerScreen(channels: channels, startIndex: 0, guideFilter: guideFilter),
    );
    if (native && presented) await sendNativeAction(tester, 'presented');
    return controls;
  }

  Future<Completer<void>> startNewsTune(WidgetTester tester, {required bool prewarm}) async {
    await pumpGroupPlayer(tester, native: false, channels: prewarm ? const [ard, zdf] : const [ard],
        carouselChannels: const [ardRow, zdfRow]);
    if (prewarm) await tester.pump(ChannelCarouselPrewarm.settleDelay);
    await openNews(tester);
    final ready = holdNextTune();
    await tester.tap(find.widgetWithText(EpgChannelCell, 'News 24'));
    return ready;
  }

  Future<void> releaseAndSettle(WidgetTester tester, Completer<void> pending) async {
    pending.complete();
    await tester.pumpAndSettle();
  }

  Future<void> pressAndSettle(WidgetTester tester, LogicalKeyboardKey key) async {
    await press(tester, key);
    await tester.pumpAndSettle();
  }

  ChannelCarousel expectCarousel(WidgetTester tester, List<String> lineup, {GuideChannel? selected}) {
    final strip = tester.widget<ChannelCarousel>(find.byType(ChannelCarousel));
    expect(strip.channels.map((card) => card.channelId), lineup);
    if (selected != null) {
      expect(strip.channels[strip.initialIndex].channelId, selected.id);
      final card = find.byWidgetPredicate((w) => w is ChannelCarouselCard && w.centered);
      expect(tester.widget<ChannelCarouselCard>(card).channelName, selected.name);
      expect(tester.getCenter(card).dx, closeTo(tester.getCenter(find.byType(ChannelCarousel)).dx, 2));
    }
    return strip;
  }

  Future<ChannelCarousel> openCarousel(WidgetTester tester, List<String> lineup, {GuideChannel? selected}) async {
    await pressAndSettle(tester, LogicalKeyboardKey.arrowUp);
    return expectCarousel(tester, lineup, selected: selected);
  }

  testTvPlayer('a failed same-station selection retries before adopting the group', (tester) async {
    await pumpGroupPlayer(tester, native: false);
    final guide = await openGuide(tester);
    expect(manager.bringupState.phase, PlaybackBringupPhase.ready);

    manager.failedChannel = ard.id;
    publishArdFailure();
    const selection = GuidePlaybackSelection(channels: [ard, zdf], index: 0, filter: news);
    guide.onChannelSelected!(selection);
    await tester.pumpAndSettle();

    expect(manager.playedChannelIds, ['ard', 'ard']);
    await openCarousel(tester, ['ard']);
  });

  testTvPlayer('carousel waits for a group tune and loads an uncached station', (tester) async {
    final ready = await startNewsTune(tester, prewarm: true);
    await tester.pumpAndSettle();
    expect(manager.playedChannelIds, ['ard', 'news24']);
    expect(manager.bringupState.phase, PlaybackBringupPhase.opening);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(find.byType(ChannelCarouselOverlay), findsNothing);

    await releaseAndSettle(tester, ready);
    final strip = await openCarousel(tester, ['zdf', 'news24'], selected: news24);
    expect(find.descendant(
      of: find.byKey(const ValueKey('carousel-program-header')),
      matching: find.text('News 24'),
    ), findsOneWidget);
    expect(strip.channels.last.programLoading, isFalse);
  });

  for (final native in [false, true]) {
    for (final action in ['untouched', 'Browse', 'Search', 'cancel', 'reselect', 'partial', 'timeout', 'removed']) {
      testTvPlayer('late tune updates an open Guide ($action, native: $native)', (tester) async {
        await pumpGroupPlayer(tester, native: native, carouselChannels: const [ardRow, zdfRow]);
        final ready = holdNextTune();
        await tuneZdf(tester, native: native);
        await expireTune(tester);
        if (!native) {
          await press(tester, LogicalKeyboardKey.arrowDown);
          await tester.pump(const Duration(milliseconds: 300));
        }
        const channels = [ardRow, zdfRow, newsRow];
        const allRows = ['Das Erste', 'ZDF', 'News 24'];
        final missingNews = ['partial', 'timeout', 'removed'].contains(action);
        final api = stubGuideGroups(news24Groups: const {'News', 'Local'}, carouselChannels: channels);
        if (missingNews) {
          when(() => api.getChannelGroups(userId: 'user')).thenAnswer((_) async {
            if (action == 'timeout') throw TimeoutException('Moonbase');
            return ChannelGroupLineup(const {'ard': {'Sports'}}, channels: channels, partial: action == 'partial');
          });
        }
        final guide = await openGuide(tester, native: native);
        expect(guide.initialFilter, sports);
        expect(guide.currentChannel?.id, ard.id);
        List<String> rows() => tester.widgetList<EpgChannelCell>(find.byType(EpgChannelCell))
            .map((cell) => cell.name).toList();
        expect(rows(), action == 'timeout' ? allRows : ['Das Erste']);
        final local = find.byKey(const ValueKey<GuideFilterChoice>((GuideFilter.all, 'Local')));
        LocalSearchField search() => tester.widget(find.byType(LocalSearchField));
        Future<void> browse() async {
          await tester.tap(find.byTooltip(l10n.filters).hitTestable());
          await tester.pumpAndSettle();
        }
        if (!missingNews && action != 'untouched') {
          await browse();
          if (action == 'Browse') {
            await tester.tap(local);
            await tester.pumpAndSettle();
          } else if (action == 'Search') {
            search().focusNode.requestFocus();
            search().controller.text = 'Loc';
          }
        }

        ready.complete();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(lastChannel(), 'zdf');
        if (action == 'cancel') {
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
        }
        if (missingNews) {
          expect(rows(), allRows);
          await browse();
          final vm = tester.widget<GuideFilterPicker>(find.byType(GuideFilterPicker)).vm;
          await tester.binding.handlePopRoute();
          await tester.pumpAndSettle();
          stubGuideGroups();
          await vm.load();
          await tester.pumpAndSettle();
          expect(rows(), action == 'removed' ? allRows : ['ZDF', 'News 24']);
        } else if (action == 'reselect') {
          await tester.tap(find.byKey(const ValueKey<GuideFilterChoice>(sports)));
          await tester.pumpAndSettle();
          expect(rows(), ['Das Erste']);
        } else if (action == 'Search') {
          expect(search().controller.text, 'Loc');
          expect(search().focusNode.hasFocus, isTrue);
          expect(local, findsOneWidget);
          expect(find.byKey(const ValueKey<GuideFilterChoice>(news)), findsNothing);
          expect(rows(), ['Das Erste']);
        } else {
          expect(rows(), action == 'Browse' ? ['News 24'] : ['ZDF', 'News 24']);
        }
        expect(tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen)).currentChannel?.id, 'zdf');
      });
    }
  }

  testTvPlayer('an open carousel follows a late successful group tune', (tester) async {
    final ready = await startNewsTune(tester, prewarm: false);
    await tester.pump();
    await tester.pump(const Duration(seconds: 36));
    await tester.pumpAndSettle();
    await openCarousel(tester, ['ard']);

    await releaseAndSettle(tester, ready);
    expectCarousel(tester, ['zdf', 'news24']);
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    final strip = expectCarousel(tester, ['zdf', 'news24']);
    expect(strip.channels.last.programLoading, isFalse);
    await pressAndSettle(tester, LogicalKeyboardKey.select);
    expect(find.byType(ChannelCarousel), findsNothing);
    expect(manager.playedChannelIds, ['ard', 'news24']);
  });

  testTvPlayer('a late group tune shows carousel cards while old listings are pending', (tester) async {
    final ready = await startNewsTune(tester, prewarm: false);
    await tester.pump();
    await tester.pump(const Duration(seconds: 36));
    await tester.pumpAndSettle();

    final oldListings = Completer<void>();
    var oldRequestStarted = false;
    final api = GetIt.instance<MediaServerClient>().liveTvApi;
    guideRequest(api).thenAnswer((call) async {
      final ids = call.namedArguments[#channelIds] as List<String>?;
      if (ids?.singleOrNull == 'ard') {
        oldRequestStarted = true;
        await oldListings.future;
      }
      return const {'Items': []};
    });
    await pressAndSettle(tester, LogicalKeyboardKey.arrowUp);
    expect(oldRequestStarted, isTrue);
    expect(find.byType(ChannelCarouselOverlay), findsOneWidget);
    expect(find.byType(ChannelCarousel), findsNothing);

    await releaseAndSettle(tester, ready);
    expect(find.byType(ChannelCarousel), findsOneWidget);
    expectCarousel(tester, ['zdf', 'news24'], selected: news24);
    await pressAndSettle(tester, LogicalKeyboardKey.arrowLeft);
    expectCarousel(tester, ['zdf', 'news24'], selected: zdf);

    await releaseAndSettle(tester, oldListings);
    expectCarousel(tester, ['zdf', 'news24'], selected: zdf);
  });

  Future<void> failZdfTune(WidgetTester tester, {bool fromSports = true, bool native = false}) async {
    await openNews(tester, native: native, fromSports: fromSports);
    manager.failedChannel = zdf.id;
    await tapZdf(tester);
    if (native) await tester.pump();
    await tester.pumpAndSettle();
    expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
  }

  testTvPlayer('carousel centers on the last station after a failed group tune', (tester) async {
    stubGuideGroups(carouselChannels: const [ardRow, newsRow]);
    await pumpPlayer(tester, home: const LiveTvPlayerScreen(channels: [ard, news24], startIndex: 1));
    await failZdfTune(tester, fromSports: false);
    expect(manager.playedChannelIds, ['news24', 'zdf']);

    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvChannels');
    await pressAndSettle(tester, LogicalKeyboardKey.select);
    expectCarousel(tester, ['ard', 'news24'], selected: news24);

    manager.failedChannel = 'news24';
    await pressAndSettle(tester, LogicalKeyboardKey.select);
    expect(manager.playedChannelIds, ['news24', 'zdf', 'news24']);
    expect(find.byType(ChannelCarousel), findsNothing);
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'LiveTvRetry');

    manager.failedChannel = null;
    await pressAndSettle(tester, LogicalKeyboardKey.select);
    expect(manager.playedChannelIds, ['news24', 'zdf', 'news24', 'news24']);
  });

  testTvPlayer('named group carousel follows the supplied surfing order', (tester) async {
    await pumpGroupPlayer(tester, native: false, channels: const [news24, zdf],
        guideFilter: news, carouselChannels: const [zdfRow, newsRow]);
    await tester.pump(ChannelCarouselPrewarm.settleDelay);
    await openCarousel(tester, ['news24', 'zdf']);
  });

  for (final native in [false, true]) {
    testWidgets('selecting the old station retunes after a playback replacement (native: $native)', (tester) async {
      await pumpGroupPlayer(tester, native: native);
      await openGuide(tester, native: native);
      await playReplacement('other');
      await tester.pump();
      await tester.tap(find.byWidgetPredicate(
        (widget) => widget is GestureDetector && widget.key == const ValueKey('ard'),
      ));
      await tester.pumpAndSettle();

      expect(manager.playedChannelIds, ['ard', 'other', 'ard']);
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final newSession in [false, true]) {
    testTvPlayer('carousel stays on a successful startup fallback (new session: $newSession)', (tester) async {
      await pumpPlayer(tester);
      await openCarousel(tester, ['ard', 'zdf']);
      await press(tester, LogicalKeyboardKey.arrowRight);
      manager.failedBeforeReady = true;
      manager.fallbackOpensNewSession = newSession;
      await pressAndSettle(tester, LogicalKeyboardKey.select);

      expect(manager.playedChannelIds, ['ard', 'zdf']);
      expect(find.byType(ChannelCarousel), findsNothing);
    });
  }

  Map<String, dynamic> airingProgramme(
    String id, String channel, String name, DateTime now, {
    required int minutesAgo, required int minutesLeft,
  }) => {'Items': [{
    'Id': id,
    'ChannelId': channel,
    'Name': name,
    'StartDate': now.subtract(Duration(minutes: minutesAgo)).toIso8601String(),
    'EndDate': now.add(Duration(minutes: minutesLeft)).toIso8601String(),
  }]};

  testTvPlayer('recovering from a failed carousel tune clears stale programme metadata', (tester) async {
    final api = stubGuideGroups(
      carouselChannels: const [ardRow, zdfRow, newsRow],
      news24Groups: const {'News', 'Sports'},
    );
    final resumedProgramme = Completer<void>();
    var holdRestoredProgramme = false;
    var requestedRestoredProgramme = false;
    guideRequest(api, overview: true).thenAnswer((call) async {
      final id = (call.namedArguments[#channelIds] as List<String>).single;
      if (id == 'ard' && holdRestoredProgramme) {
        requestedRestoredProgramme = true;
        await resumedProgramme.future;
      }
      return airingProgramme('programme-$id', id, 'programme for $id', DateTime.now(),
          minutesAgo: 1, minutesLeft: 60);
    });
    await pumpPlayer(
      tester,
      home: const LiveTvPlayerScreen(channels: [ard, news24], startIndex: 0, guideFilter: sports),
    );
    await failZdfTune(tester);
    expect(manager.playedChannelIds, ['ard', 'zdf']);
    await tester.pump(const Duration(minutes: 1, seconds: 1));
    await tester.pumpAndSettle();
    await pressAndSettle(tester, LogicalKeyboardKey.arrowDown);
    expect(find.text('programme for zdf'), findsWidgets);

    manager.failedChannel = 'news24';
    holdRestoredProgramme = true;
    await openCarousel(tester, ['ard', 'news24']);
    await pressAndSettle(tester, LogicalKeyboardKey.arrowRight);
    await pressAndSettle(tester, LogicalKeyboardKey.select);
    expect(manager.playedChannelIds, ['ard', 'zdf', 'news24', 'ard']);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(ChannelCarousel), findsNothing);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(find.text('Das Erste'), findsWidgets);
    expect(requestedRestoredProgramme, isTrue);
    expect(find.text('programme for zdf'), findsNothing);
    expect(find.text('programme for ard'), findsNothing);
    await releaseAndSettle(tester, resumedProgramme);
    expect(find.text('programme for ard'), findsWidgets);
  });

  for (final (attempt, keptSports) in [
    ('success', false),
    ('failure', true),
    ('retry', false),
    ('late ready', false),
    ('replacement ready', true),
    ('ready before failure', true),
  ]) {
    testTvPlayer(
      'in-player group changes the lineup after a successful tune ($attempt)',
      (tester) async {
        await pumpGroupPlayer(tester, native: false);
        if (attempt != 'success') manager.failedChannel = zdf.id;
        manager.readyBeforeFailure = attempt == 'ready before failure';

        await openNews(tester);
        expect(manager.playedChannelIds, ['ard']);
        final rows = find.byType(EpgChannelCell);
        expect(tester.widgetList<EpgChannelCell>(rows).map((row) => row.name), ['ZDF', 'News 24']);
        await tapZdf(tester);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        expect(lastChannel(), attempt == 'success' ? 'zdf' : 'ard');
        if (attempt == 'failure') {
          await tester.tap(find.byTooltip(l10n.favoriteChannel));
          await tester.pump();
          await tester.tap(find.byTooltip(l10n.unfavoriteChannel));
          await tester.pump();
          verify(() => userLibrary.markFavorite('zdf')).called(1);
          verify(() => userLibrary.unmarkFavorite('zdf')).called(1);
        }
        if (attempt == 'late ready') {
          final token = manager.bringupState.sessionToken!;
          final ready = zdfState(PlaybackBringupPhase.ready, token);
          // Deliver a queued event while the manager's latest state is failed.
          manager._bringup.add(ready);
          await tester.pump();
          expect(lastChannel(), 'ard');
          await ignoreOldReady(tester, token - 1);
          manager.publishBringup(ready);
          manager.publishBringup(zdfState(PlaybackBringupPhase.failed, token));
          manager.publishBringup(ready);
          await tester.pump();
          expect(lastChannel(), 'zdf');
          expect(find.text(l10n.retry), findsNothing);
        }
        if (attempt == 'retry') {
          manager.failedChannel = null;
          await tester.tap(find.text(l10n.retry));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 100));
        }
        if (attempt == 'replacement ready') {
          manager.failedChannel = null;
          await playReplacement('zdf');
          await tester.pump();
          expect(lastChannel(), 'ard');
        }
        await press(tester, LogicalKeyboardKey.channelUp);
        final repeated = attempt == 'retry' || attempt == 'replacement ready';
        expect(manager.playedChannelIds, ['ard', 'zdf', if (repeated) 'zdf', keptSports ? 'ard' : 'news24']);
        await tester.tap(find.byTooltip(l10n.guide));
        await tester.pump();
        final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
        expect(guide.initialFilter, keptSports ? sports : news);
      },
    );
  }

  testTvPlayer('a superseded initial Apple TV tune cannot fail a newer tune to the same station', (tester) async {
    final original = holdNextTune();
    final controls = await pumpGroupPlayer(tester, channels: const [ard, zdf]);
    for (final channel in [zdf, ard]) {
      await sendNativeAction(tester, 'selectChannel', channelId: channel.id);
      await tester.pumpAndSettle();
    }
    expect(manager.playedChannelIds, ['ard', 'zdf', 'ard']);
    expect(manager.bringupState.phase, PlaybackBringupPhase.ready);
    expect(controls.messages, isEmpty);

    await releaseAndSettle(tester, original);
    await tester.pump(const Duration(milliseconds: 300));
    expect(controls.messages, isEmpty);
    expect(controls.selected, 'ard');
  });

  for (final present in [false, true]) {
    testWidgets(present
        ? 'Apple TV presentation leaves the existing timeout prompt in Flutter'
        : 'initial Apple TV timeout keeps Retry focused before presentation', (tester) async {
      useTvLayout();
      final firstTune = holdNextTune();
      final controls = await pumpGroupPlayer(tester, presented: false);
      await expireTune(tester);
      final retry = find.widgetWithText(TextButton, l10n.retry);
      expect(retry, findsOneWidget);
      if (present) {
        await sendNativeAction(tester, 'presented');
        expect(controls.messages, isEmpty);
        expect(retry, findsOneWidget);
        firstTune.complete();
      } else {
        await tester.pump();
        String? focusedAction() {
          final context = FocusManager.instance.primaryFocus?.context;
          if (context == null || !context.mounted) return null;
          return (context.findAncestorWidgetOfExactType<TextButton>()?.child as Text?)?.data;
        }
        expect(focusedAction(), l10n.retry);
        await press(tester, LogicalKeyboardKey.arrowLeft);
        expect(focusedAction(), l10n.close);
        await press(tester, LogicalKeyboardKey.arrowRight);
        expect(focusedAction(), l10n.retry);
        await press(tester, LogicalKeyboardKey.select);
      }
      await tester.pumpAndSettle();
      if (!present) expect(manager.playedChannelIds, ['ard', 'ard']);
      expect(retry, findsNothing);
      await tester.pumpWidget(const SizedBox());
      if (!firstTune.isCompleted) firstTune.complete();
    });
  }

  testTvPlayer('native carousel updates a station logo adopted from the Guide', (tester) async {
    final controls = await pumpGroupPlayer(tester);
    expect(controls.cards.single['logoUrl'], isEmpty);
    final images = _ImageApi();
    final client = GetIt.instance<MediaServerClient>();
    when(() => client.imageApi).thenReturn(images);
    const logoUrl = 'https://server/logo';
    when(() => images.getPrimaryImageUrl('ard', maxHeight: 160, tag: 'new-logo'))
        .thenReturn(logoUrl);

    await openGuide(tester, native: true);
    final updated = GuideChannel.fromRawItem({...ardRow, 'ImageTags': {'Primary': 'new-logo'}});
    Navigator.of(tester.element(find.byType(LiveTvGuideScreen))).pop(
      GuidePlaybackSelection(channels: [updated], index: 0, filter: sports),
    );
    await tester.pumpAndSettle();

    expect(manager.playedChannelIds, ['ard']);
    expect(controls.cards.single['logoUrl'], logoUrl);
  });

  testTvPlayer('native carousel keeps named group order when a favorite changes', (tester) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.liveTvChannelSortBy, ChannelSortBy.favoritesFirst);
    final controls = await pumpGroupPlayer(tester, channels: const [news24, zdf], guideFilter: news);
    expect(controls.lineup, ['news24', 'zdf']);

    userDataSync.publish('zdf', {'IsFavorite': true});
    await tester.pumpAndSettle();

    expect(controls.lineup, ['news24', 'zdf']);
    expect(controls.cards.last['isFavorite'], isTrue);
  });

  for (final native in [false, true]) {
    for (final late in [false, true]) {
      testWidgets('Guide ignores a ready event during stop (native: $native, late: $late)', (tester) async {
        useTvLayout();
        await pumpGroupPlayer(tester, native: native);
        final play = holdNextTune();
        await tuneZdf(tester, native: native);
        expect(manager.bringupState.phase, PlaybackBringupPhase.opening);
        if (late) await tester.pump(const Duration(seconds: 36));

        final teardown = holdStop();
        late Future<void> stopped;
        manager.onReadyPublished = () => stopped = manager.stop(userInitiated: false);
        await releaseAndSettle(tester, play);
        expect(lastChannel(), 'ard');

        await tester.pumpWidget(const SizedBox());
        teardown.complete();
        await stopped;
      });
    }
  }

  testWidgets('closing Apple TV during native resume cancels a same-station Guide tune', (tester) async {
    useTvLayout();
    manager.failedChannel = ard.id;
    final controls = await pumpGroupPlayer(tester);
    await tester.pumpAndSettle();
    expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    final resume = controls.pendingResume = Completer<void>();

    await openGuide(tester, native: true);
    await tester.tap(find.widgetWithText(EpgChannelCell, 'Das Erste').hitTestable().last);
    await tester.pumpAndSettle();
    expect(controls.resuming, isTrue);
    expect(manager.playedChannelIds, ['ard']);

    await tester.pumpWidget(const SizedBox());
    await releaseAndSettle(tester, resume);
    expect(manager.playedChannelIds, ['ard']);
  });

  for (final late in [false, true]) {
    testTvPlayer('native category Guide shows the playing programme (late: $late)', (tester) async {
      await pumpGroupPlayer(tester, guideFilter: (GuideFilter.sports, null),
          carouselChannels: const [{'Id': 'ard', 'Name': 'Das Erste'}]);
      final api = GetIt.instance<MediaServerClient>().liveTvApi;
      final now = DateTime.now();
      var requestedSports = false;
      final schedule = Completer<void>();
      guideRequest(api, sports: true).thenAnswer((call) async {
        if (call.namedArguments[#isSports] == true) {
          requestedSports = true;
          return {'Items': []};
        }
        if (late) await schedule.future;
        return airingProgramme('local-news', 'ard', 'Local News', now, minutesAgo: 10, minutesLeft: 20);
      });
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump(const Duration(seconds: 1));
      final opened = await openGuide(tester, native: true);
      expect(requestedSports, isTrue);
      if (late) {
        expect(opened.currentProgram, isNull);
        schedule.complete();
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpAndSettle();
      }
      final guide = tester.widget<LiveTvGuideScreen>(find.byType(LiveTvGuideScreen));
      expect(guide.currentProgram?.name, 'Local News');
      expect(find.text('Local News'), findsNWidgets(2));
    });
  }

  for (final newSession in [false, true]) {
    testTvPlayer(
      'native in-player Guide commits the group after a startup fallback (new session: $newSession)',
      (tester) async {
        final controls = await pumpGroupPlayer(tester);
        await openNews(tester, native: true);
        expect(manager.playedChannelIds, ['ard']);
        final ready = holdNextTune();
        await tapZdf(tester);
        await tester.pump();
        manager.publishBringup(zdfState(PlaybackBringupPhase.failed, manager.bringupState.sessionToken));
        await tester.pump();
        manager.fallbackOpensNewSession = newSession;
        await releaseAndSettle(tester, ready);
        expect(manager.playedChannelIds, ['ard', 'zdf']);
        expect(controls.lineup, ['zdf', 'news24']);
        await sendNativeAction(tester, 'selectChannel', channelId: 'news24');
        await tester.pump(const Duration(milliseconds: 300));
        await tester.pumpAndSettle();
        expect(manager.playedChannelIds, ['ard', 'zdf', 'news24']);
      },
    );
  }

  for (final readyBeforeFailure in [false, true]) {
    testTvPlayer('native Guide keeps the active group after a failed tune (saw Ready: $readyBeforeFailure)', (tester) async {
      final controls = await pumpGroupPlayer(tester);

      manager.readyBeforeFailure = readyBeforeFailure;
      await failZdfTune(tester, native: true);

      expect(manager.playedChannelIds, ['ard', 'zdf']);
      expect(controls.lineup, ['ard']);
      expect(lastChannel(), 'ard');

      manager.failedChannel = null;
      await sendNativeAction(tester, 'messageAction');
      await tester.pumpAndSettle();

      expect(manager.playedChannelIds, ['ard', 'zdf', 'zdf']);
      expect(controls.lineup, ['zdf', 'news24']);
      expect(lastChannel(), 'zdf');
    });
  }

  testTvPlayer('Channel Up skips a failed Guide station in the active lineup', (tester) async {
    stubGuideGroups(news24Groups: const {});
    await pumpPlayer(tester);
    await failZdfTune(tester, fromSports: false);

    await pressAndSettle(tester, LogicalKeyboardKey.channelUp);

    expect(manager.playedChannelIds, ['ard', 'zdf', 'ard']);
  });

  for (final throws in [false, true]) {
    testTvPlayer('native quality recovery adopts the failed Guide selection (throws: $throws)', (tester) async {
      manager.throwAfterFailure = throws;
      final controls = await pumpGroupPlayer(tester);
      await failZdfTune(tester, native: true);
      expect(controls.lineup, ['ard']);
      expect(lastChannel(), 'ard');
      final request = manager.playbackRequestRevision;
      final session = manager.playbackSessionToken;

      await sendNativeAction(tester, 'setBitrate', mbps: 2);
      expect(manager.bitrates, [2]);
      manager.publishBringup(zdfState(PlaybackBringupPhase.opening, session + 1));
      manager.publishBringup(zdfState(PlaybackBringupPhase.ready, session + 1));
      await tester.pump(const Duration(milliseconds: 350));
      expect(manager.playbackRequestRevision, request);
      expect(controls.lineup, ['zdf', 'news24']);
      expect(controls.selected, 'zdf');
      expect(lastChannel(), 'zdf');
    });
  }

  testTvPlayer('after a failed Guide tune the native carousel uses the old lineup', (tester) async {
    final controls = await pumpGroupPlayer(tester, channels: const [ard, zdf, news24]);
    await failZdfTune(tester, native: true);

    expect(controls.lineup, ['ard', 'zdf', 'news24']);
    expect(controls.selected, 'ard');
    await sendNativeAction(tester, 'selectChannel', channelId: news24.id);
    await tester.pump(const Duration(milliseconds: 350));

    expect(manager.playedChannelIds, ['ard', 'zdf', 'news24']);
    expect(controls.lineup, ['ard', 'zdf', 'news24']);
    expect(controls.selected, 'news24');
  });

  for (final outcome in [
    'same session',
    'automatic fallback',
    'intermediate failure',
    'queued failure',
    'unrelated tune',
    'queued Flutter message',
  ]) {
    testWidgets('native Guide adopts only its own late tune ($outcome)', (tester) async {
      useTvLayout();
      final controls = await pumpGroupPlayer(tester, carouselChannels: const [ardRow]);
      final api = GetIt.instance<MediaServerClient>().liveTvApi;
      guideRequest(api).thenAnswer((_) async =>
          airingProgramme('local-news', 'ard', 'Local News', DateTime.now(), minutesAgo: 10, minutesLeft: 20));
      await tester.pump(ChannelCarouselPrewarm.settleDelay);
      await tester.pump(const Duration(seconds: 1));
      expect(controls.metadata['topSubtitle'], 'Local News');
      final ready = holdNextTune();
      await tuneZdf(tester);
      expect(manager.playedChannelIds, ['ard', 'zdf']);
      expect(manager.bringupState.phase, PlaybackBringupPhase.opening);
      expect(controls.metadata['topTitle'], zdf.name);
      expect(controls.metadata['liveChannelNumber'], zdfRow['ChannelNumber']);
      expect(controls.metadata['isFavorite'], zdf.isFavorite);
      expect(controls.metadata['topSubtitle'], isEmpty);
      expect(controls.metadata['liveProgram'], isNull);
      expect(controls.metadata['liveRecord'], isNull);
      expect(controls.lineup, ['ard']);
      final token = manager.bringupState.sessionToken!;
      final queuedMessage = outcome == 'queued Flutter message';
      final messenger = ScaffoldMessenger.of(tester.element(find.byType(AppleTvLiveTvPlayerHostScreen)));
      if (queuedMessage) {
        await GetIt.instance<NativeApplePlayerBackend>().suspendPlayer();
        messenger.showSnackBar(const SnackBar(content: Text('Other message'), duration: Duration(minutes: 1)));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
      }
      await expireTune(tester);
      expect(controls.messages, queuedMessage ? isEmpty : [l10n.retry]);
      if (queuedMessage) expect(find.widgetWithText(TextButton, l10n.retry), findsOneWidget);

      await ignoreOldReady(tester, token - 1);

      switch (outcome) {
        case 'same session':
        case 'queued Flutter message':
          ready.complete();
        case 'automatic fallback':
          for (final phase in [PlaybackBringupPhase.resolving, PlaybackBringupPhase.ready]) {
            manager.publishBringup(zdfState(phase, token + 1));
            await tester.pump();
          }
        case 'intermediate failure':
          manager.publishBringup(zdfState(PlaybackBringupPhase.failed, token));
          await tester.pump();
          expect(lastChannel(), 'ard');
          ready.complete();
        case 'queued failure':
          manager.publishBringup(zdfState(PlaybackBringupPhase.ready, token));
          manager.publishBringup(zdfState(PlaybackBringupPhase.failed, token));
          await tester.pump();
          expect(controls.lineup, ['ard']);
          expect(lastChannel(), 'ard');
          manager.publishBringup(zdfState(PlaybackBringupPhase.ready, token + 1));
        case 'unrelated tune':
          await playReplacement('zdf');
      }
      await tester.pumpAndSettle();
      if (queuedMessage) {
        expect(find.text('Other message'), findsOneWidget);
        expect(find.widgetWithText(TextButton, l10n.retry), findsNothing);
      }
      final matched = outcome != 'unrelated tune';
      expect(controls.lineup, matched ? ['zdf', 'news24'] : ['ard']);
      expect(lastChannel(), matched ? 'zdf' : 'ard');
      expect(controls.messages, queuedMessage ? isEmpty : [l10n.retry]);
      if (matched) {
        await sendNativeAction(tester, 'messageAction');
        expect(manager.playedChannelIds, ['ard', 'zdf']);
      }
      await tester.pumpWidget(const SizedBox());
      if (!ready.isCompleted) ready.complete();
    });
  }

  testTvPlayer('native Guide recovers after timeout before a session opens', (tester) async {
    final controls = await pumpGroupPlayer(tester);
    final previousToken = manager.bringupState.sessionToken;
    final teardown = manager.nextTuneTeardown = Completer<void>();
    await tuneZdf(tester);
    expect(manager.bringupState.phase, PlaybackBringupPhase.stoppingPrevious);
    await expireTune(tester);
    expect(lastChannel(), 'ard');
    await ignoreOldReady(tester, previousToken);

    await releaseAndSettle(tester, teardown);
    expect(lastChannel(), 'zdf');
    expect(controls.lineup, ['zdf', 'news24']);
    expect(controls.messages, [l10n.retry]);
    await sendNativeAction(tester, 'messageAction');
    expect(manager.playedChannelIds, ['ard', 'zdf']);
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
  Future<GoRouter> pumpRoutedPlayer(
    WidgetTester tester,
    String from, {
    List<GuideChannel> channels = const [ard],
    GuideFilterChoice guideFilter = (GuideFilter.all, null),
    ValueChanged<GuidePlaybackResult?>? onReturn,
    bool native = false,
  }) async {
    if (native) stubNativeBackend(tester);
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
        for (final path in [
          Destinations.home,
          Destinations.liveTvGuide,
          Destinations.liveTvRecordings,
        ])
          GoRoute(path: path, builder: (_, _) => Text('page $path')),
        GoRoute(
          path: Destinations.liveTvPlayer,
          builder: (_, _) => native
              ? AppleTvLiveTvPlayerHostScreen(channels: channels, startIndex: 0, guideFilter: guideFilter)
              : LiveTvPlayerScreen(channels: channels, startIndex: 0, guideFilter: guideFilter),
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
    unawaited(router.push<GuidePlaybackResult>(Destinations.liveTvPlayer).then((result) => onReturn?.call(result)));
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

  testWidgets('Close leaves the Apple TV player after a timeout before presentation', (tester) async {
    final firstTune = holdNextTune();
    final returned = <GuidePlaybackResult?>[];
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide, native: true, onReturn: returned.add);
    await expireTune(tester);
    await tester.tap(find.widgetWithText(TextButton, l10n.close));
    await tester.pumpAndSettle();

    expect(topLocation(router), Destinations.liveTvGuide);
    expect(returned, [null]);
    firstTune.complete();
    await tester.pump();
    expect(manager.state.isPlaying, isFalse);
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

  testWidgets('Stop waits for a covering dialog and ignores playback commands', (tester) async {
    final returned = <GuidePlaybackResult?>[];
    final router = await pumpRoutedPlayer(
      tester, Destinations.liveTvGuide, channels: const [ard, zdf], onReturn: returned.add,
    );
    expect(topLocation(router), Destinations.liveTvPlayer);

    final teardown = holdStop();
    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    await tester.tap(find.byTooltip(l10n.bitrate));
    await tester.pump();
    expect(find.text(l10n.bitrateValueMbps(20)), findsNothing);
    await press(tester, LogicalKeyboardKey.channelUp);
    await tester.tap(find.byTooltip(l10n.guide));
    await tester.pump();
    final openedGuide = find.byType(LiveTvGuideScreen).evaluate().isNotEmpty;
    final coveringDialog = showDialog<int>(
      context: tester.element(find.byType(LiveTvPlayerScreen)),
      builder: (_) => const AlertDialog(content: Text('Other dialog')),
    );
    await tester.pump(const Duration(milliseconds: 300));
    teardown.complete();
    await tester.pump(const Duration(milliseconds: 500));

    expect(manager.stops, 1);
    expect(manager.playedChannelIds, ['ard']);
    expect(openedGuide, isFalse);
    final dialog = find.text('Other dialog');
    expect(dialog, findsOneWidget);
    expect(returned, isEmpty);
    Navigator.of(tester.element(dialog)).pop(1);
    await tester.pumpAndSettle();
    expect(await coveringDialog, 1);
    expect(topLocation(router), Destinations.liveTvGuide);
    expect(returned, [(channelId: 'ard', filter: (GuideFilter.all, null))]);
  });

  testTvPlayer('a replacement during Stop invalidates the saved Guide result', (tester) async {
    final returned = <GuidePlaybackResult?>[];
    await pumpRoutedPlayer(tester, Destinations.liveTvGuide, onReturn: returned.add);
    final teardown = holdStop();
    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    expect(manager.stops, 1);
    await playReplacement('new');
    await releaseAndSettle(tester, teardown);
    expect(returned, [null]);
  });

  for (final afterReady in [false, true]) {
    testTvPlayer('Back reports a native tune recovered by changing quality (after ready: $afterReady)', (tester) async {
      final returned = <GuidePlaybackResult?>[];
      await pumpRoutedPlayer(
        tester, Destinations.liveTvGuide, native: true, channels: const [ard, zdf],
        guideFilter: sports, onReturn: returned.add,
      );
      await sendNativeAction(tester, 'presented');
      if (!afterReady) manager.failedChannel = zdf.id;
      await sendNativeAction(tester, 'selectChannel', channelId: zdf.id);
      await tester.pumpAndSettle();
      if (afterReady) {
        expect(manager.bringupState.phase, PlaybackBringupPhase.ready);
        manager.publishBringup(zdfState(PlaybackBringupPhase.failed, manager.playbackSessionToken));
        await tester.pump();
      }
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);

      await sendNativeAction(tester, 'setBitrate', mbps: 2);
      final session = manager.playbackSessionToken + 1;
      manager.publishBringup(zdfState(PlaybackBringupPhase.opening, session));
      manager.publishBringup(zdfState(PlaybackBringupPhase.ready, session));
      await tester.pump(const Duration(milliseconds: 350));
      await sendNativeAction(tester, 'userExited');
      await tester.pumpAndSettle();
      expect(returned, [(channelId: 'zdf', filter: sports)]);
    });
  }

  for (final native in [false, true]) {
    for (final outcome in [
      'ready', 'failed', 'ready then failed', 'late ready', 'recovery starting', 'replaced after ready',
      'group ready', 'group failed',
      if (!native) 'replaced after failure',
    ]) {
      testWidgets(
        'Back reports the current tune result (native: $native, $outcome)',
        (tester) async {
          final failed = outcome.endsWith('failed') || outcome == 'replaced after failure';
          final replaced = outcome.startsWith('replaced');
          final late = outcome == 'late ready';
          final groupTune = outcome.startsWith('group');
          if (groupTune) stubGuideGroups(carouselChannels: const [ardRow, zdfRow, newsRow]);
          final returned = <GuidePlaybackResult?>[];
          final router = await pumpRoutedPlayer(
            tester, Destinations.liveTvGuide, channels: groupTune ? const [ard] : const [ard, zdf],
            guideFilter: groupTune ? sports : (GuideFilter.all, null), native: native, onReturn: returned.add,
          );
          if (failed) {
            manager.failedChannel = 'zdf';
            manager.readyBeforeFailure = outcome == 'ready then failed';
          }
          final ready = late ? holdNextTune() : null;
          if (native) await sendNativeAction(tester, 'presented');
          if (groupTune) {
            await openNews(tester, native: native);
            await tapZdf(tester);
          } else if (native) {
            await sendNativeAction(tester, 'selectChannel', channelId: 'zdf');
          } else {
            await press(tester, LogicalKeyboardKey.channelUp);
          }
          if (ready != null) {
            manager.state.setPlaying(false);
            await tester.pump();
            await expireTune(tester);
            if (!native) {
              expect(find.text(l10n.retry), findsOneWidget);
              manager.state.setPlaying(true);
              await tester.pump();
              expect(find.text(l10n.retry), findsOneWidget);
            }
            ready.complete();
          }
          await tester.pumpAndSettle();
          if (!native && late) expect(find.text(l10n.retry), findsNothing);
          expect(manager.playedChannelIds, ['ard', 'zdf']);
          final phase = failed ? PlaybackBringupPhase.failed : PlaybackBringupPhase.ready;
          expect(manager.bringupState.phase, phase);
          if (replaced) {
            await playReplacement('new');
            await tester.pumpAndSettle();
            if (failed) expect(find.text(l10n.retry), findsOneWidget);
          }
          if (outcome == 'recovery starting') {
            // Decoder recovery retires the old session before publishing a new one.
            manager._session++;
          }

          if (native) {
            await sendNativeAction(tester, 'userExited');
          } else {
            if (groupTune) {
              // The mini-guide's close suppresses Back briefly in wall time.
              await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 750)));
            }
            await tester.binding.handlePopRoute();
            await tester.pumpAndSettle();
            if (topLocation(router) == Destinations.liveTvPlayer) {
              await tester.binding.handlePopRoute();
            }
          }
          await tester.pumpAndSettle();
          expect(topLocation(router), Destinations.liveTvGuide);
          expect(returned, [
            failed || replaced ? null : (channelId: 'zdf', filter: groupTune ? news : (GuideFilter.all, null)),
          ]);
        },
      );
    }
  }

  testWidgets('a bitrate selection is ignored while the player is leaving', (tester) async {
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    final guide = await openGuide(tester);
    guide.onClose!();
    await tester.pumpAndSettle();
    await press(tester, LogicalKeyboardKey.arrowDown);
    await tester.tap(find.byTooltip(l10n.bitrate));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    final bitrate = find.text(l10n.bitrateValueMbps(20));
    final teardown = holdStop();
    unawaited(guide.onOpenRecordings!());
    await tester.pump();
    Navigator.of(tester.element(bitrate)).pop<int>(2);
    await tester.pump();
    await releaseAndSettle(tester, teardown);

    expect(manager.bitrates, isEmpty);
    expect(topLocation(router), Destinations.liveTvRecordings);
  });

  testWidgets('terminal live recovery displays Retry after retiring its session', (tester) async {
    await pumpPlayer(tester);
    await manager.stop(userInitiated: false);
    publishArdFailure();
    await tester.pump();
    expect(find.text(l10n.retry), findsOneWidget);
    await tester.tap(find.text(l10n.retry));
    await tester.pumpAndSettle();
    expect(manager.playedChannelIds, ['ard', 'ard']);
    expect(find.text(l10n.retry), findsNothing);
  });

  testWidgets('Recordings exit does not return a tune already marked failed', (tester) async {
    final returned = <GuidePlaybackResult?>[];
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide, onReturn: returned.add);
    final guide = await openGuide(tester);
    expect(manager.bringupState.phase, PlaybackBringupPhase.ready);

    publishArdFailure();
    unawaited(guide.onOpenRecordings!());
    await tester.pumpAndSettle();

    expect(topLocation(router), Destinations.liveTvRecordings);
    expect(returned, [null]);
  });

  testWidgets('Android PiP exit keeps the Guide alive until Browse closes', (tester) async {
    PlatformDetection.setTvMode(false);
    stubGuideGroups();
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await openGuide(tester);
    await tester.tap(find.byTooltip(l10n.filters).hitTestable());
    await tester.pumpAndSettle();
    expect(find.byType(GuideFilterPicker), findsOneWidget);
    final lifecycle = tester.binding.handleAppLifecycleStateChanged;
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.hidden);
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'org.moonfin.androidtv/pip',
      const StandardMethodCodec().encodeMethodCall(const MethodCall('onPiPAction', 'dismissed')),
      (_) {},
    );
    await tester.pump();
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(manager.stops, 1);
    expect(find.byType(GuideFilterPicker), findsOneWidget);
    expect(find.byType(LiveTvGuideScreen), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('Browse cannot open while the embedded Guide is stopping playback', (tester) async {
    stubGuideGroups();
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide);
    await openGuide(tester);
    final browse = find.byTooltip(l10n.filters).hitTestable();
    expect(browse, findsOneWidget);

    final teardown = holdStop();
    await pressUnmapped(tester, LogicalKeyboardKey.mediaStop);
    expect(manager.stops, 1);
    await tester.tap(browse);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    final openedBrowse = find.byType(GuideFilterPicker).evaluate().isNotEmpty;

    teardown.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(openedBrowse, isFalse);
    expect(topLocation(router), Destinations.liveTvGuide);
  });

  testWidgets('a failed exit leaves the embedded Guide open and lets Recordings retry', (tester) async {
    final returned = <GuidePlaybackResult?>[];
    final router = await pumpRoutedPlayer(tester, Destinations.liveTvGuide, onReturn: returned.add);
    final guide = await openGuide(tester);

    manager.failNextStop = true;
    await expectLater(guide.onOpenRecordings!(), throwsStateError);
    await tester.pumpAndSettle();

    expect(topLocation(router), Destinations.liveTvPlayer);
    expect(find.byType(LiveTvGuideScreen), findsOneWidget);
    expect(returned, isEmpty);
    expect(guide.canOpenFilterPicker!(), isTrue);

    unawaited(guide.onOpenRecordings!());
    await tester.pumpAndSettle();
    expect(manager.stops, 2);
    expect(topLocation(router), Destinations.liveTvRecordings);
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
