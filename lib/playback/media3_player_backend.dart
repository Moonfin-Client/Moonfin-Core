import 'dart:async';

import 'package:flutter/foundation.dart' show ValueNotifier, visibleForTesting;
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart' show serverUserAgent;

import '../data/services/client_certificate_service.dart';
import '../data/services/log_service.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/platform_detection.dart';
import '../util/trace.dart';

import 'buffer_ahead.dart';
import 'device_profile_builder.dart';
import 'known_defects.dart';
import 'media3_letterbox_crop.dart';
import 'media3_playback_status.dart';
import 'playback_network_stats.dart';
import 'server_transcode_capabilities.dart';
import 'subtitle_fonts.dart';

class Media3PlayerBackend extends PlayerBackend
    with SubtitleDelayState
    implements
        SubtitleLoadingBackend,
        SecondarySubtitleBackend,
        PlaybackNetworkStatsSource,
        SavedAudioDelay {
  @override
  bool get supportsSecondarySubtitleDelay => true;
  @override
  bool get supportsSecondarySubtitlePosition => true;
  @override
  bool get supportsSecondarySubtitleStyle => true;

  static const _discontinuityWindowMs = 15000;
  static const _discontinuityThreshold = 3;
  static const _audioSinkErrorThreshold = 2;

  Media3PlayerBackend(this._prefs) {
    _letterboxCropper = Media3LetterboxCropper(
      _Media3LetterboxHost(this),
      supported: PlatformDetection.isAndroid,
    );
    _prefs.addListener(_onPreferencesChanged);
    _eventSub = _events.receiveBroadcastStream().listen(
      _handleEvent,
      onError: (_) {},
    );
  }

  static const _control = MethodChannel('moonfin/media3_video_control');
  static const _events = EventChannel('moonfin/media3_video_events');
  static final _activityActionController =
      StreamController<Map<String, dynamic>>.broadcast();

  static Stream<Map<String, dynamic>> get activityActionStream =>
      _activityActionController.stream;

  /// Starts the native download of a direct-play file's startup bytes before
  /// the player exists, so they're on disk by the time Media3 opens the file.
  /// With [indexOnly] it fetches just the header and index.
  static Future<void> prefetchStartup({
    required String url,
    int? bitrate,
    bool indexOnly = false,
  }) async {
    try {
      await _control.invokeMethod<void>('prefetchStartup', {
        'url': url,
        'userAgent': serverUserAgent,
        'bitrate': bitrate,
        'indexOnly': indexOnly,
      });
    } catch (_) {}
  }

  /// One-shot FFmpeg audio-extension state reported by the native side at
  /// first player build. Read by the playback diagnostics so silent-TrueHD
  /// reports show whether the bundled decoder registered at all.
  static Map<String, dynamic>? ffmpegDecoderDiagnostics;

  /// The audio slice of the setDecoderPreferences payload. The native side
  /// constrains its audio sink and downmix from exactly these values, so this
  /// stays a pure function of the prefs for the wire-contract tests.
  @visibleForTesting
  static Map<String, dynamic> audioDecoderPreferencesPayload(
    UserPreferences prefs,
  ) {
    // A bitstream skips the processor chain, so Night Mode turns passthrough
    // off to get decoded audio it can compress.
    final nightMode = prefs.get(UserPreferences.audioNightMode);
    return <String, dynamic>{
      'passthroughMode': nightMode
          ? AudioPassthroughMode.disabled.name
          : prefs.get(UserPreferences.audioPassthroughMode).name,
      'passthroughCodecs': nightMode
          ? const <String>[]
          : prefs
                .resolvedPassthroughCodecs()
                .map((codec) => codec.wireName)
                .toList(growable: false),
      // 'platform' has the HAL pack raw encodings, 'iec' packs IEC 61937 in
      // the app and 'iec-truehd' packs only TrueHD there. Only sent as an IEC
      // mode when the choke-point getter says it is actually live here.
      'passthroughOutput': prefs.media3PassthroughOutput.wireName,
      'downmixToStereo': prefs.get(UserPreferences.downmixToStereo),
      'nightMode': nightMode,
    };
  }

  /// How the native side should treat a Dolby Vision profile 7 stream. A
  /// Silo start tells Silo the same (`siloMedia3DoviMode`), except a strip
  /// the viewer turned down for a transcode.
  static Media3DoviCompatMode doviCompatMode(
    UserPreferences prefs, {
    bool? supportsP7,
    bool? supportsP8,
    bool? displaySupportsDolbyVision,
  }) {
    final behavior = prefs.get(
      UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
    );
    if (behavior == DolbyVisionProfile7DirectPlayBehavior.disabled) {
      return Media3DoviCompatMode.off;
    }
    if (supportsP7 ?? PlatformDetection.supportsDoViProfile7) {
      return Media3DoviCompatMode.native;
    }
    if (prefs.get(UserPreferences.media3MapDolbyVisionProfile7ToHevc)) {
      return Media3DoviCompatMode.strip;
    }
    final canShowDolbyVision =
        (supportsP8 ?? PlatformDetection.supportsDoViProfile8) &&
        (displaySupportsDolbyVision ?? PlatformDetection.supportsDolbyVision);
    return canShowDolbyVision
        ? Media3DoviCompatMode.convert
        : Media3DoviCompatMode.strip;
  }

  /// Whether the native side drops the Dolby Vision layer from this source so
  /// its HDR10+ stream plays on its own.
  @visibleForTesting
  static bool stripsDolbyVision(UserPreferences prefs, String? videoRangeType) {
    if (!prefs.get(UserPreferences.media3StripDolbyVisionWithHdr10Plus)) {
      return false;
    }
    final range = videoRangeType?.toUpperCase().replaceAll(
      RegExp(r'[^A-Z0-9]+'),
      '',
    );
    return range == 'DOVIWITHHDR10PLUS' || range == 'DOVIWITHELHDR10PLUS';
  }

  final UserPreferences _prefs;
  late final Media3LetterboxCropper _letterboxCropper;
  String? _currentUrl;

  StreamSubscription<dynamic>? _eventSub;

  Duration _position = Duration.zero;

  /// Where the previous item stopped, while the native ticker may still
  /// report it for the item that just started.
  Duration? _previousItemPosition;

  /// How close a tick has to be to [_previousItemPosition] to count as the
  /// previous item's, and how far a new item has to start from it for the
  /// check to apply at all: a resume of the same spot is not checked.
  static const _previousItemTolerance = Duration(milliseconds: 500);
  static const _newItemJump = Duration(seconds: 1);
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;
  bool _isPlaying = false;
  bool _isBuffering = false;
  double _playbackSpeed = 1.0;
  int _sourceGeneration = 0;
  int? _preparingMainSource;
  _PreviewRequest? _previewRequest;
  double _openingSpeed = 1.0;
  Duration? _liveEdge;
  double _volume = 100.0;
  double _audioDelaySeconds = 0.0;
  double _audioDelayBaseSeconds = 0.0;

  @override
  double get audioDelayBaseSeconds => _audioDelayBaseSeconds;
  int _volumeBoostLevel = 0;
  bool _skipSilenceEnabled = false;
  RepeatMode _repeatMode = RepeatMode.none;
  bool _completed = false;
  SubtitleRendererMode _requestedSubtitleRendererMode =
      SubtitleRendererMode.native;

  int _textTrackCount = 0;
  bool _tracksKnown = false;
  Completer<void>? _tracksReadyCompleter;
  List<EmbeddedCaptionTrack> _embeddedCaptionTracks = const [];
  final StreamController<void> _tracksChangedController =
      StreamController<void>.broadcast();

  bool _disposed = false;
  bool _activityStarted = false;
  bool _sessionTunnelingDisabled = false;
  final List<int> _discontinuityTimestamps = <int>[];
  final List<int> _audioSinkErrorTimestamps = <int>[];
  Timer? _audioDelayDebounce;
  bool _isSubtitleLoading = false;
  final _subtitleLoadingStream = StreamController<bool>.broadcast();

  @override
  bool get isSubtitleLoading => _isSubtitleLoading;

  @override
  Stream<bool> get subtitleLoadingStream => _subtitleLoadingStream.stream;

  void _setSubtitleLoading(bool loading) {
    if (_disposed || _isSubtitleLoading == loading) return;
    _isSubtitleLoading = loading;
    _subtitleLoadingStream.add(loading);
  }

  // Freeze diagnostics: surface decode/render stalls into the in-app report so
  // a frozen-picture playback is visible without adb. See _checkPlaybackWatchdogs.
  static const _watchdogStallMs = 6000;
  static const _watchdogBufferingNudgeMs = 10000;
  static const _watchdogBufferingStallMs = 30000;
  static const _watchdogBufferingRepeatMs = 60000;
  static const _watchdogBufferingRunwayFloorMs = 10000;
  Timer? _watchdogTimer;
  String _watchdogItemLabel = 'item';
  bool _sawFirstFrame = false;
  // Audio draws no frames, so for it playback starting stands in for the
  // first frame the watchdogs wait on.
  bool _watchdogItemIsAudio = false;
  bool _firstFrameWarned = false;
  int _playStartedAtMs = 0;
  int _lastObservedPositionMs = -1;
  int _lastPositionAdvanceAtMs = 0;
  bool _stallWarned = false;
  int _loadRequestedAtMs = 0;
  bool _neverStartedWarned = false;
  int _bufferingSinceMs = 0;
  int _bufferingWarnedAtMs = 0;
  int _bufferingNudgedAtMs = 0;
  bool _bufferingFailed = false;
  bool _sourceIsLive = false;
  bool? _playWhenReady;
  String? _lastFrameRateLine;

  /// What the native player decided and is putting out for this source.
  final Media3PlaybackStatus playbackStatus = Media3PlaybackStatus();

  @override
  PlaybackNetworkStats? get networkStats => _networkStats;
  PlaybackNetworkStats? _networkStats;

  /// The frame rate the display is switching to while the start or a live
  /// correction waits for it, otherwise null. Never disposed: a screen can
  /// still be listening for a frame after the backend is replaced.
  final ValueNotifier<double?> displayMatchFps = ValueNotifier(null);

  final _positionStream = StreamController<Duration>.broadcast();
  final _durationStream = StreamController<Duration>.broadcast();
  final _bufferStream = StreamController<Duration>.broadcast();
  final _playingStream = StreamController<bool>.broadcast();
  final _bufferingStream = StreamController<bool>.broadcast();
  final _completedStream = StreamController<bool>.broadcast();
  final _errorStream = StreamController<Map<String, dynamic>>.broadcast();

  int get volumeBoostLevel => _volumeBoostLevel;

  @override
  Stream<Map<String, dynamic>> get errorStream => _errorStream.stream;

  @override
  bool? get playWhenReady => _playWhenReady;

  Future<T?> _invoke<T>(String method, [dynamic arguments]) async {
    if (_disposed) return null;
    try {
      return await _control.invokeMethod<T>(method, arguments);
    } catch (_) {
      return null;
    }
  }

  void _ensureActivityStarted() {
    if (_disposed || _activityStarted) return;
    _activityStarted = true;
  }

  /// Re-activates a persistent (still-mounted) platform view for control
  /// routing. Returns false when the native side does not know the view;
  /// callers then rely on the default attach semantics.
  Future<bool> activateView(int viewId) async =>
      await _invoke<bool>('activateView', {'viewId': viewId}) ?? false;

  Future<void> _stopActivity() async {
    if (!_activityStarted) return;
    _activityStarted = false;
  }

  Future<void> stopNativeActivity() async {
    await _stopActivity();
  }

  /// A tick still describing the previous item. The first tick that does
  /// not ends the wait, so a real one is never held back for long.
  bool _isPreviousItemTick(Duration reported) {
    final previous = _previousItemPosition;
    if (previous == null) return false;
    if ((reported - previous).abs() <= _previousItemTolerance) return true;
    _previousItemPosition = null;
    return false;
  }

  PlaybackNetworkStats _networkStatsFrom(Map<String, dynamic> map) {
    int? optional(String key) => map[key] == null ? null : _toInt(map[key]);
    final maxBufferMs = optional('maxBufferMs');
    final ahead = _toInt(map['bufferedMs']) - _toInt(map['positionMs']);
    return PlaybackNetworkStats(
      bufferAhead: Duration(milliseconds: ahead < 0 ? 0 : ahead),
      activityBitsPerSecond: optional('networkActivityBps'),
      bufferCeiling: maxBufferMs == null
          ? null
          : Duration(milliseconds: maxBufferMs),
      bufferedBytes: optional('bufferedBytes'),
      targetBufferBytes: optional('targetBufferBytes'),
      rebuffers: optional('rebuffers'),
    );
  }

  void _handleEvent(dynamic event) {
    if (_disposed || event is! Map) return;
    final map = event.map((k, v) => MapEntry(k.toString(), v));
    final eventType = map['event']?.toString();

    switch (eventType) {
      case 'state':
        final reported = Duration(milliseconds: _toInt(map['positionMs']));
        // Its duration and play state are the previous item's too: taken
        // here, a resume past that length would count as finished.
        if (_isPreviousItemTick(reported)) return;
        final wasPlaying = _isPlaying;
        final wasBuffering = _isBuffering;
        _position = reported;
        _duration = Duration(milliseconds: _toInt(map['durationMs']));
        _buffer = Duration(milliseconds: _toInt(map['bufferedMs']));
        _networkStats = _networkStatsFrom(map);
        _isPlaying = _toBool(map['isPlaying']);
        _isBuffering = _toBool(map['isBuffering']);
        _setSubtitleLoading(_toBool(map['isSubtitleLoading']));
        // The player's own intent, which isPlaying folds away. Absent from an
        // older native side, so it stays null rather than guessing false.
        _playWhenReady = map.containsKey('playWhenReady')
            ? _toBool(map['playWhenReady'])
            : null;
        // The rate the player actually settled on, which is not always the one
        // that was asked for: bitstreamed audio cannot be time stretched, so
        // the audio sink resets a non-1.0 speed back to 1.0 within a frame or
        // two. Reading it back keeps the UI and the position estimate honest
        // instead of reporting a speed that is not happening.
        final reportedSpeed = (map['playbackSpeed'] as num?)?.toDouble();
        if (reportedSpeed != null &&
            reportedSpeed > 0 &&
            !_toBool(map['preview'])) {
          _playbackSpeed = reportedSpeed;
        }
        final liveEdgeMs = (map['liveEdgeMs'] as num?)?.toInt();
        displayMatchFps.value = (map['displayMatchFps'] as num?)?.toDouble();
        _liveEdge = liveEdgeMs == null
            ? null
            : Duration(milliseconds: liveEdgeMs);
        if (_isPlaying != wasPlaying || _isBuffering != wasBuffering) {
          _diag(
            'Media3 state: playing=$_isPlaying buffering=$_isBuffering '
            'pos=${_position.inMilliseconds}ms ahead=${_bufferedAheadMs}ms',
          );
        }

        final completedNow =
            _duration > Duration.zero && _position >= _duration && !_isPlaying;
        if (completedNow != _completed) {
          _completed = completedNow;
          _completedStream.add(_completed);
        }

        _positionStream.add(_position);
        _durationStream.add(_duration);
        _bufferStream.add(_buffer);
        _playingStream.add(_isPlaying);
        _bufferingStream.add(_isBuffering);
      case 'activityStarted':
        _activityStarted = true;
      case 'activityFinished':
        _activityStarted = false;
      case 'tracksChanged':
        _tracksKnown = true;
        _textTrackCount = _toInt(map['textTrackCount']);
        // An empty track list after prepare is the black screen signature,
        // so the counts are worth logging even when everything is normal.
        _diag(
          'Media3: tracks changed (video ${_toInt(map['videoTrackCount'])}, '
          'audio ${_toInt(map['audioTrackCount'])}, '
          'text ${_toInt(map['textTrackCount'])})',
        );
        _embeddedCaptionTracks = EmbeddedCaptionTrack.listFromWire(
          map['closedCaptionTracks'],
        );
        _requestedSubtitleRendererMode = _modeFromWire(
          map['subtitleRendererModeRequested'],
        );
        if (_tracksReadyCompleter != null &&
            !_tracksReadyCompleter!.isCompleted) {
          _tracksReadyCompleter!.complete();
        }
        if (!_tracksChangedController.isClosed) {
          _tracksChangedController.add(null);
        }
      case 'completed':
        _completed = _toBool(map['completed']);
        if (_completed) {
          // A live source has no end, so what the player thought the window
          // was is the thing worth knowing when it reports one anyway.
          _diag(
            'Media3 reported end of stream: live=${map['isLive']} '
            'windowIsLive=${map['windowIsLive']} '
            'windowIsDynamic=${map['windowIsDynamic']} '
            'liveOffset=${map['liveOffsetMs']}ms '
            'source=${map['sourceMimeType'] ?? 'unknown'} '
            'duration=${map['durationMs']}ms '
            'position=${map['positionMs']}ms '
            'buffered=${map['bufferedPositionMs']}ms '
            'loading=${map['isLoading']} '
            'playWhenReady=${map['playWhenReady']}',
            level: _sourceIsLive ? LogLevel.warning : LogLevel.debug,
          );
        }
        _completedStream.add(_completed);
      case 'liveEdgeResumed':
        _completed = false;
        _diag(
          'Media3 resumed a live source: seekedToEdge=${map['seekedToEdge']} '
          'windowIsLive=${map['windowIsLive']} '
          'windowIsDynamic=${map['windowIsDynamic']} '
          'position=${map['positionMs']}ms '
          'buffered=${map['bufferedPositionMs']}ms',
          level: LogLevel.info,
        );
        _completedStream.add(false);
      case 'subtitleRendererModeChanged':
        _requestedSubtitleRendererMode = _modeFromWire(map['requestedMode']);
      case 'viewReady':
        if (_tracksReadyCompleter != null &&
            !_tracksReadyCompleter!.isCompleted &&
            _tracksKnown) {
          _tracksReadyCompleter!.complete();
        }
      case 'viewDisposed':
        _setSubtitleLoading(false);
        _activityStarted = false;
        _isPlaying = false;
        _isBuffering = false;
        _playingStream.add(false);
        _bufferingStream.add(false);
      case 'activityAction':
        _activityActionController.add(map.cast<String, dynamic>());
      case 'playerError':
        _setSubtitleLoading(false);
        final cause = map['cause']?.toString();
        _diag(
          'Media3 player error: ${map['errorCode'] ?? ''} ${map['message'] ?? ''}'
          '${cause == null || cause.isEmpty ? '' : ' caused by $cause'}',
          level: LogLevel.error,
        );
        _errorStream.add(map.cast<String, dynamic>());
      case 'error':
        _setSubtitleLoading(false);
        final cause = map['cause']?.toString();
        _diag(
          'Media3 error: ${map['errorCode'] ?? ''} '
          '${map['errorCodeName'] ?? ''} ${map['message'] ?? ''}'
          '${cause == null || cause.isEmpty ? '' : ' caused by $cause'}',
          level: LogLevel.error,
        );
        _errorStream.add(map.cast<String, dynamic>());
        _isPlaying = false;
        _isBuffering = false;
        _completed = false;
        _playingStream.add(false);
        _bufferingStream.add(false);
        _completedStream.add(false);
      case 'syncDelays':
        // A request still waiting on the debounce is newer than the value
        // the native side last applied, so keep it until the timer sends it.
        if (_audioDelayDebounce == null) {
          _audioDelaySeconds = _toInt(map['audioDelayMs']) / 1000.0;
        }
        _audioDelayBaseSeconds = _toInt(map['audioDelayBaseMs']) / 1000.0;
        subtitleDelaySeconds = _toInt(map['subtitleDelayMs']) / 1000.0;
      case 'volumeBoost':
        _volumeBoostLevel = (_toInt(map['level']).clamp(0, 10)).toInt();
      case 'repeatModeChanged':
        _repeatMode = _repeatModeFromWire(map['repeatMode']?.toString());
      case 'tunnelingDiscontinuity':
        _diag(
          'Media3: tunneling discontinuity at ${_position.inMilliseconds}ms',
          level: LogLevel.warning,
        );
        _onTunnelingDiscontinuity();
      case 'firstFrameRendered':
        _sawFirstFrame = true;
        _diag('Media3: first frame rendered @ ${_toInt(map['positionMs'])}ms');
      case 'droppedFrames':
        _diag(
          'Media3: dropped ${_toInt(map['count'])} video frames in '
          '${_toInt(map['elapsedMs'])}ms',
          level: LogLevel.warning,
        );
      case 'frameCadence':
        _diag(_frameCadenceLine(map));
      case 'streamRateObservation':
        _diag(_streamRateObservationLine(map));
      case 'streamRateEvidence':
        _diag(_streamRateEvidenceLine(map));
      case 'frameRateCorrection':
        _diag(_frameRateCorrectionLine(map));
        _applyRateDecision(map, correction: true);
      case 'frameRateDecision':
        _diag(_frameRateDecisionLine(map));
        _applyRateDecision(map);
      case 'videoFrameOffset':
        _diag(
          'Media3: video frames ran ${_toInt(map['averageOffsetUs'])}us early '
          'on average over ${_toInt(map['frameCount'])} frames',
        );
      case 'videoCounters':
        _diag(
          'Media3: video counters (${map['reason']}) '
          'rendered=${_toInt(map['rendered'])} '
          'skipped=${_toInt(map['skipped'])} '
          'dropped=${_toInt(map['dropped'])} '
          'droppedInput=${_toInt(map['droppedInput'])} '
          'maxConsecutiveDropped=${_toInt(map['maxConsecutiveDropped'])} '
          'droppedToKeyframe=${_toInt(map['droppedToKeyframe'])} '
          'decoderInits=${_toInt(map['decoderInits'])}',
        );
      case 'frameRateObservation':
        _diag(_frameRateObservationLine(map));
      case 'audioUnderrun':
        _diag(
          'Media3: audio underrun (buffer ${_toInt(map['bufferSizeMs'])}ms, '
          '${_toInt(map['elapsedMs'])}ms since last feed)',
          level: LogLevel.warning,
        );
      case 'subtitleSelection':
        final how = map['how']?.toString() ?? 'unknown';
        _diag(
          'Media3: subtitle track ${_toInt(map['trackId'])} picked by $how '
          '(applied=${map['selected'] == true}, '
          '${_toInt(map['textTrackCount'])} text tracks, '
          '${_toInt(map['externalCount'])} external files)',
          level: how == 'positionalAfterUrlMiss'
              ? LogLevel.warning
              : LogLevel.debug,
        );
      case 'secondarySubtitleSelection':
        _diag('Media3: secondary subtitle ${map['mode']} '
            '(track=${map['trackId'] ?? 'none'})');
      case 'secondarySubtitleError':
        _diag(
          'Media3: secondary subtitle failed: ${map['message'] ?? 'unknown error'}',
          level: LogLevel.warning,
        );
      case 'nativeErrorRetry':
        _diag(
          'Media3: retrying in place after ${map['errorCodeName'] ?? ''} '
          '${map['message'] ?? ''}',
          level: LogLevel.warning,
        );
      case 'audioSinkError':
        final deadObject = map['deadObject'] == true;
        _diag(
          'Media3: audio sink error: ${map['message'] ?? ''}'
          '${deadObject ? ' (the route dropped the track)' : ''}',
          level: LogLevel.warning,
        );
        // A track the route killed is a route event, not a tunneling fault,
        // so it must not count toward disabling tunneling for the session.
        if (!deadObject) _onAudioSinkError();
      case 'startHeldForDisplayMode':
        _diag(
          'Media3: held the start ${_toInt(map['heldMs'])}ms '
          'for the display mode switch to settle',
        );
      case 'audioOutputRebuilt':
        _diag(
          'Media3: audio route dropped during the display mode switch, '
          'rebuilt the audio output at ${_toInt(map['positionMs'])}ms',
          level: LogLevel.warning,
        );
      case 'audioRouteDroppedNotRebuilt':
        _diag(
          'Media3: audio route dropped during the display mode switch under '
          'an open audio track that cannot be rebuilt in place',
          level: LogLevel.warning,
        );
      case 'routeFlapResume':
        _diag(
          'Media3: resumed after the audio route came back '
          '(the system had paused for ${map['reason'] ?? ''})',
          level: LogLevel.warning,
        );
      case 'passthroughSilenceRecovery':
        _diag(
          'Media3: bitstream audio went silent (${map['reason']}), '
          'rebuilding the track in place at ${_toInt(map['positionMs'])}ms',
          level: LogLevel.warning,
        );
      case 'resumeWedgeRecovery':
        _diag(
          'Media3: resume stuck buffering with '
          '${_toInt(map['bufferedAheadMs'])}ms loaded ahead, preparing the '
          'source again at ${_toInt(map['positionMs'])}ms',
          level: LogLevel.warning,
        );
      case 'audioClockRecovery':
        _diag(
          'Media3: audio clock corrupted by a playback head reset '
          '(head clock ${_toInt(map['reportedPositionUs'])}us), '
          'reseeking in place at ${_toInt(map['positionMs'])}ms',
          level: LogLevel.warning,
        );
      case 'tunnelingDisabledOnAudioTrackFailure':
        _sessionTunnelingDisabled = true;
        _diag(
          'Media3: AudioTrack init failed under tunneling, '
          'retried untunneled for this session',
          level: LogLevel.warning,
        );
      case 'stereoDownmixReset':
        _diag(
          'Media3: sticky stereo downmix cleared '
          '(${map['reason'] ?? 'route change'})',
        );
      case 'stereoDownmixLatched':
        _diag(
          'Media3: AudioTrack failure read as a device limit, '
          'stereo downmix now sticky for this session',
          level: LogLevel.warning,
        );
      case 'ffmpegDecoderDiagnostics':
        ffmpegDecoderDiagnostics = <String, dynamic>{
          'available': map['available'] == true,
          'version': map['version']?.toString() ?? '',
          'supportsTrueHd': map['supportsTrueHd'] == true,
        };
        _diag(
          'Media3: FFmpeg decoder available=${map['available']} '
          'version=${map['version']} supportsTrueHd=${map['supportsTrueHd']}',
          level: map['available'] == true ? LogLevel.info : LogLevel.warning,
        );
      case 'playerRebuilt':
        _diag(
          'Media3: player rebuilt for new source '
          '(${map['viewType'] ?? ''}, sdk ${_toInt(map['sdk'])})',
        );
      case 'loadControl':
        _diag(
          'Media3: buffer target '
          '${_toInt(map['targetBufferBytes']) ~/ 1048576}MB '
          '(heap limit ${_toInt(map['maxHeapBytes']) ~/ 1048576}MB, '
          'lowRam=${map['lowRam'] == true}, '
          'buffer ahead ${switch (_toInt(map['bufferAheadSeconds'])) {
            0 => 'default',
            bufferAheadWhole => 'whole video',
            final seconds => '${seconds}s',
          }})',
        );
      case 'videoDecoderInit':
        _diag('Media3: video decoder initialized (${map['decoder'] ?? ''})');
      case 'audioDecoderInit':
        _diag('Media3: audio decoder initialized (${map['decoder'] ?? ''})');
      case 'audioTrackInitialized':
        _onAudioTrackInitialized(map);
        playbackStatus
          ..audioEncoding = map['encodingName']?.toString()
          ..audioChannels = _toInt(map['outputChannels'])
          ..audioPassthrough = map['passthrough'] == true;
      case 'audioTrackMapping':
        _onAudioTrackMapping(map);
      case 'doviCompat':
        _onDoviCompat(map);
      case 'media3Transfer':
        _diag(_transferLine(map));
      case 'media3Log':
        final repeats = _toInt(map['repeats']);
        final error = map['error']?.toString();
        _diag(
          'Media3 [${map['tag']}]: ${map['message']}'
          '${repeats > 0 ? ' (and $repeats more like it)' : ''}'
          '${error == null || error.isEmpty ? '' : ' $error'}',
          level: map['level'] == 'error' ? LogLevel.error : LogLevel.warning,
        );
      case 'videoSizeChanged':
        _diag(
          'Media3: video size ${_toInt(map['width'])}x${_toInt(map['height'])}',
        );
        final width = _toInt(map['width']);
        final height = _toInt(map['height']);
        if (width > 0 && height > 0) {
          playbackStatus
            ..videoWidth = width
            ..videoHeight = height;
        }
      case 'frameRate':
        _onFrameRateEvent(map);
    }
  }

  void _applyRateDecision(
    Map<String, dynamic> map, {
    bool correction = false,
  }) {
    playbackStatus.applyRateDecision(
      frameRate: _finitePositiveDouble(map['frameRate']),
      source: map['source']?.toString(),
      fieldRateApplied: map['fieldRateApplied'] == true,
      scanType: map['scanType']?.toString(),
      correction: correction,
    );
  }

  void _onFrameRateEvent(Map<String, dynamic> map) {
    final detected = (map['detectedFrameRate'] as num?)?.toDouble();
    final applied = _finitePositiveDouble(map['appliedFrameRate']);
    final behavior = map['behavior']?.toString() ?? '';
    final enabled = map['enabled'] == true;
    playbackStatus
      ..switchingEnabled = enabled
      ..switchingBehavior = behavior.isEmpty ? null : behavior;
    // Files have no startup decision event; the rate they switched for is it.
    if (playbackStatus.decisionSource == null && detected != null) {
      playbackStatus.decisionFrameRate = detected;
    }
    if (enabled && applied != null) {
      playbackStatus
        ..displayRefreshRate = applied
        ..displayWidth = _toInt(map['appliedWidth'])
        ..displayHeight = _toInt(map['appliedHeight']);
    } else {
      playbackStatus
        ..displayRefreshRate = null
        ..displayWidth = null
        ..displayHeight = null;
    }
    final content = detected == null
        ? 'content of unknown frame rate'
        : '${detected.toStringAsFixed(3)}fps content';

    final String line;
    var level = LogLevel.debug;
    if (map['enabled'] != true) {
      line = 'Media3: refresh rate switching off for $content';
    } else if (applied != null) {
      line =
          'Media3: refresh rate switch to '
          '${_toInt(map['appliedWidth'])}x${_toInt(map['appliedHeight'])}'
          '@${applied.toStringAsFixed(3)} for $content '
          '($behavior, mode ${_toInt(map['appliedDisplayModeId'])})';
    } else {
      final modes = (map['supportedModes'] as List<dynamic>? ?? const [])
          .join(', ');
      line =
          'Media3: no display mode fits $content ($behavior'
          '${modes.isEmpty ? '' : ', display offers $modes'})';
      level = LogLevel.warning;
    }
    // The native side re-decides on every decoder and size callback, so the
    // same outcome would otherwise land several times per start.
    if (line == _lastFrameRateLine) {
      return;
    }
    _lastFrameRateLine = line;
    _diag(line, level: level);
  }

  void _onAudioTrackInitialized(Map<String, dynamic> map) {
    final passthrough = map['passthrough'] == true;
    final encodingName = map['encodingName']?.toString() ?? '';
    final channels = _toInt(map['outputChannels']);

    _diag(
      'Media3: audio track opened $encodingName ${channels}ch '
      '@${_toInt(map['sampleRate'])}Hz '
      '(passthrough=$passthrough tunneling=${map['tunneling'] == true} '
      'offload=${map['offload'] == true} '
      'buffer=${_toInt(map['bufferSize'])}B '
      'downmix=${map['stereoDownmix'] ?? 'off'})',
    );
  }

  void _onAudioTrackMapping(Map<String, dynamic> map) {
    final tracks = (map['tracks'] as List<dynamic>? ?? const [])
        .whereType<Map<dynamic, dynamic>>()
        .toList(growable: false);
    if (tracks.isEmpty) return;

    final rendered = tracks
        .map(
          (track) =>
              '#${track['position']} ${track['codec']} '
              '${track['channels']}ch ${track['language']} '
              'on ${track['renderer']}'
              '${track['selected'] == true ? ' [selected]' : ''}'
              '${track['supported'] == false ? ' [unsupported]' : ''}',
        )
        .join(', ');

    // Audio spanning more than one renderer is what makes the source ordering
    // matter, so a report should say when it happened.
    final split = map['splitAcrossRenderers'] == true;
    _diag(
      'Media3: audio tracks $rendered'
      '${split ? ' (split across renderers)' : ''}',
      level: split ? LogLevel.warning : LogLevel.info,
    );
  }

  /// Records what the Dolby Vision chain did with a track. A rewritten stream
  /// that plays wrong otherwise looks just like a bad file, so the report
  /// carries the decision, where the RPU came from, and the running counts
  /// behind it.
  void _onDoviCompat(Map<String, dynamic> map) {
    final reason = map['reason']?.toString() ?? 'decided';
    final applied = map['mode']?.toString() ?? 'none';
    final requested = map['requestedMode']?.toString() ?? 'none';
    final detail = map['detail']?.toString();
    final fold = map['fold']?.toString();
    final enhancementLayer = map['enhancementLayer']?.toString();
    final codecs = map['codecs']?.toString() ?? '';
    final profile = codecs.startsWith('dvhe.08') || codecs.startsWith('dvh1.08')
        ? 'P8'
        : 'P7';

    final headline = switch (reason) {
      'untouched' => 'DoVi $profile left untouched',
      'progress' => 'DoVi $profile still handled as $applied',
      'converterFailed' => 'DoVi $profile conversion stopped working',
      'disarmed' => 'DoVi $profile rewriting stood down',
      'foldStarted' => 'DoVi $profile FEL curve fold fitted its first scene',
      'foldStopped' => 'DoVi $profile FEL curve fold stopped',
      'ended' => 'DoVi $profile reached the end as $applied',
      _ =>
        applied == requested
            ? 'DoVi $profile handled as $applied'
            : 'DoVi $profile asked for $requested, settled on $applied',
    };

    final counts =
        'samples ${_toInt(map['samplesFiltered'])}, '
        'RPUs seen ${_toInt(map['rpusSeen'])} '
        '(converted ${_toInt(map['rpusConverted'])}, '
        'dropped ${_toInt(map['rpusDropped'])}, '
        'failed ${_toInt(map['rpusFailed'])}), '
        'EL units dropped ${_toInt(map['enhancementUnitsDropped'])}, '
        'block additions ${_toInt(map['blockAdditionsRead'])}, '
        'bytes ${_toInt(map['bytesIn'])} in ${_toInt(map['bytesOut'])} out';

    _diag(
      'Media3: $headline${detail == null ? '' : ' ($detail)'}. '
      'Codecs ${map['codecs']}, RPU source ${map['rpuSource']}, '
      'converter ${map['converterStatus']}. $counts. '
      'NAL types ${map['nalCensus']}, layout ${map['sampleLayout']}'
      '${enhancementLayer == null ? '' : ', EL $enhancementLayer'}. '
      'Format ${map['formatSummary']}'
      '${fold == null ? '' : '. FEL fold $fold'}',
      level:
          reason == 'converterFailed' ||
              reason == 'disarmed' ||
              reason == 'foldStopped'
          ? LogLevel.warning
          : LogLevel.info,
    );

    // A stand-down before the first sample decided anything sends the raw
    // Dolby Vision stream to a decoder that can't show it, which reads as a
    // silent black screen. Raising it as a recoverable video error routes
    // playback into the transcode fallback instead.
    if (reason == 'disarmed' && applied == 'none') {
      _diag(
        'Media3: raising a recoverable video error for the untouched $profile '
        'stream so playback can fall back',
        level: LogLevel.warning,
      );
      _errorStream.add({
        'event': 'playerError',
        'recoverable': true,
        'kind': 'unsupported_video',
        'message':
            'DoVi $profile rewriting stood down before playback could start'
            '${detail == null ? '' : ': $detail'}',
      });
    }
  }

  void _onTunnelingDiscontinuity() {
    if (_sessionTunnelingDisabled) {
      return;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    _discontinuityTimestamps.removeWhere(
      (timestamp) => nowMs - timestamp > _discontinuityWindowMs,
    );
    _discontinuityTimestamps.add(nowMs);

    if (_discontinuityTimestamps.length < _discontinuityThreshold) {
      return;
    }

    _discontinuityTimestamps.clear();
    _diag(
      'Media3: repeated tunneling discontinuities, '
      'disabling tunneling for this session',
      level: LogLevel.warning,
    );
    unawaited(disableTunnelingFallback());
  }

  /// Tunneled sink failures don't always surface as discontinuity
  /// exceptions. Some chains fail with generic sink errors, so repeated
  /// bare sink errors while tunneling is active are treated as a tunneling
  /// problem and trigger the same fallback as discontinuities.
  void _onAudioSinkError() {
    if (_sessionTunnelingDisabled) {
      return;
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    _audioSinkErrorTimestamps.removeWhere(
      (timestamp) => nowMs - timestamp > _discontinuityWindowMs,
    );
    _audioSinkErrorTimestamps.add(nowMs);

    if (_audioSinkErrorTimestamps.length < _audioSinkErrorThreshold) {
      return;
    }

    _audioSinkErrorTimestamps.clear();
    _diag(
      'Media3: repeated audio sink errors under tunneling, '
      'disabling tunneling for this session',
      level: LogLevel.warning,
    );
    // Session-only fallback. Generic sink errors are a weaker tunneling
    // signal than discontinuity exceptions, so they don't persist the
    // tunneling-disabled preference the way _onTunnelingDiscontinuity does.
    unawaited(disableTunnelingFallback(persist: false));
  }

  /// Lines say requesting rather than fetched because the native side logs
  /// as the request goes out, so one that never returns is still the last
  /// line for its stream.
  String _transferLine(Map<String, dynamic> map) {
    switch (map['reason']?.toString()) {
      case 'playlist':
        return 'Media3 HLS: requesting playlist ${map['name'] ?? ''}';
      case 'outOfOrder':
        return 'Media3 HLS: requesting segment ${_toInt(map['index'])}, '
            'previous was ${_toInt(map['previousIndex'])}';
      case 'progress':
        return 'Media3 HLS: requesting segment ${_toInt(map['index'])}, '
            '${_toInt(map['requested'])} asked for, '
            '${_toInt(map['averageMs'])}ms average';
      case 'slow':
        return 'Media3 HLS: segment ${_toInt(map['index'])} took '
            '${_toInt(map['elapsedMs'])}ms';
      case 'first':
      default:
        return 'Media3 HLS: requesting segment ${_toInt(map['index'])}';
    }
  }

  void _diag(String message, {LogLevel level = LogLevel.debug}) {
    if (GetIt.instance.isRegistered<LogService>()) {
      GetIt.instance<LogService>().media(message, level: level);
    }
  }

  void _resetPlaybackWatchdogs(String itemLabel) {
    _watchdogItemLabel = itemLabel;
    _sawFirstFrame = false;
    _firstFrameWarned = false;
    _stallWarned = false;
    _playStartedAtMs = 0;
    _lastObservedPositionMs = -1;
    _lastPositionAdvanceAtMs = 0;
    _loadRequestedAtMs = DateTime.now().millisecondsSinceEpoch;
    _neverStartedWarned = false;
    _bufferingSinceMs = 0;
    _bufferingNudgedAtMs = 0;
    _bufferingFailed = false;
    _watchdogTimer ??= Timer.periodic(
      const Duration(seconds: 2),
      (_) => _checkPlaybackWatchdogs(),
    );
  }

  void _checkPlaybackWatchdogs() {
    if (_disposed) return;
    final nowMs = DateTime.now().millisecondsSinceEpoch;

    // Mark when playback actually started so first-frame timing is measured
    // from "playing", not from the load call.
    if (_isPlaying && _playStartedAtMs == 0) {
      _playStartedAtMs = nowMs;
    }
    if (_isPlaying && _watchdogItemIsAudio) {
      _sawFirstFrame = true;
    }

    // Never-started watchdog: load was requested but the player never reached
    // "playing" and never drew a frame (the buffering-forever hang). Timed from
    // the load call since "playing" never arrives. _sawFirstFrame stays true
    // after a good item, so this stays quiet in the gap between items.
    if (_loadRequestedAtMs != 0 &&
        !_neverStartedWarned &&
        !_sawFirstFrame &&
        !_isPlaying &&
        nowMs - _loadRequestedAtMs > _watchdogStallMs) {
      _neverStartedWarned = true;
      _diag(
        'Media3 watchdog: "$_watchdogItemLabel" never started after '
        '${_watchdogStallMs ~/ 1000}s (stuck loading, buffering=$_isBuffering, '
        'pos=${_position.inMilliseconds}ms, suspected preroll-to-feature freeze)',
        level: LogLevel.warning,
      );
    }

    // First-frame watchdog: the player reports playing but the picture never
    // drew. This is the frozen-first-frame case (clock can still advance).
    if (_isPlaying &&
        !_sawFirstFrame &&
        !_firstFrameWarned &&
        _playStartedAtMs != 0 &&
        nowMs - _playStartedAtMs > _watchdogStallMs) {
      _firstFrameWarned = true;
      _diag(
        'Media3 watchdog: "$_watchdogItemLabel" playing but no first frame after '
        '${_watchdogStallMs ~/ 1000}s (suspected freeze; buffering=$_isBuffering, '
        'pos=${_position.inMilliseconds}ms)',
        level: LogLevel.warning,
      );
    }

    // Position-stall watchdog: playing and not buffering, but the position is
    // not advancing. Catches a hard hang where the clock stops too.
    if (_isPlaying && !_isBuffering) {
      final posMs = _position.inMilliseconds;
      if (posMs != _lastObservedPositionMs) {
        _lastObservedPositionMs = posMs;
        _lastPositionAdvanceAtMs = nowMs;
        _stallWarned = false;
      } else if (_lastPositionAdvanceAtMs != 0 &&
          !_stallWarned &&
          nowMs - _lastPositionAdvanceAtMs > _watchdogStallMs) {
        _stallWarned = true;
        _diag(
          'Media3 watchdog: "$_watchdogItemLabel" position stalled at ${posMs}ms '
          'for ${_watchdogStallMs ~/ 1000}s while playing (suspected freeze)',
          level: LogLevel.warning,
        );
      }
    } else {
      // Paused or buffering: keep the stall baseline fresh so it does not fire
      // a false positive when playback legitimately stops advancing.
      _lastObservedPositionMs = _position.inMilliseconds;
      _lastPositionAdvanceAtMs = nowMs;
    }

    // The watchdogs above all miss a freeze that leaves the player buffering
    // mid film, since two of them want a first frame that already came and the
    // third only runs while playing. Repeating the line says whether the runway
    // is growing, which separates a slow load from a loader that has stopped.
    if (_isBuffering && _sawFirstFrame) {
      if (_bufferingSinceMs == 0) {
        _bufferingSinceMs = nowMs;
        _bufferingWarnedAtMs = 0;
      }
      final stuckMs = nowMs - _bufferingSinceMs;
      final due = _bufferingWarnedAtMs == 0
          ? stuckMs > _watchdogBufferingStallMs
          : nowMs - _bufferingWarnedAtMs > _watchdogBufferingRepeatMs;
      if (due) {
        _bufferingWarnedAtMs = nowMs;
        _diag(
          'Media3 watchdog: "$_watchdogItemLabel" buffering for '
          '${stuckMs ~/ 1000}s at ${_position.inMilliseconds}ms '
          'with ${_bufferedAheadMs}ms buffered ahead',
          level: LogLevel.warning,
        );
      }
      // Runway this deep means the loader is fine and the renderers are the
      // ones stuck, which a seek in place restarts. Held to one seek per
      // repeat window, since a player that flickers in and out of buffering
      // would otherwise be seeked on every pass and stutter far worse. Live
      // sources are left alone because a seek there can land on the live edge
      // rather than where the viewer was.
      final nudgeDue =
          _bufferingNudgedAtMs == 0 ||
          nowMs - _bufferingNudgedAtMs > _watchdogBufferingRepeatMs;
      if (nudgeDue &&
          !_sourceIsLive &&
          bufferingNeedsNudge(
            stuckMs: stuckMs,
            bufferedAheadMs: _bufferedAheadMs,
          )) {
        _bufferingNudgedAtMs = nowMs;
        _diag(
          'Media3 watchdog: "$_watchdogItemLabel" reseeking in place at '
          '${_position.inMilliseconds}ms after buffering ${stuckMs ~/ 1000}s '
          'with ${_bufferedAheadMs}ms ahead',
          level: LogLevel.warning,
        );
        unawaited(seekTo(_position));
      }

      // A wedge that outlasts the seek has stopped for good, so turn it into
      // the failure the manager can surface instead of an eternal spinner.
      if (!_bufferingFailed &&
          bufferingHasWedged(
            stuckMs: stuckMs,
            bufferedAheadMs: _bufferedAheadMs,
          )) {
        _bufferingFailed = true;
        _diag(
          'Media3 watchdog: "$_watchdogItemLabel" wedged buffering for '
          '${stuckMs ~/ 1000}s with ${_bufferedAheadMs}ms ahead, '
          'failing playback',
          level: LogLevel.warning,
        );
        _errorStream.add(<String, dynamic>{
          'event': 'playerError',
          'kind': 'playback_stalled',
          'recoverable': false,
        });
        _isBuffering = false;
        _bufferingStream.add(false);
      }
    } else {
      _bufferingSinceMs = 0;
    }
  }

  /// Static and pure for tests. Buffering this long with media already loaded
  /// is a renderer that stopped consuming rather than a network that ran dry.
  static bool bufferingNeedsNudge({
    required int stuckMs,
    required int bufferedAheadMs,
  }) =>
      stuckMs > _watchdogBufferingNudgeMs &&
      bufferedAheadMs >= _watchdogBufferingRunwayFloorMs;

  /// Static and pure for tests. A player that sits buffering past the stall
  /// window while holding this much runway has given up rather than run dry,
  /// since an ordinary rebuffer resumes after a few seconds of loaded media.
  static bool bufferingHasWedged({
    required int stuckMs,
    required int bufferedAheadMs,
  }) =>
      stuckMs > _watchdogBufferingStallMs &&
      bufferedAheadMs >= _watchdogBufferingRunwayFloorMs;

  /// How much play time is loaded past the playhead. The player reports a
  /// buffered position rather than a runway, so the playhead comes off it.
  int get _bufferedAheadMs {
    final ahead = _buffer.inMilliseconds - _position.inMilliseconds;
    return ahead > 0 ? ahead : 0;
  }

  Future<void> disableTunnelingFallback({bool persist = true}) async {
    if (_sessionTunnelingDisabled) {
      return;
    }

    _sessionTunnelingDisabled = true;
    await _invoke<void>('disableTunnelingForSession');
    if (persist) {
      await _prefs.set(UserPreferences.tunnelingFallbackDisabled, true);
    }
  }

  int _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return 0;
  }

  double? _finitePositiveDouble(dynamic value) {
    if (value is! num) return null;
    final rate = value.toDouble();
    return rate.isFinite && rate > 0 ? rate : null;
  }

  bool? _optionalBool(dynamic value) => value is bool ? value : null;

  String _frameRateObservationLine(Map<dynamic, dynamic> map) {
    String fixed(dynamic value) =>
        value is num ? value.toStringAsFixed(3) : '?';
    return 'Media3: reported ${fixed(map['reportedFrameRate'])}fps '
        '(${map['stage'] ?? 'unknown'}); display decision kept at '
        '${fixed(map['decisionFrameRate'])}fps';
  }

  String _streamRateObservationLine(Map<dynamic, dynamic> map) {
    String fixed(dynamic value) =>
        value is num && value.isFinite ? value.toStringAsFixed(3) : '?';
    final kind = map['kind']?.toString();
    final readableKind = kind == null || kind.isEmpty ? 'unknown' : kind;
    return 'Media3: stream cadence ${fixed(map['frameRate'])}fps '
        '($readableKind) differs from decision '
        '${fixed(map['decisionFrameRate'])}fps at '
        '${_toInt(map['timestampMs'])}ms; display at '
        '${fixed(map['displayHz'])}Hz';
  }

  String _streamRateEvidenceLine(Map<dynamic, dynamic> map) {
    String fixed(dynamic value) =>
        value is num && value.isFinite ? value.toStringAsFixed(3) : '?';
    return 'Media3: stream rate evidence measured=${fixed(map['measuredFrameRate'])}fps '
        'serverReal=${fixed(map['serverRealFrameRate'])}fps '
        'serverAverage=${fixed(map['serverAverageFrameRate'])}fps '
        'decision=${fixed(map['decisionFrameRate'])}fps '
        'display=${fixed(map['displayHz'])}Hz '
        'kind=${map['kind'] ?? 'unknown'} intervals=${_toInt(map['intervals'])}';
  }

  String _frameRateCorrectionLine(Map<dynamic, dynamic> map) {
    String fixed(dynamic value) =>
        value is num && value.isFinite ? value.toStringAsFixed(3) : '?';
    final reason = switch (map['reason']) {
      'start' => 'wrong starting rate',
      'programme' => 'programme change',
      _ => 'unknown reason',
    };
    return 'Media3: display rate corrected for '
        '${fixed(map['frameRate'])}fps ($reason); display was '
        '${fixed(map['displayHz'])}Hz';
  }

  String _frameRateDecisionLine(Map<dynamic, dynamic> map) {
    final source = switch (map['source']) {
      'header' => 'header',
      'measured' => 'measured',
      'serverReal' => 'serverReal',
      'serverAverage' => 'serverAverage',
      'serverHint' => 'serverHint',
      'none' => 'none',
      _ => 'none',
    };
    final scanType = switch (map['scanType']) {
      'progressive' => 'progressive',
      'interlaced' => 'interlaced',
      'repeated_fields' => 'repeated fields',
      _ => 'unknown scan',
    };
    final rawReason = map['reason']?.toString();
    final reason = rawReason == null || rawReason.isEmpty
        ? 'unknown reason'
        : rawReason;
    final elapsed = '${_toInt(map['elapsedMs'])}ms';
    final rate = map['frameRate'];
    if (rate is! num || !rate.isFinite) {
      return 'Media3: rate decision unavailable (source $source; $scanType; '
          '$reason; $elapsed)';
    }
    final rateKind = map['fieldRateApplied'] == true ? 'field rate' : 'picture rate';
    return 'Media3: rate decision ${rate.toStringAsFixed(3)}fps from $source '
        '($rateKind; $scanType; $reason; $elapsed)';
  }

  /// One line per cadence reading, e.g. `Media3: cadence output grid
  /// 23.976fps on 29.970Hz (1x110,4x10), dominant 33.37ms 92% at 1234567ms
  /// [video/mpeg2] demux=differs`.
  String _frameCadenceLine(Map<dynamic, dynamic> map) {
    String fixed(dynamic value, int digits) =>
        value is num && value.isFinite ? value.toStringAsFixed(digits) : '?';
    final grid = map['gridHz'] is num
        ? ' on ${fixed(map['gridHz'], 3)}Hz (${map['units']})'
        : '';
    final share = map['dominantShare'] is num
        ? '${((map['dominantShare'] as num) * 100).round()}%'
        : '?';
    final declared = map['formatFrameRate'] is num
        ? ', declared ${fixed(map['formatFrameRate'], 3)}fps'
        : '';
    final demux = switch (map['matchesDemux']) {
      true => ' demux=matches',
      false => ' demux=differs',
      _ => '',
    };
    return 'Media3: cadence ${map['stage']} ${map['kind']} '
        '${fixed(map['meanFps'], 3)}fps$grid, dominant '
        '${fixed(_toInt(map['dominantIntervalUs']) / 1000, 2)}ms $share '
        'over ${_toInt(map['intervals'])} at ${_toInt(map['timestampMs'])}ms '
        '[${map['mimeType'] ?? '?'}$declared] '
        'discontinuities=${_toInt(map['discontinuities'])}$demux';
  }

  bool _toBool(dynamic value) {
    if (value is bool) return value;
    return false;
  }

  SubtitleRendererMode _modeFromWire(dynamic value) {
    final normalized = value?.toString();
    return switch (normalized) {
      'assOverlay' => SubtitleRendererMode.assOverlay,
      _ => SubtitleRendererMode.native,
    };
  }

  RepeatMode _repeatModeFromWire(String? value) {
    switch ((value ?? '').trim().toLowerCase()) {
      case 'one':
      case 'repeatone':
        return RepeatMode.repeatOne;
      case 'all':
      case 'repeatall':
        return RepeatMode.repeatAll;
      default:
        return RepeatMode.none;
    }
  }

  String _repeatModeToWire(RepeatMode mode) {
    return switch (mode) {
      RepeatMode.none => 'off',
      RepeatMode.repeatOne => 'one',
      RepeatMode.repeatAll => 'all',
    };
  }

  String? _normalizeTrackLanguagePref(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    if (normalized.isEmpty || normalized == 'auto' || normalized == 'none') {
      return null;
    }
    return normalized;
  }

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) => traceAsync(
    'mf.player.open',
    () => _play(mediaItem, startPosition: startPosition),
  );

  Future<void> _play(
    dynamic mediaItem, {
    required Duration startPosition,
  }) async {
    final payload = mediaItem is Map ? mediaItem : const <String, dynamic>{};
    final autoPlay = payload['autoPlay'] != false;
    final url = mediaItem is String
        ? mediaItem
        : payload['url']?.toString() ?? '';
    if (_disposed || url.isEmpty) return;
    final headers = payload['headers'] is Map
        ? (payload['headers'] as Map).map<String, String>(
            (key, value) => MapEntry(key.toString(), value.toString()),
          )
        : <String, String>{};
    if (payload['preview'] == true) {
      await playPreview(
        url,
        volume: (payload['previewVolume'] as num?)?.toDouble() ?? 0.0,
        headers: headers,
        autoPlay: autoPlay,
        startPosition: startPosition,
      );
      return;
    }

    _previewRequest = null;
    _setSubtitleLoading(false);
    _currentUrl = url;
    final mediaType = payload['mediaType']?.toString() ?? 'video';
    final container = payload['container']?.toString();
    final videoRangeType = payload['videoRangeType']?.toString();
    final normalizationGainDb = (payload['normalizationGainDb'] as num?)
        ?.toDouble();

    // A state tick during setSource can still report the previous speed.
    final generation = ++_sourceGeneration;
    _openingSpeed =
        (payload['initialPlaybackSpeed'] as num?)?.toDouble() ?? _playbackSpeed;

    _completed = false;
    // The native ticker keeps reporting the previous item's frozen position
    // until the new source is set. Left in place, a stop in the first second
    // reports where the last episode ended, which marks this one watched.
    // A play before the new source's first tick keeps the previous item's
    // position: [_position] is only the start position set below.
    final previous = _previousItemPosition ?? _position;
    _previousItemPosition = (previous - startPosition).abs() > _newItemJump
        ? previous
        : null;
    _position = startPosition;
    _positionStream.add(_position);
    _tracksKnown = false;
    _textTrackCount = 0;
    _embeddedCaptionTracks = const [];
    _tracksReadyCompleter = null;
    _discontinuityTimestamps.clear();
    _audioSinkErrorTimestamps.clear();
    _resetPlaybackWatchdogs(
      payload['itemName']?.toString() ?? payload['title']?.toString() ?? 'item',
    );
    _watchdogItemIsAudio = mediaType == 'audio';
    _skipSilenceEnabled = _prefs.get(UserPreferences.media3SkipSilence);
    _volumeBoostLevel = 0;
    final preferredAudioLanguage = _normalizeTrackLanguagePref(
      payload['preferredAudioLanguage']?.toString() ??
          _prefs.get(UserPreferences.defaultAudioLanguage),
    );
    final preferredSubtitleLanguage = _normalizeTrackLanguagePref(
      payload['preferredTextLanguage']?.toString() ??
          _prefs.get(UserPreferences.defaultSubtitleLanguage),
    );
    final tunnelingDisabledByUser = _prefs.get(
      UserPreferences.media3TunnelingDisabled,
    );
    _sessionTunnelingDisabled =
        _prefs.get(UserPreferences.tunnelingFallbackDisabled) ||
        tunnelingDisabledByUser;

    _ensureActivityStarted();

    // The probes behind this only exist on the device, so a report has to say
    // what they resolved to or the handling of a P7 file can't be explained.
    final doviMode = doviCompatMode(_prefs);
    _diag(
      'Media3: DoVi P7 policy ${doviMode.name} '
      '(P7 decoder ${PlatformDetection.supportsDoViProfile7}, '
      'P8 decoder ${PlatformDetection.supportsDoViProfile8}, '
      'DoVi display ${PlatformDetection.supportsDolbyVision})',
    );

    bool isCurrent() => !_disposed && generation == _sourceGeneration;
    _preparingMainSource = generation;
    try {
      await _configureSourceTransport(isCurrent);
      if (!isCurrent()) return;
      await _invoke<void>('setDecoderPreferences', {
        'preferFfmpeg': _prefs.get(UserPreferences.preferExoPlayerFfmpeg),
        'tunnelingDisabled': _sessionTunnelingDisabled,
        'doviCompatMode': doviMode.name,
        'allowExternalAudioEffects': _prefs.get(
          UserPreferences.media3AllowExternalAudioEffects,
        ),
        'frameRateSwitchingBehavior': _prefs
            .get(UserPreferences.refreshRateSwitchingBehavior)
            .name,
        ...audioDecoderPreferencesPayload(_prefs),
      });
    } finally {
      if (_preparingMainSource == generation) _preparingMainSource = null;
    }
    if (!isCurrent()) return;
    _lastFrameRateLine = null;
    playbackStatus.reset();
    _networkStats = null;
    displayMatchFps.value = null;
    _liveEdge = null;
    _sourceIsLive = payload['isLive'] == true;
    updateSubtitleDelaySession(payload['subtitleDelaySessionId'] as int?);
    _playbackSpeed = _openingSpeed;
    await _invoke<void>('setSource', {
      'url': url,
      'speed': _openingSpeed,
      'headers': headers,
      'autoPlay': autoPlay,
      'startPositionMs': startPosition.inMilliseconds,
      'container': container,
      'videoRangeType': videoRangeType,
      'stripDolbyVision': stripsDolbyVision(_prefs, videoRangeType),
      'mediaType': mediaType,
      'videoFrameRate': (payload['videoFrameRate'] as num?)?.toDouble(),
      'videoRealFrameRate': _finitePositiveDouble(
        payload['videoRealFrameRate'],
      ),
      'videoAverageFrameRate': _finitePositiveDouble(
        payload['videoAverageFrameRate'],
      ),
      'videoInterlaced': _optionalBool(payload['videoInterlaced']),
      'videoStartDelayMs': _prefs.get(UserPreferences.videoStartDelay),
      'videoWidth': (payload['videoWidth'] as num?)?.toInt(),
      'videoHeight': (payload['videoHeight'] as num?)?.toInt(),
      'isLive': _sourceIsLive,
      'declaredDurationMs': payload['declaredDurationMs'],
      'reopenOnConnectionLoss': payload['reopenOnConnectionLoss'] == true,
      // The native side keeps it to main video that isn't live, a transcode
      // or a preview.
      'bufferAheadSeconds': bufferAheadSeconds(
        _prefs.get(UserPreferences.bufferAhead),
      ),
      'sourceBitrate': payload['sourceBitrate'],
      'normalizationGainDb': normalizationGainDb,
      'skipSilenceEnabled': _skipSilenceEnabled,
      'preferredAudioLanguage': preferredAudioLanguage,
      'preferredTextLanguage': preferredSubtitleLanguage,
      'externalSubtitles': payload['externalSubtitles'] ?? const [],
      if (payload['secondarySubtitleTrackId'] is int)
        'secondarySubtitleTrackId': payload['secondarySubtitleTrackId'],
      if (payload['secondarySubtitleUrl'] is String)
        'secondarySubtitleUrl': payload['secondarySubtitleUrl'],
      if (payload['secondarySubtitleCodec'] is String)
        'secondarySubtitleCodec': payload['secondarySubtitleCodec'],
      if (payload['secondarySubtitleDelayMs'] is int)
        'secondarySubtitleDelayMs': payload['secondarySubtitleDelayMs'],
      if (payload['secondarySubtitleOffset'] is num)
        'secondarySubtitleOffset': PlaybackManager.clampSecondarySubtitleOffset(
          (payload['secondarySubtitleOffset'] as num).toDouble(),
        ),
      if (payload['secondarySubtitleFontSize'] is num)
        'secondarySubtitleFontSize': payload['secondarySubtitleFontSize'],
      if (payload['secondarySubtitleTextColor'] is int)
        'secondarySubtitleTextColor': payload['secondarySubtitleTextColor'],
      if (payload['audioTrackOrdinal'] is int)
        'audioTrackOrdinal': payload['audioTrackOrdinal'],
      'selectUndeterminedTextLanguage': false,
      'forceSubtitlesDisabledOnStart':
          _prefs.get(UserPreferences.subtitleMode) == SubtitleMode.none,
      'audioDelayMs': (_audioDelaySeconds * 1000).round(),
      'audioDelayDecodedBaseMs': _prefs.get(UserPreferences.audioDelayDecoded),
      'audioDelayPassthroughBaseMs': _prefs.get(
        UserPreferences.audioDelayPassthrough,
      ),
      'subtitleDelayMs': (subtitleDelaySeconds * 1000).round(),
      'volumeBoostLevel': _volumeBoostLevel,
      'preview': false,
    });
    if (!isCurrent()) return;
    await _invoke<void>('setRepeatMode', {
      'mode': _repeatModeToWire(_repeatMode),
    });
    await _invoke<void>('setVolume', {'volume': _volume});
    await _invoke<void>('setSkipSilence', {'enabled': _skipSilenceEnabled});
    await _invoke<void>('setVolumeBoost', {'level': _volumeBoostLevel});
    await _invoke<void>('setAudioDelay', {
      'seconds': _audioDelaySeconds,
      'delayMs': (_audioDelaySeconds * 1000).round(),
    });
    await _invoke<void>('setSubtitleRendererMode', {
      'mode': _modeToWire(_requestedSubtitleRendererMode),
    });
    if (!isCurrent()) return;
    if (autoPlay) {
      await _invoke<void>('play');
    }
    if (mediaType == 'audio') {
      unawaited(_letterboxCropper.reset());
    } else {
      unawaited(() async {
        await _configureLetterboxCropper();
        await _letterboxCropper.onSourceOpened(url);
      }());
    }
  }

  Future<bool> playPreview(
    String url, {
    required double volume,
    Map<String, String>? headers,
    Duration startPosition = Duration.zero,
    bool autoPlay = true,
  }) async {
    // Once the main request reaches setSource, Android owns preview routing.
    if (_disposed || url.isEmpty || _preparingMainSource != null) return false;
    final request = _PreviewRequest(volume.clamp(0.0, 100.0));
    _previewRequest = request;
    bool isCurrent() => !_disposed && identical(_previewRequest, request);
    var accepted = false;
    try {
      await _configureSourceTransport(isCurrent);
      if (!isCurrent()) return false;
      request.dispatched = true;
      final result = await _invoke<bool>('setSource', {
        'url': url,
        'headers': headers ?? const <String, String>{},
        'mediaType': 'video',
        'speed': 1.0,
        'preview': true,
        'autoPlay': autoPlay,
        'startPositionMs': startPosition.inMilliseconds,
        'previewVolume': request.volume,
      });
      accepted = result == true;
      return accepted && isCurrent();
    } finally {
      if (!accepted && isCurrent()) _previewRequest = null;
    }
  }

  Future<void> _configureSourceTransport(bool Function() isCurrent) async {
    // Media3 opens the stream itself, so pass trust settings to it separately.
    await _invoke<void>('setAllowUntrustedTls', {
      'enabled': _prefs.get(UserPreferences.allowSelfSignedCerts),
    });
    if (!isCurrent()) return;
    await _invoke<void>('setClientCertificates', {
      'certificates': nativeClientCertificates(pkcs12: false),
    });
  }

  @override
  Future<void> resume() async {
    _ensureActivityStarted();
    await _invoke<void>('play');
  }

  @override
  Future<void> pause() async {
    await _invoke<void>('pause');
  }

  @override
  Future<bool> resumeLiveEdge() async {
    if (!_sourceIsLive) return false;
    _diag('Media3: resuming the live edge after the source ran out');
    await _invoke<void>('resumeLive');
    return true;
  }

  // Media3 reads the source's headers on every request it opens, so new
  // credentials reach the stream that plays without reopening it. The server
  // reads the headers before a token in the URL.
  @override
  Future<bool> updateStreamCredentials(StreamCredentials credentials) async {
    if (credentials.requestHeaders.isEmpty) return false;
    await _invoke<void>('updateRequestHeaders', {
      'headers': credentials.requestHeaders,
    });
    return true;
  }

  @override
  LiveSeekWindow? get liveSeekWindow {
    final edge = _liveEdge;
    return edge == null
        ? null
        : LiveSeekWindow(start: Duration.zero, edge: edge);
  }

  @override
  Future<void> stop({bool previewOnly = false}) =>
      _teardown('stop', previewOnly: previewOnly);

  Future<void> release({bool previewOnly = false}) =>
      _teardown('release', previewOnly: previewOnly);

  Future<void> appPaused() async {
    await _invoke<void>('appPaused');
  }

  Future<void> appResumed() async {
    await _invoke<void>('appResumed');
  }

  Future<void> _teardown(String command, {required bool previewOnly}) async {
    _previewRequest = null;
    if (previewOnly) {
      await _invoke<void>(command, const {'previewOnly': true});
      return;
    }
    _preparingMainSource = null;
    final generation = ++_sourceGeneration;
    _setSubtitleLoading(false);
    // The watchdogs guard a single item's bring-up, so stopping has to stop
    // the timer too or it keeps warning about a player that was told to stop.
    _watchdogTimer?.cancel();
    _watchdogTimer = null;
    _loadRequestedAtMs = 0;
    // Ticks between this stop and the next load still carry this position.
    _previousItemPosition = _position;
    await _invoke<void>(command);
    if (_disposed || generation != _sourceGeneration) return;
    if (_isPlaying) {
      _isPlaying = false;
      _playingStream.add(false);
    }
    await _stopActivity();
  }

  @override
  Future<void> seekTo(Duration position) async {
    await _invoke<void>('seek', {'positionMs': position.inMilliseconds});
  }

  @override
  Duration get position => _position;

  @override
  Duration get duration => _duration;

  @override
  Duration get buffer => _buffer;

  @override
  bool get isPlaying => _isPlaying;

  @override
  bool get isBuffering => _isBuffering;

  @override
  double get playbackSpeed => _playbackSpeed;

  @override
  Stream<Duration> get positionStream => _positionStream.stream;

  @override
  Stream<Duration> get durationStream => _durationStream.stream;

  @override
  Stream<Duration> get bufferStream => _bufferStream.stream;

  @override
  Stream<bool> get playingStream => _playingStream.stream;

  @override
  Stream<bool> get bufferingStream => _bufferingStream.stream;

  @override
  Stream<bool> get completedStream => _completedStream.stream;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    final maxBitrate = int.tryParse(_prefs.get(UserPreferences.maxBitrate));
    final maxResolution = _prefs.get(UserPreferences.maxVideoResolution);
    final audioCapabilityProfile = _prefs.detectedAudioCapabilities;
    // Night Mode turns passthrough off, so the server profile has to match.
    final bitstream = !_prefs.get(UserPreferences.audioNightMode);

    return DeviceProfileBuilder.build(
      maxBitrateMbps: maxBitrate,
      audioCapabilityProfile: audioCapabilityProfile,
      audioFallbackCodec: _prefs.resolveAudioFallbackCodec(),
      transcodeAudioCodecs: _prefs.resolveTranscodeAudioCodecs(),
      ac3PassthroughEnabled: bitstream && _prefs.resolveAc3PassthroughEnabled(),
      eac3PassthroughEnabled:
          bitstream && _prefs.resolveEac3PassthroughEnabled(),
      dtsCorePassthroughEnabled:
          bitstream && _prefs.resolveDtsCorePassthroughEnabled(),
      trueHdPassthroughEnabled:
          bitstream && _prefs.resolveTrueHdPassthroughEnabled(),
      // The bundled FFmpeg decoder leaves the channel layout unset for stereo
      // TrueHD, so every packet is rejected and playback sits at 0ms with a
      // black screen. Surround decodes fine. See androidx/media#1843.
      playerDecodesStereoTrueHd: false,
      maxAudioChannels: _prefs.resolveMaxAudioChannels(),
      downmixToStereo: _prefs.get(UserPreferences.downmixToStereo),
      // Media3 bundles the FFmpeg audio decoder extension, so every advertised
      // codec has a software decoder behind it.
      universalAudioDecode: true,
      maxResolution: maxResolution,
      pgsDirectPlay:
          _prefs.get(UserPreferences.pgsDirectPlay) && canRenderBitmapSubtitles,
      assDirectPlay: _prefs.get(UserPreferences.assDirectPlay),
      supportsExternalPgsSubtitles: true,
      supportsAvc: PlatformDetection.supportsAvc,
      supportsAvcHigh10: PlatformDetection.supportsAvcHigh10,
      avcMainLevel: PlatformDetection.avcMainLevel,
      avcHigh10Level: PlatformDetection.avcHigh10Level,
      supportsHevc: PlatformDetection.supportsHevc,
      supportsHevcMain10: PlatformDetection.supportsHevcMain10,
      transcodeHevcAllowed: serverAllowsHevcTranscode(),
      hevcMainLevel: PlatformDetection.hevcMainLevel,
      supportsHevcDolbyVision: PlatformDetection.supportsHevcDolbyVision,
      supportsHevcDolbyVisionEl: PlatformDetection.supportsHevcDolbyVisionEl,
      supportsHevcHdr10: PlatformDetection.supportsHevcHdr10,
      supportsHevcHdr10Plus: PlatformDetection.supportsHevcHdr10Plus,
      supportsAv1: PlatformDetection.supportsAv1,
      supportsAv1Main10: PlatformDetection.supportsAv1Main10,
      supportsAv1DolbyVision: PlatformDetection.supportsAv1DolbyVision,
      supportsAv1Hdr10: PlatformDetection.supportsAv1Hdr10,
      supportsAv1Hdr10Plus: PlatformDetection.supportsAv1Hdr10Plus,
      // Media3 hands a Dolby Vision profile 10 track to a plain AV1 decoder
      // when it has no Dolby Vision decoder for it, so the base layer plays as
      // HDR10 and the HDR10+ gate has nothing left to protect here.
      rendersAv1DoviViaHdr10BaseLayer: true,
      supportsVc1: PlatformDetection.supportsVc1,
      supportsMpeg4: PlatformDetection.supportsMpeg4,
      supportsMpeg4Asp: !PlatformDetection.mpeg4AspDropsBFrames,
      maxResolutionAvcWidth: PlatformDetection.maxResolutionAvcWidth,
      maxResolutionAvcHeight: PlatformDetection.maxResolutionAvcHeight,
      maxResolutionHevcWidth: PlatformDetection.maxResolutionHevcWidth,
      maxResolutionHevcHeight: PlatformDetection.maxResolutionHevcHeight,
      maxResolutionAv1Width: PlatformDetection.maxResolutionAv1Width,
      maxResolutionAv1Height: PlatformDetection.maxResolutionAv1Height,
      maxResolutionVc1Width: PlatformDetection.maxResolutionVc1Width,
      maxResolutionVc1Height: PlatformDetection.maxResolutionVc1Height,
      supportsDvProfile5: PlatformDetection.supportsDoViProfile5,
      supportsDvProfile7: PlatformDetection.supportsDoViProfile7,
      supportsDvProfile8: PlatformDetection.supportsDoViProfile8,
      knownHevcDoviHdr10PlusBug: PlatformDetection.knownHevcDoviHdr10PlusBug,
      allowDolbyVisionProfile7ElDirectPlay:
          KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
            behavior: _prefs.get(
              UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
            ),
            hasHardwareDolbyVisionDecoder:
                PlatformDetection.supportsHevcDolbyVision,
            hasDoviCompat: true,
          ),
      directPlayVideoContainers: media3DirectPlayVideoContainers,
      hlsCopyPlaysAsPlainHevc: true,
      mpegTsSplitsEac3Substreams: true,
    );
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    _openingSpeed = speed;
    _playbackSpeed = speed;
    await _invoke<void>('setSpeed', {'speed': speed});
  }

  Future<void> setUiMetadata({
    required bool hasPrevious,
    required bool hasNext,
    required List<Map<String, dynamic>> chapters,
    required int skipBackMs,
    required int skipForwardMs,
    required String topTitle,
    required String topSubtitle,
    String artworkUrl = '',
    required bool showClock,
    required String zoomModeLabel,
    List<Map<String, dynamic>> streamInfoSections = const [],
    bool hasCastCrew = false,
    List<Map<String, dynamic>> castPeople = const [],
    bool canCastControl = false,
    String castKindLabel = '',
    String castStateLabel = '',
    int castPositionMs = 0,
    double? castVolume,
    int? selectedBitrateMbps,
  }) async {
    await _invoke<void>('setUiMetadata', {
      'hasPrevious': hasPrevious,
      'hasNext': hasNext,
      'selectedBitrateMbps': selectedBitrateMbps,
      'skipBackMs': skipBackMs,
      'skipForwardMs': skipForwardMs,
      'topTitle': topTitle,
      'topSubtitle': topSubtitle,
      'artworkUrl': artworkUrl,
      'showClock': showClock,
      'zoomModeLabel': zoomModeLabel,
      'streamInfoSections': streamInfoSections,
      'hasCastCrew': hasCastCrew,
      'castPeople': castPeople,
      'canCastControl': canCastControl,
      'castKindLabel': castKindLabel,
      'castStateLabel': castStateLabel,
      'castPositionMs': castPositionMs,
      'castVolume': castVolume,
      'chapters': chapters,
    });
  }

  @override
  Future<void> setAudioTrack(int index) async {
    await _invoke<void>('setAudioTrack', {'index': index});
  }

  @override
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {
    await _invoke<void>('setSubtitleTrack', {
      'index': index,
      'isBitmapSubtitle': isBitmapSubtitle,
      'codec': subtitleCodec,
      'isExternalSubtitle': isExternalSubtitle,
      'externalSubtitleUrl': externalSubtitleUrl,
    });
  }

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks =>
      _embeddedCaptionTracks;

  @override
  Stream<void> get tracksChangedStream => _tracksChangedController.stream;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {
    await _invoke<void>('setClosedCaptionTrack', {'id': id});
  }

  @override
  Future<void> disableSubtitleTrack() async {
    await _invoke<void>('disableSubtitleTrack');
  }

  @override
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {
    await _invoke<void>('setSecondarySubtitle', {
      'url': url, 'codec': codec, 'embeddedTrackId': embeddedTrackId,
    });
  }

  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {
    await _invoke<void>('setSecondarySubtitleDelay', {
      'seconds': seconds,
      'delayMs': (seconds * 1000).round(),
    });
  }

  @override
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {
    await _invoke<void>('configureSecondarySubtitleStyle', {
      'fontSize': fontSize,
      'verticalOffset': verticalOffset == null
          ? null
          : PlaybackManager.clampSecondarySubtitleOffset(verticalOffset),
      'textColor': textColor,
    });
  }

  @override
  Future<void> waitForTracksReady() async {
    if (_tracksKnown) {
      return;
    }
    _tracksReadyCompleter ??= Completer<void>();
    await _tracksReadyCompleter!.future.timeout(
      const Duration(seconds: 6),
      onTimeout: () {},
    );
  }

  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {
    final deadline = DateTime.now().add(const Duration(seconds: 6));
    while (DateTime.now().isBefore(deadline)) {
      if (_textTrackCount >= count) {
        return;
      }
      await waitForTracksReady();
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume.clamp(0.0, 100.0);
    await _invoke<void>('setVolume', {'volume': _volume});
  }

  Future<void> setPreviewVolume(double volume) async {
    final request = _previewRequest;
    if (request == null) return;
    request.volume = volume.clamp(0.0, 100.0);
    if (!request.dispatched) return;
    await _invoke<void>('setVolume', {
      'volume': request.volume,
      'previewOnly': true,
    });
  }

  @override
  Future<void> setAudioDelay(double seconds) async {
    _audioDelaySeconds = seconds;
    // The engine applies audio delay via a buffer flush (seek), so debounce
    // rapid button taps into a single call to avoid audio stuttering.
    _audioDelayDebounce?.cancel();
    _audioDelayDebounce = Timer(const Duration(milliseconds: 350), () {
      _audioDelayDebounce = null;
      if (_disposed) return;
      unawaited(
        _invoke<void>('setAudioDelay', {
          'seconds': _audioDelaySeconds,
          'delayMs': (_audioDelaySeconds * 1000).round(),
        }),
      );
    });
  }

  @override
  Future<void> setSubtitleDelay(double seconds) async {
    subtitleDelaySeconds = seconds;
    await _invoke<void>('setSubtitleDelay', {
      'seconds': seconds,
      'delayMs': (seconds * 1000).round(),
    });
  }

  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {
    await _invoke<void>('addExternalSubtitle', {
      'url': url,
      'title': title,
      'language': language,
      'codec': codec,
    });
  }

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    double? strokeScale,
    int? shadowColor,
    double? shadowOffset,
    double? shadowBlur,
    String? fontFamily,
    bool? applyEmbeddedStyles,
    bool? applyEmbeddedFontSizes,
  }) async {
    await _invoke<void>('configureSubtitleStyle', {
      'textColor': textColor,
      'backgroundColor': backgroundColor,
      'strokeColor': strokeColor,
      'fontSize': fontSize,
      'fontWeight': fontWeight,
      'verticalOffset': verticalOffset,
      'strokeScale': strokeScale,
      'shadowColor': shadowColor,
      'shadowOffset': shadowOffset,
      'shadowBlur': shadowBlur,
      ...await subtitleFontPaths(fontFamily),
      'applyEmbeddedStyles': applyEmbeddedStyles,
      'applyEmbeddedFontSizes': applyEmbeddedFontSizes,
    });
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {
    _requestedSubtitleRendererMode = mode;
    await _invoke<void>('setSubtitleRendererMode', {'mode': _modeToWire(mode)});
  }

  Future<void> setZoomMode(String mode) async {
    await _invoke<void>('setZoomMode', {'mode': mode});
  }

  Future<void> setRepeatMode(RepeatMode mode) async {
    _repeatMode = mode;
    await _invoke<void>('setRepeatMode', {'mode': _repeatModeToWire(mode)});
  }

  Future<void> setSkipSilence(bool enabled) async {
    _skipSilenceEnabled = enabled;
    await _invoke<void>('setSkipSilence', {'enabled': enabled});
  }

  Future<void> setVolumeBoostLevel(int level) async {
    _volumeBoostLevel = (level.clamp(0, 10)).toInt();
    await _invoke<void>('setVolumeBoost', {'level': _volumeBoostLevel});
  }

  String _modeToWire(SubtitleRendererMode mode) {
    return switch (mode) {
      SubtitleRendererMode.native => 'native',
      SubtitleRendererMode.assOverlay => 'assOverlay',
    };
  }

  @override
  bool get supportsRuntimeTrackSelection => true;

  @override
  LetterboxCropper get letterboxCropper => _letterboxCropper;

  @override
  bool get supportsDirectPlayAudioSwitch => true;

  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  bool get nativelyHandlesStartPosition => true;

  // ExoPlayer is built with setAudioAttributes(attrs, handleAudioFocus = true),
  // so the native player owns Android audio focus for this backend.
  @override
  bool get managesAudioFocus => true;

  @override
  bool get canRenderBitmapSubtitles => true;

  Future<void> _configureLetterboxCropper() async {
    final seconds = _prefs.get(UserPreferences.cropBlackBarsIntervalSeconds);
    await _letterboxCropper.setRecropInterval(Duration(seconds: seconds));
    await _letterboxCropper.setEnabled(
      _prefs.get(UserPreferences.cropBlackBars),
    );
  }

  void _onPreferencesChanged() {
    if (_disposed) return;
    unawaited(_configureLetterboxCropper());
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _previewRequest = null;
    _letterboxCropper.cancel();
    _prefs.removeListener(_onPreferencesChanged);
    _audioDelayDebounce?.cancel();
    _audioDelayDebounce = null;
    _watchdogTimer?.cancel();
    _watchdogTimer = null;
    unawaited(_stopActivity());
    unawaited(_eventSub?.cancel());
    _positionStream.close();
    _durationStream.close();
    _bufferStream.close();
    _playingStream.close();
    _bufferingStream.close();
    _completedStream.close();
    _errorStream.close();
    _tracksChangedController.close();
    _subtitleLoadingStream.close();
  }
}

