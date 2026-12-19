import 'dart:async';

import 'package:playback_core/playback_core.dart'
    show PlaybackIntent, RepeatMode, soughtBackSince;

import '../../../data/models/media_segment.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';

/// The queue facts the controller needs to make one decision. The host builds
/// a fresh snapshot per call so every decision reads the live queue.
class AppleTvQueueSnapshot {
  const AppleTvQueueSnapshot({
    required this.currentIndex,
    required this.length,
    required this.hasNext,
    this.repeatMode = RepeatMode.none,
    this.currentId,
    this.currentOccurrence,
    this.nextId,
    this.nextOccurrence,
    this.nextExists = false,
    this.nextEligible = false,
    this.currentIsPreroll = false,
    this.nextTitle = '',
    this.nextEpisodeInfo = '',
    this.nextImageUrl = '',
    this.knowsNextAirDate = false,
  });

  final int currentIndex;
  final int length;
  final bool hasNext;
  final RepeatMode repeatMode;
  final String? currentId;

  /// Which queue entry is current. The same item can be queued twice.
  final Object? currentOccurrence;
  final String? nextId;
  final Object? nextOccurrence;
  final bool nextExists;
  final bool nextEligible;
  final bool currentIsPreroll;
  final String nextTitle;
  final String nextEpisodeInfo;
  final String nextImageUrl;

  /// Whether the host knows when the episode after this one airs.
  final bool knowsNextAirDate;
}

/// Side effects the controller can request. The host wires these to the
/// backend channel, the playback manager, and the exit flow, which keeps the
/// controller itself free of channels and DI so it unit-tests anywhere.
abstract class AppleTvPromptCommands {
  Future<void> showNextUp({
    required String title,
    required String episodeInfo,
    required String imageUrl,
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  });

  /// The same card for an episode with nothing after it in the queue, saying
  /// when the next one airs.
  Future<void> showNextAirDate({
    required bool isMinimal,
    required String countdownStyle,
    required int timeoutMs,
  });

  Future<void> hideNextUp();

  /// Presents the native Still Watching modal. Returns false when the modal
  /// couldn't be presented so the controller can fail open instead of
  /// waiting forever for an answer that can never come.
  Future<bool> showStillWatching();

  /// The segment bounds let the native side render the countdown ring and
  /// timer off its own playback position, matching SkipSegmentOverlay.
  Future<void> showSkipSegment(
    String segmentDisplayName, {
    required String countdownStyle,
    required int segmentStartMs,
    required int segmentEndMs,
  });

  Future<void> hideSkipSegment();

  Future<void> seekTo(Duration position);

  Future<bool> pauseForPrompt();

  void resume();

  Future<void> advanceNext({
    Object? expectedSuccessor,
    bool unattended = false,
  });

  /// [finished] is for leaving by skipping the rest of the item: the stop
  /// then reports its end, so the server counts it played.
  Future<void> exitPlayback({bool finished = false});

  void setSuppressAutoNext(bool value);
  void releaseAutoNextSuppression();
  void discardAutoNextSuppression();
  bool get hasHeldPlaybackEnd;
  int get pauseCommandRevision;
  bool get viewerPaused;

  void markPlayed(String itemId);
}

/// Drives the native tvOS Next Up card, skip segment button, and Still
/// Watching prompt with the same logic the Flutter video player uses, so the
/// two players behave identically. The native side only renders.
class AppleTvPlaybackPromptController {
  AppleTvPlaybackPromptController({
    required UserPreferences prefs,
    required AppleTvPromptCommands commands,
    required AppleTvQueueSnapshot Function() queueSnapshot,
    required MediaSegmentService? Function() segmentService,
    required PlaybackIntent Function() playbackIntent,
    DateTime Function()? now,
  }) : _playbackIntent = playbackIntent,
       _prefs = prefs,
       _commands = commands,
       _queueSnapshot = queueSnapshot,
       _segmentService = segmentService,
       _now = now ?? DateTime.now;

