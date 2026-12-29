import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/playback/sleep_timer_controller.dart';
import 'package:playback_core/playback_core.dart';

// The video player's "end of this video" choice has to pause before the
// player's own completion, which autoplays the next episode and cancels the
// timer on the queue change before it could fire.
Map<String, dynamic> _ep(String id, int seconds) => {
  'Id': id,
  'Type': 'Episode',
  'RunTimeTicks': seconds * 10000000,
};

/// Ends its session when told to, as playback does at the end of a video with
/// autoplay off.
class _EndingManager extends PlaybackManager {
  final ended = StreamController<void>.broadcast();

  @override
  Stream<void> get sessionEndedStream => ended.stream;
}

class _PausingBackend extends Fake implements PlayerBackend {
  int pauses = 0;

  @override
  Future<void> pause() async => pauses++;
}

class _BackedManager extends PlaybackManager {
  @override
  final _PausingBackend backend = _PausingBackend();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('endOfItemTargetMs', () {
    test('lands the lead time before the end', () {
      expect(
        SleepTimerController.endOfItemTargetMs(0, 60000),
        60000 - SleepTimerController.endOfItemLeadMs,
      );
    });

    test('refuses when the item is already that close to its end', () {
      expect(SleepTimerController.endOfItemTargetMs(58500, 60000), isNull);
      expect(SleepTimerController.endOfItemTargetMs(0, 0), isNull);
    });
  });

