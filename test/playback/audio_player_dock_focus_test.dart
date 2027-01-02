import 'dart:async';

import 'package:flutter/material.dart' hide RepeatMode;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/services/audiobook_bookmarks_service.dart';
import 'package:moonfin/data/services/audiobook_notes_service.dart';
import 'package:moonfin/data/services/audiobook_resume_service.dart';
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/sleep_timer_controller.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/audio_player_screen.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';
import 'package:moonfin/util/platform_detection.dart';

class _Factory extends Fake implements MediaServerClientFactory {}

class _Mutations extends Fake implements ItemMutationRepository {}

class _Bookmarks extends Fake implements AudiobookBookmarksService {
  @override
  Stream<List<AudiobookBookmark>> watch(String serverId, String itemId) =>
      const Stream.empty();
}

class _Notes extends Fake implements AudiobookNotesService {
  @override
  Stream<List<AudiobookNote>> watch(String serverId, String itemId) =>
      const Stream.empty();
}

class _Manager extends PlaybackManager {
  final transport = <String>[];
  bool offline = false;

  @override
  bool get isOfflinePlayback => offline;

  @override
  Future<void> resume() async => transport.add('resume');

  @override
  Future<void> pause() async => transport.add('pause');

  @override
  void toggleShuffle() => transport.add('shuffle');

  @override
  void toggleRepeat() => transport.add('repeat');
}

