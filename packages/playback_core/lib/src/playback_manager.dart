import 'dart:async';

import 'chapter_steps.dart';
import 'media_stream_resolver.dart';
import 'playback_arbiter.dart';
import 'playback_refused_exception.dart';
import 'player_backend.dart';
import 'player_service.dart';
import 'player_state.dart';
import 'queue_service.dart';
import 'stream_credentials.dart';
import 'stream_replanner.dart';
import 'stream_resolution_result.dart';
import 'track_ordinal_mapper.dart';

class _ProgressGeneration {
  _ProgressGeneration({
    required this.item,
    required this.resolution,
    required this.service,
  });

  final dynamic item;
  final StreamResolutionResult resolution;
  final PlayerService? service;
  bool ended = false;

  /// Retired because its session moved to a new stream (a replan), so no
  /// stop may ever be reported for it: the session goes on.
  bool replanned = false;
  bool reporting = false;
  bool reportPending = false;
  Duration stopPosition = Duration.zero;
}

/// How far a confirmed position may sit from the seek target. Streams land
/// on a keyframe, not the exact frame asked for.
const seekConfirmTolerance = Duration(seconds: 10);

/// Reported as the bringup error when a live stream stopped feeding and the
/// bounded recovery gave up on it. A sentinel for a screen to match on, not a
/// message to show: this package has no localizations, and the only consumer
/// today is the diagnostic log.
const liveStreamLostError = 'live-stream-lost';

/// Reported as the bringup error when a stream that is NOT live ran out of
/// media nowhere near the item's end -- a transcode the client outran -- and
/// the bounded recovery could not get it going again.
const streamStarvedError = 'stream-starved';

/// Reported as the bringup error when the player couldn't show the video and
/// there was no transcode left to fall back to.
const unsupportedVideoError = 'unsupported-video';

/// Whether a seek actually landed. The player reports the seek target as its
/// position while the seek is still in flight, and a seek issued early in a
/// file's life can quietly fail and fall back to the start, so a single read
/// proves nothing. The position has to hold near the target across
/// consecutive reads before the seek counts.
Future<bool> confirmSeekHeld(
  Duration target,
  Duration Function() positionOf, {
  Duration probeInterval = const Duration(milliseconds: 150),
}) async {
  const probes = 12;
  const requiredHolds = 3;
  var held = 0;
  for (var i = 0; i < probes; i++) {
    await Future.delayed(probeInterval);
    held = (positionOf() - target).abs() < seekConfirmTolerance ? held + 1 : 0;
    if (held >= requiredHolds) {
      return true;
    }
  }
  return false;
}

/// Removes [vetoedCodecs] from every audio codec list in [profile], so the
/// server neither direct plays nor copies a codec this device has proven it
/// can't decode. An entry whose audio codec list empties is dropped outright,
/// since a missing list reads as no restriction at all.
void stripVetoedAudioCodecs(
  Map<String, dynamic> profile,
  Set<String> vetoedCodecs,
) => _stripVetoedCodecs(profile, vetoedCodecs, 'AudioCodec');

/// Removes [vetoedCodecs] from every video codec list in [profile], so the
/// server re-encodes a video codec this device failed to decode instead of
/// sending the original file or copying it into a remux. Their video codec
/// profiles go too, so a limit that only held for them doesn't pass for the
/// device's.
void stripVetoedVideoCodecs(
  Map<String, dynamic> profile,
  Set<String> vetoedCodecs,
) {
  _stripVetoedCodecs(profile, vetoedCodecs, 'VideoCodec');
  _stripVetoedCodecs(
    profile,
    vetoedCodecs,
    'Codec',
    lists: const ['CodecProfiles'],
    type: 'Video',
  );
}

void _stripVetoedCodecs(
  Map<String, dynamic> profile,
  Set<String> vetoedCodecs,
  String field, {
  List<String> lists = const ['DirectPlayProfiles', 'TranscodingProfiles'],
  String? type,
}) {
  if (vetoedCodecs.isEmpty) return;
  final lowered = vetoedCodecs.map((c) => c.toLowerCase()).toSet();
  for (final key in lists) {
    final entries = profile[key];
    if (entries is! List) continue;
    entries.removeWhere((entry) {
      if (entry is! Map || (type != null && entry['Type'] != type)) {
        return false;
      }
      final codecs = entry[field];
      if (codecs is! String || codecs.isEmpty) return false;
      final kept = codecs
          .split(',')
          .where((c) => !lowered.contains(c.trim().toLowerCase()))
          .toList();
      if (kept.isEmpty) return true;
      entry[field] = kept.join(',');
      return false;
    });
  }
}

/// Takes back the offer in [profile] to receive PGS as a file. The server
/// answers that offer for a PGS track inside the media file by extracting the
/// whole track before it sends a byte, so a request that picks one withholds
/// it and the track gets burned in instead.
void withholdExternalPgsSubtitles(Map<String, dynamic> profile) {
  final entries = profile['SubtitleProfiles'];
  if (entries is! List) return;
  entries.removeWhere(
    (entry) =>
        entry is Map &&
        entry['Method'] == 'External' &&
        MediaStreamResolver.isPgsCodec(entry['Format'] as String?),
  );
}

/// Codec profiles that refuse interlaced H.264, HEVC and AV1, so the server
/// deinterlaces those streams instead of copying them. A stream whose scan
/// type the server doesn't know still goes out as it is.
List<Map<String, dynamic>> deinterlaceCodecProfiles() => [
  for (final codec in const ['h264', 'hevc', 'av1'])
    <String, dynamic>{
      'Type': 'Video',
      'Codec': codec,
      'Conditions': <Map<String, dynamic>>[
        <String, dynamic>{
          'Condition': 'NotEquals',
          'Property': 'IsInterlaced',
          'Value': 'true',
          'IsRequired': false,
        },
      ],
    },
];

/// What has been asked of playback, for a decision that waits on the viewer.
/// [source] changes when playback is stopped or replaced. [seek] counts seeks,
/// and [seekTarget] is where the latest one was headed. A player merely
/// reporting another position changes none of them.
typedef PlaybackIntent = ({int source, int seek, Duration? seekTarget});

/// Whether a seek made since [then] went back from [position].
bool soughtBackSince(
  PlaybackIntent then,
  PlaybackIntent now,
  Duration position,
) {
  final target = now.seekTarget;
  return now.seek != then.seek &&
      target != null &&
      position - target > const Duration(seconds: 1);
}

class PlaybackManager implements AudioOwnable {
  static const _mediaReadyPollInterval = Duration(milliseconds: 100);
  static const _defaultMediaReadyTimeout = Duration(seconds: 60);
  // For intros, and for stream recoveries, which try more than once.
  static const _shortMediaReadyTimeout = Duration(seconds: 15);

  PlayerBackend? _backend;
  MediaStreamResolver? _resolver;
  PlayerService? _service;
  Future<void> Function(dynamic item)? _resolverConfigurator;
  bool Function(List<dynamic> items)? _externalPlaybackDecider;

  /// Host veto on what may play. [_queueContentFilter] is cheap and free of
  /// side effects, so a whole queue can be strained through it as it's set.
  /// [_playContentRefusal] may go to the network, so it's asked only about the
  /// one item about to open. A host that registers neither keeps the old
  /// behaviour.
  bool Function(dynamic item)? _queueContentFilter;
  Future<bool> Function(dynamic item)? _playContentRefusal;
  Future<List<dynamic>> Function(
    dynamic completedItem,
    List<dynamic> queueItems,
    int completedIndex,
  )?
  _nextSeasonItemsProvider;
  PlayerBackend Function(
    StreamResolutionResult resolution,
    PlayerBackend currentBackend,
  )?
  _backendSelector;
  /// Returns the reason this client refused direct play, or null to let
  /// the resolution stand. A reason is needed because a client-side
  /// refusal leaves the server's transcodingReasons empty, so a report
  /// otherwise shows a transcode nobody admits to asking for.
  String? Function(StreamResolutionResult resolution)? _transcodeSelector;
  String? _clientTranscodeReason;
  Duration Function(dynamic item, Duration startPosition)?
  _startPositionAdjuster;

  /// Chapter starts, and the item they were set for, so previous and next
  /// step through chapters before they step through the queue.
  ///
  /// Keyed to the item rather than cleared when a stream starts, because the
  /// same item restarts for a track switch, a transcode retry or a resume,
  /// and clearing would drop its chapters for the rest of its playback.
  /// Compared by identity, since the queue holds bare paths offline and
  /// asking those for an id throws.
  List<Duration> _chapterStarts = const [];
  Object? _chapterStartsItem;

  Future<PlaybackStartupRecoveryDecision> Function(
    PlaybackStartupFailureContext context,
  )?
  _startupRecoveryDecider;
  void Function(PlaybackDecisionContext context)? _playbackDecisionLogger;
  void Function(String message)? _diagnosticLogger;
  int? Function(List<Map<String, dynamic>> audioStreams, int? explicitIndex, int? serverIndex)? audioTrackSelector;
  int? Function(List<Map<String, dynamic>> subtitleStreams, List<Map<String, dynamic>> audioStreams, int? explicitIndex)? subtitleTrackSelector;
  int? Function(String itemId, List<Map<String, dynamic>> subtitleStreams)? secondarySubtitleTrackSelector;
  Future<void> Function(String itemId, int streamIndex, Map<String, dynamic>? stream)? onSecondarySubtitleTrackSelected;
  final QueueService queueService = QueueService();
  final PlayerState state = PlayerState();
  final Set<PlayerBackend> _retainedBackends = <PlayerBackend>{};
  final List<StreamSubscription> _streamSubs = [];
  Timer? _progressTimer;
  _ProgressGeneration? _progressGeneration;
  StreamResolutionResult? _currentResolution;
  dynamic _lastPlaybackItem;
  StreamResolutionResult? _lastPlaybackResolution;
  bool _reResolvingForTrackMatch = false;
  int? _audioStreamIndex;
  int? _subtitleStreamIndex;
  int? _secondarySubtitleStreamIndex;
  double _secondarySubtitleDelaySeconds = 0;
  double? _secondarySubtitleFontSize;
  int? _secondarySubtitleTextColor;
  double _secondarySubtitleOffset = defaultSecondarySubtitleOffset;
  bool _audioSelectionExplicit = false;
  bool _subtitleSelectionExplicit = false;
  bool _pendingItemAudioSelectionExplicit = false;
  bool _pendingItemSubtitleSelectionExplicit = false;
  String? _mediaSourceId;
  String? _pendingItemOverrideId;
  int? _pendingItemAudioStreamIndex;
  double _volume = 100;
  bool _isMuted = false;
  int? _pendingItemSubtitleStreamIndex;
  String? _pendingItemMediaSourceId;
  bool _pendingItemMediaSourcePinned = false;

  /// The version the viewer picked for the item playing, which the server
  /// must play rather than another it plans better. Pinned only while
  /// [_mediaSourceId] still names it, so a version the server chose stays
  /// unpinned, and dropped with it ([_forgetMediaSource]).
  String? _pinnedMediaSourceId;
  bool get _mediaSourcePinned =>
      _pinnedMediaSourceId != null && _pinnedMediaSourceId == _mediaSourceId;

  String? _lastItemId;
  String? _lastExplicitAudioLanguage;
  int? _lastExplicitAudioIndex;
  String? _lastExplicitAudioTitle;
  String? _lastExplicitSubtitleLanguage;
  // The track behind _lastExplicitSubtitleLanguage, always written with it and
  // only read while that is set.
  Map<String, dynamic>? _lastExplicitSubtitleStream;
  bool? _lastExplicitSubtitleEnabled;
  bool _briefSubtitle = false;
  int? _subtitleIndexBeforeBrief;
  Duration _lastKnownPosition = Duration.zero;

  /// Where the server has an item that starts from zero resuming, reported
  /// until playback moves past zero. A Restart that never plays would otherwise
  /// wipe it, since servers store progress reports too.
  Duration? _resumePointUntilPlaying;

  /// Where each item last stopped, which is newer than the resume point it was
  /// fetched with. Zero for one that played to its end.
  final _stoppedAt = Expando<Duration>();
  Duration _itemKnownDuration = Duration.zero;
  int? _maxBitrateOverrideMbps;

  /// Host supplied measurement of the link to the active server, in bits per
  /// second. Consulted when nothing else caps the stream, so Auto means a
  /// measured ceiling rather than no ceiling. It can run a speed test, so a
  /// start only waits on it for a stream that will transcode. Null answers
  /// keep the request uncapped.
  Future<int?> Function()? autoBitrateProvider;

  /// The host's last saved measurement for the active server, or a starting
  /// ceiling before the first. It never runs a test, so any start can use it
  /// without waiting.
  Future<int?> Function()? savedAutoBitrateProvider;
  DateTime? _playbackStartTime;
  bool _waitingForMedia = false;
  bool _openFailed = false;
  SubtitleRendererMode _subtitleRendererMode = SubtitleRendererMode.native;
  bool _isAutoNexting = false;
  bool _isManualNexting = false;
  bool suppressAutoNext = false;
  // After a coordinator takes Next, no card remains to release its hold.
  // A seek or leaving that session cancels any pending group advance.
  bool _coordinatedNext = false;

  void _cancelCoordinatedNext() {
    if (_coordinatedNext) discardAutoNextSuppression();
  }

  // End-of-file reached while suppressAutoNext held the player (a Next Up
  // preview). The completion event fires once, so without this a hold released
  // afterwards (for example by a shuffle or repeat change) would leave an
  // already-finished item parked on its last frame. It is only replayed for the
  // exact playback it came from: the same session, viewer intent, queue entry
  // and backend. Anything that moves or replaces playback (a seek, a jump, a
  // new start, a backend swap) makes it unusable, and it is cleared when used.

  ({
    int session,
    int intent,
    Object? occurrence,
    PlayerBackend? backend,
    Duration? endPosition,
  })?
  _heldAutoNextCompletion;

  /// Retires a Next Up hold without acting on EOF. Use before a seek that
  /// moves away from the held completion rather than accepting it.
  void discardAutoNextSuppression() {
    _coordinatedNext = false;
    suppressAutoNext = false;
    _heldAutoNextCompletion = null;
  }

  /// Consume the decision made when the event arrived. Time spent on the
  /// card and subsequent position updates can't turn a startup pulse into EOF.
  void releaseAutoNextSuppression() {
    _releaseHeldEnd(unattended: true);
  }

  void _releaseHeldEnd({required bool unattended}) {
    if (_isAutoNexting) return;
    final end = _heldEndPosition;
    if (end == null || _waitingForMedia || _isManualNexting) {
      discardAutoNextSuppression();
      return;
    }
    // A queue edit can retire the card while the viewer is paused. Keep
    // the owned EOF for Play, without keeping the card's suppression active.
    suppressAutoNext = false;
    _coordinatedNext = false;
    if (_pausedByViewer) return;
    _handleCompletion(end, unattended: unattended);
  }

  bool get _ownsHeldCompletion {
    final held = _heldAutoNextCompletion;
    return held != null &&
        held.session == _playbackSessionToken &&
        held.intent == _viewerIntentGeneration &&
        held.occurrence != null &&
        identical(held.occurrence, queueService.currentOccurrenceIdentity) &&
        identical(held.backend, _backend);
  }

  /// Whether an invalidated preview has a real EOF to retire, rather than a
  /// still-playable source or an early backend completion pulse.
  bool get hasHeldPlaybackEnd => _heldEndPosition != null;

  Duration? get _heldEndPosition =>
      _ownsHeldCompletion ? _heldAutoNextCompletion!.endPosition : null;

  Duration? get _nearEndPosition {
    if (_withinStartupWindow) return null;
    final duration = _itemKnownDuration > Duration.zero
        ? _itemKnownDuration
        : (_backendMediaDuration > Duration.zero
              ? _backendMediaDuration
              : state.duration);
    final position = state.position > _lastKnownPosition
        ? state.position
        : _lastKnownPosition;
    if (duration <= Duration.zero ||
        duration - position > const Duration(seconds: 5)) {
      return null;
    }
    return position;
  }

  bool autoAdvanceEnabled = true;
  bool deinterlaceLiveTvOnServer = false;
  bool _isOfflinePlayback = false;
  bool _forceTranscodeForQueue = false;
  // What playItems was asked to allow for this queue. A recovery re-resolve
  // defaults enableDirectPlay to true, and without this it would silently
  // switch a viewer who had direct play off back on.
  bool _directPlayAllowedForQueue = true;
  String? _streamFromServerItemId;
  bool _streamFromServerForQueue = false;
  bool _backendSelectionLockedForSession = false;
  PlayerBackend? _sessionLockedBackend;
  Future<void> Function()? _onOfflineStop;
  Future<void> Function(String url)? _onOfflineAutoNext;
  Map<String, Map<String, dynamic>> _offlineMetadataByUrl = {};
  Future<bool>? _stopInFlight;
  int _playbackSessionToken = 0;
  // Unlike the request token, this survives stream and player rebuilds.
  int _subtitleDelaySessionId = 0;
  Future<void>? _externalSubsLoaded;
  Duration _deferredStartPosition = Duration.zero;
  bool _deferPlaybackToExternalPlayer = false;
  bool _skipExternalRoutingOnce = false;
  bool _forceExternalPlayerOnce = false;
  bool _forceExternalChooserOnce = false;
  bool _streamRecoveryInFlight = false;

  /// Whether the current stream is what the server gave when both direct
  /// routes were refused. Asking again would only bring back the same stream,
  /// unless the resolver can replan, which leaves out what already failed.
  bool _directRoutesRefused = false;
  final Set<String> _vetoedAudioCodecs = <String>{};

  /// Video codecs this device failed to decode, kept off every later resolve
  /// and replan of the item.
  final Set<String> _vetoedVideoCodecs = <String>{};
  bool _suppressNextGenericBackendError = false;
  // A paired generic `error` is suppressed only when its ID matches the typed
  // decoder failure that requested recovery. This survives _playCurrentItem's
  // reset of the ordinary recovery latch without swallowing later errors.
  String? _suppressedDecoderFailureEventId;
  dynamic _videoDecoderRecoveryAttemptedQueueItem;
  // True only while a re-resolve stops the old player, before the
  // replacement starts, so the old player's typed failures stay dropped.
  bool _reResolveStoppingOldPlayer = false;

  /// The kind of the last typed error the player reported for the stream
  /// that plays. A player that names the fault (an unplayable container, a
  /// codec) follows it with a generic error, which must not be taken for a
  /// lost connection.
  String? _lastPlayerErrorKind;
  /// Bumped whenever an item starts afresh (not a reopen of the one that
  /// was playing). A re-resolve's teardown flag and a recovery's hold on
  /// failed bringup states belong to the item they were taken for: one still
  /// in flight when the queue moves on must not cover the next item.
  int _itemEpoch = 0;
  int? _teardownEpoch;
  bool get _teardownForReResolve => _teardownEpoch == _itemEpoch;

  /// Sessions that have claimed their one live stream release attempt, set
  /// before the close is sent, so a failed close is not retried. Keyed by
  /// resolution, not live stream id, because the server hands a reopened
  /// channel the same id.
  final _liveStreamReleaseClaimed = Expando<bool>();

  /// Streams whose session a re-resolve kept for a replan, so a startup that
  /// returns preempted meanwhile doesn't stop the session still in use.
  final _replannedResolutions = Expando<bool>();

  /// Live recovery budget. Attempt 1 resumes in place (re-resolving if the
  /// engine can't), attempt 2 re-resolves, and attempt 3 escalates one step
  /// past the current route: direct play hands the stream to the server,
  /// and a server-served channel forces a transcode. The next failure gives
  /// up. A clean minute since the last attempt restores the budget, and so
  /// does a recovered channel that keeps playing for
  /// [_liveRecoveryProvenAfter].
  ///
  /// Gaps are measured from the end of the previous attempt, since a tune can
  /// itself take 17s or more: 4s before attempt 1 and the give-up, which
  /// outlasts a Fire Cube decoder's forced release, then 10s and 20s so a
  /// restarting server can come back. A re-resolve that throws schedules the
  /// next attempt instead of giving up, and these re-resolves skip the nested
  /// startup transcode retry so the budget alone paces them.
  static const _liveRecoveryMaxAttempts = 3;
  static const _liveRecoveryDebounce = Duration(seconds: 4);
  static const _liveRecoveryGapAttempt2 = Duration(seconds: 10);
  static const _liveRecoveryGapAttempt3 = Duration(seconds: 20);
  static const _liveRecoveryWindow = Duration(seconds: 60);

  /// The minimum gap since the previous attempt before [attempt] may run.
  /// Attempt 1 and the give-up step (any attempt past the budget) use the
  /// plain debounce; attempts 2 and 3 wait longer so a restarting server has
  /// time to come back.
  Duration _liveRecoveryGapBefore(int attempt) {
    switch (attempt) {
      case 2:
        return _liveRecoveryGapAttempt2;
      case 3:
        return _liveRecoveryGapAttempt3;
      default:
        return _liveRecoveryDebounce;
    }
  }
  int _liveRecoveryAttempts = 0;
  DateTime? _lastLiveRecoveryAt;

  /// The stream whose credentials [_credentialsInPlayer] describes.
  StreamResolutionResult? _credentialsResolution;

  /// What the player's requests authenticate with now: what its stream
  /// opened with, or the last renewal handed to it.
  StreamCredentials? _credentialsInPlayer;
  Future<bool>? _credentialsCheck;

  /// The player couldn't take the renewed credentials in place, so its
  /// stream still carries ones that will lapse. They go in at the next
  /// reopen: a seek, a reconnect, or the one an HLS stream runs before they
  /// lapse.
  bool _credentialsAwaitingReopen = false;
  bool _credentialsReopenRunning = false;

  /// A seek made while that reopen was opening, served once it has.
  Duration? _seekAfterCredentialsReopen;

  /// When the credentials the player's requests carry stop being accepted,
  /// once the resolver has said.
  DateTime? _credentialsInPlayerExpiresAt;

  /// Reopens the stream for renewed credentials shortly before the player's
  /// lapse, unless a seek has done it first.
  Timer? _credentialsReopenTimer;
  static const _credentialsReopenLead = Duration(seconds: 90);

  /// Reconnect budget for a stream (not live, not a local file) whose
  /// connection failed mid-play: a dropped network, or a server refusing
  /// credentials that lapsed. It keeps the position and retries with a
  /// backoff from 1s doubling to 15s for about two minutes, each retry
  /// reopening the stream where it was. A stream that plays again for
  /// [_reconnectProvenAfter] gets the whole budget back.
  static const _reconnectBudget = Duration(minutes: 2);
  static const _reconnectFirstDelay = Duration(seconds: 1);
  static const _reconnectMaxDelay = Duration(seconds: 15);
  static const _reconnectProvenAfter = Duration(seconds: 30);
  DateTime? _reconnectStartedAt;
  int _reconnectAttempts = 0;
  /// Bumped whenever a reconnect ends, so an attempt that outlives its
  /// reconnect (the queue moved on while it was reopening) neither blocks
  /// nor schedules the next reconnect's retries.
  int _reconnectGeneration = 0;
  int? _reconnectInFlightGeneration;
  bool get _reconnectInFlight =>
      _reconnectInFlightGeneration == _reconnectGeneration;
  bool _reconnecting = false;
  Timer? _reconnectRetry;
  Timer? _reconnectProvenTimer;
  final _reconnectingController = StreamController<bool>.broadcast();
  bool _liveRecoveryInFlight = false;
  Timer? _liveRecoveryRetry;

  /// How long a recovered channel has to keep playing before its recovery
  /// budget is given back. Without it, a channel that needed every attempt
  /// had nothing left for its next ordinary hiccup, and a stream that was
  /// playing fine was given up.
  static const _liveRecoveryProvenAfter = Duration(seconds: 20);
  Timer? _liveRecoveryProvenTimer;

  /// Held only around a recovery's re-resolve await (a live recovery, a
  /// reconnect, a credential reopen). A failed bringup state raised in that
  /// window is an intermediate failure the recovery loop may still paper
  /// over, not the terminal one listeners should see -- that only comes from
  /// `_giveUpOnStalledStream`, which runs outside this window. One hold per
  /// recovery, so one finishing doesn't lift another's, each held for the
  /// item it was taken for (see [_itemEpoch]).
  final List<int> _failedBringupHolds = <int>[];
  bool get _suppressFailedBringupDuringRecovery =>
      _failedBringupHolds.contains(_itemEpoch);

  int _holdFailedBringup() {
    _failedBringupHolds.add(_itemEpoch);
    return _itemEpoch;
  }

  void _releaseFailedBringup(int hold) => _failedBringupHolds.remove(hold);

  /// A live stream can open and keep receiving bytes without ever rendering
  /// a frame -- weak reception trickles data, so the HTTP read never times
  /// out and no backend error ever fires. Neither of `_recoverStalledStream`'s
  /// usual triggers (a backend error, an end-of-stream) helps here, so this
  /// watchdog covers the gap: it watches for a first frame after the stream
  /// opens, and for a frame after any later stall, and treats either miss as
  /// a stalled channel worth recovering.
  ///
  /// A freshly opened stream gets the longest wait, since a tune that goes
  /// through a relaying tuner and then the server's own remux can take 17s or
  /// more to show a first frame. A stream resumed in place is already flowing
  /// upstream, so it gets 15s. A stall after playing gets 8s: Media3 won't
  /// resume until 5s is re-buffered, which a live stream only delivers in
  /// real time, so anything shorter would fire on ordinary rebuffers.
  static const _liveFirstFrameTimeout = Duration(seconds: 30);
  static const _liveResumeFrameTimeout = Duration(seconds: 15);
  static const _liveMidStreamStallTimeout = Duration(seconds: 8);
  Timer? _liveStallWatchdog;

  /// Whether a live session is being watched at all: on when a live stream
  /// opens or resumes, off on any stop, give-up or tune-away. A stopped
  /// player still reports "not playing", and without this that would re-arm
  /// the watchdog and restart a channel the viewer already left.
  bool _liveStallWatchActive = false;

  /// Set by [pause], cleared by [resume], [playItems], [stop] and a fresh
  /// live open. Backends that report no `playWhenReady` (NativeApplePlayerBackend,
  /// AetherBackend, the web video backend, MediaKitPlayerBackend) can't tell
  /// a viewer pause from a stall on their own, so the manager tracks the
  /// viewer's own last pause/resume call and falls back to it.
  bool _viewerPaused = false;

  /// Counts background stops, so a stream change queued before one doesn't
  /// open the stream again after it.
  int _backgroundStops = 0;

  /// Whether the viewer's last pause or resume call was a pause. On an engine
  /// that reports no `playWhenReady`, this is what tells a pause from a stall.
  bool get viewerPaused => _viewerPaused;

  /// Where the current item was last asked to start. Unlike the player's own
  /// position, this holds while the item is still being resolved.
  Duration get lastStartPosition => _lastStartPosition;
  Duration _lastStartPosition = Duration.zero;

  /// Whether that start was asked to play once open.
  bool get lastStartAutoPlay => _lastStartAutoPlay;
  bool _lastStartAutoPlay = true;

  /// Whether the current item is starting or changing its stream, when the
  /// player's own state says nothing about it yet.
  bool get isStarting =>
      _bringupState.phase.isInProgress ||
      (_teardownForReResolve && _reResolveStoppingOldPlayer);

  /// When the viewer last paused, for a stream the server drops after a
  /// long pause ([StreamResolutionResult.reopenAfterPause]).
  DateTime? _viewerPausedAt;

  /// The latest target of a seek the server has to serve (a replan), and
  /// whether one is being served, so a scrub becomes one replan per
  /// settled target instead of one per step.
  Duration? _seekReplanTarget;
  bool _seekReplanRunning = false;

  /// Whether a frame has rendered since the current live stream opened.
  /// Reset at each fresh open, set the first time `playing` reports true.
  bool _liveFrameSeenSinceOpen = false;

  /// Whether the current live stream was reopened at its live edge rather
  /// than freshly opened. Reset at each fresh open.
  bool _liveResumedInPlace = false;

  /// True only when playback is genuinely advancing: unpaused AND not
  /// buffering. `state.isPlaying` alone means "unpaused", not "advancing" --
  /// the web/MediaKit backends forward media3-style playing/buffering as two
  /// independent streams, so `isPlaying` can stay true through a stall while
  /// `isBuffering` is what actually flips. Everywhere recovery reads
  /// progress must use this, not `state.isPlaying` alone.
  bool get _isActuallyPlaying => state.isPlaying && !state.isBuffering;

  /// Whether the current state looks like a stall worth recovering from,
  /// rather than a pause. On an engine that reports its own intent
  /// (`playWhenReady`), that intent decides. On one that doesn't, a pause
  /// this manager itself issued always wins; short of that, only buffering
  /// or "no frame shown yet" counts -- a quiet "not playing" with frames
  /// already on screen is indistinguishable from a pause made outside the
  /// app (system remote), so it must not be treated as a stall.
  bool _liveStallSuspected() {
    if (_isActuallyPlaying) return false;
    final playWhenReady = state.playWhenReady;
    if (playWhenReady != null) return playWhenReady;
    if (_viewerPaused) return false;
    return state.isBuffering || !_liveFrameSeenSinceOpen;
  }

  /// Bookkeeping shared by the playing and buffering listeners, since either
  /// stream can be the one whose change makes playback actually advance.
  /// Marks the first frame seen, clears the recovery status, and drops any
  /// retry still waiting to fire -- the channel does not need it any more.
  void _onProgressStreamsUpdated() {
    if (!_isActuallyPlaying) {
      // A reconnect earns its budget back with continuous playback: a pause
      // or a stall starts the count again (see [_armReconnectProven]).
      _reconnectProvenTimer?.cancel();
      _reconnectProvenTimer = null;
      return;
    }
    _liveFrameSeenSinceOpen = true;
    _setLiveRecoveryStatus(null);
    if (_liveRecoveryRetry?.isActive ?? false) {
      _diagnosticLogger?.call(
        'Live recovery: playback resumed, dropping a held retry',
      );
      _liveRecoveryRetry!.cancel();
      _liveRecoveryRetry = null;
    }
    _armLiveRecoveryProven();
    _armReconnectProven();
  }

  /// Once a recovery has the channel playing again, gives the budget back
  /// after [_liveRecoveryProvenAfter], unless another attempt starts first.
  /// A channel that never plays still gives up after the full budget.
  void _armLiveRecoveryProven() {
    if (_liveRecoveryAttempts == 0) return;
    if (_liveRecoveryProvenTimer?.isActive ?? false) return;
    final intent = _viewerIntentGeneration;
    _liveRecoveryProvenTimer = Timer(_liveRecoveryProvenAfter, () {
      _liveRecoveryProvenTimer = null;
      if (intent != _viewerIntentGeneration || _liveRecoveryInFlight) return;
      if (!_isActuallyPlaying) return;
      _diagnosticLogger?.call(
        'Live recovery: playing for ${_liveRecoveryProvenAfter.inSeconds}s '
        'after attempt $_liveRecoveryAttempts, budget restored',
      );
      _liveRecoveryAttempts = 0;
      _lastLiveRecoveryAt = null;
    });
  }

  void _cancelLiveRecoveryProven() {
    _liveRecoveryProvenTimer?.cancel();
    _liveRecoveryProvenTimer = null;
  }

  /// Arms (or re-arms) the live stall watchdog. A no-op off a live item, so
  /// every call site can invoke it without checking first. Captures the
  /// current viewer-intent generation so a timer that outlives a tune or a
  /// stop fires into nothing.
  void _armLiveStallWatchdog() {
    _liveStallWatchdog?.cancel();
    _liveStallWatchdog = null;
    if (!_liveStallWatchActive || !_currentItemIsLive || _isOfflinePlayback) {
      return;
    }
    final intent = _viewerIntentGeneration;
    final timeout = _liveFrameSeenSinceOpen
        ? _liveMidStreamStallTimeout
        : _liveResumedInPlace
        ? _liveResumeFrameTimeout
        : _liveFirstFrameTimeout;
    _liveStallWatchdog = Timer(timeout, () {
      _liveStallWatchdog = null;
      if (!_liveStallWatchActive || intent != _viewerIntentGeneration) return;
      if (!_liveStallSuspected()) return;
      _diagnosticLogger?.call(
        'Live stall watchdog: no frame for ${timeout.inSeconds}s, '
        'recovering',
      );
      unawaited(_recoverStalledStream(trigger: 'stalled'));
    });
  }

  void _disarmLiveStallWatchdog() {
    _liveStallWatchdog?.cancel();
    _liveStallWatchdog = null;
  }

  /// Starts watching the current live stream, from a fresh first-frame window.
  void _startLiveStallWatch() {
    _liveStallWatchActive = true;
    _armLiveStallWatchdog();
  }

  /// Stops watching until the next live stream opens.
  void _endLiveStallWatch() {
    _liveStallWatchActive = false;
    _disarmLiveStallWatchdog();
  }

