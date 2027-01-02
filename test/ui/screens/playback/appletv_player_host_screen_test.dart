import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/playback/playback_lifecycle_handler.dart';
import 'package:moonfin/ui/screens/playback/appletv_livetv_player_host_screen.dart';
import 'package:moonfin/ui/screens/playback/appletv_player_host_screen.dart';
import 'package:moonfin/ui/widgets/playback/player_loading_overlay.dart';
import 'package:moonfin/ui/widgets/playback/track_picker.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/watch_party/silo_watch_party_manager.dart';
import 'package:playback_core/playback_core.dart';

import '../../../util/media_segment_fakes.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _SegmentClient extends Fake implements MediaServerClient {
  final items = FakeItemsApi();

  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  ItemsApi get itemsApi => items;

  @override
  ImageApi get imageApi => _EmptyImageApi();

  @override
  TrickplayApi? get trickplayApi => null;
}

class _EmptyImageApi extends Fake implements ImageApi {}

class _ArtClient extends Fake implements MediaServerClient {
  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  String get baseUrl => '';

  @override
  ImageApi get imageApi => _EchoImageApi();

  @override
  TrickplayApi? get trickplayApi => null;
}

class _EchoImageApi extends Fake implements ImageApi {
  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'Primary/$itemId/$tag';

  @override
  String getLogoImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      'Logo/$itemId/$tag';
}

class _InParty extends SiloWatchPartyManager {
  _InParty(super.playbackManager);

  @override
  bool get controlsPlayback => true;
}

class _CaptionEngine extends Fake implements PlayerBackend {
  final _tracksChanged = StreamController<void>.broadcast();

  @override
  List<EmbeddedCaptionTrack> embeddedCaptionTracks = const [];

  @override
  Stream<void> get tracksChangedStream => _tracksChanged.stream;

  final on = <int>[];

  @override
  Duration get duration => Duration.zero;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async => on.add(id);

  void findCaptions() {
    embeddedCaptionTracks = const [EmbeddedCaptionTrack(id: 1, label: 'CC1')];
    _tracksChanged.add(null);
  }
}

const _control = MethodChannel('moonfin/native_apple_player_control');
const _events = MethodChannel('moonfin/native_apple_player_events');

class _Lifecycle extends Fake implements PlaybackLifecycleHandler {
  final staleReturns = StreamController<void>.broadcast();