void main() {
  late _Manager manager;
  late CastService castService;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    manager = _Manager();
    castService = CastService(const []);
    GetIt.instance.registerSingleton<PlaybackManager>(manager);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    GetIt.instance.registerSingleton<MediaServerClientFactory>(_Factory());
    GetIt.instance.registerSingleton<CastService>(castService);
    GetIt.instance.registerSingleton<ItemMutationRepository>(_Mutations());
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await castService.dispose();
    manager.dispose();
    await GetIt.instance.reset();
  });

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pump();
  }

  // The playing track's marquee never settles, so time is pumped instead.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  // Every control sits in one dock row, so left and right reach all of them
  // and up and down only move between the dock, the progress bar and the
  // panel.
  testWidgets('the D-pad walks the dock row and returns from the panel', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        routerConfig: GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => const AudioPlayerScreen()),
          ],
        ),
      ),
    );
    await tester.pump();

    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport, ['resume'], reason: 'focus starts on play');

    for (var i = 0; i < 5; i++) {
      await press(tester, LogicalKeyboardKey.arrowLeft);
    }
    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport.last, 'shuffle', reason: 'stops at shuffle');

    // Up twice enters the Up Next panel. With no queue, down leaves it again.
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowDown);
    for (var i = 0; i < 4; i++) {
      await press(tester, LogicalKeyboardKey.arrowRight);
    }
    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport.last, 'repeat');

    // Left inside the panel leaves it for the progress bar without moving
    // along the dock. With no lyrics there's no toggle past Repeat.
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.arrowDown);
    for (var i = 0; i < 2; i++) {
      await press(tester, LogicalKeyboardKey.arrowLeft);
    }
    await press(tester, LogicalKeyboardKey.select);

    // Back inside the panel steps out to the progress bar. The app's Back
    // handler asks the interceptor first, so the test calls it directly.
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(InlineBackInterceptor.handleBack(), isTrue);
    await tester.pump();
    expect(InlineBackInterceptor.handleBack(), isFalse);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport, [
      'resume',
      'shuffle',
      'repeat',
      'resume',
      'resume',
    ]);

    await tester.pumpWidget(const SizedBox());
  });

  const linkedTrack = AggregatedItem(
    id: 't1',
    serverId: 'srv',
    rawData: {
      'Type': 'Audio',
      'MediaType': 'Audio',
      'Name': 'Get Lucky',
      'Artists': ['Daft Punk'],
      'Album': 'Random Access Memories',
      'AlbumId': 'al1',
      'ArtistItems': [
        {'Name': 'Daft Punk', 'Id': 'ar1'},
      ],
    },
  );

  // The player opens over a home screen, so Back from an opened page shows
  // whether that page replaced the player or stacked on it.
  Future<GoRouter> openPlayer(WidgetTester tester) async {
    manager.queueService.setQueue([linkedTrack]);
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const Text('home')),
        GoRoute(path: '/player', builder: (_, _) => const AudioPlayerScreen()),
        GoRoute(
          path: '/item/:itemId',
          builder: (_, state) =>
              Text('detail ${state.pathParameters['itemId']}'),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        routerConfig: router,
      ),
    );
    unawaited(router.push('/player'));
    await settle(tester);
    return router;
  }

  Future<void> expectPlayerReplacedBy(
    WidgetTester tester,
    GoRouter router,
    String page,
  ) async {
    expect(find.text(page), findsOneWidget);
    router.pop();
    await settle(tester);
    expect(find.text('home'), findsOneWidget);
    expect(find.byType(AudioPlayerScreen), findsNothing);
  }

  testWidgets('the D-pad opens the playing track\'s artist from the dock', (
    tester,
  ) async {
    final router = await openPlayer(tester);

    // Go To is three steps left of play, past previous and shuffle.
    for (var i = 0; i < 3; i++) {
      await press(tester, LogicalKeyboardKey.arrowLeft);
    }
    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);

    // The sheet opens on the album, with the artist under it.
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);

    await expectPlayerReplacedBy(tester, router, 'detail ar1');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('tapping the album line opens the album', (tester) async {
    final router = await openPlayer(tester);

    await tester.tap(find.text('Random Access Memories').first);
    await settle(tester);

    await expectPlayerReplacedBy(tester, router, 'detail al1');

    await tester.pumpWidget(const SizedBox());
  });

  Future<GoRouter> openPhoneMenu(WidgetTester tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final router = await openPlayer(tester);
    await tester.tap(find.byIcon(Icons.more_vert));
    await settle(tester);
    return router;
  }

  testWidgets('the phone menu opens the album', (tester) async {
    final router = await openPhoneMenu(tester);

    await tester.tap(find.text('Go to Album'));
    await settle(tester);

    await expectPlayerReplacedBy(tester, router, 'detail al1');

    await tester.pumpWidget(const SizedBox());
  });

  Future<void> setSleepTimerAndOpenAlbum(WidgetTester tester) async {
    await openPhoneMenu(tester);
    await tester.tap(find.text('15 min'));
    await tester.tap(find.text('Go to Album'));
    await settle(tester);
    expect(find.byType(AudioPlayerScreen), findsNothing);
  }

  testWidgets('a sleep timer keeps running once the album opens', (
    tester,
  ) async {
    await setSleepTimerAndOpenAlbum(tester);

    await tester.pump(const Duration(minutes: 15));
    expect(manager.transport, ['pause']);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a leftover music sleep timer leaves a video playing', (
    tester,
  ) async {
    await setSleepTimerAndOpenAlbum(tester);
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'm1',
        serverId: 'srv',
        rawData: {'Type': 'Movie', 'MediaType': 'Video'},
      ),
    ]);

    await tester.pump(const Duration(minutes: 15));
    expect(manager.transport, isEmpty);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('offline playback offers no album or artist links', (
    tester,
  ) async {
    manager.offline = true;
    await openPlayer(tester);

    expect(find.byTooltip('Go to Album or Artist'), findsNothing);
    await tester.tap(find.text('Random Access Memories').first);
    await settle(tester);
    expect(find.byType(AudioPlayerScreen), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  // The audiobook's screen stays open under a video started from a remote.
  for (final (type, asks) in [('AudioBook', true), ('Movie', false)]) {
    testWidgets('a sleep timer set for a $type '
        '${asks ? 'asks' : "doesn't ask"} what to do next', (tester) async {
      final sleep = SleepTimerController(manager);
      addTearDown(sleep.dispose);
      GetIt.instance
        ..registerSingleton<SleepTimerController>(sleep)
        ..registerSingleton<AudiobookBookmarksService>(_Bookmarks())
        ..registerSingleton<AudiobookNotesService>(_Notes())
        ..registerSingleton<AudiobookResumeService>(AudiobookResumeService());
      manager.offline = true;
      manager.queueService.setQueue([
        AggregatedItem(id: 'item', serverId: 's', rawData: {'Type': type}),
      ]);
      await tester.pumpWidget(
        MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          routerConfig: GoRouter(
            initialLocation: '/?isAudiobook=true',
            routes: [
              GoRoute(path: '/', builder: (_, _) => const AudioPlayerScreen()),
            ],
          ),
        ),
      );
      await tester.pump();
      manager.state.setPlaying(true);
      sleep.startDuration(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      await settle(tester);

      expect(sleep.isActive, isFalse);
      expect(
        find.text('Sleep Timer Finished'),
        asks ? findsOneWidget : findsNothing,
      );
      await tester.pumpWidget(const SizedBox());
    });
  }
}