  /// Re-evaluates the watchdog after a playing or buffering change. A real
  /// frame or a viewer pause disarms it; buffering, or "not playing" with an
  /// unfulfilled intent to play, arms it if it isn't already running -- a
  /// buffering flicker must not keep resetting the first-frame window.
  void _evaluateLiveStallWatchdog() {
    if (!_liveStallWatchActive) return;
    if (!_currentItemIsLive || _isOfflinePlayback) return;
    if (!_liveStallSuspected()) {
      _disarmLiveStallWatchdog();
      return;
    }
    if (_liveStallWatchdog?.isActive ?? false) return;
    _armLiveStallWatchdog();
  }

  /// Bumped whenever the viewer moves on: a stop, or a new queue. Recovery
  /// carries it across its own awaits so it can tell "the viewer left" from
  /// "we restarted the stream ourselves". The session token cannot do that
  /// job -- recovery's own re-resolve takes a new one -- and reading it as
  /// abandonment made a failed recovery discard its own failure report.
  int _viewerIntentGeneration = 0;

  int _seekCount = 0;
  Duration? _seekTarget;

  PlaybackIntent get playbackIntent => (
    source: _viewerIntentGeneration,
    seek: _seekCount,
    seekTarget: _seekTarget,
  );

  void _noteSeek(Duration target) {
    _cancelCoordinatedNext();
    _seekCount++;
    _seekTarget = target;
  }

  /// Gives up on recovering the channel the viewer has just left.
  ///
  /// Bumping the generation is what stops an attempt already under way from
  /// escalating, but a held retry is a timer that would otherwise still fire
  /// and start a re-resolve on top of whatever was tuned instead. Both ends
  /// have to be closed, and at the moment the viewer moves rather than later
  /// in the tune, or the timer fires inside that gap.
  void _abandonLiveRecovery(String reason) {
    _cancelCoordinatedNext();
    _viewerIntentGeneration++;
    _endLiveStallWatch();
    if (_liveRecoveryRetry?.isActive ?? false) {
      _diagnosticLogger?.call('Live recovery: dropping a held retry, $reason');
    }
    _resetLiveRecoveryBudget();
    _endReconnect();
  }

  void _beginNewPlaybackSource(String reason) {
    _abandonLiveRecovery(reason);
    _videoDecoderRecoveryAttemptedQueueItem = null;
    _vetoedVideoCodecs.clear();
    // A pause belongs to the item it was made on.
    _viewerPaused = false;
  }

  /// Clears the live recovery attempt count, its timestamp, and any held
  /// retry timer.
  void _resetLiveRecoveryBudget() {
    _cancelLiveRecoveryProven();
    _liveRecoveryAttempts = 0;
    _lastLiveRecoveryAt = null;
    _liveRecoveryRetry?.cancel();
    _liveRecoveryRetry = null;
    _setLiveRecoveryStatus(null);
  }

  /// Clock behind the live recovery budget and playback start time. A seam
  /// so tests can cross the rolling window without waiting a minute.
  DateTime Function() clock = DateTime.now;

  DateTime? _lastTrackSwitchReResolveAt;
  bool _transcodeSwitchRecoveryConsumed = false;
  Future<void>? _reResolveQueue;
  final _backendChangedController = StreamController<PlayerBackend>.broadcast();
  final _bringupStateController =
      StreamController<PlaybackBringupState>.broadcast();
  final _sessionEndedController = StreamController<void>.broadcast();
  final _endedByServerController = StreamController<String>.broadcast();
  /// The queue item whose session the server ended on purpose, so nothing
  /// reopens it; a new start of any item clears it, except one made while
  /// that item's stop still runs.
  dynamic _endedByServerItem;
  /// True while the stop of an ended session runs. A start of the ended item
  /// meanwhile (a Next or a queue pick that repeats it) is turned away.
  bool _endingByServer = false;
  /// The server session the player streams from. A replan keeps it; a fresh
  /// start replaces it, so a late refusal from the old one stops nothing.
  String? _ownedPlaySessionId;
  /// Bumped when the viewer asks for something else to play (another item,
  /// queue or source) and there is one, unlike a Stop, a Next at the end of
  /// the queue or one that repeats the current item. A server-ended stop
  /// reads it to tell whether to close. Bumped through
  /// [_requestReplacement].
  int _replacementRequests = 0;

  // A queued target can disappear during a shared stop. Server-ended cleanup
  // must distinguish a still-valid replacement from an abandoned selection.
  bool Function()? _pendingQueueReplacement;

  void _clearPendingQueueReplacement(bool Function() request) {
    if (identical(_pendingQueueReplacement, request)) {
      _pendingQueueReplacement = null;
    }
  }

  /// Counts a request to play [target] instead of the current item. The
  /// current item again (repeat one, repeat all on a one-item queue, a tap
  /// on the playing entry) is not something else.
  void _requestReplacement(dynamic target) {
    if (target == null || identical(target, queueService.currentItem)) return;
    _replacementRequests++;
  }

  dynamic get _queuedNextItem => queueService.repeatMode == RepeatMode.repeatOne
      ? queueService.currentItem
      : queueService.peekNext;
  final _finishedItemStopController = StreamController<dynamic>.broadcast(
    sync: true,
  );
  final _liveRecoveryStatusController =
      StreamController<LiveRecoveryStatus?>.broadcast();
  final _volumeController = StreamController<double>.broadcast();
  PlaybackBringupState _bringupState = const PlaybackBringupState.idle();
  LiveRecoveryStatus? _liveRecoveryStatus;

  /// Updates the live recovery progress, emitting only when it actually
  /// changes so a held retry that keeps re-announcing the same attempt does
  /// not spam the stream.
  void _setLiveRecoveryStatus(LiveRecoveryStatus? status) {
    if (_liveRecoveryStatus == status) return;
    _liveRecoveryStatus = status;
    _liveRecoveryStatusController.add(status);
  }

  PlayerBackend? get backend => _backend;

  double get volume => _volume;
  bool get isMuted => _isMuted;

  /// Each new level, so a screen showing its own volume can follow a change
  /// made from somewhere else, such as a session remote.
  Stream<double> get volumeStream => _volumeController.stream;

  /// Emits the outgoing queue item when a finished stop or finished queue
  /// advance commits (after any transport interceptor has allowed it).
  Stream<dynamic> get finishedItemStopStream =>
      _finishedItemStopController.stream;

  /// Allows test subclasses overriding `stopAsFinished` or
  /// `nextInQueueAsFinished` to emit committed finished-stop events.
  void notifyFinishedItemStop(dynamic item) {
    if (item == null || _finishedItemStopController.isClosed) return;
    _finishedItemStopController.add(item);
  }

  void reportVolumeState({
    required double volume,
    required bool isMuted,
    bool reportImmediately = false,
  }) {
    final level = volume < 0 ? 0.0 : volume;
    _isMuted = isMuted;
    if (level != _volume) {
      _volume = level;
      _volumeController.add(level);
    }
    final generation = _progressGeneration;
    if (reportImmediately && generation != null) _reportProgress(generation);
  }

  /// The resolver as a [StreamReplanner] when it can still move [current]'s
  /// session to a new stream, else null. A local file never has one.
  StreamReplanner? _replannerFor(StreamResolutionResult? current) {
    final resolver = _resolver;
    if (current == null || current.isLocalMedia) return null;
    if (resolver is! StreamReplanner) return null;
    final replanner = resolver as StreamReplanner;
    return replanner.canReplan(current) ? replanner : null;
  }

  /// The current stream's [StreamResolutionResult.timelineOffset]: what the
  /// player's position lags the media's by. Zero for every stream that
  /// starts at the start of the file.
  Duration get _timelineOffset =>
      (_currentResolution ?? _lastPlaybackResolution)?.timelineOffset ??
      Duration.zero;

  /// A position the player reported, on the media's timeline.
  Duration _mediaPosition(Duration playerPosition) =>
      playerPosition + _timelineOffset;

  /// A position on the media's timeline, as the player counts it. A position
  /// before the stream's start is the stream's start.
  Duration _playerPosition(Duration mediaPosition) {
    final position = mediaPosition - _timelineOffset;
    return position < Duration.zero ? Duration.zero : position;
  }

  /// The player's duration on the media's timeline, or zero while it has
  /// none.
  Duration get _backendMediaDuration {
    final duration = _backend?.duration ?? Duration.zero;
    return duration > Duration.zero ? _mediaPosition(duration) : duration;
  }

  Duration get currentPlaybackPosition {
    final backendPos = _mediaPosition(_backend?.position ?? Duration.zero);
    return Duration(
      microseconds: [
        backendPos.inMicroseconds,
        state.position.inMicroseconds,
        _lastKnownPosition.inMicroseconds,
      ].reduce((a, b) => a > b ? a : b),
    );
  }
  Stream<PlayerBackend> get backendChangedStream =>
      _backendChangedController.stream;
  PlaybackBringupState get bringupState => _bringupState;
  dynamic _lastPlayedItem;
  dynamic get lastPlayedItem => _lastPlayedItem;

  void Function(String itemId, int? subtitleStreamIndex)? onSubtitleTrackChanged;
  void Function(String itemId, int? audioStreamIndex)? onAudioTrackChanged;

  /// Fired only when the viewer picks a track, unlike the changed callbacks
  /// above which also report the automatic pick for a new item and the reset
  /// when one finishes. The index arrives raw, so -1 still reads as subtitles
  /// off rather than as no choice at all.
  void Function(String itemId, int subtitleStreamIndex)? onSubtitleTrackSelected;
  void Function(String itemId, int audioStreamIndex)? onAudioTrackSelected;

  Stream<PlaybackBringupState> get bringupStateStream =>
      _bringupStateController.stream;
  Stream<void> get sessionEndedStream => _sessionEndedController.stream;

  /// The server's message when it ended the session itself (Silo: an
  /// administrator terminated it). Comes just before [sessionEndedStream],
  /// so the player can say why it closed.
  Stream<String> get endedByServerStream => _endedByServerController.stream;
  LiveRecoveryStatus? get liveRecoveryStatus => _liveRecoveryStatus;
  Stream<LiveRecoveryStatus?> get liveRecoveryStatusStream =>
      _liveRecoveryStatusController.stream;
  StreamResolutionResult? get currentResolution => _currentResolution;

  /// Whether a stream that lost its connection is being reopened, for a
  /// screen to say so rather than show a plain buffering spinner.
  bool get isReconnecting => _reconnecting;
  Stream<bool> get reconnectingStream => _reconnectingController.stream;

  /// Item that gained a stream on the server after this session resolved. The
  /// resolution still lists what the item had at play time, so a selector
  /// reading it would leave the new track out.
  String? _streamsOutdatedItemId;

  bool streamsOutdatedFor(String itemId) => _streamsOutdatedItemId == itemId;

  void markStreamsOutdated(String itemId) => _streamsOutdatedItemId = itemId;
  int? get audioStreamIndex => _audioStreamIndex;

  /// Maximum extra secondary delay in either direction, in seconds, added to the
  /// primary delay.
  static const secondarySubtitleMaxDelaySeconds = 5.0;

  /// Default extra gap between primary and secondary subtitles, as a fraction of player
  /// height. Zero keeps the normal gap.
  static const defaultSecondarySubtitleOffset = 0.0;
  static const secondarySubtitleMinOffset = 0.0;
  static const secondarySubtitleMaxOffset = 0.06;

  static double clampSecondarySubtitleOffset(double value) =>
      value.clamp(secondarySubtitleMinOffset, secondarySubtitleMaxOffset).toDouble();

  int? get secondarySubtitleStreamIndex => _secondarySubtitleStreamIndex;
  double get secondarySubtitleDelaySeconds => _secondarySubtitleDelaySeconds;
  double? get secondarySubtitleFontSize => _secondarySubtitleFontSize;
  int? get secondarySubtitleTextColor => _secondarySubtitleTextColor;
  double get secondarySubtitleOffset => _secondarySubtitleOffset;

  bool canUseAsSecondarySubtitle(int streamIndex) {
    if (_backend is! SecondarySubtitleBackend) return false;
    final stream = _currentMediaStreams
        .where((s) => s['Type'] == 'Subtitle' && s['Index'] == streamIndex)
        .firstOrNull;
    if (stream == null) return false;
    final codec = _subtitleCodecForStream(streamIndex)?.trim().toLowerCase();
    if (codec != 'srt' &&
        codec != 'subrip' &&
        codec != 'vtt' &&
        codec != 'webvtt') {
      return false;
    }
    return _secondaryEmbeddedTrackId(streamIndex) != null ||
        (_secondarySubtitleUrlForStream(streamIndex)?.isNotEmpty ?? false);
  }

  int? get subtitleStreamIndex {
    if (_subtitleStreamIndex != null) {
      return _subtitleStreamIndex;
    }
    final activeId = _backend?.activeSubtitleTrackIndex;
    if (activeId == -1) {
      return -1;
    }
    if (activeId != null && activeId > 0) {
      return _streamIndexForMpvTrackId(activeId, 'Subtitle');
    }
    return null;
  }

  Future<int?> getSubtitleStreamIndexAsync() async {
    if (_subtitleStreamIndex != null) {
      return _subtitleStreamIndex;
    }
    final activeId = await _backend?.getActiveSubtitleTrackIndexAsync();
    if (activeId == -1) {
      return -1;
    }
    if (activeId != null && activeId > 0) {
      return _streamIndexForMpvTrackId(activeId, 'Subtitle');
    }
    return null;
  }

  int? get pendingAudioStreamIndex => _pendingItemAudioStreamIndex;
  int? get pendingSubtitleStreamIndex => _pendingItemSubtitleStreamIndex;
  String? get pendingMediaSourceId => _mediaSourceId;
  bool get pendingMediaSourcePinned => _mediaSourcePinned;
  bool get audioSelectionExplicit => _audioSelectionExplicit;
  bool get subtitleSelectionExplicit => _subtitleSelectionExplicit;
  String? get lastExplicitAudioLanguage => _lastExplicitAudioLanguage;
  int? get lastExplicitAudioIndex => _lastExplicitAudioIndex;
  String? get lastExplicitAudioTitle => _lastExplicitAudioTitle;
  String? get lastExplicitSubtitleLanguage => _lastExplicitSubtitleLanguage;
  bool? get lastExplicitSubtitleEnabled => _lastExplicitSubtitleEnabled;
  bool get playbackDeferredToExternalPlayer => _deferPlaybackToExternalPlayer;

  /// Marks the work that happens before [playItems] can take ownership of the
  /// queue. Player routes use this to render launch feedback while item
  /// hydration, prompts, and queue construction are still in progress.
  void beginPlaybackPreparation() {
    _setBringupState(
      const PlaybackBringupState(phase: PlaybackBringupPhase.preparing),
    );
  }

  /// Clears an abandoned preparation without overwriting a newer playback
  /// phase that may already have taken ownership.
  void cancelPlaybackPreparation() {
    if (_bringupState.phase == PlaybackBringupPhase.preparing) {
      _setBringupState(const PlaybackBringupState.idle());
    }
  }

  bool consumeSkipExternalRoutingOnce() {
    final shouldSkip = _skipExternalRoutingOnce;
    _skipExternalRoutingOnce = false;
    return shouldSkip;
  }

  void skipExternalRoutingOnce() {
    _skipExternalRoutingOnce = true;
  }

  void forceExternalPlayerOnce() {
    _forceExternalPlayerOnce = true;
  }

  void forceExternalChooserOnce() {
    _forceExternalChooserOnce = true;
  }

  /// The next queue that starts on [itemId] streams from the server even
  /// where a downloaded copy exists.
  void streamFromServerOnce(String itemId) {
    _streamFromServerItemId = itemId;
  }

  bool consumeForceExternalChooserOnce() {
    final shouldForce = _forceExternalChooserOnce;
    _forceExternalChooserOnce = false;
    return shouldForce;
  }

  bool get streamsFromServer => _streamFromServerForQueue;

  void setBitrateOverride(int? mbps) {
    _maxBitrateOverrideMbps = mbps;
  }

  int? get maxBitrateOverrideMbps => _maxBitrateOverrideMbps;

  /// True when this queue was started with direct play and direct stream both
  /// turned off.
  bool get isTranscodeForced => _forceTranscodeForQueue;
  bool get isOfflinePlayback => _isOfflinePlayback;

  /// Completes when any in-flight stop operation (including the offline
  /// tracker's DB write) finishes.  Returns `null` when no stop is pending.
  Future<void>? get pendingStop => _stopInFlight;
  Duration consumeDeferredStartPosition() {
    final value = _deferredStartPosition;
    _deferredStartPosition = Duration.zero;
    return value;
  }

  Map<String, dynamic>? get currentOfflineMetadata {
    final url = queueService.currentItem;
    if (url is! String) return null;
    return _offlineMetadataByUrl[url];
  }

  void setOfflineMetadataByUrl(Map<String, Map<String, dynamic>> metadata) {
    _offlineMetadataByUrl = metadata;
  }

  void setPendingItemOverrides({
    required String itemId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
  }) {
    final normalizedItemId = itemId.trim();
    if (normalizedItemId.isEmpty) {
      _clearPendingItemOverrides();
      return;
    }

    _pendingItemOverrideId = normalizedItemId;
    _pendingItemAudioStreamIndex = audioStreamIndex;
    _pendingItemSubtitleStreamIndex = subtitleStreamIndex;
    _pendingItemMediaSourceId = mediaSourceId == null || mediaSourceId.isEmpty
        ? null
        : mediaSourceId;
    _pendingItemMediaSourcePinned = pinMediaSource;
    _pendingItemAudioSelectionExplicit = audioSelectionExplicit;
    _pendingItemSubtitleSelectionExplicit = subtitleSelectionExplicit;
  }

