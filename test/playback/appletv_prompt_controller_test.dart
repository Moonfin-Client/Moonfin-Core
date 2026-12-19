import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/media_segment_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/appletv_playback_prompt_controller.dart';
import 'package:playback_core/playback_core.dart';

import '../util/media_segment_fakes.dart';

class _FakeCommands implements AppleTvPromptCommands {
  final calls = <String>[];
  bool stillWatchingPresents = true;
  String? lastNextUpTitle;
  String? lastNextUpImageUrl;
  bool? lastNextUpIsMinimal;
  int? lastNextUpTimeoutMs;
  String? lastCountdownStyle;
  String? lastSkipLabel;
  String? lastSkipCountdownStyle;
  int? lastSkipSegmentStartMs;
  int? lastSkipSegmentEndMs;
  Duration? lastSeekTarget;
  String? lastMarkedPlayedId;
  bool suppressAutoNext = false;
  void Function()? onAdvance;
  Future<bool>? pendingPresentation;

  int count(String name) => calls.where((c) => c == name).length;

  @override
  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  }) async {
    calls.add('showNextUp');
    lastNextUpTitle = title;
    lastNextUpImageUrl = imageUrl;
    lastNextUpIsMinimal = isMinimal;
    lastNextUpTimeoutMs = timeoutMs;
    lastCountdownStyle = countdownStyle;
  }

  @override
  Future<void> showNextAirDate({
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  }) async => calls.add('showNextAirDate');

  @override
  Future<void> hideNextUp() async => calls.add('hideNextUp');

  @override
  Future<bool> showStillWatching() async {
    calls.add('showStillWatching');
    return pendingPresentation ?? Future.value(stillWatchingPresents);
  }

  @override
  Future<void> showSkipSegment(
    String segmentDisplayName, {
    required String countdownStyle,
    required int segmentStartMs,
    required int segmentEndMs,
  }) async {
    calls.add('showSkipSegment');
    lastSkipLabel = segmentDisplayName;
    lastSkipCountdownStyle = countdownStyle;
    lastSkipSegmentStartMs = segmentStartMs;
    lastSkipSegmentEndMs = segmentEndMs;
  }

  @override
  Future<void> hideSkipSegment() async => calls.add('hideSkipSegment');

  @override
  Future<void> seekTo(Duration position) async {
    calls.add('seekTo');
    lastSeekTarget = position;
  }

  @override
  Future<bool> pauseForPrompt() async {
    calls.add('pause');
    return true;
  }

  @override
  void resume() => calls.add('resume');

  @override
  Future<void> advanceNext({
    Object? expectedSuccessor,
    bool unattended = false,
  }) async {
    calls.add('advanceNext');
    onAdvance?.call();
  }

  @override
  Future<void> exitPlayback({bool finished = false}) async =>
      calls.add(finished ? 'exitPlayback:finished' : 'exitPlayback');

  @override
  void setSuppressAutoNext(bool value) {
    calls.add('setSuppressAutoNext:$value');
    suppressAutoNext = value;
  }

  @override
  void releaseAutoNextSuppression() {
    calls.add('releaseEnd');
    setSuppressAutoNext(false);
  }

  @override
  void discardAutoNextSuppression() => setSuppressAutoNext(false);

  @override
  bool hasHeldPlaybackEnd = false;

  @override
  int get pauseCommandRevision => count('pause') + count('resume');

  @override
  bool get viewerPaused =>
      pauseCommandRevision > 0 &&
      calls.lastWhere((call) => call == 'pause' || call == 'resume') == 'pause';

  @override
  void markPlayed(String itemId) {
    calls.add('markPlayed');
    lastMarkedPlayedId = itemId;
  }
}

AppleTvQueueSnapshot _snapshot({
  int currentIndex = 0,
  int length = 3,
  bool hasNext = true,
  String? currentId = 'ep1',
  String? nextId = 'ep2',
  bool nextExists = true,
  bool nextEligible = true,
  bool currentIsPreroll = false,
  String nextTitle = 'Episode 2',
  String nextImageUrl = 'http://image/2',
  RepeatMode repeatMode = RepeatMode.none,
  Object? currentOccurrence,
  bool knowsNextAirDate = false,
}) {
  return AppleTvQueueSnapshot(
    repeatMode: repeatMode,
    currentOccurrence: currentOccurrence,
    currentIndex: currentIndex,
    length: length,
    hasNext: hasNext,
    currentId: currentId,
    nextId: nextId,
    nextOccurrence: nextId,
    nextExists: nextExists,
    nextEligible: nextEligible,
    currentIsPreroll: currentIsPreroll,
    nextTitle: nextTitle,
    nextEpisodeInfo: 'S1:E2',
    nextImageUrl: nextImageUrl,
    knowsNextAirDate: knowsNextAirDate,
  );
}

class _Harness {
  _Harness(this.prefs) {
    controller = AppleTvPlaybackPromptController(
      prefs: prefs,
      commands: commands,
      queueSnapshot: () => liveSnapshot?.call() ?? snapshot,
      segmentService: () => segmentService,
      playbackIntent: () => intent,
      now: () => now,
    );
  }

  final UserPreferences prefs;
  final commands = _FakeCommands();
  AppleTvQueueSnapshot snapshot = _snapshot();
  AppleTvQueueSnapshot Function()? liveSnapshot;
  MediaSegmentService? segmentService;
  DateTime now = DateTime(2026, 1, 1);
  PlaybackIntent intent = (source: 0, seek: 0, seekTarget: null);
  late final AppleTvPlaybackPromptController controller;

  /// A viewer's seek, as the manager records it and the host reports it.
  void seek(Duration to) {
    intent = (source: intent.source, seek: intent.seek + 1, seekTarget: to);
    controller.onUserSeeked();
  }

