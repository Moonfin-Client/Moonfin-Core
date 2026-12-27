import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:server_silo/server_silo.dart';

/// What the last action this controller ran ended in, for the panel and the
/// note shown when it finishes after the panel closed.
enum SubtitleSyncOutcome { synced, alreadySynced, noMatch, failed, reset }

/// One subtitle's sync on Silo: reads its timing, starts a sync and follows
/// the job, or puts the original timing back. Silo rewrites the subtitle's
/// cues itself, so [onApplied] only has to reload the track.
class SubtitleSyncController extends ChangeNotifier {
  SubtitleSyncController({
    required this.api,
    required this.fileId,
    required this.syncKey,
    required this.onApplied,
    this.keepGoing,
    this.pollInterval = const Duration(milliseconds: 1500),
    this.maxWait = const Duration(minutes: 15),
  });

  final SiloSubtitleSyncApi api;
  final String fileId;
  final String syncKey;

  /// Runs once Silo serves the subtitle with new timing. A panel opened
  /// again for the same subtitle points it at its own player.
  Future<void> Function() onApplied;

  /// Whether a job is still worth following, checked before each poll:
  /// false once the file stopped playing.
  bool Function()? keepGoing;

  final Duration pollInterval;

  /// How long a job is followed before giving up on it. Reading a long
  /// file's audio takes minutes.
  final Duration maxWait;

  SiloSubtitleSyncState? _state;
  bool _loading = true;
  bool _busy = false;
  bool _following = false;
  Object? _error;
  SubtitleSyncOutcome? _outcome;
  SiloSubtitleSyncJob? _finishedJob;
  Future<void>? _run;
  bool _noteClaimed = false;
  int _users = 0;
  bool _disposed = false;

  SiloSubtitleSyncState? get state => _state;
  bool get loading => _loading;

  /// A request is on its way.
  bool get busy => _busy;
  Object? get error => _error;

  /// The outcome of the last job followed or reset made here.
  SubtitleSyncOutcome? get outcome => _outcome;

  /// The job [outcome] came from.
  SiloSubtitleSyncJob? get finishedJob => _finishedJob;

  bool get jobActive => _state?.job?.isActive ?? false;

  /// A sync is being started or its job followed.
  bool get following => _following;

  /// Something is under way that should still be seen through when the
  /// panel closes.
  bool get inProgress => _busy || _following;

  /// While [inProgress]: completes when the work ends or is given up on.
  Future<void>? get done => inProgress ? _run : null;

  /// Sync can also be pressed after a failed read, and on a job that was
  /// given up on (Silo joins the one running).
  bool get canSync => !_loading && !_busy && !_following;

  bool get canReset =>
      canSync && !jobActive && !(_state?.timing.isOriginal ?? true);

  Future<void> load() async {
    try {
      _state = await api.get(fileId, syncKey);
      _outcome = _outcomeOf(_state?.job);
      _finishedJob = _outcome == null ? null : _state?.job;
      // An earlier job's result no longer applies once the timing was put
      // back.
      if (_outcome == SubtitleSyncOutcome.synced &&
          _state!.timing.isOriginal) {
        _outcome = null;
        _finishedJob = null;
      }
    } catch (e) {
      _error = e;
    }
    _loading = false;
    _notify();
    // A job already running (one Silo started itself, or another viewer's)
    // is followed too, so its result reaches the player.
    if (jobActive) _run = _follow();
  }

  /// The caller showing it, or following its sync, holds it until
  /// [release].
  void retain() => _users++;

  /// True when the last holder let go and it can be disposed.
  bool release() => --_users <= 0;

  /// True for the first caller asking after a run ended, so its result is
  /// shown in one note only.
  bool claimNote() {
    if (_noteClaimed) return false;
    return _noteClaimed = true;
  }

  /// Starts a sync and follows it to the end.
  Future<void> sync() {
    if (!canSync) return Future.value();
    _noteClaimed = false;
    return _run = _startAndFollow();
  }

  Future<void> _startAndFollow() async {
    _busy = true;
    _error = null;
    _outcome = null;
    _finishedJob = null;
    _notify();
    try {
      _state = await api.start(fileId, syncKey);
    } catch (e) {
      _error = e;
      return;
    } finally {
      _busy = false;
      _notify();
    }
    await _follow();
  }

  Future<void> reset() {
    if (!canReset) return Future.value();
    _noteClaimed = false;
    return _run = _reset();
  }

  Future<void> _reset() async {
    _busy = true;
    _error = null;
    _outcome = null;
    _finishedJob = null;
    _notify();
    try {
      _state = await api.reset(fileId, syncKey, etag: _state?.etag);
      _outcome = SubtitleSyncOutcome.reset;
      _notify();
      // Busy until the track has reloaded, so Sync can't be pressed
      // meanwhile.
      await onApplied();
    } catch (e) {
      // A reload that failed still leaves the timing reset on Silo.
      if (_outcome != SubtitleSyncOutcome.reset) _error = e;
    }
    _busy = false;
    _notify();
  }

  Future<void> _follow() async {
    _following = true;
    _notify();
    try {
      final started = Stopwatch()..start();
      var misses = 0;
      while (!_disposed && jobActive) {
        await Future<void>.delayed(pollInterval);
        if (_disposed || keepGoing?.call() == false) return;
        if (started.elapsed > maxWait) {
          _error = TimeoutException('Silo is still syncing', maxWait);
          return;
        }
        try {
          _state = await api.get(fileId, syncKey);
          misses = 0;
        } catch (e) {
          // One dropped poll isn't worth showing.
          if (++misses < 3) continue;
          _error = e;
          return;
        }
        _notify();
      }
      if (_disposed) return;
      final job = _state?.job;
      _outcome = _outcomeOf(job);
      _finishedJob = job;
      _notify();
      // Still following until the track has reloaded, so Sync can't be
      // pressed meanwhile.
      if (_outcome == SubtitleSyncOutcome.synced) await onApplied();
    } finally {
      _following = false;
      _notify();
    }
  }

  static SubtitleSyncOutcome? _outcomeOf(SiloSubtitleSyncJob? job) =>
      switch (job?.status) {
        'synced' => SubtitleSyncOutcome.synced,
        'already_synced' => SubtitleSyncOutcome.alreadySynced,
        'no_match' => SubtitleSyncOutcome.noMatch,
        'failed' => SubtitleSyncOutcome.failed,
        _ => null,
      };

  /// Following stopped at the time limit while Silo kept working.
  bool get errorIsStillRunning => _error is TimeoutException;

  /// Silo refuses sync on a demo account (403).
  bool get errorIsForbidden =>
      _error is DioException &&
      (_error as DioException).response?.statusCode == 403;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
