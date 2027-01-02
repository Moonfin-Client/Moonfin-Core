import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/playback/sleep_timer_controller.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/screens/playback/appletv_livetv_player_host_screen.dart';
import 'package:moonfin/ui/screens/playback/appletv_player_host_screen.dart';
import 'package:moonfin/ui/widgets/playback/native_player_picture.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../util/media_segment_fakes.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _Client extends Mock implements MediaServerClient {}

const _control = MethodChannel('moonfin/native_apple_player_control');
const _events = MethodChannel('moonfin/native_apple_player_events');

// The native player draws the sleep timer and Flutter runs it, so the rows,
// the pick and the close at the end all cross the channel.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockPlaybackManager manager;
  late QueueService queue;
  late PlayerState state;
  late SleepTimerController timer;
  late StreamController<void> sessionEnded;
  late StreamController<PlaybackBringupState> bringup;
  final calls = <MethodCall>[];

  /// Holds back the player's answer to stepping aside.
  Completer<void>? suspending;

  setUp(() async {
    calls.clear();
    suspending = null;
    manager = _MockPlaybackManager();
    queue = QueueService();
    state = PlayerState();
    sessionEnded = StreamController<void>.broadcast();
    bringup = StreamController<PlaybackBringupState>.broadcast();
    const ready = PlaybackBringupState(phase: PlaybackBringupPhase.ready);
    when(() => manager.bringupState).thenReturn(ready);
    when(
      () => manager.bringupStateStream,
    ).thenAnswer((_) => bringup.stream);
    when(() => manager.queueService).thenReturn(queue);
    when(() => manager.hasTransportInterceptor).thenReturn(false);
    when(() => manager.state).thenReturn(state);
    when(
      () => manager.sessionEndedStream,
    ).thenAnswer((_) => sessionEnded.stream);
    when(
      () => manager.endedByServerStream,
    ).thenAnswer((_) => const Stream<String>.empty());
    when(
      () => manager.finishedItemStopStream,
    ).thenAnswer((_) => const Stream<dynamic>.empty());
    when(
      () => manager.reconnectingStream,
    ).thenAnswer((_) => const Stream<bool>.empty());
    when(() => manager.secondarySubtitleOffset).thenReturn(0.0);
    when(() => manager.autoAdvanceEnabled).thenReturn(true);
    when(() => manager.isOfflinePlayback).thenReturn(false);
    when(() => manager.isTranscodeForced).thenReturn(false);
    when(() => manager.playbackDeferredToExternalPlayer).thenReturn(false);
    when(() => manager.pause()).thenAnswer((_) async {});
    when(
      () => manager.stop(userInitiated: any(named: 'userInitiated')),
    ).thenAnswer((_) async {});

    final prefs = await testPrefs();
    timer = SleepTimerController(manager);
    GetIt.instance
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<SleepTimerController>(timer);

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, (call) async {
      calls.add(call);
      if (call.method == 'suspend') await suspending?.future;
      return null;
    });
    messenger.setMockMethodCallHandler(_events, (_) async => null);
  });

  tearDown(() async {
    timer.dispose();
    await GetIt.instance.reset();
    await sessionEnded.close();
    await bringup.close();
    queue.dispose();
    state.dispose();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, null);
    messenger.setMockMethodCallHandler(_events, null);
  });

  int pushes() => calls.where((c) => c.method == 'setUiMetadata').length;

  Map<dynamic, dynamic> menu() =>
      (calls.lastWhere((c) => c.method == 'setUiMetadata').arguments
              as Map)['sleepTimer']
          as Map;

  List<Map<dynamic, dynamic>> rows() => (menu()['choices'] as List).cast();
  List<Object?> kinds() => [for (final row in rows()) row['kind']];

  Future<void> send(WidgetTester tester, Map<String, Object> event) async {
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      _events.name,
      const StandardMethodCodec().encodeSuccessEnvelope(event),
      (_) {},
    );
    await tester.pump();
  }

  Future<void> pick(WidgetTester tester, Map<String, Object> choice) =>
      send(tester, {'event': 'setSleepTimer', ...choice});

  Future<void> openPlayer(WidgetTester tester, {Widget? player}) async {
    // Made here so its events run on the test's clock.
    final backend = NativeApplePlayerBackend(
      GetIt.instance<UserPreferences>(),
    );
    addTearDown(backend.dispose);
    GetIt.instance.registerSingleton<NativeApplePlayerBackend>(backend);
    queue.setQueue([
      for (var i = 0; i < 2; i++)
        {'Id': 'ep$i', 'RunTimeTicks': 6000000000},
    ]);
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Text('details')),
        GoRoute(
          path: '/player',
          builder: (_, _) => player ?? const AppleTvPlayerHostScreen(),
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
    unawaited(router.push('/player'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await send(tester, {'event': 'presented'});
    state
      ..setPlaying(true)
      ..setDuration(const Duration(minutes: 10))
      ..setPosition(const Duration(minutes: 1));
    await tester.pump();
  }

  Future<void> closePlayer(WidgetTester tester) async {
    timer.cancel();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('offers the same rows as the Flutter player', (tester) async {
    await openPlayer(tester);

    // The end rows wait for the length, which comes after the first push.
    expect(kinds(), [
      'endOfItem',
      'endOfNextItem',
      'minutes',
      'minutes',
      'custom',
    ]);
    expect(menu()['active'], isFalse);
    expect(rows().map((r) => r['label']), [
      'End of this video',
      'End of next video',
      '30 min',
      '60 min',
      'Custom',
    ]);
    final lengths = (rows().last['choices'] as List).cast<Map>();
    expect(lengths.first['minutes'], 5);
    expect(lengths.last['minutes'], 300);
    expect(lengths.singleWhere((l) => l['selected'] == true)['minutes'], 30);
    await closePlayer(tester);
  });

  testWidgets('a group takes the button away and a late pick does nothing', (
    tester,
  ) async {
    await openPlayer(tester);
    await pick(tester, {'kind': 'minutes', 'minutes': 30});
    expect(timer.isActive, isTrue);

    when(() => manager.hasTransportInterceptor).thenReturn(true);
    timer.transportChanged();
    await tester.pump();
    Object? sent() =>
        (calls.lastWhere((c) => c.method == 'setUiMetadata').arguments
            as Map)['sleepTimer'];
    expect(sent(), isNull);
    expect(timer.isActive, isFalse);

    await pick(tester, {'kind': 'minutes', 'minutes': 30});
    expect(timer.isActive, isFalse);

    when(() => manager.hasTransportInterceptor).thenReturn(false);
    timer.transportChanged();
    await tester.pump();
    expect(sent(), isNotNull);
    await closePlayer(tester);
  });

  testWidgets('a pick starts the timer and the menu shows it', (tester) async {
    await openPlayer(tester);

    await pick(tester, {'kind': 'minutes', 'minutes': 45});
    expect(timer.totalRequested, const Duration(minutes: 45));
    expect(menu()['active'], isTrue);
    expect(menu()['remaining'], '45m left');
    expect(rows().singleWhere((r) => r['selected'] == true)['kind'], 'custom');

    await pick(tester, {'kind': 'off'});
    expect(timer.isActive, isFalse);
    expect(menu()['active'], isFalse);
    expect(kinds(), isNot(contains('off')));
    await closePlayer(tester);
  });

  testWidgets('the countdown pushes once a minute, not once a second', (
    tester,
  ) async {
    await openPlayer(tester);
    await pick(tester, {'kind': 'minutes', 'minutes': 30});
    final before = pushes();

    for (var i = 0; i < 59; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(pushes(), before);

    await tester.pump(const Duration(seconds: 2));
    expect(pushes(), before + 1);
    expect(menu()['remaining'], '29m left');
    await closePlayer(tester);
  });

  testWidgets('end of this video closes the player with no Next Up card', (
    tester,
  ) async {
    await openPlayer(tester);
    await pick(tester, {'kind': 'endOfItem'});
    expect(timer.mode, SleepTimerMode.endOfItem);

    // The first position seen can already be inside the card's window.
    state.setPosition(const Duration(minutes: 9, seconds: 59, milliseconds: 700));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    verify(() => manager.pause()).called(1);
    expect(calls.map((c) => c.method), isNot(contains('showNextUp')));
    expect(calls.map((c) => c.method), contains('dismiss'));
    expect(find.byType(AppleTvPlayerHostScreen), findsNothing);
    expect(find.text('details'), findsOneWidget);
    await closePlayer(tester);
  });

  testWidgets('end of this video takes down a Next Up card already up', (
    tester,
  ) async {
    await openPlayer(tester);
    state.setPosition(const Duration(minutes: 9, seconds: 59, milliseconds: 700));
    await tester.pump();
    expect(calls.map((c) => c.method), contains('showNextUp'));

    // Back where the menu still offers it, with the card up as it is during
    // an outro.
    state.setPosition(const Duration(minutes: 9));
    await tester.pump();
    calls.clear();
    await pick(tester, {'kind': 'endOfItem'});
    expect(calls.map((c) => c.method), contains('hideNextUp'));

    await tester.pump(const Duration(seconds: 30));
    verifyNever(() => manager.nextInQueue());
    expect(find.byType(AppleTvPlayerHostScreen), findsOneWidget);
    expect(timer.mode, SleepTimerMode.endOfItem);
    await closePlayer(tester);
  });

  testWidgets('a running timer closes the player when it runs out', (
    tester,
  ) async {
    await openPlayer(tester);
    await pick(tester, {'kind': 'minutes', 'minutes': 5});
    await tester.pump(const Duration(minutes: 5));
    await tester.pump(const Duration(seconds: 1));

    verify(() => manager.pause()).called(1);
    expect(find.byType(AppleTvPlayerHostScreen), findsNothing);
    await closePlayer(tester);
  });

  testWidgets('closing the player turns the timer off', (tester) async {
    await openPlayer(tester);
    await pick(tester, {'kind': 'minutes', 'minutes': 30});

    sessionEnded.add(null);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(AppleTvPlayerHostScreen), findsNothing);
    expect(timer.isActive, isFalse);
    await closePlayer(tester);
  });

  testWidgets('a timer running out as the cast menu opens leaves it closed', (
    tester,
  ) async {
    await openPlayer(tester);
    queue.setQueue([
      const AggregatedItem(id: 'ep0', serverId: 's', rawData: {}),
    ]);
    await tester.pump();
    timer.startDuration(const Duration(seconds: 1));
    suspending = Completer<void>();
    await send(tester, {'event': 'openCast'});
    expect(calls.map((c) => c.method), contains('suspend'));

    await tester.pump(const Duration(seconds: 1));
    expect(calls.map((c) => c.method), contains('dismiss'));
    suspending!.complete();
    await tester.pump();
    expect(find.byType(NativePlayerPicture), findsNothing);
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('details'), findsOneWidget);
    await closePlayer(tester);
  });

  Future<void> openLiveTv(WidgetTester tester) async {
    final client = _Client();
    when(() => client.baseUrl).thenReturn('http://server');
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    when(
      () => manager.liveRecoveryStatusStream,
    ).thenAnswer((_) => const Stream<LiveRecoveryStatus?>.empty());
    await openPlayer(
      tester,
      player: const AppleTvLiveTvPlayerHostScreen(
        channels: [GuideChannel(id: 'ard', name: 'Das Erste', rawData: {})],
        startIndex: 0,
      ),
    );
    bringup.add(const PlaybackBringupState(phase: PlaybackBringupPhase.ready));
    await tester.pump();
  }

  testWidgets('leaving a channel turns the timer off', (tester) async {
    await openLiveTv(tester);
    await pick(tester, {'kind': 'minutes', 'minutes': 30});

    await send(tester, {'event': 'userExited'});
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(AppleTvLiveTvPlayerHostScreen), findsNothing);
    expect(timer.isActive, isFalse);
    await closePlayer(tester);
  });

  testWidgets('a timer running out as the guide opens leaves it closed', (
    tester,
  ) async {
    await openLiveTv(tester);
    timer.startDuration(const Duration(seconds: 1));
    suspending = Completer<void>();
    await send(tester, {'event': 'openGuide'});
    expect(calls.map((c) => c.method), contains('suspend'));

    await tester.pump(const Duration(seconds: 1));
    expect(calls.map((c) => c.method), contains('dismiss'));
    suspending!.complete();
    await tester.pump();
    expect(find.byType(LiveTvGuideScreen), findsNothing);
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('details'), findsOneWidget);
    await closePlayer(tester);
  });

  testWidgets('Live TV offers lengths only and lets go of the channel', (
    tester,
  ) async {
    await openLiveTv(tester);

    expect(kinds(), ['minutes', 'minutes', 'custom']);
    await pick(tester, {'kind': 'minutes', 'minutes': 30});
    expect(menu()['active'], isTrue);

    await tester.pump(const Duration(minutes: 30));
    await tester.pump(const Duration(seconds: 1));

    expect(find.byType(AppleTvLiveTvPlayerHostScreen), findsNothing);
    expect(calls.map((c) => c.method), contains('dismiss'));
    verify(() => manager.stop(userInitiated: true)).called(1);
    await closePlayer(tester);
  });
}