  group('end of item', () {
    late PlaybackManager manager;
    late SleepTimerController sleep;

    setUp(() {
      manager = PlaybackManager();
      sleep = SleepTimerController(manager);
      manager.state.setPlaying(true);
    });

    tearDown(() => sleep.dispose());

    test('pauses at the lead point and reports it once', () async {
      var expiries = 0;
      sleep.onVideoExpired.listen((_) => expiries++);

      sleep.startEndOfItem(currentPositionMs: 10000, totalDurationMs: 60000);
      expect(sleep.mode, SleepTimerMode.endOfItem);
      expect(sleep.remaining, const Duration(milliseconds: 48000));

      manager.state.setPosition(const Duration(milliseconds: 40000));
      await pumpEventQueue();
      expect(sleep.isActive, isTrue);
      expect(expiries, 0);

      manager.state.setPosition(const Duration(milliseconds: 58000));
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
      expect(expiries, 1);
      expect(sleep.lastActiveMode, SleepTimerMode.endOfItem);
    });

    test('stays off when started inside the lead time', () {
      sleep.startEndOfItem(currentPositionMs: 59000, totalDurationMs: 60000);
      expect(sleep.isActive, isFalse);
    });

    test('a choice that comes too late leaves the running timer alone', () {
      sleep.startDuration(const Duration(minutes: 30));
      sleep.startEndOfItem(currentPositionMs: 59000, totalDurationMs: 60000);
      expect(sleep.mode, SleepTimerMode.duration);

      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(sleep.mode, SleepTimerMode.duration);
      expect(sleep.remaining, const Duration(minutes: 30));
    });

    test('reordering the queue around a double leaves it running', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60), _ep('a', 60)]);
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      // The other copy lands where the playing one was.
      manager.queueService.reorder(2, 0);
      await pumpEventQueue();
      expect(manager.queueService.currentIndex, 1);
      expect(sleep.mode, SleepTimerMode.endOfItem);
    });

    test('more episodes joining the queue leave it running', () async {
      manager.queueService.setQueue([_ep('a', 60)]);
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.addItems([_ep('b', 60)]);
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);
    });

    test('an earlier episode leaving the queue leaves it running', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60)], startIndex: 1);
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.removeAt(0);
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);
    });

    test('moving to another item cancels it', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60)]);
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
    });
  });

  group('end of next item', () {
    late PlaybackManager manager;
    late SleepTimerController sleep;
    var expiries = 0;

    setUp(() {
      manager = PlaybackManager();
      sleep = SleepTimerController(manager);
      manager.state.setPlaying(true);
      expiries = 0;
      sleep.onVideoExpired.listen((_) => expiries++);
    });

    tearDown(() => sleep.dispose());

    test('plays through this one and stops before the next one ends',
        () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 120)]);
      expect(sleep.canStopAtEndOfNextItem, isTrue);

      sleep.startEndOfNextItem(currentPositionMs: 10000, totalDurationMs: 60000);
      expect(sleep.mode, SleepTimerMode.endOfNextItem);
      expect(sleep.remaining, const Duration(milliseconds: 168000));

      // The end of the first one passes without a stop.
      manager.state.setPosition(const Duration(milliseconds: 59000));
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfNextItem);
      expect(expiries, 0);

      manager.queueService.next();
      manager.state.setPosition(Duration.zero);
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);

      manager.state.setPosition(const Duration(milliseconds: 60000));
      await pumpEventQueue();
      expect(expiries, 0);

      manager.state.setPosition(const Duration(milliseconds: 118000));
      await pumpEventQueue();
      expect(expiries, 1);
      expect(sleep.isActive, isFalse);
    });

    test('takes the next one\'s length from the player without a runtime',
        () async {
      manager.queueService.setQueue([
        _ep('a', 60),
        {'Id': 'b', 'Type': 'Episode'},
      ]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      manager.state.setDuration(const Duration(seconds: 90));
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);

      manager.state.setPosition(const Duration(milliseconds: 88000));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('stops at the real end when the runtime is too long', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 120), _ep('c', 60)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      manager.state.setDuration(const Duration(seconds: 116));
      // The manager puts the library's length back once the video has opened.
      manager.state.setDuration(const Duration(seconds: 120));
      await pumpEventQueue();

      manager.state.setPosition(const Duration(seconds: 113));
      await pumpEventQueue();
      expect(expiries, 0);
      manager.state.setPosition(const Duration(seconds: 114));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('a video added to play next is the one it stops after', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 120)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.insertNext(_ep('c', 90));
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfNextItem);

      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);
      manager.state.setPosition(const Duration(seconds: 88));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('jumping to a later copy of the next one cancels it', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60), _ep('b', 60)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.jumpTo(2);
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
    });

    test('is not offered with autoplay off', () {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60)]);
      manager.autoAdvanceEnabled = false;
      expect(sleep.canStopAtEndOfNextItem, isFalse);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(sleep.isActive, isFalse);
    });

    test('jumping past the next one cancels it', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60), _ep('c', 60)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.jumpTo(2);
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
      expect(expiries, 0);
    });

    test('jumping away before the next one\'s length is known cancels it',
        () async {
      manager.queueService.setQueue([
        _ep('a', 60),
        {'Id': 'b', 'Type': 'Episode'},
        _ep('c', 60),
      ]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);

      manager.state.setDuration(const Duration(seconds: 60));
      manager.state.setPosition(const Duration(seconds: 59));
      await pumpEventQueue();
      expect(expiries, 0);
    });

    test('a next one as long as this one still stops at its end', () async {
      manager.state.setDuration(const Duration(seconds: 60));
      manager.queueService.setQueue([
        _ep('a', 60),
        {'Id': 'b', 'Type': 'Episode'},
      ]);
      sleep.startEndOfNextItem(currentPositionMs: 50000, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      // The same length again, which the player's state doesn't announce.
      manager.state.setDuration(const Duration(seconds: 60));
      manager.state.setPosition(const Duration(seconds: 1));
      await pumpEventQueue();
      expect(expiries, 0);

      manager.state.setPosition(const Duration(seconds: 58));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('the last positions of this one don\'t end a shorter next one',
        () async {
      manager.queueService.setQueue([_ep('a', 120), _ep('b', 60)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 120000);
      manager.state.setPosition(const Duration(seconds: 119));
      await pumpEventQueue();
      manager.queueService.next();
      await pumpEventQueue();
      manager.state.setPosition(const Duration(milliseconds: 119500));
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);
      expect(expiries, 0);

      manager.state.setPosition(const Duration(seconds: 1));
      await pumpEventQueue();
      expect(expiries, 0);
      manager.state.setPosition(const Duration(seconds: 58));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('playback ending without autoplay cancels it', () async {
      final ending = _EndingManager();
      final timer = SleepTimerController(ending);
      addTearDown(timer.dispose);
      ending.queueService.setQueue([_ep('a', 60), _ep('b', 60)]);
      timer.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(timer.isActive, isTrue);
      ending.ended.add(null);
      await pumpEventQueue();
      expect(timer.isActive, isFalse);
    });

    test('repeat-one has no next video, and turning it on cancels', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60)]);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.toggleRepeat();
      await pumpEventQueue();
      expect(sleep.isActive, isTrue);
      manager.queueService.toggleRepeat();
      await pumpEventQueue();
      expect(manager.queueService.repeatMode, RepeatMode.repeatOne);
      expect(sleep.isActive, isFalse);
      expect(sleep.canStopAtEndOfNextItem, isFalse);
    });

    test('the same video queued twice in a row counts as two', () async {
      manager.queueService.setQueue([_ep('a', 60), _ep('a', 60)]);
      expect(sleep.canStopAtEndOfNextItem, isTrue);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);

      // And the end of the first one isn't the end of the second.
      manager.queueService.setQueue([_ep('a', 60), _ep('a', 60)]);
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
    });

    test('works with the app\'s own queue items', () async {
      AggregatedItem episode(String id) => AggregatedItem(
        id: id,
        serverId: 's',
        rawData: {'Id': id, 'Type': 'Episode', 'RunTimeTicks': 600000000},
      );
      manager.queueService.setQueue([episode('s2e15'), episode('s2e16')]);
      expect(sleep.canStopAtEndOfNextItem, isTrue);

      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(sleep.remaining, const Duration(milliseconds: 118000));
      manager.queueService.next();
      await pumpEventQueue();
      expect(sleep.mode, SleepTimerMode.endOfItem);

      manager.state.setPosition(const Duration(milliseconds: 58000));
      await pumpEventQueue();
      expect(expiries, 1);
    });

    test('repeat-all wrapping to the start is not a next video', () {
      manager.queueService.setQueue([_ep('a', 60), _ep('b', 60)], startIndex: 1);
      manager.queueService.toggleRepeat();
      expect(sleep.canStopAtEndOfNextItem, isFalse);
    });

    test('is not offered with nothing queued next', () {
      manager.queueService.setQueue([_ep('a', 60)]);
      expect(sleep.canStopAtEndOfNextItem, isFalse);
      sleep.startEndOfNextItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(sleep.isActive, isFalse);
    });
  });

  group('in a SyncPlay group', () {
    late _BackedManager manager;
    late SleepTimerController sleep;
    late List<TransportAction> sentToGroup;
    late int stops;

    void play(String type) => manager.queueService.setQueue([
      AggregatedItem(id: type, serverId: 's', rawData: {'Type': type}),
    ]);

    void join() =>
        manager.setTransportInterceptor((action, {position}) async {
          sentToGroup.add(action);
          return true;
        });

    setUp(() {
      manager = _BackedManager();
      sleep = SleepTimerController(manager);
      manager.onTransportInterceptorChanged = sleep.transportChanged;
      manager.state.setPlaying(true);
      sentToGroup = [];
      stops = 0;
      sleep.onStoppedForGroup.listen((_) => stops++);
    });

    tearDown(() => sleep.dispose());

    test('joining turns off a video timer and says so', () async {
      play('Episode');
      sleep.startDuration(const Duration(minutes: 30));
      expect(sleep.offeredForVideo, isTrue);

      join();
      await pumpEventQueue();
      expect(sleep.isActive, isFalse);
      expect(sleep.offeredForVideo, isFalse);
      expect(stops, 1);

      manager.setTransportInterceptor(null);
      await pumpEventQueue();
      expect(sleep.offeredForVideo, isTrue);
      expect(stops, 1);
    });

    test('joining lets the end of a video autoplay again', () {
      play('Episode');
      sleep.startEndOfItem(currentPositionMs: 0, totalDurationMs: 60000);
      expect(manager.onBeforeAutoNext, isNotNull);
      join();
      expect(manager.onBeforeAutoNext, isNull);
    });

    test('joining without a timer says nothing, but tells the players', () async {
      var changes = 0;
      sleep.addListener(() => changes++);
      play('Episode');
      join();
      await pumpEventQueue();
      expect(stops, 0);
      expect(changes, 1);
    });

    test("an audiobook's timer keeps running and pauses only this player", () {
      fakeAsync((async) {
        play('AudioBook');
        var expiries = 0;
        sleep.onAudiobookExpired.listen((_) => expiries++);
        sleep.startDuration(const Duration(seconds: 2));
        join();
        async.elapse(const Duration(seconds: 2));

        expect(expiries, 1);
        expect(stops, 0);
        expect(sentToGroup, isEmpty);
        expect(manager.backend.pauses, 1);
      });
    });

    test("an audiobook's timer stops once the group plays a video", () {
      fakeAsync((async) {
        play('AudioBook');
        sleep.startDuration(const Duration(minutes: 30));
        join();
        play('Movie');
        async.elapse(const Duration(seconds: 1));

        expect(sleep.isActive, isFalse);
        expect(stops, 1);
        expect(manager.backend.pauses, 0);
      });
    });
  });

  test('a timer running out only tells the kind of player it was set in', () {
    fakeAsync((async) {
      final manager = _BackedManager();
      final sleep = SleepTimerController(manager);
      final told = <String>[];
      sleep.onVideoExpired.listen((_) => told.add('video'));
      sleep.onAudiobookExpired.listen((_) => told.add('audiobook'));
      manager.state.setPlaying(true);

      AggregatedItem item(String type) =>
          AggregatedItem(id: type, serverId: 's', rawData: {'Type': type});
      for (final (queued, expected) in [
        (item('AudioBook'), 'audiobook'),
        (item('Episode'), 'video'),
        (item('TvChannel'), 'video'),
      ]) {
        manager.queueService.setQueue([queued]);
        async.flushMicrotasks();
        told.clear();
        sleep.startDuration(const Duration(seconds: 1));
        async.elapse(const Duration(seconds: 1));
        expect(told, [expected], reason: '$queued');
      }
      sleep.dispose();
    });
  });

  test('a countdown only runs while something plays', () {
    fakeAsync((async) {
      final manager = PlaybackManager();
      final sleep = SleepTimerController(manager);
      var expired = false;
      sleep.onVideoExpired.listen((_) => expired = true);

      sleep.startDuration(const Duration(seconds: 5));
      async.elapse(const Duration(seconds: 10));
      expect(sleep.remaining, const Duration(seconds: 5));

      manager.state.setPlaying(true);
      async.elapse(const Duration(seconds: 5));
      async.flushMicrotasks();
      expect(expired, isTrue);
      expect(sleep.isActive, isFalse);

      sleep.dispose();
    });
  });
}
