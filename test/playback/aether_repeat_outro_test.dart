import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/playback/aether_backend.dart';
import 'package:moonfin/playback/local_aware_player_service.dart';
import 'package:moonfin/playback/local_first_media_stream_resolver.dart';
import 'package:moonfin/playback/offline_stream_resolver.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/appletv_playback_prompt_controller.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../util/media_segment_fakes.dart';

const _control = MethodChannel('moonfin/ios_aether_control');
const _events = MethodChannel('moonfin/ios_aether_events');
const _duration = Duration(minutes: 30);

Future<void> _send(Map<String, dynamic> payload) {
  return TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        _events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(payload),
        (_) {},
      );
}

/// Stands in for the native engine behind the real [AetherBackend]. Like
/// AetherEngine, it parks a seek into the last half second as paused and never
/// reports the end.
class _FakeEngine {
  final sources = <Map<dynamic, dynamic>>[];
  final seeks = <int>[];
  int playsAtEnd = 0;
  bool playing = false;
  int positionMs = 0;

  Future<Object?> handle(MethodCall call) async {
    switch (call.method) {
      case 'setSource':
        final source = call.arguments as Map<dynamic, dynamic>;
        sources.add(source);
        await report(source['startPositionMs'] as int, playing: true);
      case 'seek':
        final target = (call.arguments as Map)['positionMs'] as int;
        seeks.add(target);
        await report(target, playing: _duration.inMilliseconds - target > 500);
      case 'play':
        if (positionMs == _duration.inMilliseconds) playsAtEnd++;
        playing = true;
      case 'pause':
      case 'stop':
        playing = false;
    }
    return null;
  }

  Future<void> report(int position, {required bool playing}) {
    positionMs = position;
    this.playing = playing;
    return _send(<String, dynamic>{
      'event': 'state',
      'positionMs': position,
      'durationMs': _duration.inMilliseconds,
      'bufferedMs': _duration.inMilliseconds,
      'isPlaying': playing,
      'isBuffering': false,
    });
  }
}

class _Resolver extends MediaStreamResolver {
  int calls = 0;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    calls++;
    return StreamResolutionResult(
      streamUrl: 'https://example.test/session-$calls',
      mediaSourceId: 'source-$calls',
      playSessionId: 'session-$calls',
      playMethod: StreamPlayMethod.directPlay,
    );
  }
}

class _Service extends Fake implements PlayerService {
  final stops = <(Object?, Duration)>[];

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {}

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {}

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    stops.add(((mediaItem as Map)['Id'], position));
  }

  @override
  void dispose() {}
}

/// Every item is downloaded.
class _Downloads extends Fake implements OfflineStreamResolver {
  @override
  Future<OfflineStreamResult?> resolve(String itemId) async =>
      OfflineStreamResult(
        url: '/downloads/$itemId.mkv',
        mediaStreams: const [],
        mediaSourceId: itemId,
        isTranscoded: false,
      );
}

class _DownloadsDb extends Fake implements OfflineRepository {
  final positions = <(String, int)>[];

  @override
  Future<void> updatePlaybackPosition(String itemId, int positionTicks) async {
    positions.add((itemId, positionTicks));
  }
}

/// The prompt controller's effects on a real manager, as the tvOS host wires
/// them.
class _ManagerCommands extends Fake implements AppleTvPromptCommands {
  _ManagerCommands(this.manager);

  final PlaybackManager manager;

  @override
  Future<bool> pauseForPrompt() => manager.pauseForPrompt();

  @override
  void resume() => unawaited(manager.resume());

  @override
  Future<bool> showStillWatching() async => true;

  @override
  Future<void> exitPlayback({bool finished = false}) =>
      finished ? manager.stopAsFinished() : manager.stop();

  @override
  Future<void> advanceNext({
    Object? expectedSuccessor,
    bool unattended = false,
  }) => manager.nextInQueueAsFinished(
    expectedSuccessor: expectedSuccessor,
    unattended: unattended,
  );

  @override
  void setSuppressAutoNext(bool value) => manager.suppressAutoNext = value;

  @override
  void releaseAutoNextSuppression() => manager.releaseAutoNextSuppression();

  @override
  void discardAutoNextSuppression() => manager.discardAutoNextSuppression();

  @override
  bool get hasHeldPlaybackEnd => manager.hasHeldPlaybackEnd;

