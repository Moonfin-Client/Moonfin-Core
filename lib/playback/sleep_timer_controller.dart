import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';

enum SleepTimerMode {
  off,
  duration,
  endOfChapter,
  endOfItem,

  /// Lets the current video play out and autoplay into the next one, then
  /// becomes [endOfItem] for that one.
  endOfNextItem,
}

/// Coordinates the sleep timer shared by the audiobook, video and Live TV
/// players: countdown, end-of-chapter, end-of-item or end-of-next-item watch,
/// and the final pause.
///
/// Lives as a singleton via GetIt so the same timer survives navigation in and
/// out of the audiobook player and the mini player, and keeps counting through
/// next-episode autoplay. Closing a video or Live TV player cancels it, and so
/// does stopping, or going from an audiobook to a video or back.
class SleepTimerController extends ChangeNotifier {
  /// How far before the end an end-of-item timer pauses. Pausing on the last
  /// frame races the player's own completion, which autoplays the next
  /// episode and cancels this timer before it fires.
  static const endOfItemLeadMs = 2000;

  SleepTimerController(this._manager);

  final PlaybackManager _manager;
  final _expiryController = StreamController<bool>.broadcast();
  final _groupStopController = StreamController<void>.broadcast();

  /// Fires when a timer set for a video or a channel runs out. An audiobook's
  /// can run out just as a video opens, and mustn't close it.
  Stream<void> get onVideoExpired =>
      _expiryController.stream.where((forAudio) => !forAudio);

  /// Fires when an audiobook's timer runs out. The audiobook's screen can
  /// still be open under a video.
  Stream<void> get onAudiobookExpired =>
      _expiryController.stream.where((forAudio) => forAudio);

  /// Fires when joining a group turned off a running timer.
  Stream<void> get onStoppedForGroup => _groupStopController.stream;

  /// Whether the video and Live TV players offer the timer. A SyncPlay group
  /// or Watch Party would open the player again when it moved on to its next
  /// video, and a cast plays on somewhere this timer doesn't follow.
  bool get offeredForVideo => !_manager.hasTransportInterceptor;

  /// Whether the running timer was set for something to listen to. Null while
  /// nothing has played since it was set.
  bool? _forAudio;

  /// Null while nothing is queued.
  bool? get _playsAudio {
    final item = _manager.queueService.currentItem;
    if (item == null) return null;
    if (item is AggregatedItem) return item.isAudioLike;
    return item is Map &&
        (item['Type'] == 'Audio' ||
            item['Type'] == 'AudioBook' ||
            item['MediaType'] == 'Audio');
  }

  /// To be called when a group or a cast takes over the playback controls or
  /// lets go of them. The players show or hide their button on the
  /// notification.
  void transportChanged() {
    if (isActive && !offeredForVideo && _forAudio != true) {
      _stopForGroup();
    } else {
      notifyListeners();
    }
  }

  void _stopForGroup() {
    cancel();
    _groupStopController.add(null);
  }

  SleepTimerMode _mode = SleepTimerMode.off;
  Duration _remaining = Duration.zero;
  Duration _totalRequested = Duration.zero;
  Timer? _tick;
  StreamSubscription? _positionSub;
  StreamSubscription? _queueSub;
  StreamSubscription? _sessionEndSub;
  StreamSubscription? _durationSub;
  int? _chapterTargetMs;
  int? _previousPositionMs;

  SleepTimerMode _lastActiveMode = SleepTimerMode.off;
  Duration _lastActiveDuration = Duration.zero;

  bool _isPaused = false;

  SleepTimerMode get mode => _mode;
  Duration get remaining => _remaining;
  Duration get totalRequested => _totalRequested;
  bool get isActive => _mode != SleepTimerMode.off;
  bool get isPaused => _isPaused;

  SleepTimerMode get lastActiveMode => _lastActiveMode;
  Duration get lastActiveDuration => _lastActiveDuration;

  /// Start a countdown timer of [duration]; on expiry pauses playback.
  void startDuration(Duration duration) {
    cancel();
    if (duration <= Duration.zero) return;
    _mode = SleepTimerMode.duration;
    _totalRequested = duration;
    _remaining = duration;
    _lastActiveMode = SleepTimerMode.duration;
    _lastActiveDuration = duration;
    _forAudio = _playsAudio;
    _queueSub = _manager.queueService.queueChangedStream.listen(
      (_) => _onQueueChanged(),
    );
    _tick = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
    notifyListeners();
  }