  /// Playback stopped or started again under the same queue entry.
  void replacePlayback() => intent = (
    source: intent.source + 1,
    seek: intent.seek,
    seekTarget: intent.seekTarget,
  );

  void tick({required int remainingMs, int durationMs = 60000}) {
    controller.onPositionTick(
      Duration(milliseconds: durationMs - remainingMs),
      Duration(milliseconds: durationMs),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Next Up trigger thresholds', () {
    test('extended shows at 1000ms remaining and not at 1001ms', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 1001);
      expect(h.commands.count('showNextUp'), 0);

      h.tick(remainingMs: 1000);
      expect(h.commands.count('showNextUp'), 1);
      expect(h.commands.lastNextUpIsMinimal, isFalse);
      expect(h.commands.lastNextUpImageUrl, 'http://image/2');
      expect(h.commands.lastNextUpTimeoutMs, 7000);
    });

    test('minimal shows at 500ms remaining, without an image', () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.minimal);
      final h = _Harness(prefs);

      h.tick(remainingMs: 501);
      expect(h.commands.count('showNextUp'), 0);

      h.tick(remainingMs: 500);
      expect(h.commands.count('showNextUp'), 1);
      expect(h.commands.lastNextUpIsMinimal, isTrue);
      expect(h.commands.lastNextUpImageUrl, isEmpty);
    });

    test('countdown style comes from the media segment countdown pref',
        () async {
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.mediaSegmentCountdown,
        MediaSegmentCountdown.timer,
      );
      final h = _Harness(prefs);

      h.tick(remainingMs: 800);
      expect(h.commands.lastCountdownStyle, 'timer');
    });
  });

  group('Next air date', () {
    AppleTvQueueSnapshot lastEpisode(RepeatMode mode) => _snapshot(
      currentIndex: 2,
      repeatMode: mode,
      hasNext: mode == RepeatMode.repeatAll,
      knowsNextAirDate: true,
    );

    test('Repeat One hides the air date as well as Next Up', () async {
      final h = _Harness(await testPrefs());
      h.snapshot = lastEpisode(RepeatMode.repeatOne);
      h.tick(remainingMs: 900);
      expect(h.commands.count('showNextAirDate'), 0);
      expect(h.commands.suppressAutoNext, isFalse);
    });

    test('Repeat All releases EOF on timeout with autoplay off', () async {
      final h = _Harness(await testPrefs());
      await h.prefs.set(UserPreferences.autoplayNextEpisode, false);
      h.snapshot = lastEpisode(RepeatMode.repeatAll);
      fakeAsync((async) {
        h.tick(remainingMs: 900);
        h.commands.hasHeldPlaybackEnd = true;
        async.elapse(const Duration(seconds: 7));
        expect(h.commands.count('showNextAirDate'), 1);
        expect(h.commands.count('releaseEnd'), 1);
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback:finished'), 0);
      });
    });

    test('Continue before EOF resumes the air-date prompt pause', () async {
      final h = _Harness(await testPrefs());
      await h.prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      h.controller.consecutiveEpisodes = 2;
      h.snapshot = lastEpisode(RepeatMode.repeatAll);
      fakeAsync((async) {
        h.tick(remainingMs: 900);
        async.elapse(const Duration(seconds: 7));
        expect(h.commands.count('showStillWatching'), 1);
        expect(h.commands.suppressAutoNext, isTrue);
        h.controller.resolveStillWatching(shouldContinue: true);
        async.flushMicrotasks();
        expect(h.commands.count('releaseEnd'), 1);
        expect(h.commands.count('resume'), 1);
        expect(h.commands.count('advanceNext'), 0);
      });
    });

    test('enqueue under an air date waits for Still Watching', () async {
      final h = _Harness(await testPrefs());
      await h.prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      h.controller.consecutiveEpisodes = 2;
      h.snapshot = lastEpisode(RepeatMode.repeatAll);
      h.tick(remainingMs: 900);
      h.commands.hasHeldPlaybackEnd = true;
      h.snapshot = _snapshot(
        length: 4,
        currentIndex: 2,
        repeatMode: RepeatMode.repeatAll,
      );
      h.controller.onQueueChanged();
      await pumpEventQueue();
      h.controller.onQueueChanged();
      h.tick(remainingMs: 0);
      expect(h.commands.count('showStillWatching'), 1);
      expect(h.commands.count('showNextUp'), 0);
      expect(h.commands.suppressAutoNext, isTrue);
      h.controller.resolveStillWatching(shouldContinue: true);
      await pumpEventQueue();
      expect(h.commands.count('releaseEnd'), 1);
      expect(h.commands.count('resume'), 0);
    });

    test('a stale air date cannot finish replacement playback', () async {
      final h = _Harness(await testPrefs());
      h.snapshot = lastEpisode(RepeatMode.none);
      h.tick(remainingMs: 900);
      h.replacePlayback();
      h.controller.handleNextUpDismiss();
      expect(h.commands.count('markPlayed'), 0);
      expect(h.commands.count('exitPlayback:finished'), 0);
      expect(h.commands.count('releaseEnd'), 0);
    });

    test('shows only with nothing next, and closing it leaves', () async {
      final h = _Harness(await testPrefs());
      h.snapshot = _snapshot(knowsNextAirDate: true);
      h.tick(remainingMs: 900);
      expect(h.commands.count('showNextAirDate'), 0);

      final last = _Harness(await testPrefs());
      last.snapshot = _snapshot(hasNext: false, knowsNextAirDate: true);
      last.tick(remainingMs: 1001);
      expect(last.commands.count('showNextAirDate'), 0);
      last.tick(remainingMs: 900);
      last.tick(remainingMs: 800);
      expect(last.commands.count('showNextAirDate'), 1);
      expect(last.commands.suppressAutoNext, isTrue);

      last.controller.handleNextUpDismiss();
      expect(last.commands.count('exitPlayback:finished'), 1);
    });
  });

  group('Next Up show guards', () {
    test('disabled behavior never shows', () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.disabled);
      final h = _Harness(prefs);

      h.tick(remainingMs: 100);
      expect(h.commands.count('showNextUp'), 0);
    });

    test('dismissed stays hidden for the rest of the episode', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      h.controller.handleNextUpDismiss();
      h.tick(remainingMs: 800);
      expect(h.commands.count('showNextUp'), 1);
    });

    test('already visible card does not re-show', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      h.tick(remainingMs: 800);
      expect(h.commands.count('showNextUp'), 1);
    });

    test('preroll, missing next, wraparound, same id, and ineligible next '
        'all block the card', () async {
      final cases = <AppleTvQueueSnapshot>[
        _snapshot(currentIsPreroll: true),
        _snapshot(hasNext: false),
        _snapshot(nextExists: false),
        _snapshot(currentIndex: 2, length: 3),
        _snapshot(currentId: 'ep1', nextId: 'ep1'),
        _snapshot(nextEligible: false),
      ];
      for (final snapshot in cases) {
        final h = _Harness(await testPrefs());
        h.snapshot = snapshot;
        h.tick(remainingMs: 100);
        expect(
          h.commands.count('showNextUp'),
          0,
          reason: 'snapshot should have blocked the card',
        );
      }
    });
  });

  group('suppressAutoNext lifecycle', () {
    test('set on present, cleared on dismiss', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      expect(h.commands.suppressAutoNext, isTrue);

      h.controller.handleNextUpDismiss();
      expect(h.commands.suppressAutoNext, isFalse);
    });

    test('cleared on queue change along with card state', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      expect(h.commands.suppressAutoNext, isTrue);

      h.controller.onQueueChanged();
      expect(h.commands.suppressAutoNext, isFalse);
      expect(h.commands.count('hideNextUp'), greaterThan(0));
    });
  });

  group('countdown timeout', () {
    test('autoplay on advances after the configured timeout', () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        async.elapse(const Duration(milliseconds: 6999));
        async.flushMicrotasks();
        expect(h.commands.count('advanceNext'), 0);

        async.elapse(const Duration(milliseconds: 1));
        async.flushMicrotasks();
        expect(h.commands.count('advanceNext'), 1);
      });
    });

    test('autoplay off exits playback on timeout', () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.autoplayNextEpisode, false);
      final h = _Harness(prefs);

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        async.elapse(const Duration(milliseconds: 7000));
        async.flushMicrotasks();
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('markPlayed'), 1);
        expect(h.commands.count('exitPlayback:finished'), 1);
        expect(h.commands.count('exitPlayback'), 0);
      });
    });

    test('timeout of zero never fires a timer', () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.nextUpTimeout, 0);
      final h = _Harness(prefs);

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        async.elapse(const Duration(minutes: 5));
        async.flushMicrotasks();
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback'), 0);
      });
    });
  });

  group('countdown expiry and repeat', () {
    Future<_Harness> harness(
      RepeatMode repeat, {
      required bool autoplay,
    }) async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.autoplayNextEpisode, autoplay);
      final h = _Harness(prefs);
      h.snapshot = _snapshot(repeatMode: repeat);
      return h;
    }

    void expire(FakeAsync async) {
      async.elapse(const Duration(milliseconds: 7000));
      async.flushMicrotasks();
    }

    for (final (repeat, autoplay, advances) in [
      (RepeatMode.repeatAll, false, true),
      (RepeatMode.repeatAll, true, true),
      (RepeatMode.none, false, false),
      (RepeatMode.none, true, true),
    ]) {
      test('${repeat.name} with autoplay ${autoplay ? 'on' : 'off'} '
          '${advances ? 'advances' : 'exits as finished'}', () async {
        final h = await harness(repeat, autoplay: autoplay);

        fakeAsync((async) {
          h.tick(remainingMs: 900);
          expect(h.commands.count('showNextUp'), 1);
          expire(async);

          expect(h.commands.count('advanceNext'), advances ? 1 : 0);
          expect(h.commands.count('exitPlayback:finished'), advances ? 0 : 1);
          expect(h.commands.count('exitPlayback'), 0);
        });
      });
    }

    for (final (before, after, advances) in [
      (RepeatMode.none, RepeatMode.repeatAll, true),
      (RepeatMode.repeatAll, RepeatMode.none, false),
    ]) {
      test('expiry reads the repeat mode then in force: '
          '${before.name} to ${after.name}', () async {
        final h = await harness(before, autoplay: false);

        fakeAsync((async) {
          h.tick(remainingMs: 900);
          h.snapshot = _snapshot(repeatMode: after);
          expire(async);

          expect(h.commands.count('advanceNext'), advances ? 1 : 0);
          expect(h.commands.count('exitPlayback:finished'), advances ? 0 : 1);
        });
      });
    }

    test('repeat all still asks Still Watching before advancing', () async {
      final h = await harness(RepeatMode.repeatAll, autoplay: false);
      h.controller.consecutiveEpisodes = 100;
      await h.prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.values.firstWhere(
          (b) => b != StillWatchingBehavior.disabled,
        ),
      );

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        expire(async);

        expect(h.commands.count('showStillWatching'), 1);
        expect(h.commands.count('advanceNext'), 0);

        h.controller.resolveStillWatching(shouldContinue: true);
        async.flushMicrotasks();
        expect(h.commands.count('advanceNext'), 1);
      });
    });

    test('repeat one never starts a countdown', () async {
      final h = await harness(RepeatMode.repeatOne, autoplay: false);

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        expire(async);

        expect(h.commands.count('showNextUp'), 0);
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback:finished'), 0);
      });
    });

    test('a zero timeout takes no action under repeat all', () async {
      final h = await harness(RepeatMode.repeatAll, autoplay: false);
      await h.prefs.set(UserPreferences.nextUpTimeout, 0);

      fakeAsync((async) {
        h.tick(remainingMs: 900);
        async.elapse(const Duration(minutes: 5));
        async.flushMicrotasks();

        expect(h.commands.count('showNextUp'), 1);
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback:finished'), 0);
      });
    });
  });

  group('play and cancel paths', () {
    test('play hides the card and advances through the live queue', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      await h.controller.handleNextUpPlay();

      expect(h.commands.count('hideNextUp'), greaterThan(0));
      expect(h.commands.count('advanceNext'), 1);
    });

    test(
      'a stale preview before EOF retires without ending playback',
      () async {
        final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      h.snapshot = _snapshot(hasNext: false);
      await h.controller.handleNextUpPlay();

        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('markPlayed'), 0);
        expect(h.commands.count('exitPlayback:finished'), 0);
        expect(h.commands.count('exitPlayback'), 0);
        expect(h.commands.suppressAutoNext, isFalse);
      },
    );

    test('rapid double play advances once', () async {
      final h = _Harness(await testPrefs());
      await h.prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      h.controller.consecutiveEpisodes = 2;

      h.tick(remainingMs: 900);
      final first = h.controller.handleNextUpPlay();
      final second = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);
      h.controller.resolveStillWatching(shouldContinue: true);
      await first;
      await second;

      expect(h.commands.count('advanceNext'), 1);
    });

    test('cancel marks played and exits playback as finished', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      h.controller.handleNextUpCancel();

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastMarkedPlayedId, 'ep1');
      expect(h.commands.count('exitPlayback:finished'), 1);
      expect(h.commands.count('exitPlayback'), 0);
    });
  });

  group('Still Watching', () {
    Future<_Harness> harnessAtThreshold() async {
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      final h = _Harness(prefs);
      h.controller.consecutiveEpisodes = 2;
      return h;
    }

    test('pauses before the prompt and never advances until answered',
        () async {
      final h = await harnessAtThreshold();

      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);

      expect(h.commands.calls.indexOf('pause'), isNonNegative);
      expect(
        h.commands.calls.indexOf('pause'),
        lessThan(h.commands.calls.indexOf('showStillWatching')),
      );
      expect(h.commands.count('advanceNext'), 0);

      h.controller.resolveStillWatching(shouldContinue: true);
      await play;

        expect(h.commands.count('resume'), 0);
        expect(h.commands.count('advanceNext'), 1);
        expect(h.controller.consecutiveEpisodes, 0);
      },
    );

    test('stop exits without advancing', () async {
      final h = await harnessAtThreshold();

      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);

      h.controller.resolveStillWatching(shouldContinue: false);
      await play;

      expect(h.commands.count('advanceNext'), 0);
      expect(h.commands.count('resume'), 0);
      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.count('exitPlayback:finished'), 1);
      expect(h.commands.count('exitPlayback'), 0);
    });

    test('below the episode threshold no prompt shows', () async {
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      final h = _Harness(prefs);
      h.controller.consecutiveEpisodes = 1;

      h.tick(remainingMs: 900);
      await h.controller.handleNextUpPlay();

      expect(h.commands.count('showStillWatching'), 0);
      expect(h.commands.count('advanceNext'), 1);
    });

    test('fails open when the modal cannot present, keeping the counter',
        () async {
      final h = await harnessAtThreshold();
      h.commands.stillWatchingPresents = false;

      h.tick(remainingMs: 900);
      await h.controller.handleNextUpPlay();

        expect(h.commands.count('resume'), 0);
        expect(h.commands.count('advanceNext'), 1);
        expect(h.controller.consecutiveEpisodes, 2);
      },
    );

    test('queue edits do not count as unattended episodes', () async {
      final h = _Harness(await testPrefs());

      h.controller.onQueueChanged();
      h.controller.onQueueChanged();
      expect(h.controller.consecutiveEpisodes, 0);
    });

    test('dispose during a pending prompt neither resumes nor advances',
        () async {
      final h = await harnessAtThreshold();

      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);

      h.controller.dispose();
      await play;

      expect(h.commands.count('advanceNext'), 0);
      expect(h.commands.count('resume'), 0);
      expect(h.commands.count('exitPlayback'), 0);
    });

    test('stop from a stale prompt does not stop the replacement', () async {
      final h = await harnessAtThreshold();

      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);

      h.snapshot = _snapshot(currentId: 'ep_other');
      h.controller.resolveStillWatching(shouldContinue: false);
      await play;

      expect(h.commands.count('markPlayed'), 0);
      expect(h.commands.count('exitPlayback:finished'), 0);
      expect(h.commands.count('exitPlayback'), 0);
      expect(h.commands.count('advanceNext'), 0);
      expect(h.commands.count('resume'), 0);
    });

    test('continue after the queue moved under the prompt does not advance '
        'again', () async {
      final h = await harnessAtThreshold();

      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await Future<void>.delayed(Duration.zero);

      h.snapshot = _snapshot(currentId: 'ep_other');
      h.controller.resolveStillWatching(shouldContinue: true);
      await play;

      expect(h.commands.count('advanceNext'), 0);
      expect(h.commands.count('resume'), 0);
      expect(h.commands.count('exitPlayback'), 0);
      expect(h.controller.consecutiveEpisodes, 2);
    });
  });

  group('Still Watching activity reset', () {
    test('seeking says the viewer is awake', () async {
      final h = _Harness(await testPrefs());
      h.controller.consecutiveEpisodes = 2;

      h.controller.onUserSeeked();

      expect(h.controller.consecutiveEpisodes, 0);
    });

    test('skipping a segment says the viewer is awake', () async {
      final h = _Harness(await testPrefs());
      h.controller.consecutiveEpisodes = 2;

      h.controller.handleSkipSegment();

      expect(h.controller.consecutiveEpisodes, 0);
    });
  });

  group('seek suppression', () {
    test('a seek hides the card, clears suppressAutoNext, and blocks a '
        're-show for 1200ms', () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      expect(h.commands.suppressAutoNext, isTrue);

      h.controller.onUserSeeked();
      expect(h.commands.suppressAutoNext, isFalse);
      expect(h.commands.count('hideNextUp'), greaterThan(0));

      h.now = h.now.add(const Duration(milliseconds: 1199));
      h.tick(remainingMs: 900);
      expect(h.commands.count('showNextUp'), 1);

      h.now = h.now.add(const Duration(milliseconds: 2));
      h.tick(remainingMs: 900);
      expect(h.commands.count('showNextUp'), 2);
    });
  });

  group('stale card regression', () {
    test(
      'queue edits preserve Still Watching for the same successor',
      () async {
        final h = _Harness(await testPrefs());
        await h.prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        h.controller.consecutiveEpisodes = 2;
        h.tick(remainingMs: 900);
        h.commands.hasHeldPlaybackEnd = true;
        h.controller.onQueueChanged();
        expect(h.commands.suppressAutoNext, isTrue);
        final play = h.controller.handleNextUpPlay();
        await pumpEventQueue();
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('showStillWatching'), 1);
        h.controller.resolveStillWatching(shouldContinue: true);
        await play;
        expect(h.commands.count('advanceNext'), 1);
      },
    );

    test('Next Up cannot advance after its shown successor changes', () async {
      final h = _Harness(await testPrefs());
      await h.prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      h.controller.consecutiveEpisodes = 2;
      h.tick(remainingMs: 900);
      final play = h.controller.handleNextUpPlay();
      await pumpEventQueue();
      h.snapshot = _snapshot(nextId: 'inserted');
      h.controller.onQueueChanged();
      h.controller.resolveStillWatching(shouldContinue: true);
      await play;
      expect(h.commands.count('advanceNext'), 0);
      expect(h.commands.count('resume'), 1);
    });

    test(
      'failed modal presentation cannot advance replaced playback',
      () async {
        final h = _Harness(await testPrefs());
        await h.prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        h.controller.consecutiveEpisodes = 2;
        final presentation = Completer<bool>();
        h.commands.pendingPresentation = presentation.future;
        h.tick(remainingMs: 900);
        final play = h.controller.handleNextUpPlay();
        expect(h.commands.count('showStillWatching'), 1);
        h.replacePlayback();
        presentation.complete(false);
        await play;
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('resume'), 0);
      },
    );

    test('queue change hides the card and the next episode presents fresh',
        () async {
      final h = _Harness(await testPrefs());

      h.tick(remainingMs: 900);
      expect(h.commands.lastNextUpTitle, 'Episode 2');

      h.controller.onQueueChanged();
      expect(h.commands.count('hideNextUp'), greaterThan(0));

      h.snapshot = _snapshot(
        currentIndex: 1,
        currentId: 'ep2',
        nextId: 'ep3',
        nextTitle: 'Episode 3',
      );
      h.tick(remainingMs: 900);
      expect(h.commands.count('showNextUp'), 2);
      expect(h.commands.lastNextUpTitle, 'Episode 3');
    });
  });

  group('repeat at the end of the credits', () {
    /// A three item queue behind the controller, advanced the way the playback
    /// manager advances it.
    Future<(_Harness, QueueService)> playing(
      int index,
      RepeatMode repeat, {
      required bool automatic,
      bool replaceWithNextUp = false,
    }) async {
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.mediaSegmentActions,
        automatic ? 'outro:skip' : 'outro:askToSkip',
      );
      await prefs.set(
        UserPreferences.replaceSkipOutroWithNextUp,
        replaceWithNextUp,
      );
      final queue = QueueService()
        ..setQueue(['ep1', 'ep2', 'ep3'], startIndex: index);
      addTearDown(queue.dispose);
      while (queue.repeatMode != repeat) {
        queue.toggleRepeat();
      }
      final h = _Harness(prefs);
      addTearDown(h.controller.dispose);
      h.liveSnapshot = () => _snapshot(
        currentIndex: queue.currentIndex,
        length: queue.length,
        hasNext: queue.hasNext,
        currentId: queue.currentItem as String?,
        nextId: queue.peekNext as String?,
        nextExists: queue.peekNext != null,
        repeatMode: queue.repeatMode,
        currentOccurrence: queue.currentOccurrenceIdentity,
      );
      h.commands.onAdvance = queue.next;
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(id: 's1', type: 'Outro', startMs: 2300000, endMs: 2400000),
      ]);
      return (h, queue);
    }

    void skipOutro(_Harness h, {required bool automatic}) {
      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      if (!automatic) h.controller.handleSkipSegment();
    }

    for (final automatic in [true, false]) {
      final how = automatic ? 'automatic' : 'manual';

      for (final (name, repeat, from, to) in [
        ('repeat one restarts the final entry', RepeatMode.repeatOne, 2, 2),
        (
          'repeat one restarts an entry with another after it',
          RepeatMode.repeatOne,
          0,
          0,
        ),
        ('repeat all wraps from the final entry', RepeatMode.repeatAll, 2, 0),
        (
          'repeat all moves on from an earlier entry',
          RepeatMode.repeatAll,
          0,
          1,
        ),
      ]) {
        test('$how skip: $name', () async {
          final (h, queue) = await playing(from, repeat, automatic: automatic);
          final occurrence = queue.occurrenceIdentityAt(to);

          skipOutro(h, automatic: automatic);

          expect(h.commands.count('advanceNext'), 1);
          expect(queue.currentIndex, to);
          expect(queue.currentOccurrenceIdentity, same(occurrence));
          expect(h.commands.count('seekTo'), 0);
          expect(h.commands.count('exitPlayback:finished'), 0);
          expect(h.commands.count('showNextUp'), 0);
        });
      }

      test('$how skip: repeat off exits from the final entry', () async {
        final (h, _) = await playing(2, RepeatMode.none, automatic: automatic);

        skipOutro(h, automatic: automatic);

        expect(h.commands.count('exitPlayback:finished'), 1);
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('seekTo'), 0);
      });

      test('$how skip: repeat off with a next item still seeks', () async {
        final (h, _) = await playing(0, RepeatMode.none, automatic: automatic);

        skipOutro(h, automatic: automatic);

        expect(
          h.commands.lastSeekTarget,
          const Duration(milliseconds: 2399000),
        );
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback:finished'), 0);
      });

      for (final (name, repeat, index) in [
        ('repeat one on the final entry', RepeatMode.repeatOne, 2),
        ('repeat one with another entry after', RepeatMode.repeatOne, 0),
        ('a repeat all wraparound', RepeatMode.repeatAll, 2),
      ]) {
        test('$how skip: $name shows no Next Up card', () async {
          final (h, _) = await playing(
            index,
            repeat,
            automatic: automatic,
            replaceWithNextUp: true,
          );

          skipOutro(h, automatic: automatic);

          expect(h.commands.count('showNextUp'), 0);
          expect(h.commands.count('advanceNext'), 1);
        });
      }
    }

    group('Still Watching before an automatic skip', () {
      Future<void> enable(_Harness h, {required int episodes}) async {
        await h.prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        h.controller.consecutiveEpisodes = episodes;
      }

      /// At the threshold, with the outro just skipped and the prompt up.
      Future<(_Harness, QueueService)> asked(
        int index,
        RepeatMode repeat,
      ) async {
        final (h, queue) = await playing(index, repeat, automatic: true);
        await enable(h, episodes: 2);
        skipOutro(h, automatic: true);
        await pumpEventQueue();
        return (h, queue);
      }

      Future<void> answer(_Harness h, {required bool keepWatching}) async {
        h.controller.resolveStillWatching(shouldContinue: keepWatching);
        await pumpEventQueue();
      }

      test('below the threshold it advances without asking', () async {
        final (h, queue) = await playing(
          0,
          RepeatMode.repeatAll,
          automatic: true,
        );
        await enable(h, episodes: 1);

        skipOutro(h, automatic: true);

        expect(h.commands.count('showStillWatching'), 0);
        expect(h.commands.count('pause'), 0);
        expect(queue.currentIndex, 1);
      });

      test('disabled, it advances without asking', () async {
        final (h, queue) = await playing(
          0,
          RepeatMode.repeatAll,
          automatic: true,
        );
        await h.prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.disabled,
        );
        h.controller.consecutiveEpisodes = 100;

        skipOutro(h, automatic: true);

        expect(h.commands.count('showStillWatching'), 0);
        expect(queue.currentIndex, 1);
      });

      for (final (name, repeat, from, to) in [
        ('repeat all moves on', RepeatMode.repeatAll, 0, 1),
        ('repeat all wraps', RepeatMode.repeatAll, 2, 0),
        ('repeat one replays the final entry', RepeatMode.repeatOne, 2, 2),
        ('repeat one replays an earlier entry', RepeatMode.repeatOne, 0, 0),
      ]) {
        test('$name only after Continue', () async {
          final (h, queue) = await asked(from, repeat);
          final target = queue.occurrenceIdentityAt(to);

          expect(h.commands.count('showStillWatching'), 1);
          expect(h.commands.count('pause'), 1);
          expect(h.commands.suppressAutoNext, isTrue);
          expect(h.commands.count('advanceNext'), 0);

          await answer(h, keepWatching: true);

          expect(h.commands.count('advanceNext'), 1);
          expect(queue.currentOccurrenceIdentity, same(target));
          // The finished episode is not started again first.
          expect(h.commands.count('resume'), 0);
          expect(h.commands.suppressAutoNext, isFalse);
          expect(h.controller.consecutiveEpisodes, 0);
        });
      }

      test('a prompt that cannot present still advances, once', () async {
        final (h, queue) = await playing(
          0,
          RepeatMode.repeatAll,
          automatic: true,
        );
        await enable(h, episodes: 2);
        h.commands.stillWatchingPresents = false;

        skipOutro(h, automatic: true);
        await pumpEventQueue();

        expect(h.commands.count('advanceNext'), 1);
        expect(h.commands.count('resume'), 0);
        expect(h.commands.suppressAutoNext, isFalse);
        expect(queue.currentIndex, 1);
      });

      test('Stop exits as finished without advancing', () async {
        final (h, _) = await asked(2, RepeatMode.repeatAll);

        await answer(h, keepWatching: false);

        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('resume'), 0);
        expect(h.commands.count('exitPlayback:finished'), 1);
      });

      test('more position updates neither ask again nor advance', () async {
        final (h, _) = await asked(0, RepeatMode.repeatAll);

        // A rewind re-arms the segment, and the end would raise Next Up.
        h.controller.onPositionTick(
          const Duration(milliseconds: 2000000),
          const Duration(milliseconds: 2400000),
        );
        skipOutro(h, automatic: true);
        h.tick(remainingMs: 100, durationMs: 2400000);
        await pumpEventQueue();

        expect(h.commands.count('showStillWatching'), 1);
        expect(h.commands.count('showNextUp'), 0);
        expect(h.commands.count('advanceNext'), 0);

        await answer(h, keepWatching: true);
        expect(h.commands.count('advanceNext'), 1);
      });

      test('a queue edit behind the prompt keeps the end held', () async {
        final (h, queue) = await asked(0, RepeatMode.repeatAll);

        queue.insertNext('inserted');
        h.controller.onQueueChanged();

        expect(h.commands.suppressAutoNext, isTrue);
        await answer(h, keepWatching: true);
        expect(h.commands.count('advanceNext'), 1);
        expect(queue.currentItem, 'inserted');
      });

      for (final keepWatching in [true, false]) {
        test('a move to another entry cancels the advance '
            '(continue=$keepWatching)', () async {
          final (h, queue) = await asked(0, RepeatMode.repeatAll);

          queue.jumpTo(2);
          h.controller.onQueueChanged();
          await answer(h, keepWatching: keepWatching);

          expect(h.commands.count('advanceNext'), 0);
          expect(h.commands.count('resume'), 0);
          expect(h.commands.suppressAutoNext, isFalse);
          expect(queue.currentIndex, 2);
        });
      }

      for (final (name, to) in [
        ('a rewind', const Duration(minutes: 37)),
        ('a rewind to zero', Duration.zero),
      ]) {
        test('$name behind the prompt resumes instead of advancing', () async {
          final (h, queue) = await asked(0, RepeatMode.repeatAll);
          final entry = queue.currentOccurrenceIdentity;

          h.seek(to);
          h.controller.onPositionTick(to, const Duration(minutes: 40));
          await answer(h, keepWatching: true);

          expect(h.commands.count('advanceNext'), 0);
          expect(h.commands.count('resume'), 1);
          expect(h.commands.count('markPlayed'), 0);
          expect(h.commands.suppressAutoNext, isFalse);
          expect(queue.currentOccurrenceIdentity, same(entry));
        });
      }

      test('a player reporting zero without a seek still advances', () async {
        final (h, queue) = await asked(0, RepeatMode.repeatAll);

        h.controller.onPositionTick(Duration.zero, const Duration(minutes: 40));
        await answer(h, keepWatching: true);

        expect(h.commands.count('advanceNext'), 1);
        expect(h.commands.count('resume'), 0);
        expect(queue.currentIndex, 1);
      });

      test('a seek that does not go back still advances', () async {
        final (h, queue) = await asked(0, RepeatMode.repeatAll);

        h.seek(const Duration(minutes: 40));
        await answer(h, keepWatching: true);

        expect(h.commands.count('advanceNext'), 1);
        expect(queue.currentIndex, 1);
      });

      for (final keepWatching in [true, false]) {
        test('the answer cannot advance or finish replaced playback '
            '(continue=$keepWatching)', () async {
          final (h, queue) = await asked(0, RepeatMode.repeatAll);

          h.replacePlayback();
          await answer(h, keepWatching: keepWatching);

          expect(h.commands.count('advanceNext'), 0);
          expect(h.commands.count('resume'), 0);
          expect(h.commands.count('exitPlayback:finished'), 0);
          expect(queue.currentIndex, 0);
          if (keepWatching) expect(h.commands.suppressAutoNext, isFalse);
        });
      }

      for (final mode in [RepeatMode.repeatOne, RepeatMode.repeatAll]) {
        for (final autoplay in [false, true]) {
          for (final eligible in [false, true]) {
            test('repeat off during $mode prompt seeks with next '
                '(autoplay=$autoplay, eligible=$eligible)', () async {
              final (h, queue) = await playing(0, mode, automatic: true);
              await h.prefs.set(UserPreferences.autoplayNextEpisode, autoplay);
              await enable(h, episodes: 2);
              final entry = queue.currentOccurrenceIdentity;
              h.liveSnapshot = () => _snapshot(
                nextEligible: eligible,
                repeatMode: queue.repeatMode,
                currentOccurrence: queue.currentOccurrenceIdentity,
              );
              skipOutro(h, automatic: true);
              await pumpEventQueue();
              expect(h.commands.count('showStillWatching'), 1);
              expect(h.commands.count('markPlayed'), 0);
              while (queue.repeatMode != RepeatMode.none) {
                queue.toggleRepeat();
              }
              h.controller.onQueueChanged();
              await answer(h, keepWatching: true);
              expect(queue.currentOccurrenceIdentity, same(entry));
              expect(h.commands.count('exitPlayback:finished'), 0);
              expect(h.commands.count('advanceNext'), 0);
              expect(h.commands.lastSeekTarget, const Duration(seconds: 2399));
              expect(h.commands.count('markPlayed'), 1);
              expect(h.commands.count('resume'), 1);
              expect(h.commands.suppressAutoNext, isFalse);
            });
          }
        }
      }

      test('repeat turned off on the final entry exits on Continue', () async {
        final (h, queue) = await asked(2, RepeatMode.repeatAll);

        while (queue.repeatMode != RepeatMode.none) {
          queue.toggleRepeat();
        }
        h.controller.onQueueChanged();
        await answer(h, keepWatching: true);

        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('exitPlayback:finished'), 1);
      });

      test('disposal drops the pending advance and its hold', () async {
        final (h, _) = await asked(0, RepeatMode.repeatAll);

        h.controller.dispose();
        await pumpEventQueue();

        expect(h.commands.suppressAutoNext, isFalse);
        expect(h.commands.count('advanceNext'), 0);
        expect(h.commands.count('resume'), 0);
      });

      test('a manual skip counts as activity and does not ask', () async {
        final (h, queue) = await playing(
          0,
          RepeatMode.repeatAll,
          automatic: false,
        );
        await enable(h, episodes: 2);

        skipOutro(h, automatic: false);

        expect(h.controller.consecutiveEpisodes, 0);
        expect(h.commands.count('showStillWatching'), 0);
        expect(queue.currentIndex, 1);
      });
    });

    test(
      'repeat all still offers Next Up before a distinct next entry',
      () async {
        final (h, _) = await playing(
          0,
          RepeatMode.repeatAll,
          automatic: false,
          replaceWithNextUp: true,
        );

        skipOutro(h, automatic: true);

        expect(h.commands.count('showNextUp'), 1);
        expect(h.commands.count('advanceNext'), 0);
      },
    );

    for (final (name, repeat, index) in [
      ('repeat one', RepeatMode.repeatOne, 0),
      ('a repeat all wraparound', RepeatMode.repeatAll, 2),
    ]) {
      test('the end of an item shows no Next Up card under $name', () async {
        final (h, _) = await playing(index, repeat, automatic: false);
        h.segmentService = null;

        h.tick(remainingMs: 100);

        expect(h.commands.count('showNextUp'), 0);
      });
    }
  });

  group('media segments', () {
    test('an ask intro shows the button and leaving the segment hides it',
        () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(id: 's1', type: 'Intro', startMs: 5000, endMs: 65000),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 6000),
        const Duration(minutes: 40),
      );
      expect(h.commands.count('showSkipSegment'), 1);
      expect(h.commands.lastSkipLabel, 'Intro');
      expect(h.commands.lastSkipCountdownStyle, isNotEmpty);
      expect(h.commands.lastSkipSegmentStartMs, 5000);
      expect(h.commands.lastSkipSegmentEndMs, 65000);

      h.controller.onPositionTick(
        const Duration(milliseconds: 66000),
        const Duration(minutes: 40),
      );
      expect(h.commands.count('hideSkipSegment'), greaterThan(0));
    });

    test('an auto-skip intro seeks to the segment end', () async {
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.mediaSegmentActions,
        'intro:skip,outro:askToSkip',
      );
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(id: 's1', type: 'Intro', startMs: 5000, endMs: 65000),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 6000),
        const Duration(minutes: 40),
      );
      expect(h.commands.count('seekTo'), 1);
      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 65000));
      expect(h.commands.count('showSkipSegment'), 0);
    });

    test('skipping an outro marks the item played and seeks', () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2380000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      expect(h.commands.count('showSkipSegment'), 1);

      h.controller.handleSkipSegment();
      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastMarkedPlayedId, 'ep1');
      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 2380000));
    });

    test('skipping an outro that runs to the end lands a second short',
        () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2400000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      h.controller.handleSkipSegment();

      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 2399000));
    });

    test('skipping an outro that runs to the end with no next item exits',
        () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.snapshot = _snapshot(hasNext: false);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2395000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      h.controller.handleSkipSegment();

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.count('exitPlayback:finished'), 1);
      expect(h.commands.count('exitPlayback'), 0);
      expect(h.commands.count('advanceNext'), 0);
    });

    test('an auto-skip outro that runs to the end with no next item exits',
        () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.mediaSegmentActions, 'outro:skip');
      final h = _Harness(prefs);
      h.snapshot = _snapshot(hasNext: false);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2400000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastMarkedPlayedId, 'ep1');
      expect(h.commands.count('exitPlayback:finished'), 1);
      expect(h.commands.count('seekTo'), 0);
    });

    test('skipping an outro that ends early with no next item seeks past it',
        () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.snapshot = _snapshot(hasNext: false);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2380000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      h.controller.handleSkipSegment();

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 2380000));
      expect(h.commands.count('exitPlayback:finished'), 0);
    });

    test('an auto-skip outro that ends early with no next item seeks past it',
        () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.mediaSegmentActions, 'outro:skip');
      final h = _Harness(prefs);
      h.snapshot = _snapshot(hasNext: false);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2380000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 2380000));
      expect(h.commands.count('exitPlayback:finished'), 0);
    });

    test('an auto-skip outro with a next item marks it played and seeks',
        () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.mediaSegmentActions, 'outro:skip');
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2380000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );

      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastSeekTarget, const Duration(milliseconds: 2380000));
      expect(h.commands.count('exitPlayback:finished'), 0);
    });

    test('replace outro with next up presents the card instead of skipping',
        () async {
      final prefs = await testPrefs();
      await prefs.set(UserPreferences.replaceSkipOutroWithNextUp, true);
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2380000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );

      expect(h.commands.count('showSkipSegment'), 0);
      expect(h.commands.count('showNextUp'), 1);

      h.controller.handleNextUpCancel();
      expect(h.commands.count('markPlayed'), 1);
      expect(h.commands.lastMarkedPlayedId, 'ep1');
      expect(h.commands.count('exitPlayback:finished'), 1);
      expect(h.commands.count('exitPlayback'), 0);
    });

    test('outro deferral holds the card until the end threshold', () async {
      final prefs = await testPrefs();
      final h = _Harness(prefs);
      h.segmentService = await segmentServiceWith(prefs, [
        segmentJson(
          id: 's1',
          type: 'Outro',
          startMs: 2300000,
          endMs: 2400000,
        ),
      ]);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2310000),
        const Duration(milliseconds: 2400000),
      );
      expect(h.commands.count('showNextUp'), 0);

      h.controller.onPositionTick(
        const Duration(milliseconds: 2399200),
        const Duration(milliseconds: 2400000),
      );
      expect(h.commands.count('showNextUp'), 1);
    });
  });
}