class _PreviewRequest {
  _PreviewRequest(this.volume);

  double volume;
  bool dispatched = false;
}

class _Media3LetterboxHost implements Media3LetterboxHost {
  _Media3LetterboxHost(this._backend);

  final Media3PlayerBackend _backend;

  @override
  Future<Map<String, int>?> detectLetterbox() async {
    final raw = await _backend._invoke<dynamic>('detectLetterbox');
    if (raw is! Map) return null;
    int? n(String key) {
      final value = raw[key];
      if (value is int) return value;
      if (value is num) return value.round();
      return int.tryParse(value?.toString() ?? '');
    }

    final w = n('w');
    final h = n('h');
    final x = n('x');
    final y = n('y');
    final sourceWidth = n('sourceWidth');
    final sourceHeight = n('sourceHeight');
    if (w == null ||
        h == null ||
        x == null ||
        y == null ||
        sourceWidth == null ||
        sourceHeight == null) {
      return null;
    }
    return <String, int>{
      'w': w,
      'h': h,
      'x': x,
      'y': y,
      'sourceWidth': sourceWidth,
      'sourceHeight': sourceHeight,
    };
  }

  @override
  Future<void> setLetterboxCrop(LetterboxCropRect? rect) async {
    if (rect == null) {
      await _backend._invoke<void>('setLetterboxCrop', {'clear': true});
      return;
    }
    await _backend._invoke<void>('setLetterboxCrop', {
      'w': rect.w,
      'h': rect.h,
      'x': rect.x,
      'y': rect.y,
    });
  }

  @override
  bool get isPlaying => _backend._isPlaying;

  @override
  Duration get position => _backend._position;

  @override
  Duration get duration => _backend._duration;

  @override
  double get playbackSpeed => _backend._playbackSpeed;

  @override
  Stream<bool> get playingStream => _backend._playingStream.stream;

  @override
  String? get currentUrl => _backend._currentUrl;

  @override
  bool get isDisposed => _backend._disposed;
}

/// What the native side does with a Dolby Vision profile 7 stream. Names
/// travel over the wire and match the Kotlin enum.
enum Media3DoviCompatMode { native, convert, strip, off }

/// Containers media3 can actually demux. The shared default list carries
/// asf, wmv, ogm, and ogv for the mpv backends, none of which media3 reads
/// (its Ogg support is audio only), so those route to a server remux here.
/// AVI and FLV extractors exist in media3 and join in their place.
const String media3DirectPlayVideoContainers =
    'avi,dash,flv,hls,m4v,mkv,mov,mp4,mpegts,ts,vob,webm,xvid';