  /// A countdown carries on through other episodes, chapters and channels, but
  /// not from an audiobook into a video or back.
  void _onQueueChanged() {
    final playsAudio = _playsAudio;
    // Starting something else empties the queue first, so this waits for the
    // next tick to tell that from a stop.
    if (playsAudio == null) return;
    _forAudio ??= playsAudio;
    if (_forAudio == playsAudio) return;
    if (offeredForVideo) {
      cancel();
    } else {
      _stopForGroup();
    }
  }

  /// Stop playback when the current chapter ends.
  void startEndOfChapter({
    required List<int> chapterStartMsAscending,
    required int currentPositionMs,
    required int totalDurationMs,
  }) {
    cancel();
    final targetMs = _resolveNextChapterEndMs(
      chapterStartMsAscending,
      currentPositionMs,
      totalDurationMs,
    );
    if (targetMs == null || targetMs <= currentPositionMs) return;
    _watchUntil(SleepTimerMode.endOfChapter, targetMs, currentPositionMs);
  }

  /// Stop playback just before the current video ends, so autoplay never
  /// starts the next one. Does nothing, and leaves a running timer alone,
  /// when the item is already that close to its end.
  void startEndOfItem({
    required int currentPositionMs,
    required int totalDurationMs,
  }) {
    final targetMs = endOfItemTargetMs(currentPositionMs, totalDurationMs);
    if (targetMs == null) return;
    cancel();
    _watchUntil(
      SleepTimerMode.endOfItem,
      targetMs,
      currentPositionMs,
      spot: _QueueSpot.current(_manager.queueService),
    );
  }

  /// Whether playback will move on to a next item for [startEndOfNextItem] to
  /// wait for. With autoplay off it ends after this one instead.
  bool get canStopAtEndOfNextItem {
    if (!_manager.autoAdvanceEnabled) return false;
    final queue = _manager.queueService;
    // Repeat-one plays the same item again instead of moving on.
    if (queue.repeatMode == RepeatMode.repeatOne) return false;
    // Repeat-all wrapping back to the first item isn't a next video.
    if (queue.currentIndex < 0 || queue.currentIndex >= queue.length - 1) {
      return false;
    }
    return _queueItemId(queue.peekNext) != null &&
        _queueItemId(queue.currentItem) != null;
  }

  /// Let the current video finish and autoplay into the next one, then stop
  /// just before that one ends. The next one is whatever follows when it's
  /// reached, so a video added in between counts. Moving anywhere else cancels.
  void startEndOfNextItem({
    required int currentPositionMs,
    required int totalDurationMs,
  }) {
    if (!canStopAtEndOfNextItem) return;
    cancel();
    final spot = _QueueSpot.current(_manager.queueService)!;
    var nextMs = _runtimeMs(_manager.queueService.peekNext);
    _mode = SleepTimerMode.endOfNextItem;
    _forAudio = false;
    _lastActiveMode = SleepTimerMode.endOfNextItem;
    void estimate(int positionMs) {
      final left = totalDurationMs - positionMs + (nextMs ?? 0) - endOfItemLeadMs;
      _remaining = Duration(milliseconds: left < 0 ? 0 : left);
    }

    var lastPositionMs = currentPositionMs;
    estimate(currentPositionMs);
    _totalRequested = _remaining;
    _lastActiveDuration = _remaining;
    _positionSub = _manager.state.positionStream.listen((pos) {
      if (_mode != SleepTimerMode.endOfNextItem) return;
      lastPositionMs = pos.inMilliseconds;
      estimate(lastPositionMs);
      notifyListeners();
    });
    _queueSub = _manager.queueService.queueChangedStream.listen((_) {
      final queue = _manager.queueService;
      if (spot.stillCurrent(queue)) {
        if (!canStopAtEndOfNextItem) {
          cancel();
          return;
        }
        nextMs = _runtimeMs(queue.peekNext);
        return;
      }
      if (!spot.isJustBeforeCurrent(queue)) {
        cancel();
        return;
      }
      _watchNextItem(_runtimeMs(queue.currentItem), lastPositionMs);
    });
    _cancelWhenSessionEnds();
    notifyListeners();
  }

  /// The next item is playing: stop at its end, from its runtime when the
  /// queue knows it, otherwise from the length the player reports.
  /// [previousPositionMs] is where the item before it was last seen.
  void _watchNextItem(int? runtimeMs, int previousPositionMs) {
    _positionSub?.cancel();
    _queueSub?.cancel();
    _sessionEndSub?.cancel();
    final knownMs = runtimeMs != null && runtimeMs > endOfItemLeadMs
        ? runtimeMs - endOfItemLeadMs
        : null;
    _watchUntil(
      SleepTimerMode.endOfItem,
      knownMs,
      0,
      spot: _QueueSpot.current(_manager.queueService),
      previousPositionMs: previousPositionMs,
    );
  }