  @override
  int get pauseCommandRevision => manager.pauseCommandRevision;

  @override
  bool get viewerPaused => manager.viewerPaused;

  @override
  Future<void> hideNextUp() async {}

  @override
  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  }) async {}

  @override
  Future<void> hideSkipSegment() async {}

  @override
  void markPlayed(String itemId) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeEngine engine;
  late _Service service;
  late PlaybackManager manager;
  late List<Object?> finished;
  late int sessionsEnded;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    engine = _FakeEngine();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, engine.handle);
    messenger.setMockMethodCallHandler(_events, (_) async => null);
    service = _Service();
    manager = PlaybackManager()
      ..setBackend(AetherBackend(UserPreferences(store)))
      ..setResolver(_Resolver())
      ..setPlayerService(service)
      ..autoAdvanceEnabled = false;
    finished = [];
    sessionsEnded = 0;
    manager.finishedItemStopStream.listen(
      (item) => finished.add((item as Map)['Id']),
    );
    manager.sessionEndedStream.listen((_) => sessionsEnded++);
  });

  tearDown(() {
    manager.dispose();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_control, null);
    messenger.setMockMethodCallHandler(_events, null);
  });

  /// Plays the final entry of a two item queue, up to where its credits start.
  Future<void> playFinalEntry(RepeatMode repeat) async {
    await manager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'a', 'Type': 'Episode'},
      <String, dynamic>{'Id': 'b', 'Type': 'Episode'},
    ], startIndex: 1);
    while (manager.queueService.repeatMode != repeat) {
      manager.toggleRepeat();
    }
    await engine.report(
      const Duration(minutes: 28).inMilliseconds,
      playing: true,
    );
    await pumpEventQueue();
    expect(manager.state.duration, _duration);
  }

  test('skipping a final outro under repeat one restarts that entry', () async {
    await playFinalEntry(RepeatMode.repeatOne);
    final occurrence = manager.queueService.currentOccurrenceIdentity;

    await manager.nextInQueueAsFinished();
    await pumpEventQueue();

    // No seek to the end, so nothing waits on a completion that never comes.
    expect(engine.seeks, isEmpty);
    expect(engine.sources, hasLength(2));
    expect(engine.sources.last['startPositionMs'], 0);
    expect(engine.playing, isTrue);
    expect(manager.state.isPlaying, isTrue);
    expect(manager.state.position, Duration.zero);
    expect(finished, ['b']);
    expect(service.stops, [('b', _duration)]);
    expect(manager.queueService.currentIndex, 1);
    expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
    expect(manager.queueService.repeatMode, RepeatMode.repeatOne);
    expect(sessionsEnded, 0);
  });

  test(
    'skipping a downloaded final outro under repeat one restarts it offline',
    () async {
      final server = _Resolver();
      final db = _DownloadsDb();
      final stopped = <(Object?, Duration)>[];
      // The resolver and player service the app plays downloads through, with
      // the server out of reach.
      manager
        ..setResolver(
          LocalFirstMediaStreamResolver(inner: server, offline: _Downloads()),
        )
        ..setPlayerService(
          LocalAwarePlayerService(
            service,
            db,
            canReachServer: () => false,
            onStopped: (item, _, position) =>
                stopped.add(((item as Map)['Id'], position)),
          ),
        );
      await playFinalEntry(RepeatMode.repeatOne);
      final occurrence = manager.queueService.currentOccurrenceIdentity;

      await manager.nextInQueueAsFinished();
      await pumpEventQueue();

      expect(engine.seeks, isEmpty);
      expect(engine.sources.map((s) => s['url']), [
        '/downloads/b.mkv',
        '/downloads/b.mkv',
      ]);
      expect(engine.sources.last['startPositionMs'], 0);
      expect(engine.playing, isTrue);
      expect(finished, ['b']);
      // The download is recorded as watched to its end, and whatever reacts to
      // a finished download hears of it once.
      expect(db.positions, contains(('b', _duration.inMicroseconds * 10)));
      expect(stopped, [('b', _duration)]);
      expect(manager.queueService.currentOccurrenceIdentity, same(occurrence));
      expect(server.calls, 0);
      expect(service.stops, isEmpty);
      expect(sessionsEnded, 0);
    },
  );

  Future<AppleTvPlaybackPromptController> createOutroPrompts({
    bool nextUp = false,
  }) async {
    final prefs = await testPrefs();
    await prefs.set(
      UserPreferences.mediaSegmentActions,
      nextUp ? '' : 'outro:skip',
    );
    await prefs.set(
      UserPreferences.nextUpBehavior,
      nextUp ? NextUpBehavior.extended : NextUpBehavior.disabled,
    );
    await prefs.set(UserPreferences.nextUpTimeout, 0);
    await prefs.set(
      UserPreferences.stillWatchingBehavior,
      StillWatchingBehavior.short_,
    );
    final segments = await segmentServiceWith(prefs, [
      segmentJson(
        id: 's1',
        type: 'Outro',
        startMs: _duration.inMilliseconds - 120000,
        endMs: _duration.inMilliseconds,
      ),
    ]);
    final prompts = AppleTvPlaybackPromptController(
      prefs: prefs,
      commands: _ManagerCommands(manager),
      queueSnapshot: () {
        final queue = manager.queueService;
        return AppleTvQueueSnapshot(
          currentIndex: queue.currentIndex,
          length: queue.length,
          hasNext: queue.hasNext,
          repeatMode: queue.repeatMode,
          currentId: (queue.currentItem as Map?)?['Id'] as String?,
          currentOccurrence: queue.currentOccurrenceIdentity,
          nextId: (queue.peekNext as Map?)?['Id'] as String?,
          nextOccurrence: queue.occurrenceIdentityAt(queue.currentIndex + 1),
          nextExists: queue.peekNext != null,
          nextEligible: queue.peekNext != null,
        );
      },
      segmentService: () => segments,
      playbackIntent: () => manager.playbackIntent,
    );
    addTearDown(prompts.dispose);
    final ready = manager.bringupStateStream.listen((state) {
      if (state.unattendedEpisodeTransition) prompts.onUnattendedEpisodeReady();
    });
    final queue = manager.queueService.queueChangedStream.listen((_) {
      prompts.onQueueChanged();
    });
    addTearDown(ready.cancel);
    addTearDown(queue.cancel);
    return prompts;
  }

  /// Skips the final entry's credits at the threshold, leaving the Apple TV
  /// prompt controller waiting on Still Watching.
  Future<AppleTvPlaybackPromptController> askAtTheCredits(
    RepeatMode repeat,
  ) async {
    final prompts = await createOutroPrompts();
    await playFinalEntry(repeat);
    prompts.consecutiveEpisodes = 2;

    prompts.onPositionTick(const Duration(minutes: 28, seconds: 1), _duration);
    await pumpEventQueue();
    return prompts;
  }

  for (final (repeat, slots) in [
    (RepeatMode.repeatOne, 1),
    (RepeatMode.repeatAll, 1),
    (RepeatMode.repeatAll, 3),
  ]) {
    test(
      'ready credits transitions reach the threshold (${repeat.name}, $slots slots)',
      () async {
        final prompts = await createOutroPrompts();
        final episode = <String, dynamic>{'Id': 'episode', 'Type': 'Episode'};
        await manager.playItems(List<dynamic>.filled(slots, episode));
        final origin = manager.queueService.currentOccurrenceIdentity;
        while (manager.queueService.repeatMode != repeat) {
          manager.toggleRepeat();
        }
        manager.queueService.addItems([
          {'Id': 'edited', 'Type': 'Episode'},
        ]);
        manager.queueService.removeAt(slots);
        await pumpEventQueue();
        expect(prompts.consecutiveEpisodes, 0);

        for (var seen = 0; seen <= 2; seen++) {
          await engine.report(0, playing: true);
          prompts.onPositionTick(Duration.zero, _duration);
          const credits = Duration(minutes: 28, seconds: 1);
          await engine.report(credits.inMilliseconds, playing: true);
          prompts.onPositionTick(credits, _duration);
          await pumpEventQueue();
          expect(engine.sources, hasLength(seen < 2 ? seen + 2 : 3));
          expect(prompts.consecutiveEpisodes, seen < 2 ? seen + 1 : 2);
        }
        expect(
          manager.queueService.currentOccurrenceIdentity,
          slots == 1 ? same(origin) : isNot(same(origin)),
        );
        expect(manager.suppressAutoNext, isTrue);
        expect(finished, ['episode', 'episode']);
        prompts.resolveStillWatching(shouldContinue: true);
        await pumpEventQueue();
        expect(engine.sources, hasLength(4));
        expect(prompts.consecutiveEpisodes, 1);
      },
    );
  }

  for (final due in [false, true]) {
    test('tvOS held Next Up repeats the same occurrence (due=$due)', () async {
      final prompts = await createOutroPrompts(nextUp: true);
      await manager.playItems([
        {'Id': 'a', 'Type': 'Episode'},
        {'Id': 'b', 'Type': 'Episode'},
      ]);
      final entry = manager.queueService.currentOccurrenceIdentity;
      prompts.consecutiveEpisodes = due ? 2 : 0;
      final position = _duration - const Duration(milliseconds: 500);
      await engine.report(position.inMilliseconds, playing: true);
      prompts.onPositionTick(position, _duration);
      await engine.report(_duration.inMilliseconds, playing: false);
      await _send({'event': 'completed', 'completed': true});
      await pumpEventQueue();
      expect(manager.hasHeldPlaybackEnd, isTrue);
      manager.toggleRepeat();
      manager.toggleRepeat();
      await pumpEventQueue();
      if (due) {
        expect(engine.sources, hasLength(1));
        expect(manager.hasHeldPlaybackEnd, isTrue);
        prompts.resolveStillWatching(shouldContinue: true);
        await pumpEventQueue();
      }
      expect(engine.sources, hasLength(2));
      expect(manager.queueService.currentOccurrenceIdentity, same(entry));
      expect(engine.playsAtEnd, 0);
      expect(engine.playing, isTrue);
      expect(manager.suppressAutoNext, isFalse);
      expect(sessionsEnded, 0);
    });
  }

  for (final pauseDuringAdvance in [false, true]) {
    test('tvOS Next Up ownership (Pause: $pauseDuringAdvance)', () async {
      final prompts = await createOutroPrompts(nextUp: true);
      await manager.playItems([
        {'Id': 'a', 'Type': 'Episode'},
        {'Id': 'b', 'Type': 'Episode'},
      ]);
      final position = _duration - const Duration(milliseconds: 500);
      await engine.report(position.inMilliseconds, playing: true);
      prompts.onPositionTick(position, _duration);
      expect(manager.suppressAutoNext, isTrue);
      if (pauseDuringAdvance) {
        final entered = Completer<void>();
        final gate = Completer<bool>();
        manager.setTransportInterceptor((action, {position}) async {
          if (action != TransportAction.nextAsFinished) return false;
          entered.complete();
          return gate.future;
        });
        final play = prompts.handleNextUpPlay();
        await entered.future;
        await manager.pause();
        gate.complete(false);
        await play;
        expect(engine.sources, hasLength(1));
        expect(engine.playing, isFalse);
        expect(manager.viewerPaused, isTrue);
        expect(manager.suppressAutoNext, isFalse);
        return;
      }

      await prompts.handleNextUpPlay();
      await pumpEventQueue();
      expect(engine.sources, hasLength(2));
      await engine.report(_duration.inMilliseconds, playing: false);
      await _send({'event': 'completed', 'completed': true});
      await pumpEventQueue();
      expect(manager.hasHeldPlaybackEnd, isFalse);
      expect(sessionsEnded, 1);
      expect(finished, ['a']);
    });
  }

  test('stale tvOS Next Up closes held EOF instead of opening the inserted episode', () async {
    final prompts = await createOutroPrompts(nextUp: true);
    await manager.playItems([
      {'Id': 'current', 'Type': 'Episode'},
      {'Id': 'previewed', 'Type': 'Episode'},
    ]);
    manager.autoAdvanceEnabled = true;
    prompts.consecutiveEpisodes = 2;
    final previewPosition = _duration - const Duration(milliseconds: 500);
    await engine.report(previewPosition.inMilliseconds, playing: true);
    prompts.onPositionTick(previewPosition, _duration);
    final play = prompts.handleNextUpPlay();
    await pumpEventQueue();
    expect(engine.playing, isFalse);

    await engine.report(_duration.inMilliseconds, playing: false);
    await _send({'event': 'completed', 'completed': true});
    await pumpEventQueue();
    expect(manager.hasHeldPlaybackEnd, isTrue);
    manager.queueService.insertNext({'Id': 'inserted', 'Type': 'Episode'});
    await pumpEventQueue();
    expect(manager.hasHeldPlaybackEnd, isTrue);
    expect(engine.sources, hasLength(1));

    prompts.resolveStillWatching(shouldContinue: true);
    await play;
    await pumpEventQueue();
    expect(engine.sources, hasLength(1));
    expect(manager.hasHeldPlaybackEnd, isFalse);
    expect(manager.suppressAutoNext, isFalse);
    expect(manager.queueService.length, 0);
    expect(finished, ['current']);
  });

  for (final repeat in [RepeatMode.repeatOne, RepeatMode.repeatAll]) {
    test('an end reached behind Still Watching waits for Continue '
        '(${repeat.name})', () async {
      final prompts = await askAtTheCredits(repeat);
      await engine.report(_duration.inMilliseconds, playing: false);
      await _send(<String, dynamic>{'event': 'completed', 'completed': true});
      await pumpEventQueue();

      expect(engine.sources, hasLength(1));
      expect(sessionsEnded, 0);

      prompts.resolveStillWatching(shouldContinue: true);
      await pumpEventQueue();

      expect(engine.sources, hasLength(2));
      expect(engine.sources.last['autoPlay'], isTrue);
      expect(engine.playing, isTrue);
      expect(finished, ['b']);
      expect(
        manager.queueService.currentIndex,
        repeat == RepeatMode.repeatOne ? 1 : 0,
      );
      expect(manager.suppressAutoNext, isFalse);
      expect(sessionsEnded, 0);
    });
  }

  for (final native in [false, true]) {
    test('a rewind to zero behind Still Watching resumes the same entry '
        '(native=$native)', () async {
      final prompts = await askAtTheCredits(RepeatMode.repeatAll);
      final entry = manager.queueService.currentOccurrenceIdentity;

      if (native) {
        await manager.notifyExternalSeek(Duration.zero);
      } else {
        await manager.seekTo(Duration.zero);
      }
      await engine.report(0, playing: false);
      prompts.resolveStillWatching(shouldContinue: true);
      await pumpEventQueue();

      expect(engine.sources, hasLength(1));
      expect(engine.playing, isTrue);
      expect(manager.queueService.currentOccurrenceIdentity, same(entry));
      expect(manager.suppressAutoNext, isFalse);
      expect(finished, isEmpty);
    });
  }

  test('an engine reporting zero at the end still follows repeat', () async {
    final prompts = await askAtTheCredits(RepeatMode.repeatAll);

    await engine.report(0, playing: false);
    await _send(<String, dynamic>{'event': 'completed', 'completed': true});
    await pumpEventQueue();
    prompts.resolveStillWatching(shouldContinue: true);
    await pumpEventQueue();

    expect(engine.sources, hasLength(2));
    expect(manager.queueService.currentIndex, 0);
    expect(finished, ['b']);
  });

  test('Still Watching cannot advance a replacement session', () async {
    final prompts = await askAtTheCredits(RepeatMode.repeatAll);

    // The same entry, started again by something other than the prompt.
    await manager.playFromQueue(1);
    await pumpEventQueue();
    prompts.resolveStillWatching(shouldContinue: true);
    await pumpEventQueue();

    expect(engine.sources, hasLength(2));
    expect(manager.queueService.currentIndex, 1);
    expect(manager.suppressAutoNext, isFalse);
  });

  test('skipping a final outro under repeat all wraps to the start', () async {
    await playFinalEntry(RepeatMode.repeatAll);

    await manager.nextInQueueAsFinished();
    await pumpEventQueue();

    expect(engine.seeks, isEmpty);
    expect(engine.sources, hasLength(2));
    expect(engine.playing, isTrue);
    expect(finished, ['b']);
    expect(manager.queueService.currentIndex, 0);
    expect(sessionsEnded, 0);
  });

  test(
    'the end of a final entry under repeat off closes the session',
    () async {
      await playFinalEntry(RepeatMode.none);

      await engine.report(_duration.inMilliseconds, playing: false);
      await _send(<String, dynamic>{'event': 'completed', 'completed': true});
      await pumpEventQueue();

      expect(sessionsEnded, 1);
      expect(engine.sources, hasLength(1));
      expect(manager.queueService.currentIndex, 1);
    },
  );

  test('plain next on a final entry still seeks to the end', () async {
    await playFinalEntry(RepeatMode.repeatOne);

    await manager.nextInQueue();
    await pumpEventQueue();

    expect(engine.seeks, [_duration.inMilliseconds]);
    expect(engine.sources, hasLength(1));
    expect(finished, isEmpty);
  });
}
