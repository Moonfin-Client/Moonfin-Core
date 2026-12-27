import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/playback/playback_lifecycle_handler.dart';
import 'package:moonfin/ui/screens/playback/appletv_player_host_screen.dart';
import 'package:moonfin/ui/widgets/playback/player_loading_overlay.dart';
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

class _DetailsItemsApi extends FakeItemsApi {
  final requested = <String>[];
  bool fails = false;
  Completer<void>? hold;

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? mediaSourceId,
    String? fields,
  }) async {
    requested.add(itemId);
    await hold?.future;
    if (fails) throw StateError('unreachable');
    return {
      'Id': itemId,
      'MediaSources': [
        {'Id': itemId},
      ],
    };
  }
}

class _DetailsClient extends _SegmentClient {
  final details = _DetailsItemsApi();

  @override
  ItemsApi get itemsApi => details;
}

class _EmptyImageApi extends Fake implements ImageApi {}

class _ArtClient extends Fake implements MediaServerClient {
  @override
  ServerType get serverType => ServerType.jellyfin;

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

class _NoServerClients extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String serverId) => null;
}

class _InParty extends SiloWatchPartyManager {
  _InParty(super.playbackManager);

  @override
  bool get controlsPlayback => true;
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

  setUp(() {
    manager = _MockPlaybackManager();
    queue = QueueService();
    playerState = PlayerState();
    bringupController = StreamController<PlaybackBringupState>.broadcast();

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
      () => manager.finishedItemStopStream,
    ).thenAnswer((_) => const Stream<dynamic>.empty());
    when(
      () => manager.reconnectingStream,
    ).thenAnswer((_) => const Stream<bool>.empty());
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
    queue.dispose();
    playerState.dispose();
  });

  Future<void> registerPrefs() async {
    GetIt.instance.registerSingleton<UserPreferences>(await testPrefs());
  }

  testWidgets('tvOS host refreshes subtitle appearance and routes segment controls', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await prefs.set(UserPreferences.mediaSegmentActions, 'intro:askToSkip');
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final backend = NativeApplePlayerBackend(prefs);
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    final client = _SegmentClient();
    client.items.segments = [
      segmentJson(id: 'intro', type: 'Intro', startMs: 5000, endMs: 10000),
    ];
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);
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
    queue.setQueue([
      {'Id': 'intro', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
      {'Id': 'short', '__moonfinIsPreroll': true, 'RunTimeTicks': 50000000},
      {'Id': 'movie', 'RunTimeTicks': 900000000},
    ]);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const AppleTvPlayerHostScreen(),
      ),
    );
    await tester.pump();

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

    Future<void> send(Map<String, Object> data) async {
      await messenger.handlePlatformMessage(
        _events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(data),
        (_) {},
      );
      await tester.pump();
    }

    await prefs.set(UserPreferences.cinemaModeSkipEnabled, false);
    await tester.pump();
    playerState.setPosition(const Duration(seconds: 6));
    await tester.pump();
    expect(calls.where((c) => c.method == 'showSkipSegment').length, 1);
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await tester.pump();
    await send({'event': 'skipSegment'});
    verifyNever(() => manager.seekTo(any()));
    await send({'event': 'seek', 'positionMs': 8000});
    verify(() => manager.seekTo(const Duration(seconds: 8))).called(1);
    await send({'event': 'seek', 'positionMs': 30000, 'isForwardSkip': true});
    verify(() => manager.nextInQueue()).called(1);
    expect(queue.currentIndex, 1);
    await tester.pump(const Duration(milliseconds: 400));
    await send({'event': 'seek', 'positionMs': 35000, 'isForwardSkip': true});
    verify(() => manager.nextInQueue()).called(1);
    expect(queue.currentIndex, 2);
    await send({'event': 'seek', 'positionMs': 13000, 'isForwardSkip': true});
    verify(() => manager.seekTo(const Duration(seconds: 13))).called(1);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  group('an item queued without media sources', () {
    late _DetailsClient client;
    late List<MethodCall> calls;

    AggregatedItem episode(String id) => AggregatedItem(
      id: id,
      serverId: 'server',
      rawData: {'Id': id, 'Type': 'Episode', 'RunTimeTicks': 900000000},
    );

    Future<void> openWith(
      WidgetTester tester,
      List<AggregatedItem> items,
    ) async {
      final prefs = await testPrefs();
      GetIt.instance.registerSingleton<UserPreferences>(prefs);
      final backend = NativeApplePlayerBackend(prefs);
      addTearDown(backend.dispose);
      GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
      client = _DetailsClient();
      GetIt.instance.registerSingleton<MediaServerClient>(client);
      GetIt.instance.registerSingleton<MediaServerClientFactory>(
        _NoServerClients(),
      );
      final users = UserRepository()
        ..setCurrentUser(
          PrivateUser(
            id: 'user',
            name: 'user',
            serverId: 'server',
            accessToken: 'token',
            lastUsed: DateTime(2026),
            canManageSubtitles: true,
          ),
        );
      addTearDown(users.dispose);
      GetIt.instance.registerSingleton<UserRepository>(users);
      when(() => manager.isOfflinePlayback).thenReturn(false);
      when(() => manager.isTranscodeForced).thenReturn(false);

      calls = [];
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
      queue.setQueue(items);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: const AppleTvPlayerHostScreen(),
        ),
      );
      await tester.pump();
    }

    Future<void> close(WidgetTester tester) async {
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpWidget(const SizedBox());
    }

    Object? offersDownload() =>
        (calls.lastWhere((c) => c.method == 'setUiMetadata').arguments
            as Map)['canDownloadSubtitles'];

    testWidgets('offers subtitle downloads once the queue reaches it', (
      tester,
    ) async {
      await openWith(tester, [episode('first'), episode('second')]);
      queue.next();
      await tester.pump();
      await tester.pump();

      expect(offersDownload(), isTrue);
      expect(client.details.requested, ['first', 'second']);
      await close(tester);
    });

    testWidgets('offers them on a title the queue holds twice', (tester) async {
      await openWith(tester, [episode('same'), episode('same')]);
      queue.next();
      await tester.pump();
      await tester.pump();

      expect(offersDownload(), isTrue);
      await close(tester);
    });

    testWidgets('asks again after a failed request', (tester) async {
      await openWith(tester, [episode('first'), episode('second')]);
      client.details.fails = true;
      queue.next();
      await tester.pump();
      await tester.pump();
      expect(offersDownload(), isFalse);

      client.details.fails = false;
      queue.previous();
      await tester.pump();
      queue.next();
      await tester.pump();
      await tester.pump();
      expect(offersDownload(), isTrue);
      await close(tester);
    });

    testWidgets('ignores an answer after the player closed', (tester) async {
      await openWith(tester, [episode('first'), episode('second')]);
      final answer = client.details.hold = Completer<void>();
      queue.next();
      await tester.pump();
      await close(tester);

      calls.clear();
      answer.complete();
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(calls.where((c) => c.method == 'setUiMetadata'), isEmpty);
    });
  });

  testWidgets('keeps the audio button in a Watch Party', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final backend = NativeApplePlayerBackend(prefs);
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    GetIt.instance.registerSingleton<SiloWatchPartyManager>(_InParty(manager));
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);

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
    queue.setQueue([
      {'Id': 'movie', 'RunTimeTicks': 900000000, 'PlaylistItemId': '1'},
    ]);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const AppleTvPlayerHostScreen(),
      ),
    );
    await tester.pump();

    final metadata = calls.lastWhere((c) => c.method == 'setUiMetadata');
    expect((metadata.arguments as Map)['osdButtons'], contains('audio'));
    // The room moves the queue, so this player offers no way to.
    expect((metadata.arguments as Map)['canBrowseQueue'], isFalse);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('opens a playlist queue in the native panel and plays the pick', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final backend = NativeApplePlayerBackend(prefs);
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);
    when(
      () => manager.bringupState,
    ).thenReturn(const PlaybackBringupState(phase: PlaybackBringupPhase.ready));
    when(() => manager.playFromQueue(any())).thenAnswer((_) async {});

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
    Future<void> send(Map<String, dynamic> event) async {
      await messenger.handlePlatformMessage(
        _events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(event),
        (_) {},
      );
      await tester.pump();
    }

    queue.setQueue([
      {'Id': 'a', 'Name': 'A', 'Type': 'Movie', 'PlaylistItemId': '1'},
      {'Id': 'b', 'Name': 'B', 'Type': 'Movie', 'PlaylistItemId': '2'},
    ]);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const AppleTvPlayerHostScreen(),
      ),
    );
    await tester.pump();
    final metadata =
        calls.lastWhere((c) => c.method == 'setUiMetadata').arguments as Map;
    expect(metadata['canBrowseQueue'], isTrue);

    await send({'event': 'openQueue'});
    final panel =
        calls.lastWhere((c) => c.method == 'showEpisodeBrowser').arguments
            as Map;
    expect(panel['title'], 'Playback queue');
    final rows = (panel['episodes'] as List).cast<Map>();
    expect(rows.map((row) => row['title']), ['A', 'B']);
    expect(rows.map((row) => row['playing']), [true, false]);

    await send({'event': 'selectEpisode', 'episodeId': '1:other'});
    verifyNever(() => manager.playFromQueue(any()));

    await send({'event': 'openQueue'});
    await send({'event': 'selectEpisode', 'episodeId': rows[1]['id']});
    verify(() => manager.playFromQueue(1)).called(1);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('sends the episode picture as Now Playing artwork', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final backend = NativeApplePlayerBackend(prefs);
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    GetIt.instance.registerSingleton<MediaServerClient>(_ArtClient());
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);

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
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const AppleTvPlayerHostScreen(),
      ),
    );
    await tester.pump();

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