  /// Playback that ends without moving on (autoplay off, or nothing left to
  /// play) leaves no position for an item timer to wait for.
  void _cancelWhenSessionEnds() {
    _sessionEndSub = _manager.sessionEndedStream.listen((_) => cancel());
  }

  /// Queue items are [AggregatedItem]s in the app and raw server maps in
  /// some callers, so both are read.
  static String? _queueItemId(dynamic item) {
    final id = switch (item) {
      AggregatedItem() => item.id,
      Map() => (item['Id'] ?? item['id'])?.toString(),
      _ => null,
    };
    return id == null || id.isEmpty ? null : id;
  }

  static int? _runtimeMs(dynamic item) {
    final ticks = switch (item) {
      AggregatedItem() => item.runTimeTicks,
      Map() => item['RunTimeTicks'],
      _ => null,
    };
    return ticks is num && ticks > 0 ? ticks ~/ 10000 : null;
  }

  /// Where an end-of-item timer pauses, or null when there's no room left
  /// before the end to set one.
  static int? endOfItemTargetMs(int currentPositionMs, int totalDurationMs) {
    final targetMs = totalDurationMs - endOfItemLeadMs;
    return targetMs > currentPositionMs ? targetMs : null;
  }

  /// Where the timer stops now, or null while that isn't known. Without a
  /// fixed target it's read from the player each time, since the length still
  /// held right after a queue change can be the previous item's.
  int? get _targetMs {
    final fixed = _chapterTargetMs;
    if (fixed != null) return fixed;
    final durationMs = _manager.state.duration.inMilliseconds;
    return durationMs > endOfItemLeadMs ? durationMs - endOfItemLeadMs : null;
  }

