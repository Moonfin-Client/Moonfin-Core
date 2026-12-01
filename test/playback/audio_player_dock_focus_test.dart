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
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/audio_player_screen.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';
import 'package:moonfin/util/platform_detection.dart';

class _Factory extends Fake implements MediaServerClientFactory {}

class _Mutations extends Fake implements ItemMutationRepository {}

class _Manager extends PlaybackManager {
  final transport = <String>[];
  final sessionEnded = StreamController<void>.broadcast();
  bool offline = false;

  @override
  bool get isOfflinePlayback => offline;

  @override
  Stream<void> get sessionEndedStream => sessionEnded.stream;

  @override
  Future<void> stop({bool userInitiated = true}) async => transport.add('stop');

  @override
  Future<void> resume() async => transport.add('resume');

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
    await manager.sessionEnded.close();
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

  testWidgets('the D-pad opens the playing track\'s artist from the dock', (
    tester,
  ) async {
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 't1',
        serverId: 'srv',
        rawData: {
          'Type': 'Audio',
          'MediaType': 'Audio',
          'Name': 'Get Lucky',
          'Album': 'Random Access Memories',
          'AlbumId': 'al1',
          'ArtistItems': [
            {'Name': 'Daft Punk', 'Id': 'ar1'},
          ],
        },
      ),
    ]);

    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        routerConfig: GoRouter(
          routes: [
            GoRoute(path: '/', builder: (_, _) => const AudioPlayerScreen()),
            GoRoute(
              path: '/item/:itemId',
              builder: (_, state) =>
                  Text('detail ${state.pathParameters['itemId']}'),
            ),
          ],
        ),
      ),
    );
    await tester.pump();

    // Play, previous and shuffle sit between play and the Go To button.
    for (var i = 0; i < 3; i++) {
      await press(tester, LogicalKeyboardKey.arrowLeft);
    }
    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);

    // The sheet opens on the album, with the artist under it.
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);

    expect(find.text('detail ar1'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  const linkedTrack = AggregatedItem(
    id: 't1',
    serverId: 'srv',
    rawData: {
      'Type': 'Audio',
      'MediaType': 'Audio',
      'Name': 'Get Lucky',
      'Album': 'Random Access Memories',
      'AlbumId': 'al1',
      'ArtistItems': [
        {'Name': 'Daft Punk', 'Id': 'ar1'},
      ],
    },
  );

  Widget linkedApp() => MaterialApp.router(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: const [Locale('en')],
    routerConfig: GoRouter(
      observers: [routeLifecycleObserver],
      routes: [
        GoRoute(path: '/', builder: (_, _) => const AudioPlayerScreen()),
        GoRoute(
          path: '/item/:itemId',
          builder: (_, state) =>
              Text('detail ${state.pathParameters['itemId']}'),
        ),
      ],
    ),
  );

  // The title block sits left of the panel, so Left from the panel reaches
  // its links.
  testWidgets('the D-pad opens the album from the title block', (tester) async {
    manager.queueService.setQueue([linkedTrack]);
    await tester.pumpWidget(linkedApp());
    await tester.pump();

    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);

    expect(find.text('detail al1'), findsOneWidget);
    // The album page gets Back, not the player's panel handling under it.
    expect(InlineBackInterceptor.handleBack(), isFalse);

    await tester.pumpWidget(const SizedBox());
  });

  // Album and artist pages come from the server, so offline playback shows
  // neither the Go To button nor linked title lines.
  testWidgets('offline playback offers no album or artist links', (
    tester,
  ) async {
    manager.offline = true;
    manager.queueService.setQueue([linkedTrack]);
    await tester.pumpWidget(linkedApp());
    await tester.pump();

    expect(find.byTooltip('Go to Album or Artist'), findsNothing);

    // Left from the panel leaves for the progress bar, as without links.
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    expect(InlineBackInterceptor.handleBack(), isFalse);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport, ['resume']);

    await tester.pumpWidget(const SizedBox());
  });

  // Down from the last link returns to the progress bar and drops the Back
  // handling the panel set up.
  testWidgets('Down from the album link returns to the dock', (tester) async {
    manager.queueService.setQueue([linkedTrack]);
    await tester.pumpWidget(linkedApp());
    await tester.pump();

    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowUp);
    await press(tester, LogicalKeyboardKey.arrowLeft);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(InlineBackInterceptor.handleBack(), isFalse);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.select);
    expect(manager.transport, ['resume']);

    await tester.pumpWidget(const SizedBox());
  });

  // A session that ends while an album page sits above the player must not
  // close that page. The player closes once it is back on top.
  testWidgets('a session end under an album page closes only the player', (
    tester,
  ) async {
    manager.queueService.setQueue([linkedTrack]);
    final router = GoRouter(
      initialLocation: '/home',
      observers: [routeLifecycleObserver],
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
    unawaited(router.push('/item/al1'));
    await settle(tester);

    manager.sessionEnded.add(null);
    await settle(tester);
    expect(manager.transport, contains('stop'));
    expect(find.text('detail al1'), findsOneWidget);

    router.pop();
    await settle(tester);
    expect(find.text('home'), findsOneWidget);
    expect(find.byType(AudioPlayerScreen), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });
}
