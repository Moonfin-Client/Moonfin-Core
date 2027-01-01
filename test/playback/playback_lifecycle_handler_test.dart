import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/playback/playback_lifecycle_handler.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';

class _MockPlaybackManager extends Mock implements PlaybackManager {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() {
    registerFallbackValue(Duration.zero);
  });

  late _MockPlaybackManager manager;
  late QueueService queue;
  late PlayerState playerState;
  late PlaybackLifecycleHandler handler;
  Map<String, dynamic>? offlineMetadata;

  AggregatedItem item(String type) => AggregatedItem(
    id: type,
    serverId: 'server',
    rawData: <String, dynamic>{'Type': type},
  );

  Future<void> asAndroidTv(Future<void> Function() body) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setTvMode(true);
    try {
      await body();
    } finally {
      debugDefaultTargetPlatformOverride = null;
      PlatformDetection.setTvMode(false);
    }
  }

  setUp(() {
    manager = _MockPlaybackManager();
    queue = QueueService();
    playerState = PlayerState();
    when(() => manager.queueService).thenReturn(queue);
    when(() => manager.state).thenReturn(playerState);
    when(() => manager.backend).thenReturn(null);
    when(
      () => manager.currentOfflineMetadata,
    ).thenAnswer((_) => offlineMetadata);
    when(() => manager.stopForBackground(any())).thenAnswer((_) async => true);
    when(
      () => manager.startQueuedPlayback(
        startPosition: any(named: 'startPosition'),
        freshResolution: any(named: 'freshResolution'),
        autoPlay: any(named: 'autoPlay'),
      ),
    ).thenAnswer((_) async {});
    when(() => manager.resume()).thenAnswer((_) async {});
    when(() => manager.pause()).thenAnswer((_) async {});
    when(() => manager.seekTo(any())).thenAnswer((_) async {});
    when(() => manager.hasTransportInterceptor).thenReturn(false);
    when(() => manager.playbackDeferredToExternalPlayer).thenReturn(false);
    handler = PlaybackLifecycleHandler(manager);
  });

  tearDown(() {
    WidgetsBinding.instance.removeObserver(handler);
    queue.dispose();
    playerState.dispose();
  });

  for (final type in <String>['TvChannel', 'Movie', 'Episode']) {
    for (final state in <AppLifecycleState>[
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      testWidgets('$state delays the Android TV $type stop for three seconds', (
        tester,
      ) async {
        await asAndroidTv(() async {
          queue.setQueue(<dynamic>[item(type)]);

          handler.didChangeAppLifecycleState(state);
          await tester.pump(const Duration(milliseconds: 2999));

          verifyNever(() => manager.stopForBackground(any()));

          await tester.pump(const Duration(milliseconds: 1));

          verify(() => manager.stopForBackground(any())).called(1);
        });
      });
    }
  }

  testWidgets('a channel handed to an external player is never stopped', (
    tester,
  ) async {
    await asAndroidTv(() async {
      when(() => manager.playbackDeferredToExternalPlayer).thenReturn(true);
      queue.setQueue(<dynamic>[item('TvChannel')]);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 5));

      verifyNever(() => manager.stopForBackground(any()));
    });
  });

  testWidgets('duplicate background events schedule and report one stop', (
    tester,
  ) async {
    await asAndroidTv(() async {
      queue.setQueue(<dynamic>[item('LiveTvChannel')]);

      handler.didChangeAppLifecycleState(AppLifecycleState.hidden);
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));

      verify(() => manager.stopForBackground(any())).called(1);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));

      verifyNever(() => manager.stopForBackground(any()));
    });
  });

  testWidgets('resume cancels the stop and retains resume restoration', (
    tester,
  ) async {
    await asAndroidTv(() async {
      queue.setQueue(<dynamic>[item('TvChannel')]);
      playerState.setPlaying(true);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 2));
      playerState.setPlaying(false);
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));

      verifyNever(() => manager.stopForBackground(any()));
      verify(() => manager.resume()).called(1);
    });
  });

  for (final type in <String>['Movie', 'Episode']) {
    testWidgets('$type timeout resumes through a fresh session at position', (
      tester,
    ) async {
      await asAndroidTv(() async {
        final current = item(type);
        queue.setQueue(<dynamic>[current]);
        playerState.setPosition(const Duration(seconds: 90));
        playerState.setPlaying(true);

        handler.didChangeAppLifecycleState(AppLifecycleState.paused);
        await tester.pump(const Duration(seconds: 3));
        handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
        await tester.pump();

        verify(() => manager.stopForBackground(current)).called(1);
        verify(
          () => manager.startQueuedPlayback(
            startPosition: const Duration(seconds: 90),
            freshResolution: true,
          ),
        ).called(1);
      });
    });
  }

  // Android TV resumes the app before it reports the screen as unlocked.
  testWidgets('a video reopens once the screen unlocks after resuming', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final current = item('Episode');
      queue.setQueue(<dynamic>[current]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      handler.setScreenLocked(true);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
          autoPlay: any(named: 'autoPlay'),
        ),
      );

      handler.setScreenLocked(false);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('unlocking before the app resumes reopens the video only once', (
    tester,
  ) async {
    await asAndroidTv(() async {
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      handler.setScreenLocked(true);
      await tester.pump(const Duration(seconds: 3));
      handler.setScreenLocked(false);
      await tester.pump();

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
          autoPlay: any(named: 'autoPlay'),
        ),
      );

      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('a screen that locks during the cleanup keeps the video closed', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      when(
        () => manager.stopForBackground(any()),
      ).thenAnswer((_) => cleanup.future);
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      handler.setScreenLocked(true);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      handler.setScreenLocked(false);
      await tester.pump();
      handler.setScreenLocked(true);
      cleanup.complete(true);
      await tester.pump();

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
          autoPlay: any(named: 'autoPlay'),
        ),
      );

      handler.setScreenLocked(false);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('leaving again during the cleanup keeps the stopped position', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      when(
        () => manager.stopForBackground(any()),
      ).thenAnswer((_) => cleanup.future);
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      // The stopped player has no position left to save.
      playerState.setPosition(Duration.zero);
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      cleanup.complete(true);
      await tester.pump(const Duration(seconds: 3));

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
          autoPlay: any(named: 'autoPlay'),
        ),
      );

      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('leaving again during a slow cleanup still reopens the video', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      var stops = 0;
      when(() => manager.stopForBackground(any())).thenAnswer(
        (_) => ++stops == 1 ? cleanup.future : Future<bool>.value(false),
      );
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      // The second stop is refused while the first one is running.
      await tester.pump(const Duration(seconds: 3));
      cleanup.complete(true);
      await tester.pump();

      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('leaving again during a failed cleanup stops the video again', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      var stops = 0;
      when(() => manager.stopForBackground(any())).thenAnswer(
        (_) => ++stops == 1 ? cleanup.future : Future<bool>.value(true),
      );
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 90));

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      cleanup.complete(false);
      await tester.pump(const Duration(seconds: 3));

      expect(stops, 2);

      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 90),
          freshResolution: true,
          autoPlay: any(named: 'autoPlay'),
        ),
      ).called(1);
    });
  });

  testWidgets('live TV timeout resumes fresh at the live edge', (tester) async {
    await asAndroidTv(() async {
      final current = item('LiveTvChannel');
      queue.setQueue(<dynamic>[current]);
      playerState.setPosition(const Duration(minutes: 12));
      playerState.setPlaying(true);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verify(() => manager.stopForBackground(current)).called(1);
      verify(
        () => manager.startQueuedPlayback(
          startPosition: Duration.zero,
          freshResolution: true,
        ),
      ).called(1);
    });
  });

  testWidgets('resume racing timeout waits for its claimed cleanup once', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      when(
        () => manager.stopForBackground(any()),
      ).thenAnswer((_) => cleanup.future);
      final current = item('Movie');
      queue.setQueue(<dynamic>[current]);
      playerState.setPosition(const Duration(seconds: 45));
      playerState.setPlaying(true);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
        ),
      );

      cleanup.complete(true);
      await tester.pump();

      verify(
        () => manager.startQueuedPlayback(
          startPosition: const Duration(seconds: 45),
          freshResolution: true,
        ),
      ).called(1);
    });
  });

  testWidgets('replacement ownership cannot restart the timed-out item', (
    tester,
  ) async {
    await asAndroidTv(() async {
      final cleanup = Completer<bool>();
      when(
        () => manager.stopForBackground(any()),
      ).thenAnswer((_) => cleanup.future);
      final oldItem = item('Movie');
      queue.setQueue(<dynamic>[oldItem]);
      playerState.setPlaying(true);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      queue.setQueue(<dynamic>[item('Episode')]);
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      cleanup.complete(true);
      await tester.pump();

      verifyNever(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
        ),
      );
    });
  });

  testWidgets('Next Up moving on during a reopen leaves the next item playing', (
    tester,
  ) async {
    await asAndroidTv(() async {
      when(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
        ),
      ).thenAnswer((_) async {
        queue.next();
        playerState.setPlaying(true);
      });
      queue.setQueue(<dynamic>[item('Episode'), item('Episode')]);

      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
      await tester.pump(const Duration(seconds: 3));
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();

      expect(queue.currentIndex, 1);
      verifyNever(() => manager.pause());
    });
  });

  testWidgets(
    'audio, offline items, and non-TV platforms do not schedule a stop',
    (tester) async {
      await asAndroidTv(() async {
        for (final type in <String>['Audio', 'AudioBook']) {
          queue.setQueue(<dynamic>[item(type)]);
          handler.didChangeAppLifecycleState(AppLifecycleState.paused);
        }

        offlineMetadata = <String, dynamic>{'Type': 'Movie'};
        queue.setQueue(<dynamic>['offline-file']);
        handler.didChangeAppLifecycleState(AppLifecycleState.paused);

        queue.setQueue(<dynamic>[item('TvChannel')]);
        PlatformDetection.setTvMode(false);
        handler.didChangeAppLifecycleState(AppLifecycleState.paused);

        debugDefaultTargetPlatformOverride = TargetPlatform.linux;
        PlatformDetection.setTvMode(true);
        handler.didChangeAppLifecycleState(AppLifecycleState.paused);

        await tester.pump(const Duration(seconds: 4));

        verifyNever(() => manager.stopForBackground(any()));
      });
    },
  );

  testWidgets('a replacement item receives its own three-second timer', (
    tester,
  ) async {
    await asAndroidTv(() async {
      queue.setQueue(<dynamic>[item('Movie')]);
      handler.didChangeAppLifecycleState(AppLifecycleState.hidden);

      await tester.pump(const Duration(seconds: 2));
      queue.setQueue(<dynamic>[item('Episode')]);
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);

      await tester.pump(const Duration(milliseconds: 2999));
      verifyNever(() => manager.stopForBackground(any()));

      await tester.pump(const Duration(milliseconds: 1));
      verify(() => manager.stopForBackground(any())).called(1);
    });
  });
  group('under SyncPlay', () {
    // The shape of a group starting a new item while the web tab is hidden:
    // the position we saved on hide is far past where the new item begins.
    Future<void> hideThenLoadNewItemAtZero(WidgetTester tester) async {
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPlaying(true);
      playerState.setPosition(const Duration(minutes: 20));

      handler.didChangeAppLifecycleState(AppLifecycleState.hidden);
      playerState.setPosition(Duration.zero);
      await tester.pump(const Duration(milliseconds: 600));
    }

    testWidgets('a hidden tab never seeks the group back to its old position', (
      tester,
    ) async {
      when(() => manager.hasTransportInterceptor).thenReturn(true);

      await hideThenLoadNewItemAtZero(tester);

      verifyNever(() => manager.seekTo(any()));
    });

    testWidgets('resuming never pauses or seeks the group', (tester) async {
      when(() => manager.hasTransportInterceptor).thenReturn(true);

      await hideThenLoadNewItemAtZero(tester);
      // The group paused for its handshake while we were hidden.
      playerState.setPlaying(false);
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      verifyNever(() => manager.seekTo(any()));
      verifyNever(() => manager.pause());
    });

    testWidgets('the corrections still run for a player of its own', (
      tester,
    ) async {
      await hideThenLoadNewItemAtZero(tester);

      verify(
        () => manager.seekTo(const Duration(minutes: 20)),
      ).called(greaterThanOrEqualTo(1));

      // Resuming ends the background correction ticks.
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    });
  });

  testWidgets('an item that started while away keeps its own position and '
      'pause', (tester) async {
    queue.setQueue(<dynamic>[item('Movie'), item('Episode')]);
    playerState
      ..setPlaying(true)
      ..setPosition(const Duration(minutes: 45));
    handler.didChangeAppLifecycleState(AppLifecycleState.paused);
    queue.next();
    playerState
      ..setPlaying(false)
      ..setPosition(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
    handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pump(const Duration(seconds: 1));
    verifyNever(() => manager.seekTo(any()));
    verifyNever(() => manager.resume());
  });

  group('Apple TV', () {
    late int staleReturns;

    setUp(() {
      WidgetsBinding.instance.removeObserver(handler);
      handler = PlaybackLifecycleHandler(manager, isAppleTv: true);
      staleReturns = 0;
      handler.staleReturnStream.listen((_) => staleReturns++);
      playerState.setPlaying(true);
      when(() => manager.viewerPaused).thenReturn(false);
      when(() => manager.isStarting).thenReturn(false);
      when(() => manager.lastStartAutoPlay).thenReturn(true);
      when(() => manager.lastStartPosition).thenReturn(Duration.zero);
    });

    void away() {
      handler.didChangeAppLifecycleState(AppLifecycleState.inactive);
      handler.didChangeAppLifecycleState(AppLifecycleState.hidden);
      handler.didChangeAppLifecycleState(AppLifecycleState.paused);
    }

    Future<void> back(WidgetTester tester) async {
      handler.didChangeAppLifecycleState(AppLifecycleState.hidden);
      handler.didChangeAppLifecycleState(AppLifecycleState.inactive);
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
    }

    Future<void> awayFor(WidgetTester tester, Duration time) async {
      away();
      await tester.pump(time);
      await back(tester);
    }

    void verifyStarted(Duration position, {bool playing = true}) => verify(
      () => manager.startQueuedPlayback(
        startPosition: position,
        freshResolution: true,
        autoPlay: playing,
      ),
    ).called(1);

    void verifyNotStarted() => verifyNever(
      () => manager.startQueuedPlayback(
        startPosition: any(named: 'startPosition'),
        freshResolution: any(named: 'freshResolution'),
        autoPlay: any(named: 'autoPlay'),
      ),
    );

    testWidgets('stops at once and comes back to the same spot', (
      tester,
    ) async {
      final movie = item('Movie');
      queue.setQueue(<dynamic>[movie]);
      playerState.setPosition(const Duration(seconds: 90));

      away();
      await tester.pump(const Duration(milliseconds: 1));
      verify(() => manager.stopForBackground(movie)).called(1);

      await tester.pump(const Duration(minutes: 29));
      await back(tester);
      verifyStarted(const Duration(seconds: 90));
      verifyNever(() => manager.pause());
      expect(staleReturns, 0);
    });

    testWidgets('a paused video comes back paused', (tester) async {
      playerState
        ..setPlaying(false)
        ..setPosition(const Duration(seconds: 90));
      queue.setQueue(<dynamic>[item('Movie')]);
      await awayFor(tester, const Duration(seconds: 1));
      verifyStarted(const Duration(seconds: 90), playing: false);
    });

    for (final during in [true, false]) {
      testWidgets('a video paused ${during ? 'during' : 'before'} a stream '
          'change comes back paused', (tester) async {
        playerState.setPlaying(false);
        when(() => manager.isStarting).thenReturn(true);
        when(() => manager.viewerPaused).thenReturn(during);
        when(() => manager.lastStartAutoPlay).thenReturn(during);
        queue.setQueue(<dynamic>[item('Movie')]);
        await awayFor(tester, const Duration(seconds: 1));
        verifyStarted(Duration.zero, playing: false);
      });
    }

    testWidgets('a buffering video comes back playing', (tester) async {
      playerState
        ..setPlaying(false)
        ..setBuffering(true);
      queue.setQueue(<dynamic>[item('Movie')]);
      await awayFor(tester, const Duration(seconds: 1));
      verifyStarted(Duration.zero);
    });

    testWidgets('a video still starting comes back playing', (tester) async {
      playerState.setPlaying(false);
      when(() => manager.isStarting).thenReturn(true);
      when(
        () => manager.lastStartPosition,
      ).thenReturn(const Duration(minutes: 25));
      queue.setQueue(<dynamic>[item('Movie')]);
      await awayFor(tester, const Duration(seconds: 1));
      verifyStarted(const Duration(minutes: 25));
    });

    testWidgets('away and back again while it reopens starts it again where '
        'it was', (tester) async {
      final first = Completer<void>();
      final starts = <(Duration, bool)>[];
      when(
        () => manager.startQueuedPlayback(
          startPosition: any(named: 'startPosition'),
          freshResolution: any(named: 'freshResolution'),
          autoPlay: any(named: 'autoPlay'),
        ),
      ).thenAnswer((call) {
        starts.add((
          call.namedArguments[#startPosition] as Duration,
          call.namedArguments[#autoPlay] as bool,
        ));
        return starts.length == 1 ? first.future : Future.value();
      });
      queue.setQueue(<dynamic>[item('Movie')]);
      playerState.setPosition(const Duration(minutes: 45));
      away();
      await tester.pump(const Duration(seconds: 1));
      await back(tester);
      expect(starts, hasLength(1));

      // The stopped player reports nothing playing, at zero.
      playerState
        ..setPlaying(false)
        ..setPosition(Duration.zero);
      away();
      await tester.pump(const Duration(seconds: 1));
      await back(tester);
      first.complete();
      await tester.pump();
      expect(starts, [
        (const Duration(minutes: 45), true),
        (const Duration(minutes: 45), true),
      ]);
    });

    testWidgets('gone again before the stop is over starts nothing', (
      tester,
    ) async {
      final stop = Completer<bool>();
      when(
        () => manager.stopForBackground(any()),
      ).thenAnswer((_) => stop.future);
      queue.setQueue(<dynamic>[item('Movie')]);
      away();
      await tester.pump(const Duration(seconds: 1));
      await back(tester);
      away();
      stop.complete(true);
      await tester.pump(const Duration(seconds: 1));
      verifyNotStarted();

      await back(tester);
      verifyStarted(Duration.zero);
    });

    testWidgets('Control Center or Siri stops nothing', (tester) async {
      queue.setQueue(<dynamic>[item('Movie')]);
      handler.didChangeAppLifecycleState(AppLifecycleState.inactive);
      await tester.pump(const Duration(seconds: 11));
      verifyNever(() => manager.stopForBackground(any()));
    });

    testWidgets('closes the player after half an hour away', (tester) async {
      queue.setQueue(<dynamic>[item('Movie')]);
      await awayFor(tester, const Duration(minutes: 30));
      verifyNotStarted();
      expect(staleReturns, 1);
    });

    for (final live in [
      item('TvChannel'),
      AggregatedItem(
        id: 'program',
        serverId: 'server',
        rawData: const {'Type': 'Program', 'ChannelId': 'channel'},
      ),
    ]) {
      testWidgets('a live ${live.type} starts again however long it was', (
        tester,
      ) async {
        queue.setQueue(<dynamic>[live]);
        playerState.setPosition(const Duration(minutes: 12));
        await awayFor(tester, const Duration(hours: 2));
        verify(() => manager.stopForBackground(live)).called(1);
        verifyStarted(Duration.zero);
        expect(staleReturns, 0);
      });
    }

    testWidgets('a SyncPlay group or Watch Party is left alone', (
      tester,
    ) async {
      when(() => manager.hasTransportInterceptor).thenReturn(true);
      queue.setQueue(<dynamic>[item('Movie')]);
      await awayFor(tester, const Duration(minutes: 31));
      verifyNever(() => manager.stopForBackground(any()));
      expect(staleReturns, 0);
    });

    testWidgets('an episode picked right before Home is the one stopped, and '
        'keeps its resume point', (tester) async {
      final first = item('Movie');
      final picked = item('Episode');
      // The pick's own stop is still running, so this one does nothing.
      when(
        () => manager.stopForBackground(first),
      ).thenAnswer((_) async => false);
      queue.setQueue(<dynamic>[first]);
      playerState.setPosition(const Duration(minutes: 40));
      away();
      await tester.pump(const Duration(milliseconds: 1));
      queue.setQueue(<dynamic>[picked]);
      when(
        () => manager.lastStartPosition,
      ).thenReturn(const Duration(minutes: 25));
      await tester.pump(const Duration(milliseconds: 200));
      verify(() => manager.stopForBackground(picked)).called(1);
      await back(tester);
      verifyStarted(const Duration(minutes: 25));
    });

    testWidgets('an item that starts once the stop is over is stopped too', (
      tester,
    ) async {
      final first = item('Episode');
      final second = item('Episode');
      final stop = Completer<bool>();
      when(
        () => manager.stopForBackground(first),
      ).thenAnswer((_) => stop.future);
      queue.setQueue(<dynamic>[first, second]);
      away();
      await tester.pump(const Duration(milliseconds: 1));
      stop.complete(true);
      queue.next();
      await tester.pump(const Duration(milliseconds: 200));
      verify(() => manager.stopForBackground(second)).called(1);
      await back(tester);
      verifyStarted(Duration.zero);
    });

    testWidgets('music that took over while stopping plays on', (tester) async {
      final movie = item('Movie');
      final song = item('Audio');
      when(
        () => manager.stopForBackground(movie),
      ).thenAnswer((_) async => false);
      queue.setQueue(<dynamic>[movie]);
      playerState.setPosition(const Duration(minutes: 45));
      away();
      await tester.pump(const Duration(milliseconds: 1));
      queue.setQueue(<dynamic>[song]);
      await tester.pump(const Duration(seconds: 2));
      verifyNever(() => manager.stopForBackground(song));

      // The movie's claim is gone, so it can't close a later video or move
      // it to where the movie was.
      await back(tester);
      queue.setQueue(<dynamic>[item('Episode')]);
      playerState.setPosition(const Duration(seconds: 10));
      await tester.pump(const Duration(minutes: 31));
      // Control Center closing.
      handler.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      expect(staleReturns, 0);
      verifyNotStarted();
      verifyNever(() => manager.seekTo(any()));
    });

    testWidgets('closes after half an hour when the stop moved on to the next '
        'item', (tester) async {
      final first = item('Episode');
      final second = item('Episode');
      final stop = Completer<bool>();
      when(
        () => manager.stopForBackground(first),
      ).thenAnswer((_) => stop.future);
      queue.setQueue(<dynamic>[first, second]);
      away();
      await tester.pump(const Duration(milliseconds: 1));
      queue.next();
      // Suspended before the stop could try again.
      await tester.pump(const Duration(minutes: 31));
      await back(tester);
      stop.complete(false);
      await tester.pump(const Duration(milliseconds: 200));
      verifyNotStarted();
      expect(staleReturns, 1);
    });
  });
}