  List<Map<String, dynamic>> get _currentMediaStreams {
    final resStreams = _currentResolution?.mediaStreams;
    if (resStreams != null) return resStreams;
    final url = queueService.currentItem;
    if (url is! String) return const [];
    final meta = _offlineMetadataByUrl[url];
    return (meta?['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ??
        const [];
  }

  Map<String, dynamic>? _defaultAudioStream(
    List<Map<String, dynamic>> mediaStreams,
  ) {
    final audio = mediaStreams.where((s) => s['Type'] == 'Audio').toList();
    if (audio.isEmpty) return null;
    return audio.firstWhere(
      (s) => s['IsDefault'] == true,
      orElse: () => audio.first,
    );
  }

  Map<String, dynamic> _buildBackendMediaPayload({
    required String url,
    List<Map<String, dynamic>> mediaStreams = const [],
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? container,
    String? videoRangeType,
    String? mediaType,
    Map<String, String> headers = const {},
    double? normalizationGainDb,
    String? hybridAudioUrl,
    bool isLive = false,
    Duration? declaredDuration,
    bool reopensOnConnectionLoss = false,
    int? sourceBitrate,
    bool autoPlay = true,
    List<ExternalSubtitle> externalSubtitles = const [],
    bool audioLike = false,
    String? secondarySubtitleUrl,
    String? secondarySubtitleCodec,
    String? secondarySubtitleLanguage,
    int? secondarySubtitleTrackId,
  }) {
    // Music and audiobooks are audio whatever their streams say. Media3 only
    // plays audio with no view when the payload says audio, so a stray video
    // stream must not change that.
    final resolvedMediaType =
        audioLike ? 'audio' : mediaType?.trim().toLowerCase();

    final Map<String, dynamic>? audioStream;
    if (audioStreamIndex != null) {
      final match = mediaStreams.firstWhere(
        (s) => s['Type'] == 'Audio' && s['Index'] == audioStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      audioStream = match.isNotEmpty
          ? match
          : _defaultAudioStream(mediaStreams);
    } else {
      audioStream = _defaultAudioStream(mediaStreams);
    }

    final Map<String, dynamic>? subtitleStream;
    if (subtitleStreamIndex != null && subtitleStreamIndex != -1) {
      final match = mediaStreams.firstWhere(
        (s) => s['Type'] == 'Subtitle' && s['Index'] == subtitleStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      subtitleStream = match.isNotEmpty ? match : null;
    } else {
      subtitleStream = null;
    }

    final videoStream = mediaStreams
        .where((s) => s['Type'] == 'Video')
        .firstOrNull;

    // Some servers report only the average, so it stands in when the real
    // rate is missing.
    final realRate = videoStream?['RealFrameRate'];
    final averageRate = videoStream?['AverageFrameRate'];
    double? validFrameRate(dynamic value) {
      if (value is! num) return null;
      final rate = value.toDouble();
      return rate.isFinite && rate > 0 ? rate : null;
    }

    final videoRealFrameRate = validFrameRate(realRate);
    final videoAverageFrameRate = validFrameRate(averageRate);
    final videoFrameRate = videoRealFrameRate ?? videoAverageFrameRate;
    // Even an explicit server scan flag is source metadata, never evidence of
    // the currently decoded stream's scan type.
    final interlacedMetadata = videoStream?['IsInterlaced'];
    final bool? videoInterlaced = interlacedMetadata is bool
        ? interlacedMetadata
        : null;

    final audioStreamLang = _extractLanguage(audioStream);
    final subtitleStreamLang = _extractLanguage(subtitleStream);

    // Lets the player open a chosen track straight away instead of starting on
    // the container default and switching once the selection catches up. Only
    // for a real selection, since without one the player's own language
    // preference should decide, and not for the stripped streams where the
    // server already picked.
    final audioTrackOrdinal =
        _embeddedTracksStripped || audioStreamIndex == null
        ? null
        : TrackOrdinalMapper.mpvTrackIdForStream(
            streamIndex: audioStreamIndex,
            type: 'Audio',
            mediaStreams: mediaStreams,
            externalSubtitles: null,
            embeddedStripped: false,
          );

    // The player opens the chosen track at load from the container's own
    // numbering. A stripped stream carries the one audio track the server
    // already picked, so there is nothing to point at.
    final audioContainerIndex =
        _embeddedTracksStripped || audioStreamIndex == null
        ? null
        : TrackOrdinalMapper.containerStreamIndex(
            streamIndex: audioStreamIndex,
            mediaStreams: mediaStreams,
          );

    final declaredSubtitles = _declarableSubtitles(
      mediaStreams,
      externalSubtitles,
    );
    // Seed the requested subtitle before opening the source: mpv's startup
    // selection waits for the background subtitle add pass to finish.
    final selectedExternalSubtitleUrl =
        subtitleStreamIndex != null &&
            _isSubtitleDeliveredExternally(subtitleStreamIndex) &&
            !_subtitleIsBurnedIntoVideo(subtitleStreamIndex)
        ? _externalSubtitleUrlForStream(subtitleStreamIndex)
        : null;

    return <String, dynamic>{
      'url': url,
      'autoPlay': autoPlay,
      'subtitleDelaySessionId': _subtitleDelaySessionId,
      if (container != null && container.isNotEmpty) 'container': container,
      if (videoRangeType != null && videoRangeType.isNotEmpty)
        'videoRangeType': videoRangeType,
      if (audioStream != null) ...{
        'audioCodec': (audioStream['Codec'] ?? '').toString(),
        'audioProfile': (audioStream['Profile'] ?? '').toString(),
        if (audioStream['Channels'] is int) 'audioChannels': audioStream['Channels'],
      },
      if (audioContainerIndex != null) 'audioStreamIndex': audioContainerIndex,
      if (audioTrackOrdinal != null) 'audioTrackOrdinal': audioTrackOrdinal,
      if (audioStreamLang != null) 'preferredAudioLanguage': audioStreamLang,
      if (subtitleStreamLang != null)
        'preferredTextLanguage': subtitleStreamLang,
      if (videoStream != null && videoStream['DvProfile'] is int)
        'videoDvProfile': videoStream['DvProfile'],
      if (videoStream != null && videoStream['DvBlSignalCompatibilityId'] is int)
        'videoDvBlCompatId': videoStream['DvBlSignalCompatibilityId'],
      if (videoStream != null &&
          (videoStream['Codec']?.toString().isNotEmpty ?? false))
        'videoCodec': videoStream['Codec'].toString().toLowerCase(),
      if (videoFrameRate != null) 'videoFrameRate': videoFrameRate,
      if (videoRealFrameRate != null)
        'videoRealFrameRate': videoRealFrameRate,
      if (videoAverageFrameRate != null)
        'videoAverageFrameRate': videoAverageFrameRate,
      'videoInterlaced': videoInterlaced,
      if (videoStream != null && videoStream['Width'] is int)
        'videoWidth': videoStream['Width'],
      if (videoStream != null && videoStream['Height'] is int)
        'videoHeight': videoStream['Height'],
      if (headers.isNotEmpty) 'headers': headers,
      if (hybridAudioUrl != null && hybridAudioUrl.isNotEmpty)
        'hybridAudioUrl': hybridAudioUrl,
      'isLive': isLive,
      if (declaredDuration != null)
        'declaredDurationMs': declaredDuration.inMilliseconds,
      // The player would load a dropped stream that has no length again
      // from its start, so it fails instead and the reconnect reopens it.
      if (reopensOnConnectionLoss) 'reopenOnConnectionLoss': true,
      if (sourceBitrate != null && sourceBitrate > 0)
        'sourceBitrate': sourceBitrate,
      'mediaType':
          (resolvedMediaType == 'audio' || resolvedMediaType == 'video')
          ? resolvedMediaType
          : MediaStreamResolver.detectMediaType(mediaStreams, fallbackUrl: url),
      'normalizationGainDb':
          normalizationGainDb ??
          MediaStreamResolver.extractNormalizationGainDb(mediaStreams),
      if (declaredSubtitles.isNotEmpty) 'externalSubtitles': declaredSubtitles,
      if (secondarySubtitleTrackId != null)
        'secondarySubtitleTrackId': secondarySubtitleTrackId,
      'secondarySubtitleDelayMs': (_secondarySubtitleDelaySeconds * 1000)
          .round(),
      'secondarySubtitleOffset': _secondarySubtitleOffset,
      if (_secondarySubtitleFontSize != null)
        'secondarySubtitleFontSize': _secondarySubtitleFontSize,
      if (_secondarySubtitleTextColor != null)
        'secondarySubtitleTextColor': _secondarySubtitleTextColor,
      if (secondarySubtitleUrl != null && secondarySubtitleCodec != null) ...{
        'secondarySubtitleUrl': secondarySubtitleUrl,
        'secondarySubtitleCodec': secondarySubtitleCodec,
        if (secondarySubtitleLanguage != null)
          'secondarySubtitleLanguage': secondarySubtitleLanguage,
      },
      if (selectedExternalSubtitleUrl != null)
        'selectedExternalSubtitleUrl': selectedExternalSubtitleUrl,
    };
  }

  /// Sidecars a backend can register while it opens the source, in the order
  /// [TrackOrdinalMapper] counts them, so an ordinal derived from that list
  /// still lands on the same track.
  ///
  /// Only text formats go out. A bitmap sidecar has no text equivalent, so a
  /// player asked to read one as text fails the decode instead of falling back.
  List<Map<String, dynamic>> _declarableSubtitles(
    List<Map<String, dynamic>> mediaStreams,
    List<ExternalSubtitle> externalSubtitles,
  ) {
    if (externalSubtitles.isEmpty) return const [];
    final effective = TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: mediaStreams,
      externalSubtitles: externalSubtitles,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );
    return [
      for (final sub in effective)
        if (_isDeclarableSubtitleCodec(sub.codec))
          {
            'url': _ensureSubtitleApiKey(sub.deliveryUrl),
            if (sub.title != null) 'title': sub.title,
            if (sub.language != null) 'language': sub.language,
            'codec': sub.codec,
            'isDefault': sub.isDefault,
            'isForced': sub.isForced,
          },
    ];
  }

  static bool _isDeclarableSubtitleCodec(String codec) => const {
    'srt',
    'subrip',
    'ass',
    'ssa',
    'vtt',
    'webvtt',
  }.contains(codec.trim().toLowerCase());

  String _traceItemId(dynamic item) {
    try {
      final dynamic dyn = item;
      final id = dyn.id?.toString();
      if (id != null && id.isNotEmpty) {
        return id;
      }
    } catch (_) {}

    if (item is Map) {
      final id = item['Id'] ?? item['id'];
      if (id != null) {
        return id.toString();
      }
    }

    return item.runtimeType.toString();
  }

  String _traceBackendName(PlayerBackend? backend) {
    return backend?.runtimeType.toString() ?? 'none';
  }

  bool _hasNoActivePlayback(PlayerBackend? backend) {
    final noBackendActivity =
        backend == null ||
        (!backend.isPlaying &&
            !backend.isBuffering &&
            backend.position <= Duration.zero &&
            backend.buffer <= Duration.zero &&
            backend.duration <= Duration.zero);

    return !_isOfflinePlayback &&
        queueService.currentItem == null &&
        _currentResolution == null &&
        _lastPlaybackResolution == null &&
        _lastPlaybackItem == null &&
        _playbackStartTime == null &&
        noBackendActivity;
  }

  void _setBringupState(PlaybackBringupState state) {
    if (state.phase == PlaybackBringupPhase.ready) _reconnectSucceeded();
    if (_suppressFailedBringupDuringRecovery &&
        state.phase == PlaybackBringupPhase.failed) {
      _diagnosticLogger?.call(
        'Live recovery: dropping an intermediate failed bringup state '
        'during a re-resolve',
      );
      return;
    }
    _bringupState = state;
    _bringupStateController.add(state);
  }

  void setBackend(PlayerBackend backend, {bool disposePrevious = true}) {
    if (identical(_backend, backend)) {
      return;
    }
    final previous = _backend;
    _streamRecoveryInFlight = false;
    _suppressNextGenericBackendError = false;
    _suppressedDecoderFailureEventId = null;
    _endLiveStallWatch();
    _disposeStreamSubs();
    _backend = backend;
    _retainedBackends.add(backend);
    _bindStreams(backend);
    _subtitleRendererMode = SubtitleRendererMode.native;
    if (previous != null && !identical(previous, backend)) {
      unawaited(previous.stop());
    }
    _backendChangedController.add(backend);
    if (previous != null && disposePrevious) {
      _retainedBackends.remove(previous);
      previous.dispose();
    }
  }

  void setResolver(MediaStreamResolver resolver) {
    _resolver = resolver;
  }

  void setPlayerService(PlayerService service) {
    _service = service;
  }

  void setResolverConfigurator(
    Future<void> Function(dynamic item) configurator,
  ) {
    _resolverConfigurator = configurator;
  }

  void setExternalPlaybackDecider(bool Function(List<dynamic> items)? decider) {
    _externalPlaybackDecider = decider;
  }

  void setContentRefusal({
    bool Function(dynamic item)? queueFilter,
    Future<bool> Function(dynamic item)? playRefusal,
  }) {
    _queueContentFilter = queueFilter;
    _playContentRefusal = playRefusal;
  }

  void setNextSeasonItemsProvider(
    Future<List<dynamic>> Function(
      dynamic completedItem,
      List<dynamic> queueItems,
      int completedIndex,
    )?
    provider,
  ) {
    _nextSeasonItemsProvider = provider;
  }

  Future<void> configureResolverForItem(dynamic item) async {
    if (_resolverConfigurator == null) return;
    await _resolverConfigurator!(item);
  }

  void setBackendSelector(
    PlayerBackend Function(
      StreamResolutionResult resolution,
      PlayerBackend currentBackend,
    )?
    selector,
  ) {
    _backendSelector = selector;
  }

  PlaybackArbiter? _arbiter;

  void setAudioArbiter(PlaybackArbiter arbiter) {
    _arbiter = arbiter;
    arbiter.register(this);
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.mainPlayback;

  /// Whether [item] is music or an audiobook, from a library item, an offline
  /// url's downloaded metadata, or a raw item map.
  bool _isAudioLikeItem(dynamic item) {
    final Map<dynamic, dynamic>? meta = switch (item) {
      String url => _offlineMetadataByUrl[url],
      Map map => map,
      _ => null,
    };
    if (meta == null) {
      try {
        return item?.isAudioLike == true;
      } catch (_) {
        return false;
      }
    }
    final type = meta['Type'];
    return type == 'Audio' || type == 'AudioBook' || meta['MediaType'] == 'Audio';
  }

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    if (reason == RevokeReason.background) {
      if (_isAudioLikeItem(queueService.currentItem)) return;
      await pause();
    } else {
      await stop(userInitiated: false);
    }
  }

  void setTranscodeSelector(
    String? Function(StreamResolutionResult resolution)? selector,
  ) {
    _transcodeSelector = selector;
  }

  void setStartPositionAdjuster(
    Duration Function(dynamic item, Duration startPosition)? adjuster,
  ) {
    _startPositionAdjuster = adjuster;
  }

  /// Set per item by whoever loaded its chapters, after playback of that
  /// item has started.
  void setChapterStarts(List<Duration> starts) {
    _chapterStarts = starts;
    _chapterStartsItem = queueService.currentItem;
  }

  /// Empty unless the starts belong to the item playing now. This manager is
  /// one instance shared with the audio screens, which never set chapters, so
  /// a song must not inherit a film's. An episode gets none either, nor does
  /// a film queued with other titles, so next and previous move between them
  /// instead of through chapters.
  List<Duration> get _currentChapterStarts =>
      identical(queueService.currentItem, _chapterStartsItem) &&
          !_isEpisode(queueService.currentItem) &&
          queueService.items.where((item) => !_isPreroll(item)).length < 2
      ? _chapterStarts
      : const [];

  bool _isEpisode(dynamic item) {
    try {
      final Map? meta = switch (item) {
        String url => _offlineMetadataByUrl[url],
        Map map => map,
        _ => (item as dynamic)?.rawData as Map?,
      };
      return meta?['Type'] == 'Episode';
    } catch (_) {
      return false;
    }
  }

  void setStartupRecoveryDecider(
    Future<PlaybackStartupRecoveryDecision> Function(
      PlaybackStartupFailureContext context,
    )?
    decider,
  ) {
    _startupRecoveryDecider = decider;
  }

  void setPlaybackDecisionLogger(
    void Function(PlaybackDecisionContext context)? logger,
  ) {
    _playbackDecisionLogger = logger;
  }

  /// Receives one-line notes about decisions that leave no other trace, such
  /// as an event that was deliberately dropped.
  void setDiagnosticLogger(void Function(String message)? logger) {
    _diagnosticLogger = logger;
  }

  void _resetBackendSelectionLock() {
    _backendSelectionLockedForSession = false;
    _sessionLockedBackend = null;
    _clientTranscodeReason = null;
  }

  Future<bool> Function(TransportAction action, {Duration? position})?
  _transportInterceptor;

  void setTransportInterceptor(
    Future<bool> Function(TransportAction action, {Duration? position})?
    interceptor,
  ) {
    if (_transportInterceptor != interceptor) _cancelCoordinatedNext();
    _transportInterceptor = interceptor;
    onTransportInterceptorChanged?.call();
  }

  void Function()? onTransportInterceptorChanged;

  /// Whether transport actions are being routed to a coordinator (SyncPlay)
  /// instead of reaching the player directly. Housekeeping that would seek
  /// or pause on its own initiative must stand down while this is set: the
  /// coordinator owns the position, and such a seek or pause would be sent
  /// to every member of the group as if the user had asked for it.
  bool get hasTransportInterceptor => _transportInterceptor != null;

  /// The server session the player streams from, kept across replans and
  /// given up when the item stops. Null when nothing streams from one.
  String? get ownedPlaySessionId => _ownedPlaySessionId;

  Future<bool> _maybeIntercept(
    TransportAction action, {
    Duration? position,
  }) async {
    final interceptor = _transportInterceptor;
    if (interceptor == null) return false;
    try {
      return await interceptor(action, position: position);
    } catch (_) {
      return false;
    }
  }

  void _bindStreams(PlayerBackend backend) {
    final subtitleLoader = backend is SubtitleLoadingBackend
        ? backend as SubtitleLoadingBackend
        : null;
    state.setSubtitleLoading(subtitleLoader?.isSubtitleLoading ?? false);
    if (subtitleLoader != null) {
      _streamSubs.add(
        subtitleLoader.subtitleLoadingStream.listen(state.setSubtitleLoading),
      );
    }
    _streamSubs.addAll([
      backend.positionStream.listen((pos) {
        final position = _mediaPosition(pos);
        state.setPosition(position);
        if (pos > Duration.zero) _movedTo(position);
        // A backend can refuse a speed it was given - bitstreamed audio cannot
        // be time stretched - so track what it actually settled on rather than
        // leaving the UI showing a rate that is not happening.
        final actualSpeed = backend.playbackSpeed;
        if (actualSpeed > 0 && actualSpeed != state.playbackSpeed) {
          state.setPlaybackSpeed(actualSpeed);
        }
      }),
      backend.durationStream.listen((playerDuration) {
        final dur = playerDuration > Duration.zero
            ? _mediaPosition(playerDuration)
            : playerDuration;
        if (_itemKnownDuration > Duration.zero &&
            dur.inMilliseconds < _itemKnownDuration.inMilliseconds * 9 ~/ 10) {
          state.setDuration(_itemKnownDuration);
        } else {
          state.setDuration(dur);
        }
      }),
      backend.bufferStream.listen(state.setBuffer),
      backend.playingStream.listen((playing) {
        // The intent is read from the backend at the same moment, so a
        // progress report can tell a viewer pause from a starved stream.
        state.setPlayWhenReady(backend.playWhenReady);
        state.setPlaying(playing);
        _onProgressStreamsUpdated();
        _evaluateLiveStallWatchdog();
      }),
      backend.bufferingStream.listen((buffering) {
        state.setPlayWhenReady(backend.playWhenReady);
        state.setBuffering(buffering);
        // On web/MediaKit, buffering going false while playing is already
        // true is the moment playback actually resumes -- the playing
        // stream never fires again to tell us. Run the same bookkeeping
        // here as the playing listener does.
        _onProgressStreamsUpdated();
        _evaluateLiveStallWatchdog();
      }),
      backend.completedStream.listen(_onTrackCompleted),
    ]);

    final errorStream = backend.errorStream;
    if (errorStream != null) {
      _streamSubs.add(
        errorStream.listen(_onBackendErrorEvent, onError: (_) {}),
      );
    }
  }

  void _disposeStreamSubs() {
    for (final sub in _streamSubs) {
      sub.cancel();
    }
    _streamSubs.clear();
  }

  /// The ceiling Auto sends. The server holds direct play to it too, so a
  /// source that outruns [measured] gets its own bitrate as the ceiling and
  /// still direct plays. A transcode that happens anyway is then held to the
  /// source's bitrate, no more than playing the file would ask of the link.
  static int _autoBitrateCap(
    int measured,
    int? sourceBitrate,
    bool enableDirectPlay,
  ) => enableDirectPlay && sourceBitrate != null && sourceBitrate > measured
      ? sourceBitrate
      : measured;

  /// The highest bitrate any of [item]'s sources needs, or null when the item
  /// does not say. Read duck-typed like the rest of the item, so a queue entry
  /// that is only an id costs nothing.
  int? _sourceBitrate(dynamic item) {
    try {
      final mediaSources = item.mediaSources as List?;
      if (mediaSources == null) return null;
      var highest = 0;
      for (final source in mediaSources) {
        if (source is! Map) continue;
        final bitrate = source['Bitrate'];
        if (bitrate is num && bitrate > highest) highest = bitrate.toInt();
      }
      return highest > 0 ? highest : null;
    } catch (_) {
      return null;
    }
  }

  Duration _resolvedItemDuration(dynamic item, String? mediaSourceId) {
    if (mediaSourceId != null) {
      try {
        final mediaSources = item.mediaSources as List?;
        if (mediaSources != null) {
          for (final source in mediaSources) {
            if (source is! Map) continue;
            if (source['Id'] != mediaSourceId) continue;
            final ticks = source['RunTimeTicks'];
            if (ticks is int && ticks > 0) {
              return Duration(microseconds: ticks ~/ 10);
            }
            if (ticks is num && ticks > 0) {
              return Duration(microseconds: ticks.toInt() ~/ 10);
            }
            break;
          }
        }
      } catch (_) {}
    }

    try {
      final runtime = item.runtime as Duration?;
      if (runtime != null) {
        return runtime;
      }
    } catch (_) {}

    return Duration.zero;
  }

  bool get _withinStartupWindow {
    final started = _playbackStartTime;
    return started != null && clock().difference(started).inSeconds < 5;
  }

  void _onTrackCompleted(bool completed) {
    if (!completed) {
      _heldAutoNextCompletion = null;
      return;
    }

    // A live stream has no end, so the player reaching one means the source
    // starved. Every branch below is written for an item that finished and
    // would either stop playback or park the player on its last frame.
    if (_currentItemIsLive) {
      _logCompletion('live');
      unawaited(_recoverStalledStream());
      return;
    }

    if (_waitingForMedia || _isAutoNexting || _isManualNexting) {
      _logCompletion('suppressed');
      return;
    }

    // A duplicate completion cannot release an EOF waiting for Play.
    if (!suppressAutoNext && hasHeldPlaybackEnd) return;
    final backendEnd = _backendEndPosition;
    if (suppressAutoNext) {
      // A duplicate pulse cannot age out of the startup guard. A new event
      // at the actual end of a short clip can still supersede that pulse.
      if (!_ownsHeldCompletion ||
          (_heldAutoNextCompletion!.endPosition == null &&
              backendEnd != null)) {
        final end = backendEnd ?? _nearEndPosition;
        _heldAutoNextCompletion = (
          session: _playbackSessionToken,
          intent: _viewerIntentGeneration,
          occurrence: queueService.currentOccurrenceIdentity,
          backend: _backend,
          endPosition: end,
        );
        if (end != null) _clearCompletedTracks();
      }
      _logCompletion('suppressed');
      return;
    }

    _heldAutoNextCompletion = null;
    _clearCompletedTracks();
    _handleCompletion(backendEnd);
  }

  void _clearCompletedTracks() {
    final completedItem = queueService.currentItem;
    // Legacy offline queues contain URLs, not items with saved track choices.
    if (completedItem != null && completedItem is! String) {
      final itemId = MediaStreamResolver.extractItemId(completedItem);
      onSubtitleTrackChanged?.call(itemId, null);
      onAudioTrackChanged?.call(itemId, null);
    }
  }

  void _handleCompletion(Duration? end, {bool unattended = true}) {
    if (!autoAdvanceEnabled &&
        queueService.repeatMode == RepeatMode.none &&
        !_isPreroll(queueService.currentItem)) {
      _logCompletion('stop');
      _heldAutoNextCompletion = null;
      _isAutoNexting = true;
      _forgetMediaSource();
      final intent = _viewerIntentGeneration;
      _stopAndReportCurrent(skipQueueChange: true).whenComplete(() {
        // A queue pick can join this stop and still needs its own EOF.
        _isAutoNexting = false;
        if (intent == _viewerIntentGeneration) _notifySessionEnded();
      });
      return;
    }
    if (!_canAdvanceAtEnd(end)) {
      _heldAutoNextCompletion = null;
      return;
    }
    _isAutoNexting = true;
    _autoNext(
      unattended: unattended,
    ).whenComplete(() => _isAutoNexting = false);
  }

  bool _canAdvanceAtEnd(Duration? end) {
    if (end == null && _withinStartupWindow) {
      _logCompletion('too-soon');
      return false;
    }
    final pos = _lastKnownPosition > state.position
        ? _lastKnownPosition
        : state.position;
    final backendDuration = _backendMediaDuration;
    final effectiveDuration = _itemKnownDuration > Duration.zero
        ? _itemKnownDuration
        : (backendDuration > Duration.zero ? backendDuration : state.duration);

    // The file can end before the listed runtime or the last position tick.
    // Keep the confirmed position even if the clock reset during the preview.
    final growing =
        (_currentResolution ?? _lastPlaybackResolution)?.declaredDuration !=
        null;
    if (end != null &&
        !growing &&
        (_ownsHeldCompletion || queueService.repeatMode != RepeatMode.none) &&
        !_isAudioLikeItem(queueService.currentItem)) {
      if (end > _lastKnownPosition) _lastKnownPosition = end;
    } else if (effectiveDuration <= Duration.zero) {
      _logCompletion('no-duration', effectiveDuration: effectiveDuration);
      return false;
    } else if (effectiveDuration - pos > const Duration(seconds: 5)) {
      // A growing recording only ends early when it stopped recording, and
      // reopening it would play the same end again.
      if (growing) {
        _logCompletion('not-near-end', effectiveDuration: effectiveDuration);
        return false;
      }
      // The player ran out of media early. That is starvation -- a server
      // transcode the client outran -- and it used to return here and do
      // nothing at all, parking the player on its last frame with no way back.
      //
      // But only the PLAYER's own duration may decide that. `effectiveDuration`
      // prefers library metadata, which routinely overstates a file's real
      // length, and believing it would turn an ordinary end-of-file into
      // retries, server churn and a failure card. When the player's own
      // duration says the media is spent, the file simply ended.
      final playerRemaining = backendDuration > Duration.zero
          ? backendDuration - pos
          : Duration.zero;
      if (playerRemaining > const Duration(seconds: 30)) {
        _logCompletion('starved', effectiveDuration: effectiveDuration);
        unawaited(_recoverStalledStream(trigger: 'starved', live: false));
      } else {
        _logCompletion('not-near-end', effectiveDuration: effectiveDuration);
      }
      return false;
    }

    _logCompletion('auto-next', effectiveDuration: effectiveDuration);
    return true;
  }

  /// The media position at a confirmed player end. This distinguishes a
  /// short item's real end from a stray completion during startup. More has to
  /// be behind the position than ahead of it, so a clip of a second or two
  /// can't pass when it has barely begun.
  Duration? get _backendEndPosition {
    final backend = _backend;
    if (backend == null) return null;
    final duration = backend.duration;
    if (duration <= Duration.zero) return null;
    final position = backend.position;
    final remaining = duration - position;
    return remaining <= const Duration(seconds: 1) && position > remaining
        ? _mediaPosition(position)
        : null;
  }

  /// Which branch of [_onTrackCompleted] ran, and the state it decided on.
  void _logCompletion(String branch, {Duration? effectiveDuration}) {
    final logger = _diagnosticLogger;
    if (logger == null) return;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    final item = queueService.currentItem ?? _lastPlaybackItem;
    logger(
      'Track completed -> $branch: autoAdvance=$autoAdvanceEnabled '
      'playMethod=${resolution?.playMethod.name ?? 'none'} '
      'liveStreamId=${resolution?.liveStreamId != null} '
      'liveTvItem=${_isLiveTvItem(item)} '
      'container=${resolution?.container ?? 'none'} '
      'duration=${effectiveDuration?.inMilliseconds ?? -1}ms '
      'position=${_lastKnownPosition.inMilliseconds}ms '
      'liveAttempts=$_liveRecoveryAttempts',
    );
  }

  /// A live stream that reports the end of its media has run out of playlist,
  /// not out of programme; a non-live starved transcode (`live: false`) is
  /// handled the same way. Follows the budget in [_liveRecoveryMaxAttempts]'s
  /// doc: cheap resumes, then re-resolves, the last with direct play
  /// disabled, then give up so the server releases the tuner and the live
  /// screen can offer Retry.
  ///
  /// [cheapResumeFirst] is false for a source the engine already reported as
  /// reset: re-opening it in place cannot help, so those attempts go straight
  /// to the re-resolve tier while still spending the same budget.
  Future<void> _recoverStalledStream({
    String trigger = 'completed',
    bool cheapResumeFirst = true,
    bool live = true,
    int? forIntent,
  }) async {
    // Belt and braces alongside the retry cancellation in
    // `_onProgressStreamsUpdated`: a timer already due to fire in the same
    // turn playback resumed would otherwise still run a recovery on top of
    // a channel that is fine again.
    if (forIntent != null && _isActuallyPlaying) {
      _diagnosticLogger?.call(
        'Live recovery: playback already resumed, dropping a held $trigger',
      );
      return;
    }
    // A recovery belongs to the channel that asked for it. Once the viewer has
    // tuned elsewhere there is nothing left to fix, and worse, re-resolving
    // now would take the tuner and the player away from the channel they just
    // asked for. A held retry carries the generation it was scheduled under,
    // so it can tell that it has been outlived.
    final intent = forIntent ?? _viewerIntentGeneration;
    if (intent != _viewerIntentGeneration) {
      _diagnosticLogger?.call(
        'Live recovery: the viewer moved on, abandoning a held $trigger',
      );
      return;
    }
    final now = clock();
    final lastAt = _lastLiveRecoveryAt;
    final sinceLast = lastAt == null ? null : now.difference(lastAt);
    final windowExpired =
        sinceLast != null && sinceLast >= _liveRecoveryWindow;
    // The attempt this event would become if it ran now, so it is held for
    // that attempt's own gap rather than a single fixed debounce.
    final nextAttempt =
        (sinceLast == null || windowExpired) ? 1 : _liveRecoveryAttempts + 1;
    final gap = _liveRecoveryGapBefore(nextAttempt);
    // Hold a burst, never drop one. By the time a second failure arrives the
    // player is usually stopped, and nothing else would ever ask again, so a
    // discarded event could strand the channel for good.
    if (_liveRecoveryInFlight ||
        (sinceLast != null && !windowExpired && sinceLast < gap)) {
      final wait = _liveRecoveryInFlight ? gap : gap - sinceLast!;
      _diagnosticLogger?.call(
        'Live recovery: holding a $trigger for ${wait.inMilliseconds}ms',
      );
      _scheduleLiveRecoveryRetry(
        wait,
        trigger: trigger,
        cheapResumeFirst: cheapResumeFirst,
        live: live,
        intent: intent,
      );
      return;
    }
    if (windowExpired) {
      _liveRecoveryAttempts = 0;
    }
    _cancelLiveRecoveryProven();
    _lastLiveRecoveryAt = now;
    final attempt = ++_liveRecoveryAttempts;
    _liveRecoveryInFlight = true;
    try {
      if (attempt > _liveRecoveryMaxAttempts) {
        _diagnosticLogger?.call(
          'Live recovery: $trigger, budget spent after '
          '$_liveRecoveryMaxAttempts attempts, giving the channel up',
        );
        await _giveUpOnStalledStream(live: live, intent: intent);
        return;
      }
      _setLiveRecoveryStatus(
        LiveRecoveryStatus(
          attempt: attempt,
          maxAttempts: _liveRecoveryMaxAttempts,
        ),
      );
      // Cheapest tier: ask the player to re-open the source where the stream
      // is now. Most engines cannot, and one that says so falls straight
      // through to the re-resolve rather than spending its attempt on a call
      // that did nothing, then waiting for a recovery that is never coming.
      if (cheapResumeFirst && attempt == 1) {
        // Reset before the call, not after it returns true: the backend can
        // emit playing/non-buffering from inside `resumeLiveEdge`, before it
        // returns, and a reset placed after would erase that first frame.
        _liveFrameSeenSinceOpen = false;
        if (await _backend?.resumeLiveEdge() ?? false) {
          _diagnosticLogger?.call(
            'Live recovery: $trigger, attempt $attempt of '
            '$_liveRecoveryMaxAttempts, resumed the live edge',
          );
          _liveResumedInPlace = true;
          // A cheap resume doesn't go through bringup, so nothing else would
          // re-arm the watchdog. Only the intent could have changed since the
          // await above; _armLiveStallWatchdog is a no-op if it has.
          if (intent == _viewerIntentGeneration) _startLiveStallWatch();
          return;
        }
        _diagnosticLogger?.call(
          'Live recovery: $trigger, attempt $attempt of '
          '$_liveRecoveryMaxAttempts, the engine cannot resume in place',
        );
      }

      // The cheap resume above was awaited, so the viewer has had a chance to
      // move on since. A re-resolve is the tier that would take the tuner from
      // whatever they tuned instead, so it is the one that must not run late.
      if (intent != _viewerIntentGeneration) {
        _diagnosticLogger?.call(
          'Live recovery: the viewer moved on, not re-resolving the channel',
        );
        return;
      }

      // A full re-resolve: new PlaybackInfo, a fresh tuner session and a fresh
      // upstream URL, which is materially different from re-opening the URL we
      // already have. The last attempt escalates one step past whatever route
      // the channel is currently on: a direct-played channel gives up direct
      // play and asks the server to serve the stream instead, which normally
      // means a remux, and a remuxed live channel arrives as HLS, which has a
      // real live window the raw transport stream never had -- transcoding is
      // left available but not demanded, since the server decides whether it
      // has to re-encode and for most channels it does not. A channel that is
      // already server-served has no such step left, so that one forces a
      // full transcode instead.
      final serverServed = attempt >= _liveRecoveryMaxAttempts;
      final currentPlayMethod =
          (_currentResolution ?? _lastPlaybackResolution)?.playMethod;
      final finalRoute = serverServed
          ? _finalRecoveryRoute(currentPlayMethod)
          : (disableDirectPlay: false, forceTranscode: false);
      final forceTranscode = finalRoute.forceTranscode;
      _diagnosticLogger?.call(
        'Live recovery: $trigger, attempt $attempt of '
        '$_liveRecoveryMaxAttempts, re-resolving the channel'
        '${forceTranscode
            ? ', forcing a transcode -- already server-served'
            : serverServed
            ? ' without direct play, letting the server serve it'
            : ''}',
      );
      // `_playCurrentItem` can emit a failed bringup state and then throw
      // (a startup failure, with `allowStartupRecovery: false` so it does
      // not retry itself) before this recovery attempt has decided whether
      // to hold and try again. Suppressing just around this await keeps
      // that intermediate failure off listeners; the give-up path below and
      // the budget-exceeded one above are outside it and still emit.
      final hold = _holdFailedBringup();
      try {
        await _reResolveAtCurrentPosition(
          isErrorRecovery: true,
          disableDirectPlay: finalRoute.disableDirectPlay,
          forceTranscode: forceTranscode,
          reason: forceTranscode
              ? 'live-edge-recovery-transcode'
              : serverServed
              ? 'live-edge-recovery-server-stream'
              : 'live-edge-recovery',
          allowStartupRecovery: false,
          shouldProceed: () => intent == _viewerIntentGeneration,
        );
      } finally {
        _releaseFailedBringup(hold);
      }
    } catch (e) {
      // The source is gone, not just stalled -- a re-resolve that threw
      // didn't spend a wasted attempt on the cheap resume, so the next one
      // goes straight to a fresh re-resolve. Only the last attempt gives up;
      // an earlier failure still has budget left, and the viewer may not
      // even have noticed if the channel comes back before it is spent.
      if (attempt < _liveRecoveryMaxAttempts &&
          intent == _viewerIntentGeneration) {
        _diagnosticLogger?.call(
          'Live recovery: attempt $attempt failed to re-resolve, retrying: $e',
        );
        _scheduleLiveRecoveryRetry(
          _liveRecoveryGapBefore(attempt + 1),
          trigger: 'retry-after-failure',
          cheapResumeFirst: false,
          live: live,
          intent: intent,
        );
      } else {
        _diagnosticLogger?.call(
          'Live recovery: attempt $attempt failed, giving the channel up: $e',
        );
        await _giveUpOnStalledStream(live: live, intent: intent);
      }
    } finally {
      // Stamped again at the end, not just the start: a re-resolve's own tune
      // can take several seconds, and measuring the next attempt's gap from
      // when this one finished (rather than when it began) is what keeps a
      // slow-but-working re-resolve from eating its own gap.
      _lastLiveRecoveryAt = clock();
      _liveRecoveryInFlight = false;
    }
  }

  ({bool disableDirectPlay, bool forceTranscode}) _finalRecoveryRoute(
    StreamPlayMethod? currentPlayMethod,
  ) => (
    disableDirectPlay: true,
    forceTranscode: currentPlayMethod != StreamPlayMethod.directPlay,
  );

  /// Whether a live source error is one the channel's own URL would give again
  /// however often it is asked: the provider refused it (an HTTP 4xx other
  /// than a timeout or rate limit) or answered with something that isn't a
  /// stream. Only judged for a direct-played channel that hasn't shown a
  /// frame, where the client fetches the provider's URL itself. A stream the
  /// server relays can return 404 for a session it has just closed, which a
  /// re-resolve does fix.
  bool _isPermanentLiveSourceError(Map<String, dynamic> event) {
    final playMethod =
        (_currentResolution ?? _lastPlaybackResolution)?.playMethod;
    if (playMethod != StreamPlayMethod.directPlay || _liveFrameSeenSinceOpen) {
      return false;
    }
    switch (event['errorCodeName']?.toString()) {
      case 'ERROR_CODE_PARSING_MANIFEST_MALFORMED':
      case 'ERROR_CODE_IO_FILE_NOT_FOUND':
        return true;
      case 'ERROR_CODE_IO_BAD_HTTP_STATUS':
        final status = event['httpStatus'] as int?;
        return status != null &&
            status >= 400 &&
            status < 500 &&
            status != 408 &&
            status != 429;
      default:
        return false;
    }
  }

  /// Schedules a held or retried recovery attempt on [_liveRecoveryRetry],
  /// cancelling anything already waiting there.
  void _scheduleLiveRecoveryRetry(
    Duration wait, {
    required String trigger,
    required bool cheapResumeFirst,
    required bool live,
    required int intent,
  }) {
    _liveRecoveryRetry?.cancel();
    _liveRecoveryRetry = Timer(wait, () {
      unawaited(
        _recoverStalledStream(
          trigger: trigger,
          cheapResumeFirst: cheapResumeFirst,
          live: live,
          forIntent: intent,
        ),
      );
    });
  }

  /// The terminal step of [_recoverStalledStream]. Two jobs: release the
  /// tuner, and say the channel failed.
  ///
  /// The stop report is what frees the tuner. The failed bringup state is the
  /// manager's existing way of reporting that a stream could not be played --
  /// the same one the backend error path uses -- and a channel that died is a
  /// failure, not a finished queue, so this deliberately does not raise
  /// `sessionEnded`. The queue is kept so the screen can retune the same
  /// channel without rebuilding it.
  Future<void> _giveUpOnStalledStream({
    required bool live,
    required int intent,
  }) async {
    // Reporting a failure over a stop the viewer asked for, or over an item
    // they have since started, would leave a stale error on a screen that
    // moved on. Checked again after the teardown below, because a stop that
    // arrives while it is in flight is folded into it and produces no state of
    // its own -- so this failure would be the only thing the viewer is left
    // looking at.
    _setLiveRecoveryStatus(null);
    _endLiveStallWatch();
    bool viewerMovedOn() => intent != _viewerIntentGeneration;
    if (viewerMovedOn()) {
      _diagnosticLogger?.call(
        'Live recovery: the viewer moved on before the channel was given up',
      );
      return;
    }
    final item = queueService.currentItem ?? _lastPlaybackItem;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    _isAutoNexting = true;
    _forgetMediaSource();
    try {
      await _stopAndReportCurrent(skipQueueChange: true);
    } catch (_) {
    } finally {
      _isAutoNexting = false;
      if (!viewerMovedOn()) {
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.failed,
            sessionToken: _playbackSessionToken,
            itemId: item == null ? null : _traceItemId(item),
            backend: _traceBackendName(_backend),
            playMethod: resolution?.playMethod.name,
            error: live ? liveStreamLostError : streamStarvedError,
          ),
        );
      }
    }
  }