  static const _seekPromptSuppressionDuration = Duration(milliseconds: 1200);

  final UserPreferences _prefs;
  final AppleTvPromptCommands _commands;
  final AppleTvQueueSnapshot Function() _queueSnapshot;
  final MediaSegmentService? Function() _segmentService;
  final PlaybackIntent Function() _playbackIntent;
  final DateTime Function() _now;

  bool _showNextUp = false;
  bool _nextUpDismissed = false;
  bool _markedPlayed = false;
  bool _isNextUpAdvancing = false;
  int consecutiveEpisodes = 0;
  DateTime? _suppressSeekPromptsUntil;
  Timer? _nextUpTimer;
  Timer? _skipSegmentAutoHideTimer;
  bool _skipSegmentVisible = false;
  Duration? _skipTo;
  MediaSegmentType? _skipSegmentType;
  Completer<bool>? _stillWatchingCompleter;
  bool _stillWatchingPending = false;
  // The entry whose skipped credits are held until Still Watching is answered.
  Object? _outroHoldEntry;
  bool _disposed = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  void onPositionTick(Duration position, Duration duration) {
    if (_disposed) return;
    _position = position;
    _duration = duration;
    _checkSegments(position, duration);
    _checkNextUp(position, duration);
  }

  void _checkNextUp(Duration position, Duration duration) {
    if (duration <= Duration.zero) return;

    final behavior = _prefs.get(UserPreferences.nextUpBehavior);
    final threshold = behavior == NextUpBehavior.extended
        ? const Duration(seconds: 1)
        : const Duration(milliseconds: 500);
    if (duration - position > threshold) return;

    if (_shouldShowNextUp()) {
      _presentNextUp();
    } else if (_shouldShowNextAirDate()) {
      _presentNextAirDate();
    }
  }

  bool get _mayShowCard =>
      !_stillWatchingPending &&
      !_isNextUpAdvancing &&
      !_areSeekPromptsSuppressed() &&
      _prefs.get(UserPreferences.nextUpBehavior) != NextUpBehavior.disabled &&
      !_nextUpDismissed &&
      !_showNextUp;

  bool _shouldShowNextUp() {
    if (!_mayShowCard) return false;

    final snapshot = _queueSnapshot();
    if (snapshot.currentIsPreroll ||
        snapshot.repeatMode == RepeatMode.repeatOne) {
      return false;
    }

    return _hasDistinctNext(snapshot);
  }

  bool _shouldShowNextAirDate() {
    if (!_mayShowCard) return false;
    final snapshot = _queueSnapshot();
    return snapshot.knowsNextAirDate &&
        !snapshot.currentIsPreroll &&
        snapshot.repeatMode != RepeatMode.repeatOne &&
        !_hasDistinctNext(snapshot);
  }

  void _presentNextAirDate() {
    final timeoutMs = _prefs.get(UserPreferences.nextUpTimeout);
    _openCard(
      timeoutMs,
      onTimeout: () => handleNextUpDismiss(unattended: true),
    );
    unawaited(
      _commands.showNextAirDate(
        isMinimal:
            _prefs.get(UserPreferences.nextUpBehavior) ==
            NextUpBehavior.minimal,
        countdownStyle: _prefs.get(UserPreferences.mediaSegmentCountdown).name,
        timeoutMs: timeoutMs,
      ),
    );
  }