  /// Follows the playback position until it reaches [targetMs], or the end of
  /// the length the player reports when that's null. A queue change means the
  /// viewer moved on to something else, so it cancels, unless [spot] is given
  /// and is still the entry playing (a queue edit such as more episodes being
  /// added). [previousPositionMs] is where the item before this one was left,
  /// when it has only just been replaced.
  void _watchUntil(
    SleepTimerMode mode,
    int? targetMs,
    int currentPositionMs, {
    _QueueSpot? spot,
    int? previousPositionMs,
  }) {
    _mode = mode;
    _forAudio = mode == SleepTimerMode.endOfChapter;
    _chapterTargetMs = targetMs;
    _previousPositionMs = previousPositionMs;
    final leftMs = (_targetMs ?? 0) - currentPositionMs;
    _remaining = Duration(milliseconds: leftMs < 0 ? 0 : leftMs);
    _totalRequested = _remaining;
    _lastActiveMode = mode;
    _lastActiveDuration = _remaining;
    _positionSub = _manager.state.positionStream.listen(_onPositionTick);
    _queueSub = _manager.queueService.queueChangedStream.listen((_) {
      if (spot != null && spot.stillCurrent(_manager.queueService)) return;
      cancel();
    });
    if (mode == SleepTimerMode.endOfItem) {
      // Skipped credits or a seek can reach the end without a position past
      // the target being seen while playing, so the end itself counts too.
      _manager.onBeforeAutoNext = () {
        _completeAndStop();
        return true;
      };
    }
    if (spot != null) {
      _cancelWhenSessionEnds();
      // The library's runtime can be longer than the file, which would put the
      // stop past its end, so the length the player reports replaces it. The
      // manager can put the library's back afterwards, which is no news.
      final runtimeMs = _runtimeMs(spot.item);
      _durationSub = _manager.state.durationStream.listen((duration) {
        final durationMs = duration.inMilliseconds;
        if (durationMs > endOfItemLeadMs && durationMs != runtimeMs) {
          _chapterTargetMs = durationMs - endOfItemLeadMs;
        }
      });
    }
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_isPaused || !_manager.state.isPlaying) return;
      final next = _remaining - const Duration(seconds: 1);
      _remaining = next < Duration.zero ? Duration.zero : next;
      notifyListeners();
    });
    notifyListeners();
  }

  void cancel() {
    if (_mode == SleepTimerMode.endOfItem) _manager.onBeforeAutoNext = null;
    _tick?.cancel();
    _tick = null;
    _positionSub?.cancel();
    _positionSub = null;
    _queueSub?.cancel();
    _queueSub = null;
    _sessionEndSub?.cancel();
    _sessionEndSub = null;
    _durationSub?.cancel();
    _durationSub = null;
    _chapterTargetMs = null;
    _previousPositionMs = null;
    _mode = SleepTimerMode.off;
    _forAudio = null;
    _remaining = Duration.zero;
    _totalRequested = Duration.zero;
    _isPaused = false;
    notifyListeners();
  }

  void pauseTimer() {
    if (!isActive) return;
    _isPaused = true;
    notifyListeners();
  }

  void resumeTimer() {
    if (!isActive) return;
    _isPaused = false;
    notifyListeners();
  }

  void addMinutes(int minutes) {
    if (_mode != SleepTimerMode.duration) return;
    _remaining += Duration(minutes: minutes);
    _totalRequested += Duration(minutes: minutes);
    notifyListeners();
  }

  static int? _resolveNextChapterEndMs(
    List<int> chapterStartMsAscending,
    int currentPositionMs,
    int totalDurationMs,
  ) {
    if (chapterStartMsAscending.isEmpty) return totalDurationMs;
    for (final start in chapterStartMsAscending) {
      if (start > currentPositionMs + 1500) return start;
    }
    return totalDurationMs;
  }

  void _onTick() {
    // Playback was stopped, from the mini player, a remote or by signing out,
    // so there's nothing left to stop.
    if (_forAudio != null && _playsAudio == null) {
      cancel();
      return;
    }
    if (_isPaused || !_manager.state.isPlaying) return;
    _remaining = _remaining - const Duration(seconds: 1);
    if (_remaining <= Duration.zero) {
      _completeAndStop();
      return;
    }
    notifyListeners();
  }

  /// Whether [positionMs] was reported by the item before this one, whose
  /// last ticks can arrive after the queue has moved. They carry on from where
  /// it was left, so the first position anywhere else is this item's.
  bool _isPreviousItemPosition(int positionMs) {
    final previous = _previousPositionMs;
    if (previous == null) return false;
    if (positionMs >= previous && positionMs < previous + 5000) return true;
    _previousPositionMs = null;
    return false;
  }

  void _onPositionTick(Duration pos) {
    if (_isPaused || !_manager.state.isPlaying) return;
    if (_isPreviousItemPosition(pos.inMilliseconds)) return;
    final target = _targetMs;
    if (target == null) return;
    final remainingMs = target - pos.inMilliseconds;
    _remaining = Duration(milliseconds: remainingMs < 0 ? 0 : remainingMs);
    notifyListeners();
    if (remainingMs <= 0) {
      _completeAndStop();
    }
  }

  void _completeAndStop() {
    try {
      // An audiobook can play in a SyncPlay group, where a pause goes to every
      // member, and the timer is only this listener's.
      unawaited(
        _manager.hasTransportInterceptor
            ? _manager.backend?.pause() ?? Future<void>.value()
            : _manager.pause(),
      );
    } catch (_) {}
    _expiryController.add(_forAudio ?? false);
    cancel();
  }

  @override
  void dispose() {
    cancel();
    _expiryController.close();
    _groupStopController.close();
    super.dispose();
  }
}

/// One entry in the queue. The same video can be queued twice, so its id
/// alone doesn't say which of the two is playing.
class _QueueSpot {
  _QueueSpot(this.item, this.id, this.index, this.length);

  static _QueueSpot? current(QueueService queue) {
    final item = queue.currentItem;
    final id = SleepTimerController._queueItemId(item);
    return id == null
        ? null
        : _QueueSpot(item, id, queue.currentIndex, queue.length);
  }

  final Object? item;
  final String id;
  int index;
  int length;

  /// Whether this entry is still the one playing, following it when the queue
  /// around it is edited. Moving to its double leaves the queue's length and
  /// this entry's place as they were, which an edit doesn't.
  bool stillCurrent(QueueService queue) {
    if (SleepTimerController._queueItemId(queue.currentItem) != id) {
      return false;
    }
    // A reorder can put the double where this entry was, and only the item
    // itself then tells the two apart.
    final isSameItem =
        identical(queue.currentItem, item) &&
        queue.items.where((other) => identical(other, item)).length == 1;
    final movedToDouble =
        !isSameItem &&
        queue.currentIndex != index &&
        queue.length == length &&
        SleepTimerController._queueItemId(queue.items[index]) == id;
    if (movedToDouble) return false;
    index = queue.currentIndex;
    length = queue.length;
    return true;
  }

  /// Whether playback has moved from this entry to the one after it.
  bool isJustBeforeCurrent(QueueService queue) =>
      queue.currentIndex == index + 1 &&
      SleepTimerController._queueItemId(queue.items[index]) == id;
}