  /// The player plays the audio on its own once it gives up on the video, so
  /// with no transcode left to fall back to, stop and say why instead of
  /// leaving a black screen.
  Future<void> _stopForUnsupportedVideo() async {
    final item = queueService.currentItem ?? _lastPlaybackItem;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    _suppressNextGenericBackendError = true;
    _isAutoNexting = true;
    _forgetMediaSource();
    try {
      await _stopAndReportCurrent(skipQueueChange: true);
    } catch (_) {
    } finally {
      _isAutoNexting = false;
    }
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.failed,
        sessionToken: _playbackSessionToken,
        itemId: item == null ? null : _traceItemId(item),
        backend: _traceBackendName(_backend),
        playMethod: resolution?.playMethod.name,
        error: unsupportedVideoError,
      ),
    );
  }

  Future<void> _stopForVideoDecoderFailure(String error) async {
    final item = queueService.currentItem ?? _lastPlaybackItem;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    final intent = _viewerIntentGeneration;
    _isAutoNexting = true;
    _forgetMediaSource();
    try {
      await _stopAndReportCurrent(
        skipQueueChange: true,
        expectedItem: queueService.currentItem,
      );
    } catch (e) {
      _diagnosticLogger?.call('Stopping after a video decoder failure: $e');
    } finally {
      _isAutoNexting = false;
    }
    if (intent != _viewerIntentGeneration ||
        !identical(queueService.currentItem, item)) {
      return;
    }
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.failed,
        sessionToken: _playbackSessionToken,
        itemId: item == null ? null : _traceItemId(item),
        backend: _traceBackendName(_backend),
        playMethod: resolution?.playMethod.name,
        error: error.trim().isEmpty ? 'Playback failed.' : error.trim(),
      ),
    );
  }

  /// Lets the next resolve choose the version again, for a caller that moves
  /// the queue itself (the external player), so the next item doesn't get
  /// this one's version and pin.
  void forgetMediaSource() => _forgetMediaSource();

  /// Lets the next resolve choose the version again, and drops its pin.
  void _forgetMediaSource() {
    _mediaSourceId = null;
    _pinnedMediaSourceId = null;
  }

  void _clearPendingItemOverrides() {
    _pendingItemOverrideId = null;
    _pendingItemAudioStreamIndex = null;
    _pendingItemSubtitleStreamIndex = null;
    _pendingItemMediaSourceId = null;
    _pendingItemMediaSourcePinned = false;
  }

  void _notifySessionEnded() {
    if (_sessionEndedController.isClosed) return;
    _sessionEndedController.add(null);
  }

  bool _applyPendingItemOverridesIfNeeded(String itemId) {
    final pendingItemId = _pendingItemOverrideId;
    if (pendingItemId == null || pendingItemId != itemId) {
      return false;
    }

    _audioStreamIndex = _pendingItemAudioStreamIndex;
    _subtitleStreamIndex = _pendingItemSubtitleStreamIndex;
    _audioSelectionExplicit = _pendingItemAudioSelectionExplicit;
    _subtitleSelectionExplicit = _pendingItemSubtitleSelectionExplicit;
    _mediaSourceId = _pendingItemMediaSourceId;
    _pinnedMediaSourceId =
        _pendingItemMediaSourcePinned ? _pendingItemMediaSourceId : null;
    _clearPendingItemOverrides();
    return true;
  }

  String? _selectedAudioCodecOf(StreamResolutionResult resolution) {
    String? fallback;
    for (final stream in resolution.mediaStreams) {
      if ((stream['Type'] as String?) != 'Audio') continue;
      final codec = (stream['Codec'] as String?)?.toLowerCase();
      if (codec == null || codec.isEmpty) continue;
      fallback ??= codec;
      if (_audioStreamIndex != null && stream['Index'] == _audioStreamIndex) {
        return codec;
      }
      if (_audioStreamIndex == null && stream['IsDefault'] == true) {
        return codec;
      }
    }
    return fallback;
  }

  /// Records the playing audio codec as one this device can't decode, so the
  /// next resolve stops offering it. Returns whether anything new was
  /// learned, a retry without new information would just repeat the failure.
  bool _vetoSelectedAudioCodec(StreamResolutionResult resolution) {
    final codec = _selectedAudioCodecOf(resolution);
    if (codec == null || codec == 'raw' || codec.startsWith('pcm')) {
      return false;
    }
    var added = _vetoedAudioCodecs.add(codec);
    // The profile names DTS under both of its labels.
    if (codec == 'dts' || codec == 'dca') {
      final sibling = codec == 'dts' ? 'dca' : 'dts';
      added = _vetoedAudioCodecs.add(sibling) || added;
    }
    return added;
  }

  /// Records [resolution]'s video codec as one this device can't decode, so
  /// the recovery and every later resolve of the item get it re-encoded.
  /// H.264 stays, since it's what the server transcodes to.
  void _vetoSourceVideoCodec(StreamResolutionResult resolution) {
    final codec =
        _sourceVideoCodec(resolution) ?? resolution.videoCodec?.toLowerCase();
    if (codec == null || codec == 'h264') return;
    // The profile names HEVC under both of its labels.
    const hevc = {'hevc', 'h265'};
    _vetoedVideoCodecs.addAll(hevc.contains(codec) ? hevc : {codec});
  }

  /// The resolver as a [StreamCredentialRefresher] for [current]'s stream,
  /// else null. A local file needs no credentials.
  StreamCredentialRefresher? _credentialRefresherFor(
    StreamResolutionResult? current,
  ) {
    final resolver = _resolver;
    if (current == null || current.isLocalMedia || _isOfflinePlayback) {
      return null;
    }
    if (resolver is! StreamCredentialRefresher) return null;
    return resolver as StreamCredentialRefresher;
  }

  /// Whether every request of [resolution]'s stream carries its
  /// credentials: an HLS playlist is fetched segment by segment, while a
  /// file is read through one long request that only a seek or a dropped
  /// connection replaces.
  static bool _requestsCredentialsThroughout(
    StreamResolutionResult resolution,
  ) {
    final container = resolution.container?.toLowerCase() ?? '';
    if (container.contains('hls') || container.contains('m3u8')) return true;
    final path = Uri.tryParse(resolution.streamUrl)?.path.toLowerCase() ?? '';
    return path.endsWith('.m3u8');
  }

  /// Hands the player the account's current credentials once they differ
  /// from the ones its stream carries (see [StreamCredentialRefresher]).
  /// Runs on every progress tick, and with [refresh] when the server has
  /// just refused them. Returns whether the player took new ones in place.
  ///
  /// A player that can't change an open stream gets them at its next
  /// reopen. A stream that requests them throughout (HLS) is reopened now,
  /// at the position: it would fail at the next segment otherwise.
  Future<bool> _refreshStreamCredentials({bool refresh = false}) async {
    final running = _credentialsCheck;
    if (running != null) {
      // A routine check only repeats the one running. A refusal can't wait
      // for the next tick: it renews once that one is done.
      if (!refresh) return false;
      await running;
      return _refreshStreamCredentials(refresh: true);
    }
    final check = _checkStreamCredentials(refresh: refresh);
    _credentialsCheck = check;
    try {
      return await check;
    } finally {
      if (identical(_credentialsCheck, check)) _credentialsCheck = null;
    }
  }

  Future<bool> _checkStreamCredentials({required bool refresh}) async {
    final resolution = _currentResolution;
    final backend = _backend;
    final refresher = _credentialRefresherFor(resolution);
    if (refresher == null || backend == null) return false;
    try {
      final credentials = await refresher.currentCredentials(
        resolution!,
        refresh: refresh,
      );
      if (credentials == null ||
          !identical(resolution, _currentResolution) ||
          !identical(backend, _backend)) {
        return false;
      }
      if (!identical(_credentialsResolution, resolution)) {
        _credentialsResolution = resolution;
        _credentialsInPlayer = StreamCredentials.of(resolution);
        _credentialsInPlayerExpiresAt = null;
        _credentialsAwaitingReopen = false;
      }
      if (credentials == _credentialsInPlayer) {
        // While a reopen is pending these are the renewed ones, which the
        // player hasn't taken yet.
        if (!_credentialsAwaitingReopen) {
          _credentialsInPlayerExpiresAt = credentials.expiresAt;
        }
        return false;
      }
      var applied = false;
      try {
        applied = await backend.updateStreamCredentials(credentials);
      } catch (_) {}
      if (!identical(resolution, _currentResolution)) return false;
      _credentialsInPlayer = credentials;
      _credentialsAwaitingReopen = !applied;
      if (applied) {
        _credentialsInPlayerExpiresAt = credentials.expiresAt;
        _diagnosticLogger?.call('Stream credentials renewed in the player');
        return true;
      }
      if (_requestsCredentialsThroughout(resolution) &&
          !_waitingForMedia &&
          !_reconnecting &&
          !_currentItemIsLive) {
        _reopenBeforeCredentialsLapse(resolution);
      } else {
        _diagnosticLogger?.call(
          'Stream credentials renewed, the player takes them at its next '
          'reopen',
        );
      }
      return false;
    } catch (error) {
      _diagnosticLogger?.call('Renewing the stream credentials failed: $error');
      return false;
    }
  }

  /// Reopens [resolution]'s stream for renewed credentials its player couldn't
  /// take in place. The ones it carries stay good until they lapse, so the
  /// reopen waits for the viewer's next seek (see [seekTo]) and only runs on
  /// its own shortly before then, or right away when that time isn't known.
  void _reopenBeforeCredentialsLapse(StreamResolutionResult resolution) {
    _credentialsReopenTimer?.cancel();
    _credentialsReopenTimer = null;
    final wait = _credentialsInPlayerExpiresAt
        ?.subtract(_credentialsReopenLead)
        .difference(clock());
    if (wait == null || wait <= Duration.zero) {
      _diagnosticLogger?.call(
        'Stream credentials renewed, reopening the stream to carry them',
      );
      unawaited(_reopenForCredentials());
      return;
    }
    _diagnosticLogger?.call(
      'Stream credentials renewed, reopening the stream at the next seek or '
      'in ${wait.inSeconds}s',
    );
    _credentialsReopenTimer = Timer(wait, () {
      _credentialsReopenTimer = null;
      if (!identical(resolution, _currentResolution) ||
          _waitingForMedia ||
          _reconnecting) {
        return;
      }
      unawaited(_reopenForCredentials());
    });
  }

  /// Reopens the stream at [at] (else where it plays), so the new one opens
  /// with the account's current credentials. A resolver that can replan
  /// keeps the session: an unchanged track change is how Silo reissues a
  /// stream.
  Future<void> _reopenForCredentials({Duration? at}) async {
    if (_credentialsReopenRunning) return;
    _credentialsReopenRunning = true;
    final intent = _viewerIntentGeneration;
    var failed = false;
    // A reopen that fails is a lost connection, so the reconnect budget
    // decides whether the viewer sees a failure, not this one attempt.
    final hold = _holdFailedBringup();
    try {
      // The viewer's intent, not the player's: a stream reopened while it
      // buffers would otherwise come back paused.
      await _reResolveAtCurrentPosition(
        reason: 'credential-renewal',
        replanReason: ReplanReason.trackChange,
        atPosition: at,
        allowStartupRecovery: false,
        autoPlay: !_viewerPaused,
      );
    } catch (error) {
      failed = true;
      _diagnosticLogger?.call(
        'Reopening the stream for its credentials failed: $error',
      );
    } finally {
      _releaseFailedBringup(hold);
      _credentialsReopenRunning = false;
    }
    final seek = _seekAfterCredentialsReopen;
    _seekAfterCredentialsReopen = null;
    if (intent != _viewerIntentGeneration) return;
    if (failed) {
      if (_canReconnect(_currentResolution ?? _lastPlaybackResolution)) {
        _beginReconnect('credential-renewal');
      }
      return;
    }
    if (seek != null) await seekTo(seek);
  }

  /// Whether a stream that lost its connection is reconnected rather than
  /// failed: a server stream that isn't live. A live channel has its own
  /// recovery, and a local file has no connection to lose.
  bool _canReconnect(StreamResolutionResult? resolution) =>
      resolution != null &&
      !resolution.isLocalMedia &&
      !_isOfflinePlayback &&
      !_currentItemIsLive;

  /// Whether the last open failed on a lost connection, not on a stream the
  /// player can't play.
  bool get _failedOnConnection =>
      _bringupState.phase == PlaybackBringupPhase.failed &&
      const {
        'backgroundReload',
        'network',
        'source_refused',
        'playback_stalled',
      }.contains(_lastPlayerErrorKind);

  void _setReconnecting(bool value) {
    if (_reconnecting == value) return;
    _reconnecting = value;
    _reconnectingController.add(value);
  }

  /// Starts reconnecting the stream, or schedules its next attempt when it
  /// already is (see [_reconnectBudget]).
  void _beginReconnect(String trigger) {
    _reconnectProvenTimer?.cancel();
    _reconnectProvenTimer = null;
    if (_reconnectStartedAt == null) {
      _reconnectStartedAt = clock();
      _reconnectAttempts = 0;
      _diagnosticLogger?.call('Connection lost ($trigger), reconnecting');
    }
    _setReconnecting(true);
    if (_reconnectInFlight || (_reconnectRetry?.isActive ?? false)) return;
    _scheduleReconnect(trigger);
  }

  Duration _reconnectDelayBefore(int attempt) {
    var delay = _reconnectFirstDelay;
    for (var i = 1; i < attempt && delay < _reconnectMaxDelay; i++) {
      delay *= 2;
    }
    return delay > _reconnectMaxDelay ? _reconnectMaxDelay : delay;
  }

  void _scheduleReconnect(String trigger) {
    final startedAt = _reconnectStartedAt;
    if (startedAt == null) return;
    final intent = _viewerIntentGeneration;
    final item = queueService.currentItem;
    final generation = _reconnectGeneration;
    final attempt = _reconnectAttempts + 1;
    final delay = _reconnectDelayBefore(attempt);
    if (clock().add(delay).difference(startedAt) > _reconnectBudget) {
      unawaited(_giveUpReconnect(intent, attempt - 1));
      return;
    }
    _reconnectRetry?.cancel();
    _reconnectRetry = Timer(delay, () {
      _reconnectRetry = null;
      unawaited(_runReconnect(trigger, attempt, intent, item, generation));
    });
  }

  Future<void> _runReconnect(
    String trigger,
    int attempt,
    int intent,
    dynamic item,
    int generation,
  ) async {
    // A newer reconnect owns the state now; this retry is not its to end.
    if (generation != _reconnectGeneration) return;
    if (intent != _viewerIntentGeneration ||
        !identical(item, queueService.currentItem) ||
        !_reconnecting) {
      _endReconnect();
      return;
    }
    _reconnectAttempts = attempt;
    _reconnectInFlightGeneration = generation;
    var failed = false;
    _diagnosticLogger?.call('Reconnecting after $trigger, attempt $attempt');
    // A failed attempt can emit a failed bringup state on its way out; the
    // budget, not one attempt, decides whether the viewer sees a failure.
    final hold = _holdFailedBringup();
    try {
      // An unchanged track change, not a failure: the route was fine, and a
      // failure replan would rule it out.
      await _reResolveAtCurrentPosition(
        isErrorRecovery: true,
        replanReason: ReplanReason.trackChange,
        reason: 'connection-lost',
        allowStartupRecovery: false,
        autoPlay: !_viewerPaused,
        shouldProceed: () =>
            generation == _reconnectGeneration &&
            identical(item, queueService.currentItem),
        autoPlayIntent: () => !_viewerPaused,
      );
    } catch (error) {
      failed = true;
      _diagnosticLogger?.call('Reconnect attempt $attempt failed: $error');
    } finally {
      _releaseFailedBringup(hold);
      if (_reconnectInFlightGeneration == generation) {
        _reconnectInFlightGeneration = null;
      }
    }
    if (failed &&
        generation == _reconnectGeneration &&
        _reconnecting &&
        intent == _viewerIntentGeneration) {
      _scheduleReconnect('retry-after-failure');
    }
  }

  /// The stream opened again. The reconnecting label goes, and the budget
  /// comes back once it has kept playing for [_reconnectProvenAfter].
  void _reconnectSucceeded() {
    if (_reconnectStartedAt == null) return;
    _setReconnecting(false);
    _armReconnectProven();
  }

  /// Gives the reconnect budget back after [_reconnectProvenAfter] of
  /// playback. Armed only while the stream actually plays, so a reopened
  /// stream the viewer left paused proves nothing; playback starting arms it
  /// again (see [_onProgressStreamsUpdated]).
  void _armReconnectProven() {
    if (_reconnectStartedAt == null || _reconnecting) return;
    if (_reconnectProvenTimer?.isActive ?? false) return;
    if (!_isActuallyPlaying) return;
    final generation = _reconnectGeneration;
    _reconnectProvenTimer = Timer(_reconnectProvenAfter, () {
      _reconnectProvenTimer = null;
      if (generation != _reconnectGeneration || _reconnecting) return;
      if (!_isActuallyPlaying) return;
      _reconnectStartedAt = null;
      _reconnectAttempts = 0;
    });
  }

  void _endReconnect() {
    _reconnectGeneration++;
    _reconnectRetry?.cancel();
    _reconnectRetry = null;
    _reconnectProvenTimer?.cancel();
    _reconnectProvenTimer = null;
    _reconnectStartedAt = null;
    _reconnectAttempts = 0;
    _setReconnecting(false);
  }

  Future<void> _giveUpReconnect(int intent, int attempts) async {
    _endReconnect();
    if (intent != _viewerIntentGeneration) return;
    _diagnosticLogger?.call(
      'Reconnect budget spent after $attempts attempts, giving up',
    );
    await _giveUpOnStalledStream(live: false, intent: intent);
  }

  void _onBackendErrorEvent(Map<String, dynamic> event) {
    unawaited(_handleBackendErrorEvent(event));
  }

  Future<void> _handleBackendErrorEvent(Map<String, dynamic> event) async {
    if (event['event'] == 'subtitleError') {
      // Log subtitle failures without interrupting the video.
      _diagnosticLogger?.call(event['message']?.toString() ?? 'Subtitle error');
      return;
    }
    final decoderFailureEventId = event['decoderFailureEventId']?.toString();
    if (event['event'] == 'error' &&
        decoderFailureEventId != null &&
        decoderFailureEventId == _suppressedDecoderFailureEventId) {
      _suppressedDecoderFailureEventId = null;
      return;
    }
    final queueItem = queueService.currentItem;
    if (_isPreroll(queueItem)) {
      _suppressNextGenericBackendError = true;
      try {
        await _backend!.stop();
      } catch (_) {}
      await next();
      return;
    }

    // The old player is being stopped for a track-switch restart; its dying
    // error events are noise (the new stream's own failures still surface).
    if (_teardownForReResolve &&
        (_reResolveStoppingOldPlayer ||
            !(event['event'] == 'playerError' &&
                event['kind'] == 'video_decoder_failure'))) {
      return;
    }

    // A player can keep talking after a stop, and by then the resolutions
    // are gone, so a failed bring-up would put a warning in the log and a
    // snackbar on a screen that is already leaving. Nothing legitimate is
    // lost: the backend is only asked to play once _currentResolution is
    // set, and a resolve failure is reported by _playCurrentItem itself.
    if (!_isOfflinePlayback &&
        _currentResolution == null &&
        _lastPlaybackResolution == null) {
      final message = event['message']?.toString();
      _diagnosticLogger?.call(
        'Dropped a late ${event['event']} from '
        '${_traceBackendName(_backend)} with no active session'
        '${message == null || message.isEmpty ? '' : ': $message'}',
      );
      return;
    }

    final eventType = event['event']?.toString();
    final kind = event['kind']?.toString();
    final recoverable = event['recoverable'] == true;
    final resolution = _currentResolution ?? _lastPlaybackResolution;

    // The server refused the stream's credentials, and the player holds the
    // stream open a moment for new ones. Renewing them now heals it in
    // place; if they don't arrive it fails, and that is a lost connection.
    if (eventType == 'credentialsRefused') {
      _diagnosticLogger?.call(
        'The server refused the stream\'s credentials '
        '(HTTP ${event['status'] ?? '?'}), renewing them',
      );
      await _refreshStreamCredentials(refresh: true);
      return;
    }

    // A reconnect is reopening the stream, so whatever the player reports
    // meanwhile is its to handle: a failed attempt schedules the next one,
    // and the budget decides when to give up.
    if (_reconnecting &&
        _canReconnect(resolution) &&
        (eventType == 'error' || eventType == 'playerError')) {
      if (!_reconnectInFlight) _beginReconnect('$eventType ${kind ?? ''}'.trim());
      return;
    }

    void emitFailedBringupState(String fallbackMessage) {
      _openFailed = true;
      final message = event['message']?.toString().trim();
      _setBringupState(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.failed,
          sessionToken: _playbackSessionToken,
          itemId: queueItem == null ? null : _traceItemId(queueItem),
          backend: _traceBackendName(_backend),
          playMethod: resolution?.playMethod.name,
          error: message != null && message.isNotEmpty
              ? message
              : fallbackMessage,
        ),
      );
    }

    // A transcoded stream that errors right after a user track switch gets
    // one silent re-resolve: the old encoder teardown can transiently break
    // the fresh manifest (shared hw-encoder slots, temp segment reaping).
    // The consumed flag is reset only by the next user-initiated re-resolve,
    // so this can never loop.
    bool canRetryTranscodeSwitch() =>
        resolution != null &&
        resolution.playMethod == StreamPlayMethod.transcode &&
        !_isOfflinePlayback &&
        !_waitingForMedia &&
        !_transcodeSwitchRecoveryConsumed &&
        _lastTrackSwitchReResolveAt != null &&
        DateTime.now().difference(_lastTrackSwitchReResolveAt!) <
            const Duration(seconds: 20);

    Future<void> retryTranscodeSwitch() async {
      _transcodeSwitchRecoveryConsumed = true;
      _suppressNextGenericBackendError = true;
      try {
        await _reResolveAtCurrentPosition(
          isErrorRecovery: true,
          reason: 'transcode-switch-retry',
        );
      } catch (_) {
        // A recovery that dies quietly leaves the bring-up phase parked at
        // resolving and the player screen spinning with no way out.
        emitFailedBringupState('Playback failed.');
      }
    }

    if (eventType == 'error') {
      if (_suppressNextGenericBackendError) {
        _suppressNextGenericBackendError = false;
        return;
      }

      if (canRetryTranscodeSwitch()) {
        await retryTranscodeSwitch();
        return;
      }

      // A live stream that trips over one bad response is not a dead channel.
      // Direct-played live has no playlist to starve, so this -- not the
      // end-of-stream path -- is how most of its failures arrive: an HTTP
      // error mid-stream. Re-preparing in place is exactly what the player
      // does to retry a source, so it gets the same bounded budget as any
      // other live recovery rather than going straight to a dead channel.
      // Not _suppressNextGenericBackendError: that swallows the NEXT error,
      // which on a flaky feed is the next real one, and the budget would never
      // be spent. A re-resolve's own dying-player noise is already dropped by
      // the _teardownForReResolve guard above.
      if (_currentItemIsLive && !_isOfflinePlayback) {
        // Asking the provider again can't change a refusal or a reply that
        // isn't a stream; the recovery ladder would only keep the viewer on
        // a spinner for a minute before saying so.
        if (_isPermanentLiveSourceError(event)) {
          _diagnosticLogger?.call(
            'Live recovery: source-error the provider will repeat '
            '(${event['errorCodeName']}), giving the channel up',
          );
          await _giveUpOnStalledStream(
            live: true,
            intent: _viewerIntentGeneration,
          );
          return;
        }
        await _recoverStalledStream(trigger: 'source-error');
        return;
      }

      // A stream whose credentials expire may have failed because they did:
      // engines that don't say why (mpv) report a refused request as a
      // plain error. Reopening it carries the account's current ones.
      final namedFault =
          _lastPlayerErrorKind != null &&
          _lastPlayerErrorKind != 'network' &&
          _lastPlayerErrorKind != 'source_refused';
      if (!_waitingForMedia &&
          !namedFault &&
          _canReconnect(resolution) &&
          _credentialRefresherFor(resolution) != null) {
        _beginReconnect('error');
        return;
      }

      emitFailedBringupState('Playback failed.');
      return;
    }

    if (eventType != 'playerError') {
      return;
    }
    _lastPlayerErrorKind = kind;

    // A lost connection, lapsed credentials or a stream gone after a suspend:
    // reopen it where it was. Errors before the first play go to startup.
    if ((kind == 'network' ||
            kind == 'source_refused' ||
            kind == 'backgroundReload') &&
        !_waitingForMedia &&
        _canReconnect(resolution)) {
      // The generic error that follows is absorbed by the reconnect.
      _beginReconnect(kind!);
      return;
    }

    if (!recoverable) {
      if (canRetryTranscodeSwitch()) {
        await retryTranscodeSwitch();
        return;
      }
      _suppressNextGenericBackendError = true;
      emitFailedBringupState('Playback failed.');
      return;
    }

    // Every recovery below re-resolves against the server, and none of that
    // preserves a local file: re-resolving with direct play disabled skips
    // the downloaded copy and streams instead, or hangs when the server is
    // unreachable. An error on local media is a real failure the user should
    // see. Media3's in-player audio offload retry is the one recovery that
    // stays on the file, so it is left to run.
    if (resolution != null &&
        resolution.isLocalMedia &&
        kind != 'video_decoder_failure' &&
        event['audioOffloadRetryTriggered'] != true) {
      _suppressNextGenericBackendError = true;
      emitFailedBringupState('Playback failed.');
      return;
    }

    // Deliberately not gated on _waitingForMedia. A container the player can't
    // parse fails before it ever reaches a ready state, so that gate left the
    // sources this recovery exists for sitting on a spinner. The re-resolve
    // takes the next session token, and the startup still running behind it
    // compares tokens and hands off to _cleanupPreemptedSession.
    bool canReResolve() =>
        resolution != null &&
        resolution.playMethod != StreamPlayMethod.transcode &&
        (!_directRoutesRefused || _replannerFor(resolution) != null) &&
        !_isOfflinePlayback &&
        !_streamRecoveryInFlight;

    Future<void> recoverViaTranscode({
      String? reason,
      bool Function()? shouldProceed,
      bool Function()? autoPlayIntent,
      bool forceTranscode = true,
      bool disableDirectPlay = false,
      bool allowStartupRecovery = true,
    }) async {
      _streamRecoveryInFlight = true;
      // The stop below lets a startup still inside play() return, and the
      // next token is only taken after that stop. Retire the startup here or
      // it finishes as a normal start and reports a start for a session whose
      // stop already went out.
      ++_playbackSessionToken;
      // The re-resolve marks the session too, but it can wait behind another
      // one while that startup returns.
      if (resolution != null && _replannerFor(resolution) != null) {
        _replannedResolutions[resolution] = true;
      }
      try {
        await _reResolveAtCurrentPosition(
          forceTranscode: forceTranscode,
          disableDirectPlay: disableDirectPlay,
          isErrorRecovery: true,
          reason: reason ?? '${kind?.replaceAll('_', '-')}-recovery',
          shouldProceed: shouldProceed,
          autoPlayIntent: autoPlayIntent,
          allowStartupRecovery: allowStartupRecovery,
        );
      } catch (_) {
        if (shouldProceed == null || shouldProceed()) {
          emitFailedBringupState('Playback failed.');
        }
      } finally {
        _streamRecoveryInFlight = false;
      }
    }

    if (kind == 'video_decoder_failure') {
      // The ordinary recovery latch is reset during _playCurrentItem, so keep
      // the paired event ID separately. A backend that emits only the typed
      // event needs no generic-error suppression.
      _suppressedDecoderFailureEventId =
          event['decoderFailureEventId']?.toString();
      if (_currentItemIsLive) {
        _abandonLiveRecovery('typed video decoder failure is terminal');
      }
      final canForceTranscode =
          queueItem != null &&
          resolution != null &&
          (resolution.playMethod == StreamPlayMethod.directPlay ||
              resolution.playMethod == StreamPlayMethod.directStream) &&
          !_isOfflinePlayback &&
          !resolution.isLocalMedia &&
          !_streamRecoveryInFlight &&
          !identical(queueItem, _videoDecoderRecoveryAttemptedQueueItem);
      if (!canForceTranscode) {
        await _stopForVideoDecoderFailure(
          event['message']?.toString() ?? 'Playback failed.',
        );
        return;
      }

      // A typed startup failure supersedes any paced live recovery already
      // waiting or resuming. Its generation guard also prevents an in-flight
      // generic recovery from re-resolving after this forced fallback.
      // Unlike the ladder's final step, direct play also goes straight to a
      // transcode: a remux keeps the codec the device just failed to decode.
      _videoDecoderRecoveryAttemptedQueueItem = queueItem;
      _vetoSourceVideoCodec(resolution);
      final recoveryIntent = _viewerIntentGeneration;
      await recoverViaTranscode(
        reason: 'video-decoder-recovery',
        shouldProceed: () => recoveryIntent == _viewerIntentGeneration,
        autoPlayIntent: () => !_viewerPaused,
        forceTranscode: true,
        disableDirectPlay: true,
        allowStartupRecovery: false,
      );
      return;
    }

    // A live source dropped or was reset upstream: re-resolve the stream at
    // the current position rather than forcing a transcode. The server hands
    // back a fresh session and the player rejoins at the edge. Re-opening the
    // source in place cannot help here, so this skips the cheap tier, but it
    // shares the recovery budget: a channel that is simply gone used to
    // re-tune the tuner for as long as the screen stayed open.
    if (kind == 'live_source_reset') {
      if (resolution == null || _isOfflinePlayback || _waitingForMedia) {
        return;
      }
      _suppressNextGenericBackendError = true;
      await _recoverStalledStream(
        trigger: 'live_source_reset',
        cheapResumeFirst: false,
      );
      return;
    }

    // Container/source error (e.g. brand-less MP4 that no extractor could
    // read) or a video codec or profile the engine can't play (e.g. a DV
    // profile it can't route). Only suppress the trailing generic error event
    // and recover when we can actually re-resolve, otherwise let the failure
    // surface.
    if (kind == 'unsupported_container' || kind == 'unsupported_video') {
      if (!canReResolve()) {
        if (kind == 'unsupported_video' && !_streamRecoveryInFlight) {
          await _stopForUnsupportedVideo();
        }
        return;
      }
      _suppressNextGenericBackendError = true;
      // A transcode can still copy the video, so the codec has to go too.
      if (kind == 'unsupported_video') _vetoSourceVideoCodec(resolution!);
      await recoverViaTranscode();
      return;
    }

    if (kind != 'unsupported_audio') {
      return;
    }

    _suppressNextGenericBackendError = true;

    if (event['audioOffloadRetryTriggered'] == true) {
      return;
    }

    // The device just proved it can't play this audio codec, so a retry has
    // to stop offering it or the server copies the same track into the next
    // stream and the failure repeats.
    final vetoAdded = resolution != null && _vetoSelectedAudioCodec(resolution);

    if (canReResolve()) {
      await recoverViaTranscode();
      return;
    }

    // Already transcoding. The failing codec got there because the profile
    // still allowed it, so a fresh veto makes one more resolve meaningful.
    if (vetoAdded &&
        resolution.playMethod == StreamPlayMethod.transcode &&
        !_isOfflinePlayback &&
        !_waitingForMedia &&
        !_streamRecoveryInFlight) {
      await recoverViaTranscode();
      return;
    }

    // Nothing is left to try, so the plain error that follows has to show.
    _suppressNextGenericBackendError = false;
  }

  // A preview names its exact successor. A video repeat without a preview
  // owns only the outgoing occurrence and mode. Both yield to a later seek
  // or pause, even while the backend is stopping. The source generation is
  // checked separately because starting the advance changes it.
  bool Function()? _completionGuard({Object? expectedSuccessor}) {
    final mode = queueService.repeatMode;
    if (expectedSuccessor == null &&
        (mode == RepeatMode.none ||
            _isAudioLikeItem(queueService.currentItem))) {
      return null;
    }
    final origin = queueService.currentOccurrenceIdentity;
    final seek = _seekCount;
    final pause = _pauseCommandRevision;
    return () {
      if (seek != _seekCount ||
          pause != _pauseCommandRevision ||
          origin == null ||
          !identical(origin, queueService.currentOccurrenceIdentity)) {
        return false;
      }
      if (expectedSuccessor == null) return queueService.repeatMode == mode;
      return queueService.repeatMode != RepeatMode.repeatOne &&
          identical(
            expectedSuccessor,
            queueService.occurrenceIdentityAt(queueService.currentIndex + 1),
          );
    };
  }

  // Manual Next Up and Skip Credits must honor a later Pause too. Only an
  // unattended episode transition can count toward Still Watching.
  ({int? episodeSource, int pause})? _queueStartIntent({
    required bool unattended,
  }) {
    final item = queueService.currentItem;
    final episode = _isStillWatchingEpisode(item);
    if (!episode &&
        ((unattended && queueService.repeatMode == RepeatMode.none) ||
            _isAudioLikeItem(item))) {
      return null;
    }
    return (
      episodeSource: unattended && episode ? _viewerIntentGeneration : null,
      pause: _pauseCommandRevision,
    );
  }

  Future<void> _autoNext({required bool unattended}) async {
    final outgoingIntent = _viewerIntentGeneration;
    final current = _completionGuard();
    final held = _ownsHeldCompletion;
    final intercepted = await _maybeIntercept(TransportAction.next);
    if (outgoingIntent != _viewerIntentGeneration) return;
    if (held) {
      // Pause, seek or replacement can also arrive during interception.
      if (!_ownsHeldCompletion) return;
      if (!intercepted && _pausedByViewer) return;
      _heldAutoNextCompletion = null;
    }
    if (intercepted || current?.call() == false) return;
    _beginNewPlaybackSource('the queue advanced to another item');
    final intent = _viewerIntentGeneration;
    final queueStart = _queueStartIntent(unattended: unattended);
    _requestReplacement(_queuedNextItem);
    _forgetMediaSource();
    await _stopAndReportCurrent(skipQueueChange: true);
    if (intent != _viewerIntentGeneration) return;
    if (current?.call() == false) {
      if (!_endingByServer) _notifySessionEnded();
      return;
    }
    if (_isOfflinePlayback) {
      final hadNext = queueService.next();
      if (hadNext) {
        final item = queueService.currentItem as String?;
        if (item != null) {
          await _onOfflineAutoNext?.call(item);
        }
      } else {
        _notifySessionEnded();
      }
      return;
    }
    _resetBackendSelectionLock();
    final hadNext = queueService.next();
    if (hadNext) {
      await _playCurrentItem(queueStart: queueStart);
      return;
    }

    final advancedToNextSeason = await _tryAutoAdvanceToNextSeason(
      intent,
      queueStart: queueStart,
    );
    if (!advancedToNextSeason && intent == _viewerIntentGeneration) {
      _notifySessionEnded();
    }
  }

  Future<bool> _tryAutoAdvanceToNextSeason(
    int intent, {
    required ({int? episodeSource, int pause})? queueStart,
  }) async {
    final provider = _nextSeasonItemsProvider;
    if (provider == null) return false;
    if (_isOfflinePlayback) return false;
    if (queueService.repeatMode != RepeatMode.none) return false;

    final completedItem = queueService.currentItem;
    final completedIndex = queueService.currentIndex;
    final queueSnapshot = queueService.items;
    if (completedItem == null || completedIndex < 0 || queueSnapshot.isEmpty) {
      return false;
    }
    if (completedIndex != queueSnapshot.length - 1) return false;

    List<dynamic> nextSeasonItems;
    try {
      nextSeasonItems = await provider(
        completedItem,
        queueSnapshot,
        completedIndex,
      );
    } catch (_) {
      return false;
    }

    if (intent != _viewerIntentGeneration || nextSeasonItems.isEmpty) {
      return false;
    }

    queueService.addItems(nextSeasonItems);
    if (!queueService.next()) return false;
    await _playCurrentItem(queueStart: queueStart);
    return true;
  }

  void _preFetchNextSeasonIfNeeded() async {
    final provider = _nextSeasonItemsProvider;
    if (provider == null) return;
    if (_isOfflinePlayback) return;
    if (queueService.repeatMode != RepeatMode.none) return;

    final currentItem = queueService.currentItem;
    final currentIndex = queueService.currentIndex;
    final queueSnapshot = queueService.items;
    if (currentItem == null || currentIndex < 0 || queueSnapshot.isEmpty) {
      return;
    }
    if (currentIndex != queueSnapshot.length - 1) return;

    try {
      final nextSeasonItems = await provider(
        currentItem,
        queueSnapshot,
        currentIndex,
      );
      if (nextSeasonItems.isNotEmpty) {
        if (queueService.currentItem == currentItem &&
            queueService.currentIndex == currentIndex &&
            queueService.items.length == queueSnapshot.length) {
          queueService.addItems(nextSeasonItems);
        }
      }
    } catch (_) {}
  }


  Future<void> playItems(
    List<dynamic> items, {
    int startIndex = 0,
    Duration startPosition = Duration.zero,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    // True when the viewer picked [mediaSourceId] (Details), so the server
    // plays that version and no other.
    bool pinMediaSource = false,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    // False loads the item and leaves it paused at [startPosition]: a
    // SyncPlay handshake wants the player at the group's position without a
    // frame of playback until the group's own Unpause.
    bool autoPlay = true,
    // True for a switch made from inside the player, such as picking another
    // episode, so the audio and subtitle picks carry over the way they do onto
    // the next episode. The track arguments are ignored then.
    bool carryTrackSelections = false,
    // True when a coordinator (SyncPlay) replaces the queue on behalf of
    // [TransportAction.nextAsFinished], so the outgoing item closes as watched
    // without keeping a resume point.
    bool stopCurrentAsFinished = false,
  }) async {
    // A vetoed request never takes ownership from a source already opening.
    dynamic pendingItem;
    if (items.isNotEmpty) {
      pendingItem = items[startIndex.clamp(0, items.length - 1)];
    }

    final queueFilter = _queueContentFilter;
    if (queueFilter != null && pendingItem != null) {
      if (queueFilter(pendingItem)) {
        // Return before the bringup phase moves off `preparing`. A launcher
        // holding a player route reads that as "nothing started" and closes
        // it, which is exactly the refusal we want and costs no new UI.
        return;
      }
      final allowed = items.where((i) => !queueFilter(i)).toList();
      if (allowed.length != items.length) {
        startIndex = allowed.indexOf(pendingItem);
        items = allowed;
      }
    }

    _beginNewPlaybackSource('the viewer tuned somewhere else');
    final intent = _viewerIntentGeneration;
    _viewerPaused = !autoPlay;
    _clearPendingItemOverrides();
    _vetoedAudioCodecs.clear();
    if (!carryTrackSelections) {
      _lastItemId = null;
      _lastExplicitAudioLanguage = null;
      _lastExplicitAudioIndex = null;
      _lastExplicitAudioTitle = null;
      _lastExplicitSubtitleLanguage = null;
      _lastExplicitSubtitleEnabled = null;
    }
    _secondarySubtitleStreamIndex = null;
    _secondarySubtitleDelaySeconds = 0;
    _isAutoNexting = false;
    _isManualNexting = false;
    suppressAutoNext = false;
    if (pendingItem != null) _replacementRequests++;
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.stoppingPrevious,
        itemId: pendingItem == null ? null : _traceItemId(pendingItem),
        backend: _traceBackendName(_backend),
      ),
    );
    await _stopAndReportCurrent(
      finished: stopCurrentAsFinished,
      clearQueueOnJoin: true,
    );
    if (intent != _viewerIntentGeneration) return;
    _secondarySubtitleStreamIndex = null;
    _secondarySubtitleDelaySeconds = 0;
    _resetBackendSelectionLock();
    if (!carryTrackSelections) {
      _audioStreamIndex = audioStreamIndex;
      _subtitleStreamIndex = subtitleStreamIndex;
      _audioSelectionExplicit = audioSelectionExplicit;
      _subtitleSelectionExplicit = subtitleSelectionExplicit;
    }
    _mediaSourceId = mediaSourceId;
    _pinnedMediaSourceId =
        pinMediaSource && (mediaSourceId?.isNotEmpty ?? false)
            ? mediaSourceId
            : null;
    _forceTranscodeForQueue = !enableDirectPlay && !enableDirectStream;
    _directPlayAllowedForQueue = enableDirectPlay;
    _streamFromServerForQueue =
        pendingItem != null &&
        _traceItemId(pendingItem) == _streamFromServerItemId;
    _streamFromServerItemId = null;
    final adjuster = _startPositionAdjuster;
    if (adjuster != null && startPosition > Duration.zero && items.isNotEmpty) {
      final currentItem = items[startIndex.clamp(0, items.length - 1)];
      final adjusted = adjuster(currentItem, startPosition);
      startPosition = adjusted < Duration.zero ? Duration.zero : adjusted;
    }
    queueService.setQueue(items, startIndex: startIndex);

    final forceExternal = _forceExternalPlayerOnce;
    _forceExternalPlayerOnce = false;

    final externalDecider = _externalPlaybackDecider;
    if (forceExternal || (externalDecider != null && externalDecider(items))) {
      _deferredStartPosition = startPosition;
      _deferPlaybackToExternalPlayer = true;
      _setBringupState(const PlaybackBringupState.idle());
      return;
    }

    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    _videoDecoderRecoveryAttemptedQueueItem = null;
    // Play Now can wait for teardown. Honor a later local Pause without
    // changing audio, Live TV or a coordinator's startup handshake.
    final localVideo =
        !hasTransportInterceptor &&
        !_isAudioLikeItem(pendingItem) &&
        !_isLiveTvItem(pendingItem);
    await _playCurrentItem(
      startPosition: startPosition,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
      autoPlay: autoPlay,
      autoPlayIntent: localVideo ? () => !_viewerPaused : null,
    );
  }

  Future<void> startQueuedPlayback({
    Duration startPosition = Duration.zero,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool freshResolution = false,
    bool autoPlay = true,
  }) async {
    _viewerPaused = !autoPlay;
    _viewerPausedAt = autoPlay ? null : clock();
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    if (freshResolution) {
      // A background timeout has ended ownership of the old source. Do not
      // carry its selected source into the new PlaybackInfo request.
      _forgetMediaSource();
    }
    await _playCurrentItem(
      startPosition: startPosition,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
      autoPlay: autoPlay,
    );
  }

  bool _isPreroll(dynamic item) {
    if (item == null) return false;
    try {
      if (item is Map) {
        return item['__moonfinIsPreroll'] == true;
      }
      final dynamic dynItem = item;
      final rawData = dynItem.rawData;
      if (rawData is Map) {
        return rawData['__moonfinIsPreroll'] == true;
      }
    } catch (_) {}
    return false;
  }

  bool _isStillWatchingEpisode(dynamic item) {
    if (item == null || _isPreroll(item)) return false;
    try {
      final raw = item is Map ? item : item.rawData;
      return raw is Map && raw['Type'] == 'Episode';
    } catch (_) {
      return false;
    }
  }

  /// Whether a queue item is a live TV channel.
  bool _isLiveTvItem(dynamic item) => MediaStreamResolver.isLiveTvItem(item);

  /// Whether what is playing right now is a live stream. The server decides
  /// this, never the container or the URL: a channel can arrive as HLS, as a
  /// raw transport stream or as fragmented MP4, and only the resolution and
  /// the item say which of them is live. Two signals because a false negative
  /// is the one that kills playback, and `_lastPlaybackResolution` is the
  /// fallback because `_reResolveNow` clears the current resolution before it
  /// restarts.
  bool get _currentItemIsLive {
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    if (resolution?.liveStreamId != null) return true;
    return _isLiveTvItem(queueService.currentItem ?? _lastPlaybackItem);
  }

  Future<void> _playCurrentItem({
    Duration startPosition = Duration.zero,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
    bool allowStartupRecovery = true,
    bool autoPlay = true,
    bool Function()? autoPlayIntent,
    bool withholdExternalPgs = false,
    // A stream of this item whose session the resolver can move to the new
    // one instead of starting another (see [StreamReplanner]), and why.
    StreamResolutionResult? replanFrom,
    ReplanReason replanReason = ReplanReason.trackChange,
    // This reopens the item that was playing (a re-resolve, or a startup
    // fallback), rather than starting one. Said outright: a queue change
    // made while a re-resolve is still running would otherwise read that
    // re-resolve's teardown as its own.
    bool reopening = false,
    ({int? episodeSource, int pause})? queueStart,
  }) async {
    // A prompt may have paused the outgoing episode. Start its confirmed
    // successor normally, but reconcile any later Pause or Play through ready.
    if (queueStart != null) {
      autoPlayIntent ??= () =>
          queueStart.pause == _pauseCommandRevision || !_viewerPaused;
    }
    _lastStartPosition = startPosition;
    _lastStartAutoPlay = autoPlay;
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    // A channel started afresh -- a tune, or Retry on the card a spent budget
    // raised -- gets the whole budget back. A re-resolve reaches here too, and
    // that one is an attempt being spent, so it must not clear the count.
    // A reconnect belongs to the item it was reopening too: a queue change
    // (next, previous, auto-advance) ends it, or the new item's errors would
    // be taken for the old one's and its budget would carry over.
    if (!reopening) {
      _itemEpoch++;
      _resetLiveRecoveryBudget();
      _endReconnect();
      if (!_endingByServer) _endedByServerItem = null;
    }

    if (_forceTranscodeForQueue) {
      enableDirectPlay = false;
      enableDirectStream = false;
      enableTranscoding = true;
    }
    enableDirectPlay = enableDirectPlay && _directPlayAllowedForQueue;

    final item = queueService.currentItem;
    if (item == null || _backend == null) {
      _setBringupState(const PlaybackBringupState.idle());
      return;
    }
    // Its session was ended on purpose; the stop under way closes it.
    if ((reopening || _endingByServer) && identical(item, _endedByServerItem)) {
      return;
    }

    // The backstop for everything the queue filter couldn't answer without a
    // lookup. Prerolls carry no rating of their own and are skipped.
    final refusal = _playContentRefusal;
    // The lookup can take a while, and a stop or another start made during
    // it (each takes the next session token) supersedes this one: a reopen
    // must not bring back a stream the app has since stopped, for the
    // background or for the next item.
    final tokenBeforeRefusal = _playbackSessionToken;
    if (refusal != null && !_isPreroll(item) && await refusal(item)) {
      suppressAutoNext = true;
      queueService.clear();
      state.reset();
      // Closes a player that's already open, rather than leaving it frozen on
      // the last frame.
      _notifySessionEnded();
      return;
    }
    if (_playbackSessionToken != tokenBeforeRefusal) {
      _diagnosticLogger?.call(
        'Superseded while checking whether the item may play, not opening it',
      );
      return;
    }

    final lockedBackend = _sessionLockedBackend;
    if (_backendSelectionLockedForSession &&
        lockedBackend != null &&
        !identical(_backend, lockedBackend)) {
      setBackend(lockedBackend, disposePrevious: false);
    }

    // Seed with where this session means to resume from, the way the offline
    // path does. If the backend never starts, every position source stays at
    // zero and the stop report tells the server the item was left at the very
    // beginning, wiping the resume point the user was about to return to.
    // The shown position is seeded too: an auto-advance keeps the queue, so
    // nothing resets it, and the stop report takes the furthest of the two.
    _lastKnownPosition = startPosition;
    state.setPosition(startPosition);
    // A reopen goes on with what the first start had left to report.
    if (!reopening) {
      _resumePointUntilPlaying = startPosition > Duration.zero
          ? null
          : _resumePointOf(item);
    }
    final sessionToken = ++_playbackSessionToken;
    final itemId = _traceItemId(item);
    final changedItem = _lastItemId != null && _lastItemId != itemId;
    if (changedItem) {
      _secondarySubtitleStreamIndex = null;
      _secondarySubtitleDelaySeconds = 0;
    }
    final appliedOverrides = _applyPendingItemOverridesIfNeeded(itemId);
    if (!appliedOverrides && changedItem) {
      _translateTrackSelectionsForNewItem(item);
    }
    _lastItemId = itemId;
    _lastPlayedItem = item;
    _preFetchNextSeasonIfNeeded();

    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.resolving,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
      ),
    );
    _externalSubsLoaded = null;

    await _resetSubtitleRendererMode();
    if (sessionToken != _playbackSessionToken) return;

    if (_resolverConfigurator != null) {
      await _resolverConfigurator!(item);
      if (sessionToken != _playbackSessionToken) return;
    }

    if (_resolver == null) {
      throw StateError('No MediaStreamResolver configured');
    }

    final startTicks = startPosition > Duration.zero
        ? startPosition.inMicroseconds * 10
        : null;

    final forceTranscode = !enableDirectPlay && !enableDirectStream;
    final profile = _backend!.getDeviceProfile(
      useProgressiveTranscode: forceTranscode,
    );
    stripVetoedAudioCodecs(profile, _vetoedAudioCodecs);
    stripVetoedVideoCodecs(profile, _vetoedVideoCodecs);
    if (withholdExternalPgs) {
      withholdExternalPgsSubtitles(profile);
    }
    if (deinterlaceLiveTvOnServer && _isLiveTvItem(item)) {
      profile['CodecProfiles'] = [
        ...?profile['CodecProfiles'] as List?,
        ...deinterlaceCodecProfiles(),
      ];
    }
    if (_maxBitrateOverrideMbps != null) {
      profile['MaxStreamingBitrate'] = _maxBitrateOverrideMbps! * 1000000;
    }
    var maxBitrate = profile['MaxStreamingBitrate'] as int?;
    final autoBitrate = maxBitrate == null && autoBitrateProvider != null;
    int? measuredBitrate;
    if (autoBitrate) {
      // Only a stream that has to transcode, or a live one that can't be asked
      // for again, waits on a measurement here. Anything else starts on the
      // saved one and measures only if the server answers with a transcode.
      final int? startingBitrate;
      if (!enableDirectPlay || _isLiveTvItem(item)) {
        startingBitrate = measuredBitrate = await autoBitrateProvider!();
      } else {
        startingBitrate = await savedAutoBitrateProvider?.call();
      }
      if (sessionToken != _playbackSessionToken) return;
      if (startingBitrate != null && startingBitrate > 0) {
        maxBitrate = _autoBitrateCap(
          startingBitrate,
          _sourceBitrate(item),
          enableDirectPlay,
        );
        profile['MaxStreamingBitrate'] = maxBitrate;
      }
    }

    // The stream a replan moves from: the one asked for, then each one a
    // replan here returns, since the server's session now plays that.
    var replanBase = replanFrom;
    Future<StreamResolutionResult> resolve(
      int? cap, {
      bool originalFile = false,
    }) async {
      final base = replanBase;
      final replanner = _replannerFor(base);
      if (base != null && replanner != null) {
        final intent = _viewerIntentGeneration;
        try {
          final replanned = await replanner.replan(
            item,
            base,
            ReplanRequest(
              reason: replanReason,
              position: startPosition,
              deviceProfile: profile,
              maxStreamingBitrate: cap,
              audioStreamIndex: _audioStreamIndex,
              subtitleStreamIndex: _subtitleStreamIndex,
              mediaSourceId: _mediaSourceId,
              enableDirectPlay: enableDirectPlay,
              enableDirectStream: enableDirectStream && !originalFile,
              enableTranscoding: enableTranscoding && !originalFile,
            ),
          );
          replanBase = replanned;
          return replanned;
        } on PlaybackRefusedException catch (refusal) {
          // The server answered, and its answer is no: starting again
          // wouldn't change it. A session it ended on purpose stops here and
          // now, before the caller can retry or start a new one.
          final ended = _endedByServer(refusal);
          // A recovery that started meanwhile replans this same session, so
          // it stops too, unless the viewer has moved on (Next, Stop).
          if (ended != null &&
              (sessionToken == _playbackSessionToken ||
                  (_ownsPlaySession(base) &&
                      intent == _viewerIntentGeneration &&
                      identical(item, queueService.currentItem)))) {
            unawaited(_stopEndedByServer(ended.message));
          }
          rethrow;
        } catch (error) {
          // A retired replan must not open its old source again after a tune.
          if (sessionToken != _playbackSessionToken) rethrow;
          // The session can't move, so it ends here like any re-resolved
          // one, and a new one starts below.
          _diagnosticLogger?.call(
            'Replan refused ($replanReason): $error; resolving afresh',
          );
          replanBase = null;
          unawaited(
            _service
                ?.onPlaybackStop(
                  item,
                  base,
                  _positionToReport(startPosition, base),
                )
                .catchError((_) {}),
          );
        }
      }
      try {
        return await _resolver!.resolve(
          item,
          deviceProfile: profile,
          maxStreamingBitrate: cap,
          audioStreamIndex: _audioStreamIndex,
          subtitleStreamIndex: _subtitleStreamIndex,
          startTimeTicks: startTicks,
          mediaSourceId: _mediaSourceId,
          pinMediaSource: _mediaSourcePinned,
          enableDirectPlay: enableDirectPlay,
          enableDirectStream: enableDirectStream && !originalFile,
          enableTranscoding: enableTranscoding && !originalFile,
        );
      } catch (e) {
        // A server can turn a play down outright, and its reason is all the
        // player has to show before it closes. Other errors carry text meant
        // for a log, not a viewer.
        if (sessionToken == _playbackSessionToken) {
          _setBringupState(
            PlaybackBringupState(
              phase: PlaybackBringupPhase.failed,
              sessionToken: sessionToken,
              itemId: itemId,
              backend: _traceBackendName(_backend),
              error: e is StateError ? e.message : 'Playback failed.',
            ),
          );
          // A subtitle burned into a transcode needs the video re-encoded, and
          // a server that won't do that turns the whole stream down. With its
          // reason on screen, the video starts without subtitles.
          if (e is StateError &&
              enableDirectStream &&
              (_subtitleStreamIndex ?? -1) >= 0) {
            _subtitleStreamIndex = -1;
            _subtitleSelectionExplicit = true;
            return resolve(cap, originalFile: originalFile);
          }
        }
        rethrow;
      }
    }

    // A later ask hears an end the same way, and ends just as quietly.
    Future<StreamResolutionResult?> resolveAgain(
      int? cap, {
      bool originalFile = false,
    }) async {
      try {
        return await resolve(cap, originalFile: originalFile);
      } on PlaybackRefusedException catch (refusal) {
        if (_endedByServer(refusal) != null &&
            identical(item, _endedByServerItem)) {
          return null;
        }
        rethrow;
      }
    }

    StreamResolutionResult resolution;
    try {
      resolution = await resolve(maxBitrate);
    } on PlaybackRefusedException catch (refusal) {
      // A session the server ended on purpose is being stopped (see
      // resolve), and the player closes with its own message. Not a failure
      // for the caller (a seek, a track change, a reconnect) to report.
      if (_endedByServer(refusal) != null &&
          identical(item, _endedByServerItem)) {
        return;
      }
      // The server's own words, which the player shows.
      if (sessionToken == _playbackSessionToken) {
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.failed,
            sessionToken: sessionToken,
            itemId: itemId,
            backend: _traceBackendName(_backend),
            error: refusal.message,
          ),
        );
      }
      rethrow;
    }

    if (sessionToken != _playbackSessionToken) {
      _cleanupPreemptedSession(item, resolution, startPosition);
      return;
    }
    autoPlay = autoPlayIntent?.call() ?? autoPlay;

    // Unless the request names the source as well, the server judges the
    // audio by its own default track whatever track was asked for, and with
    // none asked for it can direct play without checking the audio at all.
    // So when a codec the profile holds back is involved either way, it is
    // asked again with the track and source named. A live stream is left
    // alone, since asking again would open a second one.
    final requestedAudioIndex =
        _audioStreamIndex ?? resolution.selectedAudioStreamIndex;
    if (_mediaSourceId == null &&
        requestedAudioIndex != null &&
        resolution.liveStreamId == null &&
        {requestedAudioIndex, resolution.selectedAudioStreamIndex}.any(
          (index) => _videoWithholdsAudioCodec(
            profile,
            resolution.mediaStreams.firstWhere(
                  (s) => s['Type'] == 'Audio' && s['Index'] == index,
                  orElse: () => const <String, dynamic>{},
                )['Codec']
                as String?,
          ),
        )) {
      _audioStreamIndex = requestedAudioIndex;
      _mediaSourceId = resolution.mediaSourceId;
      final again = await resolveAgain(maxBitrate);
      if (again == null) return;
      resolution = again;
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
    }

    // Auto measures once the server says it will transcode, and weighs the
    // ceiling with the source bitrate the server names, since an item that
    // came without its sources only learns it here. A live stream is left as
    // is, since asking again would open a second one.
    if (autoBitrate &&
        resolution.liveStreamId == null &&
        resolution.playMethod == StreamPlayMethod.transcode) {
      measuredBitrate ??= await autoBitrateProvider!();
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      final cap = measuredBitrate == null || measuredBitrate <= 0
          ? maxBitrate
          : _autoBitrateCap(
              measuredBitrate,
              resolution.sourceBitrate ?? _sourceBitrate(item),
              enableDirectPlay,
            );
      if (cap != maxBitrate) {
        maxBitrate = cap;
        profile['MaxStreamingBitrate'] = cap;
        final again = await resolveAgain(cap);
        if (again == null) return;
        resolution = again;
        if (sessionToken != _playbackSessionToken) {
          _cleanupPreemptedSession(item, resolution, startPosition);
          return;
        }
      }
    }

    // A server that only meant to copy HEVC video into HLS would hand it to a
    // player that can't decode it there, so the original file is asked for
    // instead. One that has to re-encode the video keeps its transcode.
    if (enableDirectPlay &&
        resolution.playMethod == StreamPlayMethod.transcode &&
        resolution.liveStreamId == null &&
        _sourceVideoCodec(resolution) == 'hevc' &&
        !resolution.transcodingReasons.any(_reencodesVideo) &&
        _backend!.decodesHevcOnlyFromOriginalFile) {
      final again = await resolveAgain(maxBitrate, originalFile: true);
      if (again == null) return;
      resolution = again;
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
    }

    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.opening,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
        playMethod: resolution.playMethod.name,
      ),
    );

    if (!_backendSelectionLockedForSession) {
      final selector = _backendSelector;
      if (selector != null && _backend != null) {
        final selectedBackend = selector(resolution, _backend!);
        if (!identical(selectedBackend, _backend)) {
          setBackend(selectedBackend, disposePrevious: false);
        }
      }

      _sessionLockedBackend = _backend;
      _backendSelectionLockedForSession = true;
    }

    final transcodeSelector = _transcodeSelector;
    if (transcodeSelector != null &&
        enableDirectPlay &&
        enableDirectStream &&
        enableTranscoding &&
        resolution.playMethod != StreamPlayMethod.transcode) {
      // Every fresh evaluation overwrites the stash, so a reason recorded
      // before a mid-session capability change can't outlive it. The forced
      // second pass skips this whole block, which is what carries the reason
      // through to the decision logger.
      _clientTranscodeReason = transcodeSelector(resolution);
      if (_clientTranscodeReason != null) {
        try {
          await _playCurrentItem(
            startPosition: startPosition,
            enableDirectPlay: false,
            enableDirectStream: false,
            enableTranscoding: true,
            allowStartupRecovery: allowStartupRecovery,
            autoPlay: autoPlay,
            autoPlayIntent: autoPlayIntent,
            withholdExternalPgs: withholdExternalPgs,
            replanFrom: resolution,
            reopening: true,
            replanReason: ReplanReason.failure,
            queueStart: queueStart,
          );
        } finally {
          _closeLiveStreamOnce(resolution);
        }
        return;
      }
    }

    bool needsReResolve = false;

    final audioStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
    final subtitleStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Subtitle').toList();

    if (audioTrackSelector != null) {
      final targetIdx = audioTrackSelector!(
        audioStreams,
        _audioSelectionExplicit ? _audioStreamIndex : null,
        resolution.selectedAudioStreamIndex,
      );
      if (targetIdx != null && _audioStreamIndex != targetIdx) {
        _audioStreamIndex = targetIdx;
        if (resolution.playMethod == StreamPlayMethod.transcode) {
          needsReResolve = true;
        }
      }
    } else {
      if (_lastExplicitAudioLanguage != null) {
        final matchedIdx = _matchStreamIndexByLanguage(
          resolution.mediaStreams,
          _lastExplicitAudioLanguage,
          'Audio',
          preferredIndex: _lastExplicitAudioIndex,
          preferredTitle: _lastExplicitAudioTitle,
        );
        if (matchedIdx != null && _audioStreamIndex != matchedIdx) {
          _audioStreamIndex = matchedIdx;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      }
    }

    if (subtitleTrackSelector != null) {
      final targetIdx = subtitleTrackSelector!(
        subtitleStreams,
        audioStreams,
        _subtitleSelectionExplicit ? _subtitleStreamIndex : null,
      );
      if (targetIdx != null && _subtitleStreamIndex != targetIdx) {
        _subtitleStreamIndex = targetIdx;
        if (resolution.playMethod == StreamPlayMethod.transcode) {
          needsReResolve = true;
        }
      }
    } else {
      if (_lastExplicitSubtitleEnabled == false) {
        if (_subtitleStreamIndex != -1) {
          _subtitleStreamIndex = -1;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      } else if (_lastExplicitSubtitleLanguage != null) {
        final matchedIdx = _matchLastExplicitSubtitle(resolution.mediaStreams);
        if (matchedIdx != null && _subtitleStreamIndex != matchedIdx) {
          _subtitleStreamIndex = matchedIdx;
          if (resolution.playMethod == StreamPlayMethod.transcode) {
            needsReResolve = true;
          }
        }
      }
    }

    final pickedSubtitleIndex =
        _subtitleStreamIndex ?? resolution.selectedSubtitleStreamIndex;
    final pickedSubtitle = resolution.mediaStreams.firstWhere(
      (s) => s['Type'] == 'Subtitle' && s['Index'] == pickedSubtitleIndex,
      orElse: () => const <String, dynamic>{},
    );
    final pickedEmbeddedPgs = MediaStreamResolver.isEmbeddedPgsSubtitle(
      pickedSubtitle,
    );
    if (pickedEmbeddedPgs &&
        !withholdExternalPgs &&
        pickedSubtitle['DeliveryMethod'] == 'External') {
      needsReResolve = true;
    }

    if (needsReResolve && !_reResolvingForTrackMatch) {
      _reResolvingForTrackMatch = true;
      try {
        await _playCurrentItem(
          startPosition: startPosition,
          enableDirectPlay: enableDirectPlay,
          enableDirectStream: enableDirectStream,
          enableTranscoding: enableTranscoding,
          allowStartupRecovery: allowStartupRecovery,
          autoPlay: autoPlay,
          autoPlayIntent: autoPlayIntent,
          withholdExternalPgs: pickedEmbeddedPgs,
          replanFrom: resolution,
          reopening: true,
          queueStart: queueStart,
        );
        return;
      } finally {
        _reResolvingForTrackMatch = false;
        _closeLiveStreamOnce(resolution);
      }
    }

    _currentResolution = resolution;
    _directRoutesRefused = forceTranscode;
    _ownedPlaySessionId = resolution.playSessionId;
    _streamsOutdatedItemId = null;
    _lastPlaybackItem = item;
    _lastPlaybackResolution = resolution;
    _mediaSourceId = resolution.mediaSourceId;
    _itemKnownDuration = _resolvedItemDuration(item, resolution.mediaSourceId);

    if (_audioStreamIndex != null && _audioSelectionExplicit) {
      final audioStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
      final stream = audioStreams.firstWhere(
        (s) => s['Index'] == _audioStreamIndex,
        orElse: () => const <String, dynamic>{},
      );
      if (stream.isNotEmpty) {
        _lastExplicitAudioLanguage = _extractLanguage(stream);
        _lastExplicitAudioIndex = _audioStreamIndex;
        _lastExplicitAudioTitle = _extractTrackTitle(stream);
      }
    }

    if (_subtitleStreamIndex != null && _subtitleSelectionExplicit) {
      if (_subtitleStreamIndex == -1) {
        _lastExplicitSubtitleEnabled = false;
        _lastExplicitSubtitleLanguage = null;
      } else {
        _lastExplicitSubtitleEnabled = true;
        final subtitleStreams = resolution.mediaStreams.where((s) => s['Type'] == 'Subtitle').toList();
        final stream = subtitleStreams.firstWhere(
          (s) => s['Index'] == _subtitleStreamIndex,
          orElse: () => const <String, dynamic>{},
        );
        if (stream.isNotEmpty) {
          _lastExplicitSubtitleLanguage = _extractLanguage(stream);
          _lastExplicitSubtitleStream = stream;
        }
      }
    }

    if (_audioStreamIndex == null) {
      // Keep the server-selected audio index for later re-resolves.
      // If it is missing, fall back to the file's default audio track.
      _audioStreamIndex = resolution.selectedAudioStreamIndex;
      if (_audioStreamIndex == null) {
        final audioStreams =
            resolution.mediaStreams.where((s) => s['Type'] == 'Audio').toList();
        if (audioStreams.isNotEmpty) {
          final defaultAudio = audioStreams.firstWhere(
            (s) => s['IsDefault'] == true,
            orElse: () => audioStreams.first,
          );
          _audioStreamIndex = defaultAudio['Index'] as int?;
        }
      }
    }

    if (_subtitleStreamIndex == null) {
      // Keep the server-selected subtitle index for later re-resolves.
      // If it is missing, fall back to the file's default subtitle track.
      _subtitleStreamIndex = resolution.selectedSubtitleStreamIndex;
      if (_subtitleStreamIndex == null) {
        final subtitleStreams =
            resolution.mediaStreams.where((s) => s['Type'] == 'Subtitle').toList();
        if (subtitleStreams.isNotEmpty) {
          final defaultSubtitle = subtitleStreams.firstWhere(
            (s) => s['IsDefault'] == true,
            orElse: () => subtitleStreams.first,
          );
          _subtitleStreamIndex = defaultSubtitle['Index'] as int?;
        }
      }
    }

    final playbackDecisionLogger = _playbackDecisionLogger;
    if (playbackDecisionLogger != null && _backend != null) {
      try {
        playbackDecisionLogger(
          PlaybackDecisionContext(
            mediaItem: item,
            resolution: resolution,
            backend: _backend!,
            deviceProfile: Map<String, dynamic>.from(profile),
            maxStreamingBitrate: maxBitrate,
            audioStreamIndex: _audioStreamIndex,
            subtitleStreamIndex: _subtitleStreamIndex,
            clientTranscodeReason:
                _clientTranscodeReason ??
                (_forceTranscodeForQueue ? 'callerDisabledDirectPlay' : null),
          ),
        );
      } catch (_) {}
    }

    if (_itemKnownDuration > Duration.zero) {
      state.setDuration(_itemKnownDuration);
    }

    _playbackStartTime = clock();
    _streamRecoveryInFlight = false;
    _suppressNextGenericBackendError = false;
    _lastPlayerErrorKind = null;
    _waitingForMedia = true;
    _openFailed = false;
    bool mediaReady = false;
    Object? startupError;
    StackTrace? startupStackTrace;
    final useNativeStart = startTicks != null;

    Future<bool> reconcileLatestPlaybackIntent() async {
      final readAutoPlayIntent = autoPlayIntent;
      if (readAutoPlayIntent == null) return true;
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return false;
      }

      var desiredAutoPlay = readAutoPlayIntent();
      while (desiredAutoPlay != autoPlay) {
        if (sessionToken != _playbackSessionToken) {
          _cleanupPreemptedSession(item, resolution, startPosition);
          return false;
        }
        if (desiredAutoPlay) {
          await _backend!.resume();
        } else {
          await _backend!.pause();
        }
        if (sessionToken != _playbackSessionToken) {
          _cleanupPreemptedSession(item, resolution, startPosition);
          return false;
        }
        autoPlay = desiredAutoPlay;
        desiredAutoPlay = readAutoPlayIntent();
      }
      return true;
    }

    try {
      final currentItemId = MediaStreamResolver.extractItemId(item);
      final secondaryStreams = resolution.mediaStreams
          .where((s) => s['Type'] == 'Subtitle')
          .toList();
      final restoredSecondaryIndex = secondarySubtitleTrackSelector?.call(
        currentItemId,
        secondaryStreams,
      );
      if (restoredSecondaryIndex != null) {
        _secondarySubtitleStreamIndex = restoredSecondaryIndex >= 0 &&
                restoredSecondaryIndex != _subtitleStreamIndex &&
                canUseAsSecondarySubtitle(restoredSecondaryIndex)
            ? restoredSecondaryIndex
            : null;
      }
      final backendMediaPayload = _buildBackendMediaPayload(
        url: resolution.streamUrl,
        mediaStreams: resolution.mediaStreams,
        audioStreamIndex: _audioStreamIndex,
        subtitleStreamIndex: _subtitleStreamIndex,
        container: resolution.container,
        videoRangeType: resolution.videoRangeType,
        mediaType: resolution.mediaType,
        headers: resolution.requestHeaders,
        normalizationGainDb: resolution.normalizationGainDb,
        hybridAudioUrl: resolution.hybridAudioUrl,
        isLive: resolution.liveStreamId != null || _isLiveTvItem(item),
        declaredDuration: resolution.declaredDuration,
        reopensOnConnectionLoss: resolution.seeksThroughServer,
        sourceBitrate: resolution.sourceBitrate,
        autoPlay: autoPlay,
        externalSubtitles: resolution.externalSubtitles,
        audioLike: _isAudioLikeItem(item),
        secondarySubtitleUrl:
            _secondarySubtitleStreamIndex != null &&
                canUseAsSecondarySubtitle(_secondarySubtitleStreamIndex!)
            ? _secondarySubtitleUrlForStream(_secondarySubtitleStreamIndex!)
            : null,
        secondarySubtitleTrackId: _secondarySubtitleStreamIndex != null
            ? _secondaryEmbeddedTrackId(_secondarySubtitleStreamIndex!)
            : null,
        secondarySubtitleCodec: _secondarySubtitleStreamIndex != null
            ? _subtitleCodecForStream(_secondarySubtitleStreamIndex!)
            : null,
        secondarySubtitleLanguage: _secondarySubtitleStreamIndex != null
            ? _subtitleLanguageForStream(_secondarySubtitleStreamIndex!)
            : null,
      );
      await _arbiter?.acquire(AudioProducer.mainPlayback);
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      if (autoPlayIntent != null) {
        autoPlay = autoPlayIntent();
        backendMediaPayload['autoPlay'] = autoPlay;
      }
      // From here a decoder failure is the new source's.
      if (reopening) _reResolveStoppingOldPlayer = false;
      // Reset before the source opens, not after: web (and possibly
      // MediaKit) can emit playing/non-buffering from inside `open`, before
      // it returns, and a reset placed after would erase that first frame.
      _liveFrameSeenSinceOpen = false;
      _liveResumedInPlace = false;
      await _backend!.play(
        backendMediaPayload,
        startPosition: useNativeStart
            ? _playerPosition(startPosition)
            : Duration.zero,
      );
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      if (autoPlayIntent != null &&
          !await reconcileLatestPlaybackIntent()) {
        return;
      }
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      await _syncBackendRepeatModeIfSupported();
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
      if (_backend!.requiresStartupMediaReadyCheck) {
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.waitingForReady,
            sessionToken: sessionToken,
            itemId: itemId,
            backend: _traceBackendName(_backend),
            playMethod: resolution.playMethod.name,
          ),
        );
        mediaReady = await _waitForMediaReady(
          isTranscode: resolution.playMethod == StreamPlayMethod.transcode,
          timeout: _isPreroll(item) || _suppressFailedBringupDuringRecovery
              ? _shortMediaReadyTimeout
              : _defaultMediaReadyTimeout,
        );
      } else {
        mediaReady = true;
      }
      if (sessionToken != _playbackSessionToken) {
        _cleanupPreemptedSession(item, resolution, startPosition);
        return;
      }
    } catch (e, st) {
      if (sessionToken != _playbackSessionToken) return;
      startupError = e;
      startupStackTrace = st;
    } finally {
      if (sessionToken == _playbackSessionToken) {
        _waitingForMedia = false;
      }
    }

    if (sessionToken != _playbackSessionToken) {
      _cleanupPreemptedSession(item, resolution, startPosition);
      return;
    }

    if (!mediaReady) {
      final backend = _backend!;
      if (backend.position > Duration.zero ||
          backend.buffer > Duration.zero ||
          backend.isPlaying) {
        mediaReady = true;
      }
    }

    if (!mediaReady) {
      _currentResolution = null;
      try {
        await _backend!.stop();
      } catch (_) {}

      if (_isPreroll(item)) {
        await next();
        return;
      }

      if (allowStartupRecovery) {
        // A transcode retry asks the server, which abandons a local file.
        final forceTranscodeFallback =
            enableTranscoding &&
            !resolution.isLocalMedia &&
            resolution.playMethod != StreamPlayMethod.transcode;
        if (forceTranscodeFallback) {
          var decision = PlaybackStartupRecoveryDecision.retryWithTranscode;
          final decider = _startupRecoveryDecider;
          if (decider != null) {
            try {
              decision = await decider(
                PlaybackStartupFailureContext(
                  resolution: resolution,
                  startPosition: startPosition,
                  error: startupError,
                  stackTrace: startupStackTrace,
                ),
              );
            } catch (_) {}
          }

          if (decision == PlaybackStartupRecoveryDecision.abortPlayback) {
            _setBringupState(
              PlaybackBringupState(
                phase: PlaybackBringupPhase.failed,
                sessionToken: sessionToken,
                itemId: itemId,
                backend: _traceBackendName(_backend),
                playMethod: resolution.playMethod.name,
                error: 'startupRecoveryAborted',
              ),
            );
            throw const PlaybackStartupRecoveryAbortedException();
          }
        }

        await _playCurrentItem(
          startPosition: startPosition,
          enableDirectPlay: forceTranscodeFallback ? false : enableDirectPlay,
          enableDirectStream: forceTranscodeFallback
              ? false
              : enableDirectStream,
          enableTranscoding: forceTranscodeFallback ? true : enableTranscoding,
          allowStartupRecovery: false,
          autoPlay: autoPlayIntent?.call() ?? autoPlay,
          autoPlayIntent: autoPlayIntent,
          replanFrom: resolution,
          reopening: true,
          replanReason: ReplanReason.failure,
          queueStart: queueStart,
        );
        return;
      }

      if (startupError != null && startupStackTrace != null) {
        _setBringupState(
          PlaybackBringupState(
            phase: PlaybackBringupPhase.failed,
            sessionToken: sessionToken,
            itemId: itemId,
            backend: _traceBackendName(_backend),
            playMethod: resolution.playMethod.name,
            error: startupError.runtimeType.toString(),
          ),
        );
        Error.throwWithStackTrace(startupError, startupStackTrace);
      }
      _setBringupState(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.failed,
          sessionToken: sessionToken,
          itemId: itemId,
          backend: _traceBackendName(_backend),
          playMethod: resolution.playMethod.name,
          error: 'mediaNotReady',
        ),
      );
      // Outside recovery this is a normal return -- the caller reads the
      // failed bringup state above. During a recovery re-resolve that state
      // was just suppressed, so returning here would look like a successful
      // re-resolve and no further attempt would ever be scheduled. Throw
      // instead so the recovery loop's catch schedules the next attempt.
      if (_suppressFailedBringupDuringRecovery) {
        throw const _MediaNotReadyDuringRecoveryException();
      }
      return;
    }

    if (useNativeStart && !_backend!.nativelyHandlesStartPosition) {
      _setBringupState(
        PlaybackBringupState(
          phase: PlaybackBringupPhase.seekingResume,
          sessionToken: sessionToken,
          itemId: itemId,
          backend: _traceBackendName(_backend),
          playMethod: resolution.playMethod.name,
        ),
      );
      await _seekWhilePausedAndMaybeResume(
        startPosition,
        resumeAfterSeek: autoPlay,
      );
    }

    // Ready and resume-position work can also take long enough for the viewer
    // to change intent, so reconcile immediately before publishing ready.
    if (autoPlayIntent != null &&
        !await reconcileLatestPlaybackIntent()) {
      return;
    }
    if (sessionToken != _playbackSessionToken) {
      _cleanupPreemptedSession(item, resolution, startPosition);
      return;
    }

    if (resolution.externalSubtitles.isNotEmpty) {
      _waitAndAddExternalSubtitles(sessionToken, resolution);
    } else {
      _externalSubsLoaded = Future.value();
    }

    if (resolution.playMethod == StreamPlayMethod.directPlay ||
        resolution.playMethod == StreamPlayMethod.directStream) {
      final hasRequestedTrackSelection =
          _audioStreamIndex != null ||
          (_subtitleStreamIndex != null && _subtitleStreamIndex != -1);

      if (hasRequestedTrackSelection) {
        _waitAndApplyTrackSelections(
          sessionToken,
          restorePosition: useNativeStart ? startPosition : null,
        );
      }
      if (_subtitleStreamIndex == -1) {
        _waitAndDisableSubtitles(sessionToken);
      }
    } else if (resolution.playMethod == StreamPlayMethod.transcode) {
      if (_subtitleStreamIndex != null && _subtitleStreamIndex != -1) {
        final isBurnedIn = _subtitleIsBurnedIntoVideo(_subtitleStreamIndex);
        if (isBurnedIn) {
          _waitAndDisableSubtitles(sessionToken, force: true);
        } else if (_subtitleRendererModeForStream(_subtitleStreamIndex!) ==
            SubtitleRendererMode.assOverlay) {
          _waitAndApplyTrackSelections(
            sessionToken,
            restorePosition: useNativeStart ? startPosition : null,
          );
        } else {
          _waitAndApplyExternalSubtitle(sessionToken, resolution);
        }
      } else if (_subtitleStreamIndex == -1) {
        _waitAndDisableSubtitles(sessionToken);
      }
    }

    _service?.onPlaybackStart(
      item,
      resolution,
      positionTicks: startTicks,
      audioStreamIndex: _audioStreamIndex,
      subtitleStreamIndex: _subtitleStreamIndex,
    );

    // Live TV played directly from the upstream URL no longer needs the server's
    // live-stream session; close it so only the client's connection remains
    // (providers often cap connections). Safe: the played URL is the upstream,
    // not the server, and directPlay+liveStreamId only happens via the live
    // upstream branch.
    if (resolution.playMethod == StreamPlayMethod.directPlay) {
      _closeLiveStreamOnce(resolution);
    }

    _startProgressTimer();
    _setBringupState(
      PlaybackBringupState(
        phase: PlaybackBringupPhase.ready,
        sessionToken: sessionToken,
        itemId: itemId,
        backend: _traceBackendName(_backend),
        playMethod: resolution.playMethod.name,
        unattendedEpisodeTransition:
            queueStart?.episodeSource == _viewerIntentGeneration &&
            queueStart?.pause == _pauseCommandRevision &&
            (autoPlayIntent?.call() ?? autoPlay) &&
            !_currentItemIsLive &&
            _isStillWatchingEpisode(item),
      ),
    );
    // `autoPlay` is the manager's own intent, so it decides arming here
    // rather than the backend's (possibly stale) playWhenReady. The frame-seen
    // flag was already reset before the source opened, above.
    autoPlay = autoPlayIntent?.call() ?? autoPlay;
    if (autoPlay) {
      _viewerPaused = false;
      _startLiveStallWatch();
    } else {
      _viewerPaused = true;
      _endLiveStallWatch();
    }
  }

  void _startProgressTimer() {
    _stopProgressTimer();
    final item = queueService.currentItem;
    final resolution = _currentResolution;
    if (item == null || resolution == null) return;

    var generation = _progressGeneration;
    if (generation == null ||
        generation.ended ||
        !identical(generation.item, item) ||
        !identical(generation.resolution, resolution)) {
      if (generation != null && !generation.ended) {
        _retireProgressGeneration(generation, currentPlaybackPosition);
        _issuePlaybackStop(generation);
      }
      generation = _ProgressGeneration(
        item: item,
        resolution: resolution,
        service: _service,
      );
      _progressGeneration = generation;
    }

    final activeGeneration = generation;
    _progressTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _reportProgress(activeGeneration);
      unawaited(_refreshStreamCredentials());
    });
  }

  void _reportProgress(_ProgressGeneration generation) {
    if (_progressTimer == null ||
        generation.ended ||
        !identical(_progressGeneration, generation)) {
      return;
    }
    // Keep old progress from overwriting a newer volume report. While one is
    // in flight, coalesce requests into a single report of the latest state.
    if (generation.reporting) {
      generation.reportPending = true;
      return;
    }
    final service = generation.service;
    if (service == null) return;
    generation
      ..reporting = true
      ..reportPending = false;
    try {
      unawaited(
        service
            .onPlaybackProgress(
              generation.item,
              generation.resolution,
              _positionToReport(state.position, generation.resolution),
              // Not `!isPlaying`: that reads true while the stream is merely
              // starved, so the server could never tell a viewer pause from a
              // stall. Engines with no intent flag fall back to the old answer.
              isPaused: state.isPaused,
              audioStreamIndex: _audioStreamIndex,
              subtitleStreamIndex: _subtitleStreamIndex,
              // The server's scale stops at 100, so a boosted player reads as
              // full volume there.
              volumeLevel: _volume.clamp(0, 100).round(),
              isMuted: _isMuted,
            )
            .then<void>(
              (_) => _progressSettled(generation),
              onError: (Object error, StackTrace _) {
                final ended = _endedByServer(error);
                // The session is over, so a coalesced report has nothing to
                // report on.
                if (ended != null) generation.reportPending = false;
                _progressSettled(generation);
                if (ended == null) {
                  if (error is PlaybackRefusedException) {
                    _diagnosticLogger?.call('Progress refused: $error');
                  }
                  return;
                }
                // Even from a generation a replan just retired: the item still
                // playing is the one whose session ended. One the viewer
                // retired (next, stop) is theirs to end.
                // A fresh session that replaced it is left alone.
                if ((!generation.ended || generation.replanned) &&
                    identical(generation.item, queueService.currentItem) &&
                    _ownsPlaySession(generation.resolution)) {
                  unawaited(_stopEndedByServer(ended.message));
                }
              },
            ),
      );
    } catch (_) {
      _progressSettled(generation);
    }
  }

  /// Whether [resolution]'s server session is the one the player streams
  /// from. Sessions without an id (not Silo) always count.
  bool _ownsPlaySession(StreamResolutionResult resolution) {
    final id = resolution.playSessionId;
    return id == null || id == _ownedPlaySessionId;
  }

  /// [error] as a refusal saying the server ended the session on purpose
  /// (Silo: an administrator did), else null.
  static PlaybackRefusedException? _endedByServer(Object error) =>
      error is PlaybackRefusedException &&
          error.reason == PlaybackRefusedException.sessionEndedReason
      ? error
      : null;

  /// The server ended [playSessionId] on purpose and said so (Silo: an
  /// administrator's terminate on the playback control socket). Ends it like
  /// a refused progress report would, if it is still the one playing.
  Future<void> endSessionByServer(String playSessionId, String message) async {
    if (_ownedPlaySessionId != playSessionId) return;
    await _stopEndedByServer(message);
  }

  /// The server ended the current item's session on purpose, so what is
  /// buffered must not play on and nothing may reopen it: stop, say why, and
  /// close the player. The stop takes the next session token and viewer
  /// intent before its first await, so a re-resolve or reconnect under way
  /// gives up instead of starting a new session. If the viewer starts
  /// something else while the stop runs, that is left alone.
  Future<void> _stopEndedByServer(String message) async {
    final item = queueService.currentItem;
    if (item == null || identical(item, _endedByServerItem)) return;
    _endedByServerItem = item;
    _endingByServer = true;
    try {
      await _finishEndedByServer(message);
    } finally {
      _endingByServer = false;
    }
  }

  Future<void> _finishEndedByServer(String message) async {
    _diagnosticLogger?.call('The server ended the session: $message');
    // A valid pending replacement has already abandoned recovery.
    if (!(_pendingQueueReplacement?.call() ?? false)) {
      _abandonLiveRecovery('the server ended the session');
    }
    _viewerPaused = false;
    final replacements = _replacementRequests;
    // The queue stays until the stop is over: a Next, a Previous or another
    // episode picked meanwhile joins this stop and goes on from it.
    try {
      await _stopAndReportCurrent(skipQueueChange: true);
    } catch (e) {
      _diagnosticLogger?.call('Stopping a session the server ended: $e');
    }
    if (replacements != _replacementRequests ||
        (_pendingQueueReplacement?.call() ?? false)) {
      return;
    }
    // Nothing else is coming, whether the viewer did nothing, pressed Stop
    // or pressed Next at the end of the queue or onto the same item. No
    // await from here on, so a Next can't slip in between the check and
    // letting go of the queue, and the new token turns away a start that
    // doesn't join the stop and is still resolving.
    _playbackSessionToken++;
    try {
      _releaseQueue();
    } on StateError catch (e) {
      // Disposed while the stop ran.
      _diagnosticLogger?.call('Clearing the queue of an ended session: $e');
      return;
    }
    _endedByServerItem = null;
    if (!_endedByServerController.isClosed) {
      _endedByServerController.add(message);
    }
    _notifySessionEnded();
  }

  void _progressSettled(_ProgressGeneration generation) {
    generation.reporting = false;
    if (generation.ended && !generation.replanned) {
      // The request may have reached the server after the original stop. A
      // second stop, scoped to this generation's old PlaySessionId, ensures
      // that no late progress report can be the server's final state.
      _issuePlaybackStop(generation);
    } else if (generation.reportPending) {
      _reportProgress(generation);
    }
  }

  void _retireProgressGeneration(
    _ProgressGeneration generation,
    Duration position,
  ) {
    generation
      ..ended = true
      ..stopPosition = position;
    if (identical(_progressGeneration, generation)) {
      _progressGeneration = null;
    }
  }

  void _issuePlaybackStop(_ProgressGeneration generation) {
    final service = generation.service;
    if (service == null) return;
    try {
      _lastStopReport = service
          .onPlaybackStop(
            generation.item,
            generation.resolution,
            generation.stopPosition,
            releaseLiveStream: _claimLiveStreamRelease(generation.resolution),
          )
          .catchError((_) {});
    } catch (_) {}
  }

  Future<void> _lastStopReport = Future<void>.value();

  /// The latest stop report, for anything about to close the app to wait on
  /// so the server keeps the resume point.
  Future<void> get lastStopReport => _lastStopReport;

  /// True only the first time it is asked for [resolution], so a session
  /// makes at most one live stream release attempt however many stops it
  /// reports.
  bool _claimLiveStreamRelease(StreamResolutionResult resolution) {
    if (_liveStreamReleaseClaimed[resolution] == true) return false;
    _liveStreamReleaseClaimed[resolution] = true;
    return true;
  }

  /// Every PlaybackInfo opens the channel again and the server counts each
  /// open as a viewer, so a resolution dropped for a fresh resolve has to give
  /// its stream back here or the channel stays open after stop. Call it after
  /// the replacement resolves, since closing first leaves a shared stream with
  /// no viewers and makes it reconnect to its source.
  void _closeLiveStreamOnce(StreamResolutionResult resolution) {
    final liveStreamId = resolution.liveStreamId;
    if (liveStreamId == null || liveStreamId.isEmpty) return;
    if (!_claimLiveStreamRelease(resolution)) return;
    unawaited(_service?.closeLiveStream(liveStreamId));
  }

  void _stopProgressTimer() {
    _progressTimer?.cancel();
    _progressTimer = null;
  }

  Future<void> resume() async {
    final revision = ++_pauseCommandRevision;
    final source = _viewerIntentGeneration;
    final pausedAt = _viewerPausedAt;
    _viewerPaused = false;
    _viewerPausedAt = null;
    if (await _maybeIntercept(TransportAction.resume)) return;
    if (source != _viewerIntentGeneration ||
        revision != _pauseCommandRevision) {
      return;
    }
    if (!suppressAutoNext && hasHeldPlaybackEnd) {
      _releaseHeldEnd(unattended: false);
      return;
    }
    // A reconnect under way plays once it reopens; a stream that failed on a
    // lost connection is reopened where it was.
    if (_reconnecting) return;
    if (_failedOnConnection &&
        !_waitingForMedia &&
        _canReconnect(_currentResolution ?? _lastPlaybackResolution)) {
      _beginReconnect('play-after-failure');
      return;
    }
    // A stream the server drops while paused is opened again where it was,
    // in its session, instead of failing on the closed stream.
    final current = _currentResolution;
    final idle = current?.reopenAfterPause;
    if (current != null &&
        idle != null &&
        pausedAt != null &&
        clock().difference(pausedAt) >= idle &&
        _replannerFor(current) != null) {
      await _reResolveAtCurrentPosition(
        reason: 'resume-after-long-pause',
        replanReason: ReplanReason.seek,
        autoPlay: true,
      );
      return;
    }
    await _backend?.resume();
  }

  int _pauseCommandRevision = 0;
  int get pauseCommandRevision => _pauseCommandRevision;

  // A confirmed Still Watching prompt can release its own pause, but
  // never an earlier viewer pause or another Pause sent over the prompt.
  int? _promptPauseRevision;
  bool get _pausedByViewer =>
      _viewerPaused && _promptPauseRevision != _pauseCommandRevision;

  Future<void> pause() async {
    await _pause(forPrompt: false);
  }

  /// Reports whether this source was actually paused by Still Watching.
  /// Intercepted or failed commands must not give the prompt a pause to undo.
  Future<bool> pauseForPrompt() => _pause(forPrompt: true);

  Future<bool> _pause({required bool forPrompt}) async {
    final revision = ++_pauseCommandRevision;
    final source = _viewerIntentGeneration;
    final wasPaused = _viewerPaused;
    final pausedAt = _viewerPausedAt;
    if (forPrompt && !wasPaused) _promptPauseRevision = revision;
    bool ownsCommand() =>
        source == _viewerIntentGeneration && revision == _pauseCommandRevision;
    void restoreIntent() {
      if (!forPrompt || !ownsCommand()) return;
      _viewerPaused = wasPaused;
      _viewerPausedAt = pausedAt;
    }

    _viewerPaused = true;
    _viewerPausedAt = clock();
    try {
      if (await _maybeIntercept(TransportAction.pause)) {
        restoreIntent();
        return false;
      }
      if (!ownsCommand()) return false;
      final backend = _backend;
      if (backend == null && forPrompt) {
        restoreIntent();
        return false;
      }
      await backend?.pause();
      return ownsCommand();
    } catch (_) {
      if (!forPrompt) rethrow;
      restoreIntent();
      return false;
    }
  }

  Future<bool> _waitForMediaReady({
    required Duration timeout,
    bool isTranscode = false,
  }) async {
    bool isReady() {
      if (_backend!.duration > Duration.zero) return true;

      if (_backend!.position > Duration.zero) return true;
      if (_backend!.buffer > Duration.zero) return true;
      if (_backend!.isPlaying) return true;

      if (isTranscode && !_backend!.isBuffering) return true;
      return false;
    }

    if (isReady()) {
      return true;
    }

    final sessionToken = _playbackSessionToken;
    final attempts =
        timeout.inMilliseconds ~/ _mediaReadyPollInterval.inMilliseconds;
    for (var i = 0; i < attempts; i++) {
      if (_openFailed) return false;
      await Future.delayed(_mediaReadyPollInterval);
      if (sessionToken != _playbackSessionToken) return false;
      if (isReady()) {
        return true;
      }
    }
    return false;
  }

  Future<void> _seekWhilePausedAndMaybeResume(
    Duration mediaPosition, {
    bool resumeAfterSeek = true,
  }) async {
    final position = _playerPosition(mediaPosition);
    for (var attempt = 0; attempt < 3; attempt++) {
      await _backend!.seekTo(position);
      if (await confirmSeekHeld(position, () => _backend!.position)) {
        break;
      }
      // A dropped seek falls back to the start of the file. Anywhere else
      // means something moved playback on purpose, so leave it alone.
      if (_backend!.position > seekConfirmTolerance) {
        break;
      }
    }

    if (resumeAfterSeek) {
      await _backend!.resume();
    }
  }

  Future<void> stop({bool userInitiated = true}) async {
    if (userInitiated && await _maybeIntercept(TransportAction.stop)) return;
    _abandonLiveRecovery('the viewer stopped playback');
    _viewerPaused = false;
    await _stopAndReportCurrent(clearQueueOnJoin: true);
  }

  /// Stops like `stop(userInitiated: false)`, but reports the stop at the end
  /// of the item rather than where playback is, as playing to the end would.
  /// For a viewer who skipped what was left, its credits: the server then
  /// counts the item played and keeps no resume point.
  Future<void> stopAsFinished() async {
    _abandonLiveRecovery('the viewer stopped playback');
    _viewerPaused = false;
    await _stopAndReportCurrent(finished: true, clearQueueOnJoin: true);
  }

  /// Ends the server/backend ownership of a backgrounded video while keeping
  /// the expected queued item available for a fresh resolution on return.
  Future<bool> stopForBackground(dynamic expectedItem) async {
    if (_stopInFlight != null ||
        !identical(queueService.currentItem, expectedItem)) {
      return false;
    }
    // The queue item and the viewer's intent both survive this stop, so a
    // retry waiting to fire would pass its own checks and reopen the stream
    // in the background.
    _endReconnect();
    _backgroundStops++;
    // A seek or stream change made after the return belongs to the new
    // session, so it doesn't wait for one still winding down.
    _reResolveQueue = null;
    _seekReplanRunning = false;
    _seekReplanTarget = null;
    return _stopAndReportCurrent(
      skipQueueChange: true,
      expectedItem: expectedItem,
      releaseServerResources: true,
      preserveSubtitleDelay: true,
    );
  }

  void _movedTo(Duration position) {
    _lastKnownPosition = position;
    if (position > Duration.zero) _resumePointUntilPlaying = null;
  }

  /// Where the server has [item] resuming, or null for music and for an item
  /// without user data.
  Duration? _resumePointOf(dynamic item) {
    final saved = MediaStreamResolver.savedResumePosition(item);
    if (saved == null || (saved == Duration.zero && _isAudioLikeItem(item))) {
      return null;
    }
    return _stoppedAt[item] ?? saved;
  }

  /// [position], or the resume point in place of a zero that never played. A
  /// download keeps its own and skips a zero, so it never gets the server's.
  Duration _positionToReport(
    Duration position,
    StreamResolutionResult? resolution,
  ) => position > Duration.zero || (resolution?.isLocalMedia ?? false)
      ? position
      : _resumePointUntilPlaying ?? position;

  Future<void> seekTo(Duration position) async {
    _noteSeek(position);
    _heldAutoNextCompletion = null;
    if (await _maybeIntercept(TransportAction.seek, position: position)) return;
    _movedTo(position);
    // While one is being served the stream is being replaced, so a new seek
    // only moves its target.
    if (_seekReplanRunning) {
      state.setPosition(position);
      _seekReplanTarget = position;
      return;
    }
    final current = _currentResolution;
    if (current != null &&
        current.seeksThroughServer &&
        _replannerFor(current) != null) {
      state.setPosition(position);
      await _seekThroughServer(position);
      return;
    }
    // The stream is being reopened for its credentials; the seek lands once
    // the new one is open, rather than on the player being replaced.
    if (_credentialsReopenRunning) {
      state.setPosition(position);
      _seekAfterCredentialsReopen = position;
      return;
    }
    // The player has to reopen the stream to take renewed credentials, and
    // a seek is a reopen the viewer already waits for. Its lapsed ones
    // would fail the seek's first request.
    if (current != null &&
        _credentialsAwaitingReopen &&
        identical(_credentialsResolution, current) &&
        !_currentItemIsLive) {
      state.setPosition(position);
      await _reopenForCredentials(at: position);
      return;
    }
    await _backend?.seekTo(_playerPosition(position));
  }

  /// A seek the stream can't do itself: the resolver replans at [position]
  /// and the player opens the new stream there. Seeks made while one is
  /// being served only move its target. The latest one is served next.
  Future<void> _seekThroughServer(Duration position) async {
    _seekReplanTarget = position;
    if (_seekReplanRunning) return;
    _seekReplanRunning = true;
    final backgroundStops = _backgroundStops;
    try {
      Duration? served;
      while (_seekReplanTarget != null &&
          _seekReplanTarget != served &&
          backgroundStops == _backgroundStops) {
        // The server ended the session, and its stop is under way.
        if (_endedByServerItem != null &&
            identical(queueService.currentItem, _endedByServerItem)) {
          break;
        }
        final target = _seekReplanTarget!;
        await _reResolveAtCurrentPosition(
          reason: 'seek',
          replanReason: ReplanReason.seek,
          atPosition: target,
        );
        served = target;
      }
    } finally {
      if (backgroundStops == _backgroundStops) {
        _seekReplanRunning = false;
        _seekReplanTarget = null;
      }
    }
  }

  /// A seek the player performed on its own, from a control the manager does
  /// not own (the native tvOS transport). The player has already moved, so
  /// only the interceptor sees it: whoever is coordinating playback, if
  /// anyone, gets the same notice a [seekTo] would have given.
  Future<void> notifyExternalSeek(Duration playerPosition) async {
    _heldAutoNextCompletion = null;
    final position = _mediaPosition(playerPosition);
    _noteSeek(position);
    _movedTo(position);
    await _maybeIntercept(TransportAction.seek, position: position);
  }

  Future<void> setPlaybackSpeed(double speed) async {
    await _backend?.setPlaybackSpeed(speed);
    state.setPlaybackSpeed(speed);
  }

  Future<void> next() async {
    if (await _maybeIntercept(TransportAction.next)) return;
    final chapter = nextChapterStart(_currentChapterStarts, state.position);
    if (chapter != null) {
      await seekTo(chapter);
      return;
    }
    await _advanceQueue();
  }

  /// Straight to the next item, without stepping chapters first. What Play
  /// Next and the media session's next action want, since both mean the next
  /// item however far into this one the position is.
  Future<void> nextInQueue() async {
    final intent = _viewerIntentGeneration;
    if (await _maybeIntercept(TransportAction.next)) return;
    if (intent != _viewerIntentGeneration) return;
    await _advanceQueue();
  }

  /// Advances like [nextInQueue], reporting the current item stopped at its
  /// end so leaving its credits marks it watched instead of keeping a resume
  /// point. Dispatches [TransportAction.nextAsFinished] so coordinators that
  /// replace the queue via [playItems] know to pass `stopCurrentAsFinished`.
  ///
  /// A Next Up card may supply [expectedSuccessor] to constrain the local
  /// advance to the exact, non-wrapping occurrence it displayed.
  /// Returns true if a coordinator handled the request or a local advance
  /// took ownership. Only a rejected request needs the preview to recover.
  Future<bool> nextInQueueAsFinished({
    Object? expectedSuccessor,
    bool unattended = false,
  }) async {
    final intent = _viewerIntentGeneration;
    final current = _completionGuard(expectedSuccessor: expectedSuccessor);
    if (current?.call() == false) return false;
    if (expectedSuccessor != null &&
        hasTransportInterceptor &&
        suppressAutoNext) {
      _coordinatedNext = true;
    }
    if (await _maybeIntercept(TransportAction.nextAsFinished)) return true;
    if (intent != _viewerIntentGeneration || current?.call() == false) {
      return false;
    }
    return _advanceQueue(
      finished: true,
      unattended: unattended,
      stillCurrent: current,
      previewed: expectedSuccessor != null,
    );
  }

  Future<bool> _advanceQueue({
    bool finished = false,
    bool unattended = false,
    bool Function()? stillCurrent,
    bool previewed = false,
  }) async {
    // A finished item under repeat one is followed by itself, even as the last
    // entry. Replay it here: AetherEngine parks a seek to the end as paused and
    // never reports the completion that would restart it.
    final replaysCurrent =
        finished &&
        queueService.repeatMode == RepeatMode.repeatOne &&
        !_isOfflinePlayback;
    // Nothing queued after this, so run it to the end and let the ordinary
    // finish handle watched state and whatever follows, rather than stopping
    // on a dead player.
    if (!replaysCurrent &&
        !queueService.hasNext &&
        state.duration > Duration.zero) {
      await seekTo(state.duration);
      return true;
    }
    if (_isManualNexting || _isAutoNexting) return false;
    _beginNewPlaybackSource('the viewer advanced the queue');
    final intent = _viewerIntentGeneration;
    final queueStart = finished
        ? _queueStartIntent(unattended: unattended)
        : null;
    bool ownsSuccessor() =>
        intent == _viewerIntentGeneration && (stillCurrent?.call() ?? false);
    if (!previewed) {
      _requestReplacement(_queuedNextItem);
    } else {
      _pendingQueueReplacement = ownsSuccessor;
    }
    _isManualNexting = true;
    _forgetMediaSource();
    try {
      await _stopAndReportCurrent(skipQueueChange: true, finished: finished);
      if (intent != _viewerIntentGeneration) return false;
      if (stillCurrent != null) {
        // Retire the outgoing hold without replaying it into the next source.
        discardAutoNextSuppression();
        if (!stillCurrent()) {
          if (!_endingByServer) _notifySessionEnded();
          return false;
        }
        if (previewed) _replacementRequests++;
      }
      _resetBackendSelectionLock();
      final hadNext = queueService.next();
      _clearPendingQueueReplacement(ownsSuccessor);
      if (hadNext) {
        await _playCurrentItem(queueStart: queueStart);
      }
      return hadNext;
    } finally {
      _clearPendingQueueReplacement(ownsSuccessor);
      _isManualNexting = false;
    }
  }

  Future<void> previous() async {
    if (await _maybeIntercept(TransportAction.previous)) return;
    final chapter =
        previousChapterStart(_currentChapterStarts, state.position);
    if (chapter != null) {
      await seekTo(chapter);
      return;
    }
    // A press this far in restarts the item, and so does one with nothing to
    // step back to.
    if (state.position.inSeconds > 3 || !queueService.hasPrevious) {
      await seekTo(Duration.zero);
      return;
    }
    _beginNewPlaybackSource('the viewer moved to the previous item');
    final queued = queueService.items;
    final index = queueService.currentIndex;
    _requestReplacement(
      index > 0 ? queued[index - 1] : (queued.isEmpty ? null : queued.last),
    );
    _forgetMediaSource();
    await _stopAndReportCurrent(skipQueueChange: true);
    _resetBackendSelectionLock();
    queueService.previous();
    await _playCurrentItem();
  }

  Future<void> playFromQueue(int index) async {
    final occurrence = queueService.occurrenceIdentityAt(index);
    if (occurrence == null) return;
    _beginNewPlaybackSource('the viewer selected another queued item');
    final intent = _viewerIntentGeneration;
    bool isReplacement() =>
        intent == _viewerIntentGeneration &&
        !identical(occurrence, queueService.currentOccurrenceIdentity) &&
        queueService.indexOfOccurrence(occurrence) >= 0;
    _forgetMediaSource();
    _pendingQueueReplacement = isReplacement;
    try {
      final stop = _stopAndReportCurrent(skipQueueChange: true);
      final stoppingToken = _playbackSessionToken;
      await stop;
      // A server-ended stop may already have closed and released the queue.
      if (intent != _viewerIntentGeneration ||
          stoppingToken != _playbackSessionToken) {
        return;
      }
      final selectedIndex = queueService.indexOfOccurrence(occurrence);
      if (selectedIndex < 0) {
        if (!_endingByServer) _notifySessionEnded();
        return;
      }
      if (!identical(occurrence, queueService.currentOccurrenceIdentity)) {
        _replacementRequests++;
      }
      _resetBackendSelectionLock();
      queueService.jumpTo(selectedIndex);
    } finally {
      _clearPendingQueueReplacement(isReplacement);
    }
    await _playCurrentItem();
  }

  /// Whether the video queue's shuffle and repeat may change now: not while a
  /// start, stop or advance owns the queue cursor. The legacy [toggleShuffle] and
  /// [toggleRepeat] (audio, CarPlay, MPRIS) keep their existing contracts.
  bool get canChangeQueueModes =>
      queueService.currentOccurrenceIdentity != null &&
      !bringupState.phase.isInProgress &&
      _stopInFlight == null &&
      !_isAutoNexting &&
      !_isManualNexting;

  /// Returns whether the change was made.
  bool tryToggleQueueShuffle() {
    if (!canChangeQueueModes || queueService.length < 2) return false;
    toggleShuffle();
    return true;
  }

  bool tryToggleQueueRepeat() {
    if (!canChangeQueueModes) return false;
    toggleRepeat();
    return true;
  }

  void toggleRepeat() {
    queueService.toggleRepeat();
    state.setRepeatMode(queueService.repeatMode);
    unawaited(_syncBackendRepeatModeIfSupported());
  }

  Future<void> _syncBackendRepeatModeIfSupported() async {
    final dynamic backend = _backend;
    if (backend == null) return;
    try {
      await backend.setRepeatMode(queueService.repeatMode);
    } catch (_) {}
  }

  void toggleShuffle() {
    queueService.toggleShuffle();
    state.setShuffled(queueService.isShuffled);
  }

  /// Runs a track change with progress reporting paused, so a progress tick
  /// can't report the new selection against the old play session.
  Future<void> _withProgressPaused(Future<void> Function() action) async {
    _stopProgressTimer();
    try {
      await action();
    } finally {
      if (_progressTimer == null && _currentResolution != null) {
        _startProgressTimer();
      }
    }
  }

  Future<void> changeAudioTrack(
    int streamIndex, {
    bool userInitiated = true,
  }) => _withProgressPaused(() async {
    _audioStreamIndex = streamIndex;
    _audioSelectionExplicit = true;

    final currentItem = queueService.currentItem;
    if (currentItem != null) {
      final itemId = MediaStreamResolver.extractItemId(currentItem);
      onAudioTrackChanged?.call(itemId, streamIndex >= 0 ? streamIndex : null);
      if (userInitiated) onAudioTrackSelected?.call(itemId, streamIndex);
    }

    final streams = _currentMediaStreams;
    String? selectedCodec;
    if (streams.isNotEmpty) {
      final selectedStream = streams.firstWhere(
        (s) => s['Type'] == 'Audio' && s['Index'] == streamIndex,
        orElse: () => const <String, dynamic>{},
      );
      selectedCodec = selectedStream['Codec'] as String?;
      if (selectedStream.isNotEmpty) {
        _lastExplicitAudioLanguage = _extractLanguage(selectedStream);
        _lastExplicitAudioIndex = streamIndex;
        _lastExplicitAudioTitle = _extractTrackTitle(selectedStream);
      }
    }

    if (_isOfflinePlayback) {
      final mpvId = _mpvTrackIdForStream(streamIndex, 'Audio');
      if (mpvId != null) {
        await _backend?.setAudioTrack(mpvId);
      } else {
        _waitAndApplyTrackSelections(_playbackSessionToken);
      }
    } else if (_currentResolution?.playMethod == StreamPlayMethod.directPlay &&
        (_backend?.supportsDirectPlayAudioSwitch ?? false) &&
        !_videoWithholdsAudioCodec(
          _backend?.getDeviceProfile(),
          selectedCodec,
        )) {
      // Every embedded track is already in a direct-played stream, so a
      // re-resolve would tear the player down and rebuild it for a track it
      // already has. The next progress report carries the new index anyway.
      final ordinal = _mpvTrackIdForStream(streamIndex, 'Audio');
      if (ordinal != null) {
        await _backend?.setAudioTrack(ordinal);
      } else {
        await _reResolveAtCurrentPosition();
      }
    } else {
      await _reResolveAtCurrentPosition();
    }
  });

  /// Whether [profile] keeps [codec] out of video direct play while music
  /// still direct plays it, which is how a codec the user has the server
  /// convert shows up.
  static bool _videoWithholdsAudioCodec(
    Map<String, dynamic>? profile,
    String? codec,
  ) {
    final entries = profile?['DirectPlayProfiles'];
    if (codec == null || codec.isEmpty || entries is! List) return false;
    final lowered = codec.toLowerCase();
    bool lists(String type) => entries.any(
      (entry) =>
          entry is Map &&
          entry['Type'] == type &&
          (entry['AudioCodec'] as String? ?? '')
              .split(',')
              .any((c) => c.trim().toLowerCase() == lowered),
    );
    return lists('Audio') && !lists('Video');
  }

  static String? _sourceVideoCodec(StreamResolutionResult resolution) {
    final codec = resolution.mediaStreams
        .where((s) => s['Type'] == 'Video')
        .firstOrNull?['Codec'];
    return codec is String ? codec.toLowerCase() : null;
  }

  static bool _reencodesVideo(String reason) {
    final lowered = reason.toLowerCase();
    return lowered.contains('video') ||
        lowered.contains('bitrate') ||
        lowered.contains('resolution') ||
        lowered == 'refframesnotsupported';
  }

  static const _bitmapSubCodecs = {
    'pgs',
    'pgssub',
    'dvbsub',
    'dvdsub',
    'hdmv_pgs_subtitle',
    'dvd_subtitle',
    'dvb_subtitle',
    'xsub',
  };
  static const _assSubCodecs = {'ass', 'ssa'};

  bool _isSubtitleBitmap(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isEmpty) return false;
    final sub = streams
        .where((s) => s['Type'] == 'Subtitle')
        .firstWhere(
          (s) => s['Index'] == streamIndex,
          orElse: () => <String, dynamic>{},
        );
    final codec = ((sub['Codec'] as String?) ?? '').toLowerCase();
    return _bitmapSubCodecs.contains(codec);
  }

  /// Every way the picture can arrive with this subtitle already in it, so
  /// turning the track off in the player would leave it on screen. A bitmap
  /// subtitle the backend can't draw counts too, since asking for it is what
  /// made the server burn it in.
  bool _subtitleIsBurnedIntoVideo(int? streamIndex) =>
      (streamIndex != null &&
          streamIndex >= 0 &&
          _isSubtitleBitmap(streamIndex) &&
          !(_backend?.canRenderBitmapSubtitles ?? false)) ||
      _isSubtitleBurnedIn(streamIndex);

  static final _urlSubtitleIndex = RegExp(r'[?&]subtitlestreamindex=(\d+)');

  /// Whether the server is painting [streamIndex] into the video itself.
  ///
  /// Not every server says so in the stream URL, so the delivery method the
  /// media source reports is asked as well. Missing it leaves the client
  /// drawing its own copy over the one already in the picture. Only a
  /// transcode can burn anything in, so that second answer is not worth
  /// reading on any other play method, where a stream can carry a delivery
  /// method describing what a transcode would have done.
  ///
  /// Jellyfin leaves SubtitleMethod=Encode on transcode URLs even with
  /// subtitles off, so the URL only counts for the track it names.
  bool _isSubtitleBurnedIn(int? streamIndex) {
    if (streamIndex != null &&
        streamIndex >= 0 &&
        _currentResolution?.playMethod == StreamPlayMethod.transcode) {
      for (final s in _currentMediaStreams) {
        if (s['Type'] != 'Subtitle') continue;
        if (s['Index'] != streamIndex) continue;
        final method = (s['DeliveryMethod'] as String?)?.trim().toLowerCase();
        if (method == 'encode') return true;
        break;
      }
    }
    final url = _currentResolution?.streamUrl.toLowerCase() ?? '';
    if (!url.contains('subtitlemethod=encode')) return false;
    final named = int.tryParse(
      _urlSubtitleIndex.firstMatch(url)?.group(1) ?? '',
    );
    return named != null && (streamIndex == null || streamIndex == named);
  }

  bool _isSubtitleExternal(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isEmpty) return false;
    for (final s in streams) {
      if (s['Type'] != 'Subtitle') continue;
      if (s['Index'] != streamIndex) continue;
      return s['IsExternal'] == true;
    }
    return false;
  }

  String? _subtitleLanguageForStream(int streamIndex) => _extractLanguage(
    _currentMediaStreams
        .where((s) => s['Type'] == 'Subtitle' && s['Index'] == streamIndex)
        .firstOrNull,
  );

  String? _subtitleCodecForStream(int streamIndex) {
    final streams = _currentMediaStreams;
    if (streams.isNotEmpty) {
      for (final stream in streams) {
        if (stream['Type'] != 'Subtitle') continue;
        if (stream['Index'] != streamIndex) continue;
        final codec = stream['Codec'] as String?;
        if (codec != null && codec.isNotEmpty) {
          return codec.toLowerCase();
        }
      }
    }

    final externals = _currentResolution?.externalSubtitles ?? const [];
    for (final sub in externals) {
      if (sub.streamIndex != streamIndex) continue;
      if (sub.codec.isNotEmpty) {
        return sub.codec.toLowerCase();
      }
    }

    return null;
  }

  String? _externalSubtitleUrlForStream(int streamIndex) {
    final externals = _currentResolution?.externalSubtitles ?? const [];
    for (final sub in externals) {
      if (sub.streamIndex != streamIndex) continue;
      if (sub.deliveryUrl.isNotEmpty) {
        return _ensureSubtitleApiKey(sub.deliveryUrl);
      }
    }

    final streams = _currentMediaStreams;
    for (final stream in streams) {
      if (stream['Type'] != 'Subtitle') continue;
      if (stream['Index'] != streamIndex) continue;

      final deliveryUrl = (stream['DeliveryUrl'] as String?)?.trim();
      if (deliveryUrl == null || deliveryUrl.isEmpty) {
        continue;
      }

      if (deliveryUrl.startsWith('http://') ||
          deliveryUrl.startsWith('https://')) {
        return deliveryUrl;
      }

      final streamUrl = _currentResolution?.streamUrl;
      if (streamUrl == null || streamUrl.isEmpty) {
        return deliveryUrl;
      }

      final baseUri = Uri.tryParse(streamUrl);
      if (baseUri == null) {
        return deliveryUrl;
      }

      return _ensureSubtitleApiKey(baseUri.resolve(deliveryUrl).toString());
    }

    return null;
  }

  /// Use original embedded track numbers only during direct play.
  int? _secondaryEmbeddedTrackId(int streamIndex) {
    if (_currentResolution?.playMethod != StreamPlayMethod.directPlay ||
        _embeddedSubtitlesUnavailable || _isSubtitleExternal(streamIndex)) {
      return null;
    }
    return _mpvTrackIdForStream(streamIndex, 'Subtitle');
  }

  /// Returns the server's subtitle file URL for this stream, using an extracted
  /// embedded text track when no external file URL is available.
  String? _secondarySubtitleUrlForStream(int streamIndex) {
    final sidecar = _externalSubtitleUrlForStream(streamIndex);
    if (sidecar != null && sidecar.isNotEmpty) return sidecar;
    final embedded =
        _currentResolution?.embeddedTextSubtitles ?? const <ExternalSubtitle>[];
    for (final sub in embedded) {
      if (sub.streamIndex == streamIndex) {
        return _ensureSubtitleApiKey(sub.deliveryUrl);
      }
    }
    return null;
  }

  String _ensureSubtitleApiKey(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    final hasApiKey = uri.queryParameters.keys.any(
      (k) => k.toLowerCase() == 'api_key',
    );
    if (hasApiKey) return url;
    final streamUrl = _currentResolution?.streamUrl;
    if (streamUrl == null || streamUrl.isEmpty) return url;
    final baseUri = Uri.tryParse(streamUrl);
    if (baseUri == null) return url;
    final resolvedUri = baseUri.resolveUri(uri);
    if (resolvedUri.scheme != baseUri.scheme ||
        resolvedUri.host != baseUri.host ||
        resolvedUri.port != baseUri.port) {
      return url;
    }
    final tokenEntry = baseUri.queryParameters.entries.firstWhere(
      (entry) => entry.key.toLowerCase() == 'api_key',
      orElse: () => const MapEntry('', ''),
    );
    if (tokenEntry.key.isEmpty || tokenEntry.value.isEmpty) return url;
    final mergedParams = <String, String>{
      ...uri.queryParameters,
      tokenEntry.key: tokenEntry.value,
    };
    return uri.replace(queryParameters: mergedParams).toString();
  }

  SubtitleRendererMode _subtitleRendererModeForStream(int streamIndex) {
    final codec = _subtitleCodecForStream(streamIndex);
    if (codec != null && _assSubCodecs.contains(codec)) {
      return SubtitleRendererMode.assOverlay;
    }
    return SubtitleRendererMode.native;
  }

  Future<void> _applySubtitleRendererModeForStream(int streamIndex) async {
    final mode = _subtitleRendererModeForStream(streamIndex);
    if (_subtitleRendererMode == mode) {
      return;
    }
    await _backend?.setSubtitleRendererMode(mode);
    _subtitleRendererMode = mode;
  }

  Future<void> _resetSubtitleRendererMode() async {
    if (_subtitleRendererMode == SubtitleRendererMode.native) {
      return;
    }
    await _backend?.setSubtitleRendererMode(SubtitleRendererMode.native);
    _subtitleRendererMode = SubtitleRendererMode.native;
  }

  /// Pass `userInitiated: false` when reapplying the track already playing, so
  /// it isn't mistaken for the viewer choosing it.
  ///
  /// [refreshStreams] is for a subtitle added to the item after this session
  /// resolved, which the stream list this session carries has never seen.
  Future<void> changeSubtitleTrack(
    int streamIndex, {
    bool userInitiated = true,
    bool refreshStreams = false,
  }) => _withProgressPaused(
    () => _changeSubtitleTrackInner(
      streamIndex,
      userInitiated: userInitiated,
      refreshStreams: refreshStreams,
      brief:
          !userInitiated &&
          _briefSubtitle &&
          streamIndex == _subtitleStreamIndex,
    ),
  );

  /// Selects a secondary SRT or WebVTT track. Passing null, or the current primary
  /// track, turns secondary subtitles off.
  Future<void> changeSecondarySubtitleTrack(int? streamIndex) async {
    final selectedIndex = streamIndex == _subtitleStreamIndex
        ? null
        : streamIndex;
    if (selectedIndex != null && !canUseAsSecondarySubtitle(selectedIndex)) {
      throw StateError('Selected subtitle has no supported sidecar delivery');
    }
    _secondarySubtitleStreamIndex = selectedIndex;
    final item = queueService.currentItem;
    if (item != null) {
      final itemId = MediaStreamResolver.extractItemId(item);
      if (itemId.isNotEmpty) {
        final selectedStream = selectedIndex == null
            ? null
            : _currentMediaStreams
                .where((s) => s['Type'] == 'Subtitle' && s['Index'] == selectedIndex)
                .firstOrNull;
        await onSecondarySubtitleTrackSelected?.call(
          itemId,
          selectedIndex ?? -1,
          selectedStream,
        );
      }
    }
    await _pushSecondarySubtitleSelection();
  }

  Future<void> setSecondarySubtitleDelay(double seconds) async {
    _secondarySubtitleDelaySeconds = seconds
        .clamp(
          -secondarySubtitleMaxDelaySeconds,
          secondarySubtitleMaxDelaySeconds,
        )
        .toDouble();
    await _backend?.setSecondarySubtitleDelay(_secondarySubtitleDelaySeconds);
  }

  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {
    _secondarySubtitleFontSize = fontSize?.clamp(6.0, 72.0).toDouble();
    _secondarySubtitleTextColor = textColor;
    final offset = verticalOffset ?? defaultSecondarySubtitleOffset;
    _secondarySubtitleOffset = clampSecondarySubtitleOffset(offset);
    await _backend?.configureSecondarySubtitleStyle(
      fontSize: _secondarySubtitleFontSize,
      verticalOffset: _secondarySubtitleOffset,
      textColor: _secondarySubtitleTextColor,
    );
  }

  Future<void> _pushSecondarySubtitleSelection() async {
    final index = _secondarySubtitleStreamIndex;
    if (index == null || !canUseAsSecondarySubtitle(index)) {
      _secondarySubtitleStreamIndex = null;
      await _backend?.setSecondarySubtitle();
      return;
    }
    await _backend?.setSecondarySubtitle(
      url: _secondarySubtitleUrlForStream(index),
      codec: _subtitleCodecForStream(index),
      language: _subtitleLanguageForStream(index),
      embeddedTrackId: _secondaryEmbeddedTrackId(index),
    );
    await _backend?.setSecondarySubtitleDelay(_secondarySubtitleDelaySeconds);
    await _backend?.configureSecondarySubtitleStyle(
      fontSize: _secondarySubtitleFontSize,
      verticalOffset: _secondarySubtitleOffset,
      textColor: _secondarySubtitleTextColor,
    );
  }

  /// Whether [streamIndex] can come up in the running stream as it is, with no
  /// restart and nothing burned into the picture.
  bool canShowSubtitleWithoutRestart(int streamIndex) {
    final backend = _backend;
    if (backend == null) return false;
    final isBitmap = _isSubtitleBitmap(streamIndex);
    if (isBitmap && !backend.canRenderBitmapSubtitles) return false;
    if (_isOfflinePlayback) return true;
    if (!backend.supportsRuntimeTrackSelection) return false;
    return switch (_currentResolution?.playMethod) {
      StreamPlayMethod.directPlay => true,
      StreamPlayMethod.transcode || StreamPlayMethod.directStream =>
        !isBitmap &&
            !_subtitleIsBurnedIntoVideo(_subtitleStreamIndex) &&
            _mpvTrackIdForStream(streamIndex, 'Subtitle') != null,
      _ => false,
    };
  }

  bool get briefSubtitleShowing => _briefSubtitle;

  /// Puts [streamIndex] up for a moment, after a short rewind say, without it
  /// counting as the viewer's pick. Nothing is saved and the next episode
  /// doesn't inherit it. Only for a track [canShowSubtitleWithoutRestart]
  /// allows.
  Future<void> showSubtitleBriefly(int streamIndex) {
    _subtitleIndexBeforeBrief = _subtitleStreamIndex;
    _briefSubtitle = true;
    return _withProgressPaused(
      () => _changeSubtitleTrackInner(streamIndex, brief: true),
    );
  }

  /// Takes the track [showSubtitleBriefly] put up back down, unless the viewer
  /// picked a track since.
  Future<void> endBriefSubtitle() {
    if (!_briefSubtitle) return Future<void>.value();
    _briefSubtitle = false;
    return _withProgressPaused(() async {
      _subtitleStreamIndex = _subtitleIndexBeforeBrief;
      await _resetSubtitleRendererMode();
      await _backend?.disableSubtitleTrack();
    });
  }

  Future<void> _changeSubtitleTrackInner(
    int streamIndex, {
    bool userInitiated = true,
    bool refreshStreams = false,
    bool brief = false,
  }) async {
    if (_secondarySubtitleStreamIndex == streamIndex) {
      await changeSecondarySubtitleTrack(null);
    }
    final previousSubtitleStreamIndex = _subtitleStreamIndex;
    final isBitmap = _isSubtitleBitmap(streamIndex);
    _subtitleStreamIndex = streamIndex;

    if (!brief) {
      _briefSubtitle = false;
      final currentItem = queueService.currentItem;
      if (currentItem != null) {
        final itemId = MediaStreamResolver.extractItemId(currentItem);
        onSubtitleTrackChanged?.call(
          itemId,
          streamIndex >= 0 ? streamIndex : null,
        );
        if (userInitiated) onSubtitleTrackSelected?.call(itemId, streamIndex);
      }

      _subtitleSelectionExplicit = streamIndex >= 0;
      _lastExplicitSubtitleEnabled = streamIndex >= 0;
      if (streamIndex >= 0) {
        final streams = _currentMediaStreams;
        if (streams.isNotEmpty) {
          final selectedStream = streams.firstWhere(
            (s) => s['Type'] == 'Subtitle' && s['Index'] == streamIndex,
            orElse: () => const <String, dynamic>{},
          );
          if (selectedStream.isNotEmpty) {
            _lastExplicitSubtitleLanguage = _extractLanguage(selectedStream);
            _lastExplicitSubtitleStream = selectedStream;
          }
        }
      } else {
        _lastExplicitSubtitleLanguage = null;
      }
    }

    await _applySubtitleRendererModeForStream(streamIndex);

    // Every branch below resolves the track through the stream list this
    // session was built from, so an index the server added since then finds
    // nothing and the selection quietly does nothing. Re-resolving rebuilds
    // the list first and carries the index into it.
    if (refreshStreams && !_isOfflinePlayback) {
      await _reResolveAtCurrentPosition();
      return;
    }

    if (!_isOfflinePlayback &&
        !(_backend?.supportsRuntimeTrackSelection ?? true)) {
      final canRenderBitmap = _backend?.canRenderBitmapSubtitles ?? false;
      await _reResolveAtCurrentPosition(
        forceTranscode: isBitmap && !canRenderBitmap,
      );
      return;
    }

    if (_currentResolution?.playMethod == StreamPlayMethod.directPlay ||
        _isOfflinePlayback) {
      final isExternal = _isSubtitleDeliveredExternally(streamIndex);
      if (isBitmap && !(_backend?.canRenderBitmapSubtitles ?? false)) {
        await _backend?.disableSubtitleTrack();
        if (!_isOfflinePlayback) {
          await _reResolveToBurnSubtitle(previousSubtitleStreamIndex);
        }
        return;
      }
      if (isExternal) {
        _waitAndApplyTrackSelections(_playbackSessionToken);
        return;
      }
      final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
      if (mpvId != null) {
        await _backend?.setSubtitleTrack(
          mpvId,
          isBitmapSubtitle: isBitmap,
          subtitleCodec: _subtitleCodecForStream(streamIndex),
          isExternalSubtitle: isExternal,
          externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
        );
      } else {
        _waitAndApplyTrackSelections(_playbackSessionToken);
      }
    } else if (_currentResolution?.playMethod == StreamPlayMethod.transcode ||
        _currentResolution?.playMethod == StreamPlayMethod.directStream) {
      final previousWasBurned = _subtitleIsBurnedIntoVideo(
        previousSubtitleStreamIndex,
      );
      if (previousWasBurned && !isBitmap) {
        await _backend?.disableSubtitleTrack();
        await _reResolveAtCurrentPosition();
        return;
      }
      if (isBitmap) {
        await _reResolveToBurnSubtitle(previousSubtitleStreamIndex);
        return;
      }

      final shouldPreferRuntimeTrackSelection =
          _backend?.supportsRuntimeTrackSelection ?? false;
      if (shouldPreferRuntimeTrackSelection) {
        final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
        if (mpvId != null) {
          await _backend?.setSubtitleTrack(
            mpvId,
            isBitmapSubtitle: isBitmap,
            subtitleCodec: _subtitleCodecForStream(streamIndex),
            isExternalSubtitle: _isSubtitleDeliveredExternally(streamIndex),
            externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
          );
          return;
        }
      }

      // Not selectable in the current stream (e.g. embedded sub the server
      // didn't re-deliver externally): restart with the sub burned in.
      await _reResolveToBurnSubtitle(previousSubtitleStreamIndex);
    } else {
      await _reResolveAtCurrentPosition();
    }
  }

  // A server that won't re-encode the video turns a burned-in subtitle down.
  // Once the player shows why, the previous subtitle comes back and the video
  // carries on from the same spot.
  Future<void> _reResolveToBurnSubtitle(int? previousIndex) async {
    final item = queueService.currentItem;
    final wasPlaying = _backend?.isPlaying ?? state.isPlaying;
    try {
      await _reResolveAtCurrentPosition(forceTranscode: true);
    } catch (_) {
      if (item == null ||
          !identical(item, queueService.currentItem) ||
          _bringupState.phase != PlaybackBringupPhase.failed) {
        rethrow;
      }
      _subtitleStreamIndex = previousIndex;
      onSubtitleTrackChanged?.call(
        MediaStreamResolver.extractItemId(item),
        previousIndex != null && previousIndex >= 0 ? previousIndex : null,
      );
      await _reResolveAtCurrentPosition(autoPlay: wasPlaying);
    }
  }

  Future<void> disableSubtitles() => _withProgressPaused(() async {
    final previousWasBurned = _subtitleIsBurnedIntoVideo(_subtitleStreamIndex);
    _briefSubtitle = false;
    _subtitleStreamIndex = -1;
    _lastExplicitSubtitleEnabled = false;
    _lastExplicitSubtitleLanguage = null;

    final currentItem = queueService.currentItem;
    if (currentItem != null) {
      onSubtitleTrackSelected?.call(
        MediaStreamResolver.extractItemId(currentItem),
        -1,
      );
    }

    await _resetSubtitleRendererMode();
    if (previousWasBurned || (!_isOfflinePlayback &&
        !(_backend?.supportsRuntimeTrackSelection ?? true))) {
      await _reResolveAtCurrentPosition();
      return;
    }
    await _backend?.disableSubtitleTrack();
  });

  Future<void> changeBitrate(int? mbps) async {
    _maxBitrateOverrideMbps = mbps;
    await _reResolveAtCurrentPosition(
      forceTranscode: mbps != null,
      replanReason: ReplanReason.qualityChange,
    );
  }

  /// Serializes re-resolves so rapid track switches can't tear down the same
  /// session twice or race two restarts.
  Future<void> _reResolveAtCurrentPosition({
    bool forceTranscode = false,
    // Refuses direct play but leaves the server free to remux rather than
    // re-encode. [forceTranscode] refuses the remux too, which is a much
    // heavier ask and is only what a bitrate cap or a burned-in subtitle
    // needs.
    bool disableDirectPlay = false,
    bool isErrorRecovery = false,
    // Named only by the error-recovery paths, which is what the log needs to
    // tell an automatic teardown from one the viewer asked for.
    String reason = 'track-change',
    // Live recovery passes false: its own budget already paces the re-resolve
    // attempts, and the nested transcode retry this would otherwise trigger
    // on a startup failure doubles an attempt into two and forces a re-encode
    // the budget deliberately leaves optional.
    bool allowStartupRecovery = true,
    // Why, for a resolver that can replan (see [StreamReplanner]). Null is a
    // track change, or a failure for an error recovery.
    ReplanReason? replanReason,
    // Where the new stream starts, when not where playback is (a seek).
    Duration? atPosition,
    // Whether it plays once open. Null keeps what the player was doing.
    bool? autoPlay,
    // Retires obsolete recovery after queue waits and asynchronous teardown.
    bool Function()? shouldProceed,
    // Latest viewer intent takes precedence over an earlier autoplay snapshot.
    bool Function()? autoPlayIntent,
  }) {
    final previous = _reResolveQueue;
    final backgroundStops = _backgroundStops;

    final run = () async {
      if (previous != null) {
        try {
          await previous;
        } catch (_) {}
      }

      if (backgroundStops != _backgroundStops) return;
      if (shouldProceed != null && !shouldProceed()) return;

      final autoPlayAfterResolve =
          autoPlayIntent?.call() ??
          autoPlay ??
          (isErrorRecovery ? true : (_backend?.isPlaying ?? state.isPlaying));

      await _reResolveNow(
        forceTranscode: forceTranscode,
        disableDirectPlay: disableDirectPlay,
        isErrorRecovery: isErrorRecovery,
        autoPlayAfterResolve: autoPlayAfterResolve,
        reason: reason,
        allowStartupRecovery: allowStartupRecovery,
        replanReason:
            replanReason ??
            (isErrorRecovery ? ReplanReason.failure : ReplanReason.trackChange),
        atPosition: atPosition,
        shouldProceed: shouldProceed,
        autoPlayIntent: autoPlayIntent,
      );
    }();

    _reResolveQueue = run;
    return run;
  }

  Future<void> _reResolveNow({
    required bool forceTranscode,
    bool disableDirectPlay = false,
    required bool isErrorRecovery,
    required bool autoPlayAfterResolve,
    required String reason,
    bool allowStartupRecovery = true,
    ReplanReason replanReason = ReplanReason.trackChange,
    Duration? atPosition,
    bool Function()? shouldProceed,
    bool Function()? autoPlayIntent,
  }) async {
    if (shouldProceed != null && !shouldProceed()) return;
    // A re-resolve stops the backend, reports the stop and kills the server
    // job, so it is one of the few things that can clear the player's
    // playlist mid-playback. Naming the caller is what tells that apart from
    // a stop the user asked for.
    _diagnosticLogger?.call(
      'Re-resolving for $reason: forceTranscode=$forceTranscode '
      'errorRecovery=$isErrorRecovery live=$_currentItemIsLive '
      'playMethod='
      '${(_currentResolution ?? _lastPlaybackResolution)?.playMethod.name ?? 'none'}',
    );
    final backendPos = _mediaPosition(_backend?.position ?? Duration.zero);
    // A re-resolve opens a brand new stream. For live that stream starts at
    // zero, so carrying the old playhead forward asks it to resume past its
    // own end and it reports completion the moment it is ready.
    final currentPos = _currentItemIsLive
        ? Duration.zero
        : atPosition ??
              Duration(
                microseconds: [
                  backendPos.inMicroseconds,
                  state.position.inMicroseconds,
                  _lastKnownPosition.inMicroseconds,
                ].reduce((a, b) => a > b ? a : b),
              );
    _stopProgressTimer();
    final item = queueService.currentItem ?? _lastPlaybackItem;
    final resolution = _currentResolution ?? _lastPlaybackResolution;
    final reportedPos = _positionToReport(currentPos, resolution);
    final progressGeneration = _progressGeneration;
    if (progressGeneration != null) {
      _retireProgressGeneration(progressGeneration, reportedPos);
    }
    _currentResolution = null;
    // A resolver that can move this session to the new stream keeps it: no
    // stop is reported and no transcode killed, and the retired progress
    // generation never reports one late either.
    final replanFrom =
        item != null && resolution != null && _replannerFor(resolution) != null
        ? resolution
        : null;
    if (replanFrom != null) {
      _replannedResolutions[replanFrom] = true;
      progressGeneration?.replanned = true;
    }

    // Stop the backend before tearing down the server session so the old
    // player can't fetch segments of a killed transcode and surface a
    // spurious source error. The flag stays set through the whole teardown
    // and the resolve after it, until the new source opens, because the
    // dying player's error events arrive asynchronously.
    final teardownEpoch = _itemEpoch;
    final teardownToken = _playbackSessionToken;
    _teardownEpoch = teardownEpoch;
    _reResolveStoppingOldPlayer = true;
    _lastStartPosition = currentPos;
    _lastStartAutoPlay = autoPlayAfterResolve;
    void endTeardown() {
      if (_teardownEpoch != teardownEpoch) return;
      _reResolveStoppingOldPlayer = false;
      _teardownEpoch = null;
    }

    try {
      await _backend?.stop();
    } catch (_) {}

    if (item != null && resolution != null && replanFrom == null) {
      final stopReport = _service?.onPlaybackStop(
        item,
        resolution,
        reportedPos,
        releaseLiveStream: _claimLiveStreamRelease(resolution),
      );
      if (resolution.playMethod == StreamPlayMethod.directPlay) {
        // No server-side job to tear down, so don't delay the restart.
        if (stopReport != null) {
          unawaited(stopReport.catchError((_) {}));
        }
      } else {
        // The server kills the old encoder job on the stop report. The
        // ActiveEncodings delete is the deterministic backstop, since the
        // stop report is skipped for audiobooks and can fail transiently.
        try {
          await Future.wait([
            if (stopReport != null) stopReport,
            if (_service != null) _service!.stopTranscoding(resolution),
          ]).timeout(const Duration(seconds: 3));
        } catch (_) {}
      }
    }

    // A stop or another item came in during the teardown. Going on would open
    // the stream again after it, in the background when Home was that stop.
    final overtaken = teardownToken != _playbackSessionToken;
    if (overtaken || (shouldProceed != null && !shouldProceed())) {
      endTeardown();
      return;
    }

    if (!isErrorRecovery) {
      _lastTrackSwitchReResolveAt = DateTime.now();
      _transcodeSwitchRecoveryConsumed = false;
    }

    try {
      await _playCurrentItem(
        startPosition: currentPos,
        enableDirectPlay: !forceTranscode && !disableDirectPlay,
        enableDirectStream: !forceTranscode,
        autoPlay: autoPlayIntent?.call() ?? autoPlayAfterResolve,
        autoPlayIntent: autoPlayIntent,
        allowStartupRecovery: allowStartupRecovery,
        replanFrom: replanFrom,
        replanReason: replanReason,
        reopening: true,
      );
    } finally {
      endTeardown();
    }
  }

  Future<void> _applyStoredTrackSelections(
    int sessionToken, {
    Duration? restorePosition,
  }) async {
    if (sessionToken != _playbackSessionToken) return;
    final shouldRestore =
        restorePosition != null && restorePosition > Duration.zero;

    // Transcoded/remuxed streams carry only the server-selected audio track
    // (AudioStreamIndex is baked into the stream URL), so applying the
    // Jellyfin ordinal as a player track id would select a nonexistent track.
    if (_audioStreamIndex != null && !_embeddedTracksStripped) {
      final mpvId = _mpvTrackIdForStream(_audioStreamIndex!, 'Audio');
      if (mpvId != null && mpvId > 0) {
        await _backend?.setAudioTrack(mpvId);
        if (sessionToken != _playbackSessionToken) return;
      }
    }
    final isBurnedIn = _isSubtitleBurnedIn(_subtitleStreamIndex);
    if (isBurnedIn) {
      await _resetSubtitleRendererMode();
      await _backend?.disableSubtitleTrack();
    } else if (_subtitleStreamIndex != null && _subtitleStreamIndex! >= 0) {
      final isBitmap = _isSubtitleBitmap(_subtitleStreamIndex!);
      final canRenderBitmap = _backend?.canRenderBitmapSubtitles ?? false;
      if (isBitmap && !canRenderBitmap) {
        if (_subtitleSelectionExplicit &&
            _currentResolution?.playMethod == StreamPlayMethod.directPlay &&
            !_isOfflinePlayback) {
          await _reResolveAtCurrentPosition(forceTranscode: true);
        } else {
          await _resetSubtitleRendererMode();
          await _backend?.disableSubtitleTrack();
        }
      } else {
        await _applySubtitleRendererModeForStream(_subtitleStreamIndex!);
        if (sessionToken != _playbackSessionToken) return;
        final mpvId = _mpvTrackIdForStream(_subtitleStreamIndex!, 'Subtitle');
        if (mpvId != null) {
          await _backend?.setSubtitleTrack(
            mpvId,
            isBitmapSubtitle: isBitmap,
            subtitleCodec: _subtitleCodecForStream(_subtitleStreamIndex!),
            isExternalSubtitle: _isSubtitleDeliveredExternally(
              _subtitleStreamIndex!,
            ),
            externalSubtitleUrl: _externalSubtitleUrlForStream(
              _subtitleStreamIndex!,
            ),
          );
          if (sessionToken != _playbackSessionToken) return;
        }
      }
    } else if (_subtitleStreamIndex == -1) {
      await _resetSubtitleRendererMode();
      await _backend?.disableSubtitleTrack();
    }

    if (shouldRestore) {
      await Future.delayed(const Duration(milliseconds: 150));
      if (sessionToken != _playbackSessionToken) return;
      final pos = _backend != null
          ? _mediaPosition(_backend!.position)
          : state.position;
      final regressedBy = restorePosition - pos;
      if (regressedBy > const Duration(seconds: 2)) {
        await _backend?.seekTo(_playerPosition(restorePosition));
      }
    }
  }

  void _waitAndApplyTrackSelections(
    int sessionToken, {
    Duration? restorePosition,
  }) {
    _backend?.waitForTracksReady().then((_) async {
      if (sessionToken != _playbackSessionToken) return;

      // Always wait for external subtitles to load before setting tracks to avoid auto-selection/re-prepare races
      if (_currentResolution?.externalSubtitles.isNotEmpty ?? false) {
        await _externalSubsLoaded;
        if (sessionToken != _playbackSessionToken) return;
      }

      _applyStoredTrackSelections(
        sessionToken,
        restorePosition: restorePosition,
      );
    });
  }

  void _waitAndDisableSubtitles(int sessionToken, {bool force = false}) {
    _backend?.waitForTracksReady().then((_) {
      if (sessionToken != _playbackSessionToken) return;
      if (!force &&
          _subtitleStreamIndex != null &&
          _subtitleStreamIndex! >= 0) {
        return;
      }
      _backend?.disableSubtitleTrack();
    });
  }

  void _waitAndApplyExternalSubtitle(
    int sessionToken,
    StreamResolutionResult resolution,
  ) {
    _waitForTracksAndExternals().then((_) async {
      if (sessionToken != _playbackSessionToken) return;
      final streamIndex = _subtitleStreamIndex;
      if (streamIndex == null || streamIndex < 0) return;
      if (!_isSubtitleDeliveredExternally(streamIndex)) return;
      final mpvId = _mpvTrackIdForStream(streamIndex, 'Subtitle');
      if (mpvId == null) return;
      await _applySubtitleRendererModeForStream(streamIndex);
      if (sessionToken != _playbackSessionToken) return;
      await _backend?.setSubtitleTrack(
        mpvId,
        isBitmapSubtitle: _isSubtitleBitmap(streamIndex),
        subtitleCodec: _subtitleCodecForStream(streamIndex),
        isExternalSubtitle: true,
        externalSubtitleUrl: _externalSubtitleUrlForStream(streamIndex),
      );
    });
  }

  void _waitAndAddExternalSubtitles(
    int sessionToken,
    StreamResolutionResult resolution,
  ) {
    final completer = Completer<void>();
    _externalSubsLoaded = completer.future;
    final backend = _backend;
    if (backend == null) {
      completer.complete();
      return;
    }

    final embeddedSubCount = TrackOrdinalMapper.embeddedSubtitleCount(
      mediaStreams: _currentMediaStreams,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );
    final subsToAdd = TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: _currentMediaStreams,
      externalSubtitles: resolution.externalSubtitles,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );

    backend.waitForEmbeddedSubtitleCount(embeddedSubCount).then((_) async {
      if (sessionToken == _playbackSessionToken) {
        for (final sub in subsToAdd) {
          try {
            await backend.addExternalSubtitle(
              _ensureSubtitleApiKey(sub.deliveryUrl),
              title: sub.title,
              language: sub.language,
              codec: sub.codec,
            );
          } catch (_) {}
          if (sessionToken != _playbackSessionToken) break;
        }
      }
      completer.complete();
    });
  }

  Future<void> _waitForTracksAndExternals() async {
    await _backend?.waitForTracksReady();
    await _externalSubsLoaded;
  }

  /// Transcoded/remuxed streams don't carry the source's embedded subtitle
  /// tracks (and carry only the server-selected audio track).
  bool get _embeddedTracksStripped =>
      _currentResolution?.playMethod == StreamPlayMethod.transcode ||
      _currentResolution?.playMethod == StreamPlayMethod.directStream;

  /// Embedded subtitles the player will never see, either because the stream
  /// dropped them or because the player can't read them out of a container in
  /// the first place. Both cases mean the server's external copy is the only
  /// way to get the subtitle on screen.
  bool get _embeddedSubtitlesUnavailable =>
      _embeddedTracksStripped || !(_backend?.demuxesEmbeddedSubtitles ?? true);

  /// The external subtitles that actually get sub-added, in add order.
  List<ExternalSubtitle> get _effectiveExternalSubtitles {
    final resolution = _currentResolution;
    if (resolution == null) return const [];
    return TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: _currentMediaStreams,
      externalSubtitles: resolution.externalSubtitles,
      embeddedStripped: _embeddedSubtitlesUnavailable,
    );
  }

  /// Whether the player sees this subtitle stream as a sub-added external
  /// file (includes embedded streams re-delivered externally under
  /// transcode/directStream), as opposed to a demuxed embedded track.
  bool _isSubtitleDeliveredExternally(int streamIndex) {
    if (_currentResolution == null) return _isSubtitleExternal(streamIndex);
    return _effectiveExternalSubtitles.any(
      (s) => s.streamIndex == streamIndex,
    );
  }

  int? _mpvTrackIdForStream(int streamIndex, String type) =>
      TrackOrdinalMapper.mpvTrackIdForStream(
        streamIndex: streamIndex,
        type: type,
        mediaStreams: _currentMediaStreams,
        externalSubtitles: _currentResolution?.externalSubtitles,
        embeddedStripped: _embeddedSubtitlesUnavailable,
      );

  int? _streamIndexForMpvTrackId(int mpvTrackId, String type) =>
      TrackOrdinalMapper.streamIndexForMpvTrackId(
        mpvTrackId: mpvTrackId,
        type: type,
        mediaStreams: _currentMediaStreams,
        externalSubtitles: _currentResolution?.externalSubtitles,
        embeddedStripped: _embeddedSubtitlesUnavailable,
      );

  Future<void> playOffline(
    String url, {
    Duration startPosition = Duration.zero,
    Duration itemDuration = Duration.zero,
    List<String> queueUrls = const [],
    int startIndex = 0,
    Future<void> Function()? onStop,
    Future<void> Function(String url)? onAutoNext,
  }) async {
    _beginNewPlaybackSource('the viewer started an offline source');
    final intent = _viewerIntentGeneration;
    _replacementRequests++;
    _deferredStartPosition = Duration.zero;
    _deferPlaybackToExternalPlayer = false;
    _lastItemId = null;
    _secondarySubtitleStreamIndex = null;
    _secondarySubtitleDelaySeconds = 0;
    _lastExplicitAudioLanguage = null;
    _lastExplicitAudioIndex = null;
    _lastExplicitAudioTitle = null;
    _lastExplicitSubtitleLanguage = null;
    _lastExplicitSubtitleEnabled = null;
    _audioStreamIndex = null;
    _subtitleStreamIndex = null;
    _isAutoNexting = false;
    _isManualNexting = false;
    suppressAutoNext = false;
    // A local file has no connection to reconnect, and a retry still pending
    // for the server stream would stop it.
    _itemEpoch++;
    _endReconnect();
    await _stopAndReportCurrent(clearQueueOnJoin: true);
    if (intent != _viewerIntentGeneration) return;
    _resetBackendSelectionLock();
    _isOfflinePlayback = true;
    _onOfflineStop = onStop;
    _onOfflineAutoNext = onAutoNext;
    _itemKnownDuration = itemDuration;
    _currentResolution = null;
    _lastKnownPosition = startPosition;
    state.setPosition(startPosition);

    if (queueUrls.isNotEmpty) {
      queueService.setQueue(queueUrls, startIndex: startIndex);
    } else {
      queueService.setQueue([url]);
    }

    if (itemDuration > Duration.zero) {
      state.setDuration(itemDuration);
    }

    _playbackStartTime = clock();
    _waitingForMedia = true;
    _openFailed = false;
    ++_playbackSessionToken;
    final offlineStreams =
        (_offlineMetadataByUrl[url]?['MediaStreams'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    try {
      await _backend!.play(
        _buildBackendMediaPayload(
          url: url,
          mediaStreams: offlineStreams,
          audioStreamIndex: _audioStreamIndex,
          subtitleStreamIndex: _subtitleStreamIndex,
          audioLike: _isAudioLikeItem(url),
        ),
        startPosition: startPosition,
      );
      await _syncBackendRepeatModeIfSupported();
      await _waitForMediaReady(timeout: const Duration(seconds: 5));
    } finally {
      _waitingForMedia = false;
    }

    if (startPosition > Duration.zero) {
      await _seekWhilePausedAndMaybeResume(startPosition);
    }
  }

  void _resetSubtitleDelaySession() {
    _subtitleDelaySessionId++;
    _secondarySubtitleDelaySeconds = 0;
  }

  void _releaseQueue() {
    _forceTranscodeForQueue = false;
    _directPlayAllowedForQueue = true;
    _streamFromServerForQueue = false;
    _resetBackendSelectionLock();
    queueService.clear();
    state.setRepeatMode(queueService.repeatMode);
    state.setShuffled(queueService.isShuffled);
    state.reset();
    _setBringupState(const PlaybackBringupState.idle());
  }

  Future<bool> _stopAndReportCurrent({
    bool skipQueueChange = false,
    dynamic expectedItem,
    bool releaseServerResources = false,
    bool preserveSubtitleDelay = false,
    bool finished = false,
    bool clearQueueOnJoin = false,
  }) async {
    final existingStop = _stopInFlight;
    if (existingStop != null) {
      final intent = _viewerIntentGeneration;
      if (!clearQueueOnJoin) {
        await existingStop;
        if (intent == _viewerIntentGeneration && !preserveSubtitleDelay) {
          _resetSubtitleDelaySession();
        }
        return false;
      }
      // Stop and full queue replacements can join a queue-preserving teardown.
      // Retire the old modes and offline state before the new queue opens.
      final session = _playbackSessionToken;
      bool ownsStop() =>
          intent == _viewerIntentGeneration && session == _playbackSessionToken;
      Object? cleanupError;
      StackTrace? cleanupStack;
      final stopped = await _trackStop(() async {
        await existingStop;
        if (!ownsStop()) return false;
        if (!preserveSubtitleDelay) _resetSubtitleDelaySession();
        try {
          if (_isOfflinePlayback) await _retireOfflinePlayback();
        } catch (error, stack) {
          // Report a failed cleanup to this Stop, not to a replacement start
          // waiting for the protected teardown to settle.
          cleanupError = error;
          cleanupStack = stack;
        } finally {
          if (ownsStop()) _releaseQueue();
        }
        return false;
      }());
      final error = cleanupError;
      if (error != null) Error.throwWithStackTrace(error, cleanupStack!);
      return stopped;
    }

    final stopFuture = (() async {
      if (expectedItem != null &&
          !identical(queueService.currentItem, expectedItem)) {
        return false;
      }
      // Whatever plays next starts a session of its own.
      _ownedPlaySessionId = null;
      final finishedItem = finished
          ? (queueService.currentItem ?? _lastPlaybackItem)
          : null;
      // The other half of the re-resolve note: between them every app
      // initiated teardown of the player's playlist is now on the record.
      _diagnosticLogger?.call(
        'Stopping playback: live=$_currentItemIsLive '
        'skipQueueChange=$skipQueueChange '
        'releaseServerResources=$releaseServerResources '
        'position=${_lastKnownPosition.inMilliseconds}ms',
      );
      if (!preserveSubtitleDelay) _resetSubtitleDelaySession();
      _deferredStartPosition = Duration.zero;
      _deferPlaybackToExternalPlayer = false;
      _endLiveStallWatch();
      final stoppingToken = ++_playbackSessionToken;
      _stopProgressTimer();
      final backend = _backend;
      if (_hasNoActivePlayback(backend)) {
        if (finishedItem != null) notifyFinishedItemStop(finishedItem);
        if (!skipQueueChange) {
          _releaseQueue();
        }
        return true;
      }
      if (_isOfflinePlayback) {
        if (finishedItem != null) notifyFinishedItemStop(finishedItem);
        if (!skipQueueChange) {
          await _onOfflineStop?.call();
          _onOfflineStop = null;
          _onOfflineAutoNext = null;
        }
        await backend?.stop();
        if (stoppingToken != _playbackSessionToken) return false;
        _playbackStartTime = null;
        _waitingForMedia = false;
        if (!skipQueueChange) {
          _isOfflinePlayback = false;
          _releaseQueue();
        }
        return true;
      }
      final item = queueService.currentItem;
      final resolution = _currentResolution ?? _lastPlaybackResolution;
      final reportItem = item ?? _lastPlaybackItem;
      final backendPos = _mediaPosition(_backend?.position ?? Duration.zero);
      var pos = _positionToReport(
        Duration(
          microseconds: [
            backendPos.inMicroseconds,
            state.position.inMicroseconds,
            _lastKnownPosition.inMicroseconds,
          ].reduce((a, b) => a > b ? a : b),
        ),
        resolution,
      );
      if (finished) {
        // Skipping the rest counts as playing to the end, judged by the same
        // duration as [_onTrackCompleted]. With none known, nothing changes.
        final backendDuration = _backendMediaDuration;
        final end = _itemKnownDuration > Duration.zero
            ? _itemKnownDuration
            : (backendDuration > Duration.zero
                  ? backendDuration
                  : state.duration);
        if (end > pos) pos = end;
      }
      if (_resumePointOf(reportItem) != null) {
        _stoppedAt[reportItem] =
            finished || MediaStreamResolver.isPlayedToEnd(reportItem, pos)
            ? Duration.zero
            : pos;
      }
      final progressGeneration = _progressGeneration;
      if (progressGeneration != null) {
        _retireProgressGeneration(progressGeneration, pos);
      }
      if (reportItem != null && resolution != null) {
        if (progressGeneration != null &&
            identical(progressGeneration.item, reportItem) &&
            identical(progressGeneration.resolution, resolution)) {
          _issuePlaybackStop(progressGeneration);
        } else {
          try {
            _lastStopReport =
                _service
                    ?.onPlaybackStop(
                      reportItem,
                      resolution,
                      pos,
                      releaseLiveStream: _claimLiveStreamRelease(resolution),
                    )
                    .catchError((_) {}) ??
                Future<void>.value();
          } catch (_) {}
        }
        if (releaseServerResources &&
            resolution.playMethod != StreamPlayMethod.directPlay) {
          try {
            unawaited(_service?.stopTranscoding(resolution).catchError((_) {}));
          } catch (_) {}
        }
      }
      _currentResolution = null;
      _lastPlaybackItem = null;
      _lastPlaybackResolution = null;
      if (finishedItem != null) notifyFinishedItemStop(finishedItem);
      await backend?.stop();
      if (stoppingToken != _playbackSessionToken) return false;
      _playbackStartTime = null;
      _waitingForMedia = false;
      if (!skipQueueChange) {
        _releaseQueue();
      }
      return true;
    })();

    return _trackStop(stopFuture);
  }

  Future<void> _retireOfflinePlayback() async {
    final onStop = _onOfflineStop;
    _onOfflineStop = null;
    _onOfflineAutoNext = null;
    _isOfflinePlayback = false;
    await onStop?.call();
  }

  Future<bool> _trackStop(Future<bool> stopFuture) async {
    _stopInFlight = stopFuture;
    try {
      return await stopFuture;
    } finally {
      if (identical(_stopInFlight, stopFuture)) {
        _stopInFlight = null;
      }
    }
  }

  /// Reports an overtaken start as stopped where it was asked to start, or at
  /// the item's resume point when that was zero. A download opened nothing on
  /// the server, so it reports nothing.
  void _cleanupPreemptedSession(
    dynamic item,
    StreamResolutionResult? resolution,
    Duration startPosition,
  ) {
    if (item == null ||
        resolution == null ||
        resolution.isLocalMedia ||
        _replannedResolutions[resolution] == true) {
      return;
    }
    unawaited(
      _service
          ?.onPlaybackStop(
            item,
            resolution,
            startPosition > Duration.zero
                ? startPosition
                : _resumePointOf(item) ?? startPosition,
            releaseLiveStream: _claimLiveStreamRelease(resolution),
          )
          .catchError((_) => null),
    );
  }

  void dispose() {
    _liveRecoveryRetry?.cancel();
    _cancelLiveRecoveryProven();
    _endLiveStallWatch();
    _stopProgressTimer();
    _disposeStreamSubs();
    _backendChangedController.close();
    _bringupStateController.close();
    _sessionEndedController.close();
    _endedByServerController.close();
    _finishedItemStopController.close();
    _liveRecoveryStatusController.close();
    _reconnectRetry?.cancel();
    _reconnectProvenTimer?.cancel();
    _credentialsReopenTimer?.cancel();
    _reconnectingController.close();
    _volumeController.close();
    for (final backend in _retainedBackends.toList()) {
      backend.dispose();
    }
    _retainedBackends.clear();
    _service?.dispose();
    queueService.dispose();
    state.dispose();
  }

  List<Map<String, dynamic>> _extractMediaStreams(dynamic item) {
    if (item is Map) {
      final streams = item['MediaStreams'] ?? item['mediaStreams'];
      if (streams is List) {
        return streams.cast<Map<String, dynamic>>();
      }
    }
    try {
      final dynamic dyn = item;
      final streams = dyn.mediaStreams;
      if (streams is List) {
        return streams.cast<Map<String, dynamic>>();
      }
    } catch (_) {}
    return const [];
  }

  // Matching on language alone takes the first track in it, often a forced
  // one listed ahead of the full track the viewer picked.
  int? _matchLastExplicitSubtitle(List<Map<String, dynamic>> streams) {
    final picked = _lastExplicitSubtitleStream;
    return _matchStreamIndexByLanguage(
      streams,
      _lastExplicitSubtitleLanguage,
      'Subtitle',
      preferredIndex: picked?['Index'] as int?,
      preferredTitle: _extractTrackTitle(picked),
      preferredForced: picked == null ? null : _isForcedStream(picked),
    );
  }

  void _translateTrackSelectionsForNewItem(dynamic item) {
    final newStreams = _extractMediaStreams(item);
    if (newStreams.isEmpty) {
      _audioStreamIndex = null;
      if (_lastExplicitSubtitleEnabled == false) {
        _subtitleStreamIndex = -1;
      } else {
        _subtitleStreamIndex = null;
      }
      return;
    }

    if (_lastExplicitAudioLanguage != null) {
      _audioStreamIndex = _matchStreamIndexByLanguage(
        newStreams,
        _lastExplicitAudioLanguage,
        'Audio',
        preferredIndex: _lastExplicitAudioIndex,
        preferredTitle: _lastExplicitAudioTitle,
      );
    } else {
      _audioStreamIndex = null;
    }

    if (_lastExplicitSubtitleEnabled == false) {
      _subtitleStreamIndex = -1;
    } else if (_lastExplicitSubtitleLanguage != null) {
      _subtitleStreamIndex = _matchLastExplicitSubtitle(newStreams);
    } else {
      _subtitleStreamIndex = null;
    }

    final itemId = MediaStreamResolver.extractItemId(item);
    if (itemId.isNotEmpty) {
      onSubtitleTrackChanged?.call(itemId, _subtitleStreamIndex != null && _subtitleStreamIndex! >= 0 ? _subtitleStreamIndex : null);
      onAudioTrackChanged?.call(itemId, _audioStreamIndex != null && _audioStreamIndex! >= 0 ? _audioStreamIndex : null);
    }
  }
}

enum TransportAction { resume, pause, seek, stop, next, nextAsFinished, previous }

enum PlaybackStartupRecoveryDecision { retryWithTranscode, abortPlayback }

class PlaybackDecisionContext {
  final dynamic mediaItem;
  final StreamResolutionResult resolution;
  final PlayerBackend backend;
  final Map<String, dynamic> deviceProfile;
  final int? maxStreamingBitrate;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;

  /// Which client-side gate refused direct play, when one did. Server-side
  /// refusals arrive in [StreamResolutionResult.transcodingReasons] instead.
  final String? clientTranscodeReason;

  const PlaybackDecisionContext({
    required this.mediaItem,
    required this.resolution,
    required this.backend,
    required this.deviceProfile,
    required this.maxStreamingBitrate,
    this.audioStreamIndex,
    this.subtitleStreamIndex,
    this.clientTranscodeReason,
  });
}

class PlaybackStartupFailureContext {
  final StreamResolutionResult resolution;
  final Duration startPosition;
  final Object? error;
  final StackTrace? stackTrace;

  const PlaybackStartupFailureContext({
    required this.resolution,
    required this.startPosition,
    this.error,
    this.stackTrace,
  });
}

/// Thrown from `_playCurrentItem` when a recovery re-resolve's media never
/// becomes ready, so the recovery loop's catch schedules the next attempt
/// instead of treating the re-resolve as a success.
class _MediaNotReadyDuringRecoveryException implements Exception {
  const _MediaNotReadyDuringRecoveryException();

  @override
  String toString() => '_MediaNotReadyDuringRecoveryException: mediaNotReady';
}

class PlaybackStartupRecoveryAbortedException implements Exception {
  const PlaybackStartupRecoveryAbortedException();

  @override
  String toString() =>
      'PlaybackStartupRecoveryAbortedException: startup fallback canceled by user';
}

enum PlaybackBringupPhase {
  idle,
  preparing,
  stoppingPrevious,
  resolving,
  opening,
  waitingForReady,
  seekingResume,
  ready,
  failed,
}

extension PlaybackBringupPhaseX on PlaybackBringupPhase {
  bool get isInProgress => switch (this) {
    PlaybackBringupPhase.preparing ||
    PlaybackBringupPhase.stoppingPrevious ||
    PlaybackBringupPhase.resolving ||
    PlaybackBringupPhase.opening ||
    PlaybackBringupPhase.waitingForReady ||
    PlaybackBringupPhase.seekingResume => true,
    PlaybackBringupPhase.idle ||
    PlaybackBringupPhase.ready ||
    PlaybackBringupPhase.failed => false,
  };
}

class PlaybackBringupState {
  final PlaybackBringupPhase phase;
  final int? sessionToken;
  final String? itemId;
  final String? backend;
  final String? playMethod;
  final String? error;

  /// True only for the ready state of an owned automatic episode transition.
  final bool unattendedEpisodeTransition;

  const PlaybackBringupState({
    required this.phase,
    this.sessionToken,
    this.itemId,
    this.backend,
    this.playMethod,
    this.error,
    this.unattendedEpisodeTransition = false,
  });

  const PlaybackBringupState.idle()
    : phase = PlaybackBringupPhase.idle,
      sessionToken = null,
      itemId = null,
      backend = null,
      playMethod = null,
      error = null,
      unattendedEpisodeTransition = false;
}

/// Progress of a bounded live recovery in flight, for a screen to show a
/// reconnecting indicator instead of a plain buffering spinner.
class LiveRecoveryStatus {
  final int attempt;
  final int maxAttempts;

  const LiveRecoveryStatus({required this.attempt, required this.maxAttempts});

  @override
  bool operator ==(Object other) =>
      other is LiveRecoveryStatus &&
      other.attempt == attempt &&
      other.maxAttempts == maxAttempts;

  @override
  int get hashCode => Object.hash(attempt, maxAttempts);
}

bool _languagesMatch(Map? stream, String? targetLanguage) {
  if (stream == null || targetLanguage == null) return false;
  final candidateLang = _extractLanguage(stream);
  if (candidateLang == null) return false;

  final normCandidate = _normalizeLanguage(candidateLang);
  final normTarget = _normalizeLanguage(targetLanguage);
  if (normCandidate.isEmpty || normTarget.isEmpty) return false;
  if (normCandidate == 'und' || normTarget == 'und') return false;
  if (normCandidate == normTarget) return true;

  final iso3Candidate = _toIso3(normCandidate);
  final iso3Target = _toIso3(normTarget);
  return iso3Candidate.isNotEmpty && iso3Candidate == iso3Target;
}

int? _matchStreamIndexByLanguage(
  List<Map<String, dynamic>> streams,
  String? lang,
  String type, {
  int? preferredIndex,
  String? preferredTitle,
  bool? preferredForced,
}) {
  var candidates = streams.where((s) => s['Type'] == type).toList();
  // A forced track only covers the foreign lines, so it can't stand in for a
  // full one in the same language, nor the other way round.
  if (preferredForced != null) {
    final sameKind = candidates
        .where(
          (s) =>
              _isForcedStream(s) == preferredForced && _languagesMatch(s, lang),
        )
        .toList();
    if (sameKind.isNotEmpty) candidates = sameKind;
  }
  // Tier 1: exact index that also language-matches.
  if (preferredIndex != null) {
    final i = candidates.indexWhere(
      (s) => s['Index'] == preferredIndex && _languagesMatch(s, lang),
    );
    if (i >= 0) return candidates[i]['Index'] as int?;
  }
  // Tier 2: same track name that language-matches (handles track-number shifts).
  if (preferredTitle != null && preferredTitle.isNotEmpty) {
    final normTitle = preferredTitle.trim().toLowerCase();
    final i = candidates.indexWhere(
      (s) =>
          _languagesMatch(s, lang) &&
          _extractTrackTitle(s)?.trim().toLowerCase() == normTitle,
    );
    if (i >= 0) return candidates[i]['Index'] as int?;
  }
  // Tier 3: first stream that language-matches.
  final i = candidates.indexWhere((s) => _languagesMatch(s, lang));
  return i >= 0 ? candidates[i]['Index'] as int? : null;
}

String? _extractLanguage(Map? stream) {
  if (stream == null) return null;
  final lang = stream['Language']?.toString();
  if (lang != null && lang.isNotEmpty && lang.toLowerCase() != 'und') {
    return lang;
  }
  for (final field in const ['Title', 'DisplayTitle']) {
    final title = stream[field]?.toString().toLowerCase();
    if (title != null && title.isNotEmpty) {
      final tokens = title.split(RegExp(r'[^a-z]')).where((t) => t.isNotEmpty);
      for (final token in tokens) {
        if (_kLanguageKeywords.containsKey(token)) {
          return _kLanguageKeywords[token];
        }
      }
    }
  }
  return lang;
}

// Plenty of files only say forced in the track title and leave the flag off.
final _forcedTitle = RegExp(r'(?<!non[\s-])\bforced\b');

bool _isForcedStream(Map<dynamic, dynamic> stream) {
  if (stream['IsForced'] == true) return true;
  return _forcedTitle.hasMatch(
    '${stream['DisplayTitle'] ?? ''} ${stream['Title'] ?? ''}'.toLowerCase(),
  );
}

/// Returns the most descriptive non-empty title for an audio stream,
/// preferring [Title] over [DisplayTitle]. Used to match tracks that have
/// shifted position between episodes (e.g. an alternate-dub track that moved
/// from index 3 to index 4 because the server added another track).
String? _extractTrackTitle(Map<dynamic, dynamic>? stream) {
  if (stream == null) return null;
  final title = stream['Title']?.toString();
  if (title != null && title.isNotEmpty) return title;
  final display = stream['DisplayTitle']?.toString();
  if (display != null && display.isNotEmpty) return display;
  return null;
}

const Map<String, String> _kLanguageKeywords = {
  'arabic': 'ara',
  'ara': 'ara',
  'english': 'eng',
  'eng': 'eng',
  'french': 'fra',
  'fra': 'fra',
  'fre': 'fra',
  'german': 'deu',
  'deu': 'deu',
  'ger': 'deu',
  'spanish': 'spa',
  'spa': 'spa',
  'italian': 'ita',
  'ita': 'ita',
  'japanese': 'jpn',
  'jpn': 'jpn',
  'chinese': 'zho',
  'zho': 'zho',
  'chi': 'zho',
  'portuguese': 'por',
  'por': 'por',
  'russian': 'rus',
  'rus': 'rus',
  'korean': 'kor',
  'kor': 'kor',
  'dutch': 'nld',
  'nld': 'nld',
  'dut': 'nld',
  'swedish': 'swe',
  'swe': 'swe',
  'turkish': 'tur',
  'tur': 'tur',
  'vietnamese': 'vie',
  'vie': 'vie',
  'polish': 'pol',
  'pol': 'pol',
  'hebrew': 'heb',
  'heb': 'heb',
  'hindi': 'hin',
  'hin': 'hin',
};

String _normalizeLanguage(String? language) {
  if (language == null) return '';
  final normalized = language.trim().toLowerCase();
  if (normalized.isEmpty) return '';
  return normalized.split(RegExp(r'[-_]')).first;
}

String _toIso3(String language) {
  if (_kLanguageKeywords.containsKey(language)) return _kLanguageKeywords[language]!;
  if (language.length == 3) return language;
  return _kIso6391To6392[language] ?? language;
}

const Map<String, String> _kIso6391To6392 = {
  'aa': 'aar',
  'ab': 'abk',
  'af': 'afr',
  'ak': 'aka',
  'am': 'amh',
  'an': 'arg',
  'ar': 'ara',
  'as': 'asm',
  'av': 'ava',
  'ae': 'ave',
  'ay': 'aym',
  'az': 'aze',
  'ba': 'bak',
  'bm': 'bam',
  'be': 'bel',
  'bn': 'ben',
  'bh': 'bih',
  'bi': 'bis',
  'bo': 'bod',
  'bs': 'bos',
  'br': 'bre',
  'bg': 'bul',
  'ca': 'cat',
  'cs': 'ces',
  'ch': 'cha',
  'ce': 'che',
  'cu': 'chu',
  'cv': 'chv',
  'kw': 'cor',
  'co': 'cos',
  'cr': 'cre',
  'cy': 'cym',
  'da': 'dan',
  'de': 'deu',
  'dv': 'div',
  'dz': 'dzo',
  'el': 'ell',
  'en': 'eng',
  'eo': 'epo',
  'et': 'est',
  'eu': 'eus',
  'ee': 'ewe',
  'fo': 'fao',
  'fa': 'fas',
  'fj': 'fij',
  'fi': 'fin',
  'fr': 'fra',
  'fy': 'fry',
  'ff': 'ful',
  'gd': 'gla',
  'ga': 'gle',
  'gl': 'glg',
  'gv': 'glv',
  'gn': 'grn',
  'gu': 'guj',
  'ht': 'hat',
  'ha': 'hau',
  'he': 'heb',
  'hz': 'her',
  'hi': 'hin',
  'ho': 'hmo',
  'hr': 'hrv',
  'hu': 'hun',
  'hy': 'hye',
  'ig': 'ibo',
  'is': 'isl',
  'io': 'ido',
  'ii': 'iii',
  'iu': 'iku',
  'ie': 'ile',
  'ia': 'ina',
  'id': 'ind',
  'ik': 'ipk',
  'it': 'ita',
  'jv': 'jav',
  'ja': 'jpn',
  'kl': 'kal',
  'kn': 'kan',
  'ks': 'kas',
  'ka': 'kat',
  'kr': 'kau',
  'kk': 'kaz',
  'km': 'khm',
  'ki': 'kik',
  'rw': 'kin',
  'ky': 'kir',
  'kv': 'kom',
  'kg': 'kon',
  'ko': 'kor',
  'kj': 'kua',
  'ku': 'kur',
  'lo': 'lao',
  'la': 'lat',
  'lv': 'lav',
  'li': 'lim',
  'ln': 'lin',
  'lt': 'lit',
  'lb': 'ltz',
  'lu': 'lub',
  'lg': 'lug',
  'mh': 'mah',
  'ml': 'mal',
  'mr': 'mar',
  'mk': 'mkd',
  'mg': 'mlg',
  'mt': 'mlt',
  'mn': 'mon',
  'mi': 'mri',
  'ms': 'msa',
  'my': 'mya',
  'na': 'nau',
  'nv': 'nav',
  'nr': 'nbl',
  'nd': 'nde',
  'ng': 'ndo',
  'ne': 'nep',
  'nl': 'nld',
  'nn': 'nno',
  'nb': 'nob',
  'no': 'nor',
  'ny': 'nya',
  'oc': 'oci',
  'oj': 'oji',
  'or': 'ori',
  'om': 'orm',
  'os': 'oss',
  'pa': 'pan',
  'pi': 'pli',
  'pl': 'pol',
  'pt': 'por',
  'ps': 'pus',
  'qu': 'que',
  'rm': 'roh',
  'ro': 'ron',
  'rn': 'run',
  'ru': 'rus',
  'sg': 'sag',
  'sa': 'san',
  'sr': 'srp',
  'si': 'sin',
  'sk': 'slk',
  'sl': 'slv',
  'se': 'sme',
  'sm': 'smo',
  'sn': 'sna',
  'sd': 'snd',
  'so': 'som',
  'st': 'sot',
  'es': 'spa',
  'sq': 'sqi',
  'sc': 'srd',
  'ss': 'ssw',
  'su': 'sun',
  'sw': 'swa',
  'sv': 'swe',
  'ty': 'tah',
  'ta': 'tam',
  'tt': 'tat',
  'te': 'tel',
  'tg': 'tgk',
  'tl': 'tgl',
  'th': 'tha',
  'ti': 'tir',
  'to': 'ton',
  'tn': 'tsn',
  'ts': 'tso',
  'tk': 'tuk',
  'tr': 'tur',
  'tw': 'twi',
  'ug': 'uig',
  'uk': 'ukr',
  'ur': 'urd',
  'uz': 'uzb',
  've': 'ven',
  'vi': 'vie',
  'vo': 'vol',
  'wa': 'wln',
  'wo': 'wol',
  'xh': 'xho',
  'yi': 'yid',
  'yo': 'yor',
  'za': 'zha',
  'zh': 'zho',
  'zu': 'zul',
};