  @override
  Stream<void> get staleReturnStream => staleReturns.stream;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => registerFallbackValue(Duration.zero));

  late _MockPlaybackManager manager;
  late QueueService queue;
  late PlayerState playerState;
  late StreamController<PlaybackBringupState> bringupController;
  late StreamController<void> audioUnsupported;

  setUp(() {
    manager = _MockPlaybackManager();
    queue = QueueService();
    playerState = PlayerState();
    bringupController = StreamController<PlaybackBringupState>.broadcast();
    audioUnsupported = StreamController<void>.broadcast();

    when(() => manager.bringupState).thenReturn(
      const PlaybackBringupState(phase: PlaybackBringupPhase.preparing),
    );
    when(
      () => manager.bringupStateStream,
    ).thenAnswer((_) => bringupController.stream);
    when(() => manager.queueService).thenReturn(queue);
    when(
      () => manager.sessionEndedStream,
    ).thenAnswer((_) => const Stream<void>.empty());
    when(
      () => manager.endedByServerStream,
    ).thenAnswer((_) => const Stream<String>.empty());
    when(
      () => manager.audioUnsupportedStream,
    ).thenAnswer((_) => audioUnsupported.stream);
    when(
      () => manager.finishedItemStopStream,
    ).thenAnswer((_) => const Stream<dynamic>.empty());
    when(
      () => manager.reconnectingStream,
    ).thenAnswer((_) => const Stream<bool>.empty());
    when(
      () => manager.backendChangedStream,
    ).thenAnswer((_) => const Stream<PlayerBackend>.empty());
    when(() => manager.state).thenReturn(playerState);
    when(() => manager.secondarySubtitleOffset).thenReturn(0.0);
    when(
      () => manager.stop(userInitiated: any(named: 'userInitiated')),
    ).thenAnswer((_) async {});

    GetIt.instance.registerSingleton<PlaybackManager>(manager);
  });

  tearDown(() async {
    await GetIt.instance.reset();
    await bringupController.close();
    await audioUnsupported.close();
    queue.dispose();
    playerState.dispose();
  });

  Future<void> registerPrefs() async {
    GetIt.instance.registerSingleton<UserPreferences>(await testPrefs());
  }

  /// Returns the list that fills with every call made to the native player.
  Future<List<MethodCall>> registerBackend(WidgetTester tester) async {
    await registerPrefs();
    final backend = NativeApplePlayerBackend(GetIt.instance<UserPreferences>());
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);
    when(() => manager.subtitleIsBurnedIn).thenReturn(false);

    final calls = <MethodCall>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, (call) async {
      calls.add(call);
      return null;
    });
    messenger.setMockMethodCallHandler(_events, (_) async => null);
    addTearDown(() {
      messenger.setMockMethodCallHandler(_control, null);
      messenger.setMockMethodCallHandler(_events, null);
    });
    return calls;
  }

  Future<void> pumpHost(
    WidgetTester tester, {
    Widget host = const AppleTvPlayerHostScreen(),
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: host,
      ),
    );
    await tester.pump();
  }

  Future<_CaptionEngine> pumpLiveHost(WidgetTester tester) async {
    GetIt.instance.registerSingleton<MediaServerClient>(_ArtClient());
    final engine = _CaptionEngine();
    when(() => manager.backend).thenReturn(engine);
    when(
      () => manager.liveRecoveryStatusStream,
    ).thenAnswer((_) => const Stream<LiveRecoveryStatus?>.empty());
    await pumpHost(
      tester,
      host: const AppleTvLiveTvPlayerHostScreen(
        channels: [GuideChannel(id: 'news', name: 'News', rawData: {})],
        startIndex: 0,
      ),
    );
    return engine;
  }

  Future<void> sendEvent(
    WidgetTester tester,
    Map<String, Object?> event,
  ) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      _events.name,
      const StandardMethodCodec().encodeSuccessEnvelope(event),
      (_) {},
    );
    await tester.pump();
  }

  /// Returns the calls the press made to the native player.
  Future<Iterable<String>> pressC(
    WidgetTester tester,
    List<MethodCall> calls,
  ) async {
    calls.clear();
    await sendEvent(tester, {'event': 'toggleSubtitles'});
    return calls.map((call) => call.method);
  }

  testWidgets('tvOS host refreshes subtitle appearance and routes segment controls', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await prefs.set(UserPreferences.mediaSegmentActions, 'intro:askToSkip');
    final client = _SegmentClient();
    client.items.segments = [
      segmentJson(id: 'intro', type: 'Intro', startMs: 5000, endMs: 10000),
    ];
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    when(() => manager.playbackDeferredToExternalPlayer).thenReturn(false);
    when(() => manager.seekTo(any())).thenAnswer((_) async {});
    when(() => manager.nextInQueue()).thenAnswer((_) async => queue.next());
    when(
      () => manager.configureSecondarySubtitleStyle(
        fontSize: any(named: 'fontSize'),
        verticalOffset: any(named: 'verticalOffset'),
        textColor: any(named: 'textColor'),
      ),
    ).thenAnswer((_) async {});

    queue.setQueue([
      {'Id': 'intro', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
      {'Id': 'short', '__moonfinIsPreroll': true, 'RunTimeTicks': 50000000},
      {'Id': 'movie', 'RunTimeTicks': 900000000},
    ]);
    await pumpHost(tester);

    calls.clear();

    await prefs.set(UserPreferences.secondarySubtitleSizeAdjustment, 10.0);
    await tester.pump();
    final updates = calls.where((call) => call.method == 'setUiMetadata').toList();
    expect(updates, hasLength(1));
    final metadata = updates.single.arguments as Map;
    expect((metadata['subtitleControls'] as Map)['sizeAdjustment'], 10.0);

    calls.clear();
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await tester.pump();
    expect(calls.where((call) => call.method == 'setUiMetadata'), isEmpty);

    await prefs.set(UserPreferences.cinemaModeSkipEnabled, false);
    await tester.pump();
    playerState.setPosition(const Duration(seconds: 6));
    await tester.pump();
    expect(calls.where((c) => c.method == 'showSkipSegment').length, 1);
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await tester.pump();
    await sendEvent(tester, {'event': 'skipSegment'});
    verifyNever(() => manager.seekTo(any()));
    await sendEvent(tester, {'event': 'seek', 'positionMs': 8000});
    verify(() => manager.seekTo(const Duration(seconds: 8))).called(1);
    await sendEvent(tester, {
      'event': 'seek',
      'positionMs': 30000,
      'isForwardSkip': true,
    });
    verify(() => manager.nextInQueue()).called(1);
    expect(queue.currentIndex, 1);
    await tester.pump(const Duration(milliseconds: 400));
    await sendEvent(tester, {
      'event': 'seek',
      'positionMs': 35000,
      'isForwardSkip': true,
    });
    verify(() => manager.nextInQueue()).called(1);
    expect(queue.currentIndex, 2);
    await sendEvent(tester, {
      'event': 'seek',
      'positionMs': 13000,
      'isForwardSkip': true,
    });
    verify(() => manager.seekTo(const Duration(seconds: 13))).called(1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('keeps the audio button in a Watch Party', (tester) async {
    final calls = await registerBackend(tester);
    GetIt.instance.registerSingleton<SiloWatchPartyManager>(_InParty(manager));
    queue.setQueue([
      {'Id': 'movie', 'RunTimeTicks': 900000000, 'PlaylistItemId': '1'},
    ]);
    await pumpHost(tester);

    final metadata = calls.lastWhere((c) => c.method == 'setUiMetadata');
    expect((metadata.arguments as Map)['osdButtons'], contains('audio'));
    // The room moves the queue, so this player offers no way to.
    expect((metadata.arguments as Map)['canBrowseQueue'], isFalse);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('C opens the subtitle menu when there is a track to pick', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    var streams = <Map<String, dynamic>>[
      {'Type': 'Subtitle', 'Index': 2, 'Language': 'eng'},
    ];
    when(
      () => manager.currentOfflineMetadata,
    ).thenAnswer((_) => {'MediaStreams': streams});
    queue.setQueue([
      {'Id': 'movie', 'RunTimeTicks': 900000000},
    ]);
    await pumpHost(tester);

    expect(await pressC(tester, calls), ['showSubtitleMenu']);
    streams = [];
    expect(await pressC(tester, calls), ['showToast']);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('lists the captions inside a film after its subtitles', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    final engine = _CaptionEngine();
    var subtitle = 2;
    when(() => manager.backend).thenReturn(engine);
    when(() => manager.subtitleStreamIndex).thenAnswer((_) => subtitle);
    when(() => manager.disableSubtitles()).thenAnswer((_) async {
      subtitle = -1;
    });
    when(() => manager.changeSubtitleTrack(any())).thenAnswer((call) async {
      subtitle = call.positionalArguments.single as int;
    });
    when(() => manager.currentOfflineMetadata).thenReturn({
      'MediaStreams': [
        {'Type': 'Subtitle', 'Index': 2, 'DisplayTitle': 'English'},
      ],
    });
    queue.setQueue([
      {'Id': 'movie', 'RunTimeTicks': 900000000},
    ]);
    await pumpHost(tester);
    engine.findCaptions();
    await tester.pump();

    List<Map> rows() {
      final metadata = calls.lastWhere((c) => c.method == 'setUiMetadata');
      return ((metadata.arguments as Map)['subtitleTracks'] as List).cast();
    }

    /// The row the menu marks once [index] is picked.
    Future<String?> pick(int index) async {
      await sendEvent(tester, {'event': 'selectSubtitle', 'index': index});
      await tester.pump(const Duration(milliseconds: 400));
      return rows().where((row) => row['selected'] == true).singleOrNull?['label']
          as String?;
    }

    expect(rows().map((row) => row['label']), ['English', 'CC1']);
    expect(rows().map((row) => row['selected']), [true, false]);
    final caption = rows().last['index'] as int;
    expect(await pick(caption), 'CC1');
    expect(subtitle, -1);
    expect(engine.on, [1]);
    expect(await pick(2), 'English');
    expect(await pick(caption), 'CC1');
    expect(await pick(-1), isNull);

    await tester.pumpWidget(const SizedBox());
    expect(TrackPicker.captions, isNull);
  });

  testWidgets('the subtitle switch opens the menu for a film that only has '
      'captions', (tester) async {
    final calls = await registerBackend(tester);
    final engine = _CaptionEngine();
    when(() => manager.backend).thenReturn(engine);
    queue.setQueue([
      {'Id': 'movie', 'RunTimeTicks': 900000000},
    ]);
    await pumpHost(tester);
    expect(await pressC(tester, calls), ['showToast']);

    engine.findCaptions();
    await tester.pump();
    expect(await pressC(tester, calls), ['showSubtitleMenu']);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('C opens the subtitle menu once a live channel has captions', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    final engine = await pumpLiveHost(tester);
    expect(await pressC(tester, calls), ['showToast']);

    engine.findCaptions();
    await tester.pump();
    final metadata =
        calls.lastWhere((c) => c.method == 'setUiMetadata').arguments as Map;
    expect((metadata['subtitleTracks'] as List).single['label'], 'CC1');
    expect(await pressC(tester, calls), ['showSubtitleMenu']);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  for (final live in [false, true]) {
    testWidgets("says an audio track can't play and marks the one that does, "
        '${live ? 'live TV' : 'film'}', (tester) async {
      final calls = await registerBackend(tester);
      var selected = 2;
      when(() => manager.audioStreamIndex).thenAnswer((_) => selected);
      when(() => manager.currentResolution).thenReturn(
        const StreamResolutionResult(
          streamUrl: '',
          mediaSourceId: '',
          playMethod: StreamPlayMethod.directPlay,
          mediaStreams: [
            {'Type': 'Audio', 'Index': 1, 'Language': 'eng'},
            {'Type': 'Audio', 'Index': 2, 'Language': 'fra'},
          ],
        ),
      );
      await (live ? pumpLiveHost(tester) : pumpHost(tester));
      await sendEvent(tester, {'event': 'presented'});

      calls.clear();
      selected = 1;
      audioUnsupported.add(null);
      await tester.pump();
      Map sent(String method) =>
          calls.singleWhere((c) => c.method == method).arguments as Map;
      final tracks = sent('setUiMetadata')['audioTracks'] as List;
      expect(tracks.map((track) => track['selected']), [true, false]);
      expect(sent('showMessage')['message'], 'Audio codec is not supported.');
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('opens a playlist queue in the native panel and plays the pick', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    when(
      () => manager.bringupState,
    ).thenReturn(const PlaybackBringupState(phase: PlaybackBringupPhase.ready));
    when(() => manager.playFromQueue(any())).thenAnswer((_) async {});

    queue.setQueue([
      {'Id': 'a', 'Name': 'A', 'Type': 'Movie', 'PlaylistItemId': '1'},
      {'Id': 'b', 'Name': 'B', 'Type': 'Movie', 'PlaylistItemId': '2'},
    ]);
    await pumpHost(tester);
    final metadata =
        calls.lastWhere((c) => c.method == 'setUiMetadata').arguments as Map;
    expect(metadata['canBrowseQueue'], isTrue);

    await sendEvent(tester, {'event': 'openQueue'});
    final panel =
        calls.lastWhere((c) => c.method == 'showEpisodeBrowser').arguments
            as Map;
    expect(panel['title'], 'Playback queue');
    final rows = (panel['episodes'] as List).cast<Map>();
    expect(rows.map((row) => row['title']), ['A', 'B']);
    expect(rows.map((row) => row['playing']), [true, false]);

    await sendEvent(tester, {'event': 'selectEpisode', 'episodeId': '1:other'});
    verifyNever(() => manager.playFromQueue(any()));

    await sendEvent(tester, {'event': 'openQueue'});
    await sendEvent(tester, {
      'event': 'selectEpisode',
      'episodeId': rows[1]['id'],
    });
    verify(() => manager.playFromQueue(1)).called(1);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('sends the episode picture as Now Playing artwork', (
    tester,
  ) async {
    final calls = await registerBackend(tester);
    GetIt.instance.registerSingleton<MediaServerClient>(_ArtClient());
    queue.setQueue([
      {
        'Id': 'episode',
        'Type': 'Episode',
        'RunTimeTicks': 900000000,
        'ImageTags': {'Primary': 'still'},
        'SeriesId': 'series',
        'ParentLogoItemId': 'series',
        'ParentLogoImageTag': 'logo',
      },
    ]);
    await pumpHost(tester);

    final metadata =
        calls.lastWhere((c) => c.method == 'setUiMetadata').arguments as Map;
    expect(metadata['artworkUrl'], 'Primary/episode/still');
    expect(metadata['logoUrl'], 'Logo/series/logo');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('uses a white native spinner throughout tvOS bring-up', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AppleTvPlayerHostScreen()));

    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
    expect(find.byType(PlayerLoadingOverlay), findsNothing);
    final spinner = tester.widget<CupertinoActivityIndicator>(
      find.byType(CupertinoActivityIndicator),
    );
    expect(spinner.radius, 20);
    expect(spinner.color, Colors.white);

    bringupController.add(
      const PlaybackBringupState(phase: PlaybackBringupPhase.resolving),
    );
    await tester.pump();
    expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

    bringupController.add(
      const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
    );
    await tester.pump();
    expect(find.byType(CupertinoActivityIndicator), findsNothing);
  }, skip: !PlatformDetection.isAppleTV);

  testWidgets('shows the app loading screen off the television', (
    tester,
  ) async {
    await registerPrefs();
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AppleTvPlayerHostScreen(),
      ),
    );

    expect(find.byType(PlayerLoadingOverlay), findsOneWidget);
    expect(find.byType(CupertinoActivityIndicator), findsNothing);

    bringupController.add(
      const PlaybackBringupState(phase: PlaybackBringupPhase.ready),
    );
    await tester.pump();
    expect(find.byType(PlayerLoadingOverlay), findsNothing);
  }, skip: PlatformDetection.isAppleTV);

  testWidgets('removes launch feedback after startup failure', (tester) async {
    await registerPrefs();
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AppleTvPlayerHostScreen(),
      ),
    );

    bringupController.add(
      const PlaybackBringupState(phase: PlaybackBringupPhase.failed),
    );
    await tester.pump();

    expect(find.byType(CupertinoActivityIndicator), findsNothing);
    expect(find.byType(PlayerLoadingOverlay), findsNothing);
  });

  Future<void> openPlayer(WidgetTester tester) async {
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await registerPrefs();
    when(() => manager.playbackDeferredToExternalPlayer).thenReturn(false);
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const SizedBox()),
        GoRoute(
          path: '/play',
          builder: (_, _) => const AppleTvPlayerHostScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    router.push('/play');
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('closes a paused player left in the background on iOS', (
    tester,
  ) async {
    await openPlayer(tester);

    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump(const Duration(seconds: 16));
    verify(() => manager.stop(userInitiated: false)).called(1);

    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AppleTvPlayerHostScreen), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('closes when the viewer comes back after too long', (
    tester,
  ) async {
    final lifecycle = _Lifecycle();
    GetIt.instance.registerSingleton<PlaybackLifecycleHandler>(lifecycle);
    await openPlayer(tester);
    expect(find.byType(AppleTvPlayerHostScreen), findsOneWidget);

    lifecycle.staleReturns.add(null);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AppleTvPlayerHostScreen), findsNothing);
    verify(() => manager.stop(userInitiated: true)).called(1);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