  /// Holds the player on the last frame, so the card isn't closed with it.
  void _openCard(
    int timeoutMs, {
    Object? successor,
    required void Function() onTimeout,
  }) {
    final source = _playbackIntent().source;
    final entry = _currentEntry;
    bool ownsSource() =>
        !_disposed &&
        _playbackIntent().source == source &&
        _currentEntry == entry;
    bool matches() {
      final live = _queueSnapshot();
      if (!ownsSource() || live.repeatMode == RepeatMode.repeatOne) {
        return false;
      }
      if (successor == null) return !_hasDistinctNext(live);
      return _hasDistinctNext(live) &&
          identical(live.nextOccurrence, successor);
    }

    _nextUpRequest = (
      successor: successor,
      ownsSource: ownsSource,
      matches: matches,
    );

    _commands.setSuppressAutoNext(true);
    _showNextUp = true;
    _clearSkipSegment();
    _nextUpTimer?.cancel();
    if (timeoutMs <= 0) return;
    _nextUpTimer = Timer(Duration(milliseconds: timeoutMs), () {
      if (!_disposed && _showNextUp) onTimeout();
    });
  }

  bool _hasDistinctNext(AppleTvQueueSnapshot snapshot) {
    if (!snapshot.hasNext) {
      return false;
    }

    // Repeat-all wraparound counts as no real next episode for Next Up.
    if (snapshot.currentIndex < 0 ||
        snapshot.currentIndex >= snapshot.length - 1) {
      return false;
    }

    if (!snapshot.nextExists) {
      return false;
    }

    if (!snapshot.nextEligible) {
      return false;
    }

    final currentId = snapshot.currentId;
    final nextId = snapshot.nextId;
    if (currentId != null && nextId != null && currentId == nextId) {
      return false;
    }

    return true;
  }

  void _presentNextUp() {
    if (!_shouldShowNextUp()) return;

    final snapshot = _queueSnapshot();
    final successor = snapshot.nextOccurrence;
    if (!_hasDistinctNext(snapshot) || successor == null) return;
    final behavior = _prefs.get(UserPreferences.nextUpBehavior);
    final isMinimal = behavior == NextUpBehavior.minimal;
    final timeoutMs = _prefs.get(UserPreferences.nextUpTimeout);

    _openCard(
      timeoutMs,
      successor: successor,
      onTimeout: () {
        if (_queueSnapshot().repeatMode == RepeatMode.repeatAll ||
            _prefs.get(UserPreferences.autoplayNextEpisode)) {
          unawaited(handleNextUpPlay(unattended: true));
        } else {
          handleNextUpCancel();
        }
      },
    );
    unawaited(
      _commands.showNextUp(
        title: snapshot.nextTitle,
        episodeInfo: snapshot.nextEpisodeInfo,
        imageUrl: isMinimal ? '' : snapshot.nextImageUrl,
        isMinimal: isMinimal,
        countdownStyle: _prefs.get(UserPreferences.mediaSegmentCountdown).name,
        timeoutMs: timeoutMs,
      ),
    );
  }

  // Air-date cards hold the end too, but never advertise a playable entry.
  ({Object? successor, bool Function() ownsSource, bool Function() matches})?
  _nextUpRequest;

  void _retireStalePreview(bool ownsSource) {
    final ended = ownsSource && _commands.hasHeldPlaybackEnd;
    _commands.discardAutoNextSuppression();
    if (ownsSource) _nextUpDismissed = true;
    if (ended) unawaited(_commands.exitPlayback(finished: true));
  }

  Future<void> handleNextUpPlay({bool unattended = false}) async {
    final request = _nextUpRequest;
    if (_isNextUpAdvancing || _disposed || !_showNextUp || request == null) {
      return;
    }
    if (request.successor == null) return;
    if (!request.matches()) {
      _hideNextUpCard();
      _retireStalePreview(request.ownsSource());
      return;
    }
    _isNextUpAdvancing = true;
    _hideNextUpCard();
    int? ownedPause;
    final seek = _playbackIntent().seek;
    void recover() {
      if (!request.ownsSource()) return;
      final ended = _commands.hasHeldPlaybackEnd;
      _retireStalePreview(true);
      if (!ended && ownedPause == _commands.pauseCommandRevision) {
        _commands.resume();
      }
    }
    try {
      final proceed = await _checkStillWatching(
        previewMatches: request.matches,
        onPauseOwned: (revision) => ownedPause = revision,
      );
      if (!proceed || _disposed) return;
      if (!request.matches() || _playbackIntent().seek != seek) {
        recover();
        return;
      }
      final pauseRevision = _commands.pauseCommandRevision;
      await _commands.advanceNext(
        expectedSuccessor: request.successor,
        unattended: unattended,
      );
      if (!request.matches() ||
          _playbackIntent().seek != seek ||
          _commands.pauseCommandRevision != pauseRevision) {
        recover();
      }
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  /// Let the manager wrap or replay a held end only after the viewer answers.
  Future<void> _releaseAfterStillWatching(bool Function() ownsSource) async {
    final mode = _queueSnapshot().repeatMode;
    bool owns() =>
        ownsSource() &&
        _queueSnapshot().repeatMode == mode &&
        (mode != RepeatMode.repeatOne || _commands.hasHeldPlaybackEnd);
    int? ownedPause;
    _isNextUpAdvancing = true;
    try {
      final proceed = await _checkStillWatching(
        previewMatches: owns,
        onPauseOwned: (revision) => ownedPause = revision,
      );
      if (!proceed || !owns()) return;
      final ended = _commands.hasHeldPlaybackEnd;
      _commands.releaseAutoNextSuppression();
      // A short air-date timer can expire before playback actually ends.
      if (!ended && ownedPause == _commands.pauseCommandRevision) {
        _commands.resume();
      }
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  void handleNextUpDismiss({bool unattended = false}) {
    final request = _nextUpRequest;
    if (_disposed || !_showNextUp || request == null) return;
    final airDate = request.successor == null;
    if (airDate && _queueSnapshot().repeatMode != RepeatMode.repeatAll) {
      handleNextUpCancel();
      return;
    }
    _hideNextUpCard();
    _nextUpDismissed = true;
    if (!request.matches()) {
      _retireStalePreview(request.ownsSource());
    } else if (airDate && unattended && _needsStillWatching) {
      unawaited(_releaseAfterStillWatching(request.ownsSource));
    } else {
      _commands.releaseAutoNextSuppression();
    }
  }

  void _hideNextUpCard() {
    _nextUpTimer?.cancel();
    _showNextUp = false;
    _nextUpRequest = null;
    unawaited(_commands.hideNextUp());
  }

  void handleNextUpCancel() {
    final request = _nextUpRequest;
    if (_disposed || !_showNextUp || request == null) return;
    _hideNextUpCard();
    if (!request.matches()) {
      _retireStalePreview(request.ownsSource());
      return;
    }
    _nextUpDismissed = true;
    _markCurrentPlayed();
    unawaited(_commands.exitPlayback(finished: true));
  }

  /// A viewer reaching for the remote has answered the prompt's question.
  void _noteViewerActivity() => consecutiveEpisodes = 0;

  void onUnattendedEpisodeReady() => consecutiveEpisodes++;

  bool get _needsStillWatching {
    final behavior = _prefs.get(UserPreferences.stillWatchingBehavior);
    return behavior != StillWatchingBehavior.disabled &&
        consecutiveEpisodes >= behavior.episodes;
  }

  Object? get _currentEntry {
    final snapshot = _queueSnapshot();
    return snapshot.currentOccurrence ?? snapshot.currentId;
  }

  /// Returns true when the advance may proceed. Playback is paused before the
  /// prompt shows and the queue never advances until the user answers, so the
  /// next episode can never start playing under the modal.
  ///
  Future<bool> _checkStillWatching({
    bool Function()? previewMatches,
    void Function(int)? onPauseOwned,
  }) async {
    if (!_needsStillWatching) return true;

    final pendingEntry = _currentEntry;
    final asked = _playbackIntent();
    final askedAt = _position;
    final wasPaused = _commands.viewerPaused;
    final pause = _commands.pauseForPrompt();
    final pauseRevision = _commands.pauseCommandRevision;
    bool ownsSource() =>
        !_disposed &&
        _currentEntry == pendingEntry &&
        _playbackIntent().source == asked.source;
    _stillWatchingPending = true;
    final bool shouldContinue;
    final bool presented;
    final bool paused;
    try {
      presented = await _commands.showStillWatching();
      if (!ownsSource()) return false;
      if (!presented) {
        // Keep the counter so the next episode can retry presenting the modal.
        shouldContinue = true;
      } else {
        final completer = Completer<bool>();
        _stillWatchingCompleter = completer;
        shouldContinue = await completer.future;
        _stillWatchingCompleter = null;
      }
      paused = await pause;
    } finally {
      _stillWatchingPending = false;
    }

    if (!ownsSource()) return false;
    if (presented && shouldContinue) _noteViewerActivity();
    final current = previewMatches?.call() ?? true;
    final rewound = soughtBackSince(asked, _playbackIntent(), askedAt);
    final samePause = pauseRevision == _commands.pauseCommandRevision;
    final ownsPause = paused && !wasPaused && samePause;
    if (!current || (shouldContinue && (rewound || !paused)) || !samePause) {
      final ended = !rewound && _commands.hasHeldPlaybackEnd;
      _commands.discardAutoNextSuppression();
      _outroHoldEntry = null;
      _nextUpDismissed = true;
      if (ended && (previewMatches != null || !paused)) {
        await _commands.exitPlayback(finished: true);
      } else if (ownsPause && (shouldContinue || !current)) {
        _commands.resume();
      }
      return false;
    }
    if (shouldContinue) {
      if (ownsPause) onPauseOwned?.call(pauseRevision);
      return true;
    }
    _markCurrentPlayed();
    unawaited(_commands.exitPlayback(finished: true));
    return false;
  }

  /// Resolves a pending Still Watching prompt from the native button events.
  void resolveStillWatching({required bool shouldContinue}) {
    final completer = _stillWatchingCompleter;
    if (completer != null && !completer.isCompleted) {
      completer.complete(shouldContinue);
    }
  }

  void onQueueChanged() {
    if (_disposed) return;
    // Held credits stay held through a queue edit that leaves their entry
    // current. Any other change retires the hold.
    if (_outroHoldEntry != null && _outroHoldEntry != _currentEntry) {
      _outroHoldEntry = null;
      _commands.discardAutoNextSuppression();
    }
    _nextUpDismissed = false;
    _markedPlayed = false;
    _clearSkipSegment();
    final request = _nextUpRequest;
    if (request != null) {
      final airDate = request.successor == null;
      if (!airDate && request.matches() && _needsStillWatching) return;
      _hideNextUpCard();
      final mode = _queueSnapshot().repeatMode;
      final dueAirDate =
          airDate && mode == RepeatMode.repeatAll && _needsStillWatching;
      if (!_isNextUpAdvancing &&
          request.ownsSource() &&
          (dueAirDate ||
              (mode == RepeatMode.repeatOne && _commands.hasHeldPlaybackEnd))) {
        unawaited(_releaseAfterStillWatching(request.ownsSource));
        return;
      }
      if (request.matches() || (airDate && request.ownsSource())) {
        _commands.releaseAutoNextSuppression();
      } else {
        _retireStalePreview(request.ownsSource());
      }
    }
  }

  void _checkSegments(Duration position, Duration duration) {
    final service = _segmentService();
    if (service == null) return;

    final result = service.checkPosition(position);
    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    final skipTo = result.skipTo == null
        ? null
        : skipLandingBeforeEnd(result.skipTo!, duration);

    if (result.shouldSkip && skipTo != null) {
      final isOutro = result.segment?.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _showNextUp) {
        return;
      }
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
        // Leave the outgoing episode playable while Continue is undecided.
        if (!_needsStillWatching) {
          _markCurrentPlayed();
          unawaited(_commands.seekTo(skipTo));
        }
        _presentNextUp();
        return;
      }
      if (isOutro &&
          _finishTerminalOutro(result.skipTo, duration, unattended: true)) {
        return;
      }
      if (isOutro) _markCurrentPlayed();
      unawaited(_commands.seekTo(skipTo));
      _clearSkipSegment();
      return;
    }

    if (_areSeekPromptsSuppressed()) {
      if (_skipSegmentVisible) {
        _clearSkipSegment();
      }
      return;
    }

    if (result.shouldAsk && result.isNew && result.segment != null) {
      final isOutro = result.segment!.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
        _presentNextUp();
        return;
      }
      _skipSegmentVisible = true;
      _skipTo = skipTo;
      _skipSegmentType = result.segment!.type;
      unawaited(
        _commands.showSkipSegment(
          result.segment!.type.displayName,
          countdownStyle: _prefs
              .get(UserPreferences.mediaSegmentCountdown)
              .name,
          segmentStartMs: result.segment!.start.inMilliseconds,
          segmentEndMs: result.segment!.end.inMilliseconds,
        ),
      );
      final autoHide = _prefs.get(UserPreferences.mediaSegmentAutoHide);
      if (autoHide.seconds > 0) {
        _skipSegmentAutoHideTimer = Timer(
          Duration(seconds: autoHide.seconds),
          () {
            if (_disposed || !_skipSegmentVisible) return;
            _clearSkipSegment();
          },
        );
      }
    } else if (result.isNone && _skipSegmentVisible) {
      _clearSkipSegment();
    }
  }

  // Finishing the credits is not an explicit Stop. With repeat selected,
  // the manager completes the session and follows the queue's repeat mode.
  bool _finishTerminalOutro(
    Duration? target,
    Duration duration, {
    required bool unattended,
  }) {
    if (!outroRunsToEnd(target, duration)) return false;
    // The pending answer decides what happens next, so nothing else may.
    if (_stillWatchingPending) return true;
    final snapshot = _queueSnapshot();
    if (snapshot.repeatMode != RepeatMode.none) {
      _clearSkipSegment();
      if (_needsStillWatching) {
        unawaited(
          _advanceAfterStillWatching(
            skipLandingBeforeEnd(target ?? duration, duration),
          ),
        );
      } else {
        unawaited(_commands.advanceNext(unattended: unattended));
      }
      return true;
    }
    if (snapshot.hasNext) return false;
    _markCurrentPlayed();
    unawaited(_commands.exitPlayback(finished: true));
    return true;
  }

  /// Asks before an automatic skip repeats, holding the item's real end so it
  /// can't advance underneath the prompt.
  Future<void> _advanceAfterStillWatching(Duration skipTo) async {
    final entry = _currentEntry;
    final asked = _playbackIntent();
    final askedAt = _position;
    _outroHoldEntry = entry;
    int? ownedPause;
    _isNextUpAdvancing = true;
    _nextUpTimer?.cancel();
    if (_showNextUp) {
      _showNextUp = false;
      unawaited(_commands.hideNextUp());
    }
    _commands.setSuppressAutoNext(true);
    try {
      final proceed = await _checkStillWatching(
        onPauseOwned: (revision) => ownedPause = revision,
      );
      if (_disposed) return;
      // Playback was replaced under the prompt, so there is nothing to hold.
      if (_playbackIntent().source != asked.source) {
        _releaseOutroHold();
        return;
      }
      // On Stop the hold stays until the player is torn down. A null hold
      // means the queue moved while the prompt was up.
      if (!proceed || _outroHoldEntry == null || _currentEntry != entry) {
        return;
      }
      // A seek back means there is more to watch.
      if (soughtBackSince(asked, _playbackIntent(), askedAt)) {
        _releaseOutroHold();
        if (ownedPause == _commands.pauseCommandRevision) _commands.resume();
        return;
      }
      final snapshot = _queueSnapshot();
      if (snapshot.repeatMode != RepeatMode.none) {
        _releaseOutroHold();
        await _commands.advanceNext(unattended: true);
        return;
      }
      // Repeat was disabled while we waited. As for an ordinary skip,
      // queue order decides whether to exit and EOF decides autoplay.
      _markCurrentPlayed();
      if (!snapshot.hasNext) {
        _releaseOutroHold();
        await _commands.exitPlayback(finished: true);
      } else if (_commands.hasHeldPlaybackEnd) {
        _outroHoldEntry = null;
        _commands.releaseAutoNextSuppression();
      } else {
        _releaseOutroHold();
        await _commands.seekTo(skipTo);
        if (!_disposed &&
            _playbackIntent().source == asked.source &&
            _currentEntry == entry &&
            ownedPause == _commands.pauseCommandRevision) {
          _commands.resume();
        }
      }
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  void _releaseOutroHold() {
    if (_outroHoldEntry == null) return;
    _outroHoldEntry = null;
    _commands.discardAutoNextSuppression();
  }

  // Skipping the credits counts as finishing, even when they start before the
  // server's own played threshold.
  void _markCurrentPlayed() {
    if (_markedPlayed) return;
    _markedPlayed = true;
    final currentId = _queueSnapshot().currentId;
    if (currentId != null && currentId.isNotEmpty) {
      _commands.markPlayed(currentId);
    }
  }

  void handleSkipSegment() {
    if (_disposed) return;
    _noteViewerActivity();

    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    final isOutro =
        _skipSegmentType == MediaSegmentType.outro ||
        _segmentService()?.activeSegment?.type == MediaSegmentType.outro;

    if (isOutro) _markCurrentPlayed();

    if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUp()) {
      final skipTo = _skipTo;
      if (skipTo != null) {
        unawaited(_commands.seekTo(skipTo));
      }
      _presentNextUp();
      return;
    }

    if (isOutro &&
        _finishTerminalOutro(_skipTo, _duration, unattended: false)) {
      return;
    }

    final skipTo = _skipTo;
    if (skipTo != null) {
      unawaited(_commands.seekTo(skipTo));
    }
    _clearSkipSegment();
  }

  /// Called after any user initiated seek, native or Dart driven, so a jump
  /// through a segment doesn't pop stale prompts.
  void onUserSeeked() {
    if (_disposed) return;
    _noteViewerActivity();

    final until = _now().add(_seekPromptSuppressionDuration);
    final currentUntil = _suppressSeekPromptsUntil;
    if (currentUntil == null || until.isAfter(currentUntil)) {
      _suppressSeekPromptsUntil = until;
    }

    final hadSkipPrompt = _skipSegmentVisible;
    final hadNextUpPrompt = _showNextUp;
    if (!hadSkipPrompt && !hadNextUpPrompt) return;

    if (hadSkipPrompt) {
      _clearSkipSegment();
    }
    if (hadNextUpPrompt) {
      _hideNextUpCard();
      _commands.discardAutoNextSuppression();
    }
  }

  bool _areSeekPromptsSuppressed() {
    final until = _suppressSeekPromptsUntil;
    if (until == null) return false;
    return _now().isBefore(until);
  }

  void _clearSkipSegmentState() {
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentVisible = false;
    _skipTo = null;
    _skipSegmentType = null;
  }

  void _clearSkipSegment() {
    _clearSkipSegmentState();
    unawaited(_commands.hideSkipSegment());
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    if (_nextUpRequest != null || _isNextUpAdvancing) {
      _commands.discardAutoNextSuppression();
    }
    _nextUpTimer?.cancel();
    _nextUpTimer = null;
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _releaseOutroHold();
    final completer = _stillWatchingCompleter;
    if (completer != null && !completer.isCompleted) {
      // The awaiting code checks the disposed flag after this resolves, so
      // this neither resumes nor advances anything.
      completer.complete(false);
    }
    _stillWatchingCompleter = null;
  }
}
