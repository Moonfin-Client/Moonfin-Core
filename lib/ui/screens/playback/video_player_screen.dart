import 'dart:async';
import 'dart:math' as math;

import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:screen_brightness_platform_interface/screen_brightness_platform_interface.dart';
import 'package:volume_controller/volume_controller.dart';
import 'package:window_manager/window_manager.dart';

import '../../../data/utils/chapter_markers.dart';
import '../../../data/utils/episode_cast_utils.dart';
import '../../../data/utils/server_trickplay.dart';
import '../../../data/utils/trickplay_headers.dart';
import '../../../playback/now_playing_artwork.dart';
import '../../../playback/subtitle_style.dart';
import '../../../playback/subtitle_view_config.dart';
import '../../../playback/system_volume.dart';
import '../../../util/fullscreen_helper.dart';
import '../../../util/scroll_sensitivity_binding.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/image_source.dart';
import '../../widgets/marquee_text.dart';
import '../../widgets/player_volume_control.dart';
import '../../widgets/playback/playback_stats_overlay.dart';
import '../../widgets/playback/playback_time_row.dart';
import '../../widgets/playback/player_logo.dart';
import '../../widgets/playback/seek_icons.dart';
import '../../widgets/playback/track_picker.dart';
import '../../widgets/playback/trickplay.dart';
import '../../widgets/playback/trickplay_tile_image.dart';

import '../../../playback/html_video_backend.dart';
import '../../../playback/aether_backend.dart';
import '../../../playback/media_kit_player_backend.dart';
import '../../../playback/mpv_letterbox_crop.dart';
import '../../widgets/aether_video_view.dart';
import '../../../playback/playback_lifecycle_handler.dart';
import '../../../playback/playback_info_sections.dart';
import '../../../playback/playback_network_stats.dart';
import '../../../playback/hdr_stream_capability.dart';
import '../../../playback/cinema_skip_controller.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/models/media_segment.dart';
import '../../../data/models/trickplay_info.dart';
import '../../../data/models/trickplay_prefetch_planner.dart';
import '../../../data/models/trickplay_preview_layout.dart';
import '../../../data/services/cast/cast_service.dart';
import '../../../data/services/cast/cast_target.dart';
import '../../../data/services/cast/native_airplay_channel.dart';
import '../../../data/services/cast/native_cast_channel.dart';
import '../../../data/services/cast/native_dlna_channel.dart';
import '../../../data/services/media_segment_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../platform/pip_service.dart';
import '../../widgets/video_mini_player.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/episode_playability.dart';
import '../../../util/episode_labels.dart';
import '../../../util/player_edge_drag.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/player_surface_taps.dart';
import '../../../playback/hdr_composition.dart';
import '../../../playback/hdr_output_controller.dart';
import '../../../playback/hdr_overlay_channel.dart';
import 'hdr_overlay_capture.dart';
import '../../../util/device_hinge.dart';
import '../../../util/focus/back_key_release.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/gamepad/gamepad_connection_status.dart';
import '../../../util/focus/gamepad/gamepad_key_synthesizer.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/platform_detection.dart';
import '../../../util/playback_time_label.dart';
import '../../../util/server_url.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/remote_play_to_session_dialog.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../widgets/playback/player_loading_overlay.dart';
import '../../widgets/playback/chapter_marker_track.dart';
import '../../widgets/playback/skip_segment_overlay.dart';
import '../../widgets/playback/next_up_overlay.dart';
import '../../widgets/playback/still_watching_dialog.dart';
import '../../widgets/playback/stream_info_dialog.dart';
import '../../widgets/keyboard_shortcuts/keyboard_shortcut_reference.dart';
import '../../../playback/player_key_bindings.dart';
import '../../../playback/paused_background_exit.dart';
import '../../../playback/next_air_date.dart';
import '../../../playback/quick_subtitle_toggle.dart';
import '../../../playback/rewind_subtitles.dart';
import '../../../util/audio_track_logic.dart';
import '../../../util/language_matching.dart';
import '../../../util/playback_track_selection.dart';
import '../../widgets/syncplay/syncplay_player_button.dart';
import '../../widgets/syncplay/watch_party_player_button.dart';
import '../../../syncplay/syncplay_manager.dart';
import '../../../watch_party/silo_watch_party_manager.dart';
import '../watch_party/silo_watch_party_screen.dart';
import '../../widgets/watch_party/watch_party_player_overlay.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../util/system_ui.dart';
import 'playback_takeover.dart';
import 'episode_browser.dart';
import 'episode_browser_panel.dart';
import 'kids_player_controls.dart';
import 'osd_buttons.dart';
import 'playback_ended_by_server.dart';
import 'trickplay_housing_inset.dart';
import 'video_queue_panel.dart';

class _SubtitleLoadingSpinner extends StatefulWidget {
  const _SubtitleLoadingSpinner();

  @override
  State<_SubtitleLoadingSpinner> createState() =>
      _SubtitleLoadingSpinnerState();
}

class _SubtitleLoadingSpinnerState extends State<_SubtitleLoadingSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      // Run Flutter's stock spinner at half speed.
      duration: Duration(
        milliseconds:
            CircularProgressIndicator.defaultAnimationDuration.inMilliseconds *
            2,
      ),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      controller: _controller,
      strokeWidth: 2,
      color: Colors.white,
    );
  }
}

@visibleForTesting
int heldSeekStepMs(int baseMs, int count) {
  final tierMs = count <= 3
      ? 0
      : count <= 8
      ? 30000
      : count <= 16
      ? 60000
      : 180000;
  return math.max(baseMs, tierMs);
}

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen>
    with WidgetsBindingObserver, WindowListener, ImmersiveSystemUi, HingeAware {
  /// How long away counts as having moved on rather than stepped out.
  static const _staleSuspendExit = Duration(minutes: 30);
  static const _temporarySpeed = 2.0;
  static const _tvTemporarySpeedHoldDelay = Duration(milliseconds: 420);
  static const _heldSeekStartDelay = Duration(milliseconds: 350);
  static const _heldSeekStepEvery = Duration(milliseconds: 110);
  static const _heldSeekLimit = Duration(seconds: 10);
  static const _seekPromptSuppressionDuration = Duration(milliseconds: 1200);
  static const _seekDragPromptSuppressionDuration = Duration(seconds: 4);
  static const _scrubSeekConvergeTolerance = Duration(milliseconds: 800);
  static const _scrubSeekConvergeTimeout = Duration(seconds: 2);

  final _manager = GetIt.instance<PlaybackManager>();
  // media_kit isn't registered on platforms that run a different backend, so
  // ask the container rather than listing them.
  final MediaKitPlayerBackend? _backend =
      GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;
  final _prefs = GetIt.instance<UserPreferences>();
  late final _rewindSubtitles = RewindSubtitles(_manager, _prefs);
  // App lifetime and shared with the mini player, so minimizing does not
  // flip the display out of HDR while the video carries on in the bar.
  final _autoHdrSwitcher = VideoMiniPlayerController.instance.autoHdrSwitcher;
  final _clientFactory = GetIt.instance<MediaServerClientFactory>();
  final _castService = GetIt.instance<CastService>();
  final _nativeCast = GetIt.instance<NativeCastChannel>();
  final _nativeDlna = GetIt.instance<NativeDlnaChannel>();
  final _nativeAirPlay = GetIt.instance<NativeAirPlayChannel>();
  final _pipService = GetIt.instance<PipService>();
  final _lifecycleHandler = GetIt.instance<PlaybackLifecycleHandler>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _screensaverController = GetIt.instance<ScreensaverController>();
  final SiloWatchPartyManager? _watchParty =
      GetIt.instance.isRegistered<SiloWatchPartyManager>()
      ? GetIt.instance<SiloWatchPartyManager>()
      : null;
  final SyncPlayManager? _syncPlayManager =
      GetIt.instance.isRegistered<SyncPlayManager>()
      ? GetIt.instance<SyncPlayManager>()
      : null;
  late MediaSegmentService _segmentService;

  /// Parsed chapters for the current item, held so the seek bar doesn't
  /// reparse them on every position tick.
  List<Map<String, dynamic>> _chapters = const [];

  /// The file [_chapters] were taken from.
  String? _chaptersMediaSourceId;

  /// The raw chapters of the version that plays.
  List<Map<String, dynamic>> _playingChapters(AggregatedItem item) =>
      itemChaptersForSource(item, _manager.currentResolution?.mediaSourceId);
  final _chaptersFetchedItemIds = <String>{};

  PlayerBackend? get _activeBackend => _manager.backend;

  MediaKitPlayerBackend? get _activeMediaKitBackend {
    final backend = _activeBackend;
    return backend is MediaKitPlayerBackend ? backend : null;
  }

  /// The key table the handler and the shortcut list share. Only the
  /// defaults exist today. A user-editable table plugs in here.
  PlayerKeyBindings get _keyBindings => PlayerKeyBindings.defaults;

  /// The backend whose mpv statistics overlay this screen can toggle, or null
  /// where that libmpv build has none. Resolved like [_hdrBackend].
  MediaKitPlayerBackend? get _mpvStatsBackend {
    final backend = _activeMediaKitBackend ?? _backend;
    return backend is MediaKitPlayerBackend && backend.supportsMpvStats
        ? backend
        : null;
  }

  bool _playbackStatsVisible = false;
  IconData? _centerFeedbackIcon;
  String? _centerFeedbackLabel;
  Timer? _centerFeedbackTimer;

  void _triggerCenterFeedback(IconData icon, {String? label}) {
    _centerFeedbackTimer?.cancel();
    if (!mounted) return;
    setState(() {
      _centerFeedbackIcon = icon;
      _centerFeedbackLabel = label;
    });
    _centerFeedbackTimer = Timer(const Duration(milliseconds: 650), () {
      if (mounted) {
        setState(() {
          _centerFeedbackIcon = null;
          _centerFeedbackLabel = null;
        });
      }
    });
  }

  bool _isFourByThreeViewport(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.height > 0 && (size.width / size.height) <= 1.48;
  }

  bool _isCompactPlayerViewport(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return _isFourByThreeViewport(context) ||
        size.height <= 540 ||
        size.width <= 680;
  }

  Media3PlayerBackend? get _activeMedia3Backend {
    final backend = _activeBackend;
    return backend is Media3PlayerBackend ? backend : null;
  }

  final HdrOverlayChannel _hdrOverlayChannel = HdrOverlayChannel();

  ValueNotifier<HdrOutputStatus>? _hdrStatus;
  ValueNotifier<bool>? _hdrRendererCycling;

  void _onHdrStatusChanged() {
    if (mounted) setState(() {});
  }

  /// Whether the video area must be left transparent for the native window
  /// to show through. False while the renderer is being recreated for a
  /// monitor crossing: the runner is see-through then and mpv has no frame
  /// to put behind it, so the screen paints black rather than the desktop.
  bool get _videoShowsThrough =>
      _nativeHdrEngaged && !(_hdrRendererCycling?.value ?? false);

  /// Null unless this display gets an HDR title as SDR.
  String? _hdrOutputRange({bool hdrTonemapped = false}) {
    final backend = _hdrBackend;
    if (backend == null || !backend.isPlayingHdrContent) return null;
    return switch (backend.hdrOutput.status.value) {
      HdrOutputStatus.disabledByPreference ||
      HdrOutputStatus.noHdrOutput ||
      HdrOutputStatus.failed => 'SDR',
      HdrOutputStatus.active when hdrTonemapped => 'SDR',
      _ => null,
    };
  }

  /// The backend whose HDR output this screen presents, or null on platforms
  /// without the native window.
  MediaKitPlayerBackend? get _hdrBackend =>
      PlatformDetection.supportsNativeHdrWindow
      ? (_activeMediaKitBackend ?? _backend)
      : null;

  /// Whether mpv currently renders into its own native window.
  bool get _nativeHdrEngaged => _hdrBackend?.hdrOutput.isEngaged ?? false;

  /// Whether a route sits above the player - a track picker, the info sheet,
  /// any dialog. In overlay mode this stops the capture *and* stands the
  /// video window down, since routes live outside the captured subtree and
  /// the video would cover them; in DWM mode it does neither.
  bool get _routeCovered => !(ModalRoute.of(context)?.isCurrent ?? true);

  HtmlVideoBackend? get _activeHtmlVideoBackend {
    final backend = _activeBackend;
    return backend is HtmlVideoBackend ? backend : null;
  }

  /// The web backend lasts as long as the app, so this is only null off web.
  HtmlVideoBackend? get _webVideoBackend =>
      PlatformDetection.isWeb && GetIt.instance.isRegistered<HtmlVideoBackend>()
      ? GetIt.instance<HtmlVideoBackend>()
      : null;

  /// The video is in the browser's floating window, apart from [_isInPiP],
  /// which is the system PiP on phones.
  bool _isInBrowserPiP = false;

  void _onBrowserPiPChanged() {
    final inPiP = _webVideoBackend?.inPictureInPicture.value ?? false;
    if (!mounted || inPiP == _isInBrowserPiP) return;
    setState(() => _isInBrowserPiP = inPiP);
  }

  void _toggleBrowserPiP() {
    final backend = _activeHtmlVideoBackend;
    if (backend == null) return;
    if (_isInBrowserPiP) {
      unawaited(backend.exitPictureInPicture());
    } else {
      unawaited(backend.enterPictureInPicture());
    }
  }

  bool _controlsVisible = true;
  bool _subtitleDelayOpen = false;
  Timer? _hideTimer;
  bool _displayPlaying = false;
  Timer? _displayPlayingDebounce;
  Timer? _endsAtTicker;
  final _clockTick = ValueNotifier<int>(0);
  bool _isSeeking = false;
  double _seekValue = 0;
  Duration? _pendingScrubSeekTarget;
  Duration? _lastScrubCommitTarget;
  Duration? _directSeekTarget;
  Timer? _directSeekSettle;
  int _scrubSeekCommitId = 0;
  bool _wasPlayingBeforeScrubPause = false;
  // True for a paused scrub session's whole lifetime; unlike
  // _wasPlayingBeforeScrubPause, doesn't imply resuming afterward.
  bool _isPausedScrubActive = false;
  final Set<int> _prefetchedTrickplayIndexes = {};
  bool _touchTrickplayPrefetchStarted = false;
  Duration? _lastTrickplayPreviewPosition;
  Duration? _hoverPosition;
  double? _topOverlayHeight;
  double? _bottomOverlayHeight;
  final GlobalKey _topOverlayKey = GlobalKey();
  final GlobalKey _bottomOverlayKey = GlobalKey();
  late ZoomMode _zoomMode;
  bool _subtitleActive = false;
  late final _quickSubtitles = QuickSubtitleToggle(_manager, _prefs);
  Timer? _ccLongPressTimer;
  bool _subtitleReapplyRetryScheduled = false;
  bool _isStopping = false;
  bool _readyToPop = false;
  bool _isMinimizing = false;
  VoidCallback? _cancelPopAfterBackKeyUp;
  DateTime? _suppressTvLifecycleExitUntil;
  bool _isOsdLocked = false;
  String? _remotePlaybackState;
  int _remotePositionTicks = 0;
  double? _remoteVolume;
  bool _castOwnsTransport = false;
  late final Listenable _castChanges = Listenable.merge([
    _castService.activeKindNotifier,
    _castService.remoteStateNotifier,
    _castService.remotePositionNotifier,
  ]);
  DateTime? _lastCastErrorAt;
  String? _lastCastErrorMessage;
  DateTime? _lastPlaybackErrorAt;
  String? _lastPlaybackErrorMessage;
  bool _isInPiP = false;
  final GlobalKey _videoSurfaceKey = GlobalKey();
  bool _forcedLandscape = false;

  /// A landscape lock the user tapped, which holds even while a folding phone
  /// is half open.
  bool _landscapeLockedByUser = false;
  // The party's wait and countdown sit where the center controls would.
  // The player often opens partway through the wait, so it starts from
  // where the party is.
  bool _partyHoldsStart = false;
  bool get _partyHolding =>
      _watchParty?.waitingSince != null || _watchParty?.countdownTo != null;
  double _playerVolume = 100.0;
  static const double _scrollWheelNotch = 40.0;
  double _scrollWheelAccumulated = 0.0;
  double _volumeBeforeMute = 1.0;
  int _media3VolumeBoostLevel = 0;
  bool _didRequestIosPiPForBackground = false;
  bool _isStartingIosPiPForBackground = false;
  bool _didHandleBackgroundSuspend = false;
  StreamSubscription? _userLeftAppSub;
  bool _userLeftApp = false;
  DateTime? _userLeftAppAt;
  bool _videoNeedsReattachAfterScreenOff = false;
  Timer? _tvBackgroundExitTimer;
  late final _pausedBackgroundExit = PausedBackgroundExit(
    // A cast, a party or picture in picture still needs the player.
    mayClose: () =>
        _state.isPaused &&
        !_isInPiP &&
        _castService.activeKind == null &&
        _syncPlayManager?.state.enabled != true &&
        _watchParty?.controlsPlayback != true,
    close: () => unawaited(_exitPlayback()),
  );
  Timer? _tvTemporarySpeedHoldTimer;
  DateTime? _suppressBackNavigationUntil;
  bool _isPlayerMutationInFlight = false;
  Duration? _positionBeforeScreenLock;
  StreamSubscription<bool>? _screenLockSub;
  StreamSubscription<bool>? _screensaverPlayingSub;
  StreamSubscription<void>? _completedSub;
  StreamSubscription<String>? _endedByServerSub;
  bool _isRestoringPosition = false;
  DateTime? _suppressSeekPromptsUntil;
  bool _wasPlayingBeforeScreenLock = false;
  LogicalKeyboardKey? _tvTemporarySpeedHoldKey;
  bool _temporarySpeedActive = false;
  double? _temporarySpeedRestore;

  MediaSegment? _skipSegment;
  Duration? _skipTo;
  late final CinemaSkipController _cinemaSkip;
  StreamSubscription<Duration>? _cinemaSkipDurationSub;

  /// True when the auto-hide setting is on for the current segment.
  bool _skipSegmentAutoHideEnabled = false;

  /// True while the auto-hide cooldown is still running.
  bool _skipSegmentAutoHidePending = false;
  Timer? _skipSegmentAutoHideTimer;
  bool _showNextUp = false;
  AggregatedItem? _nextUpItem;

  /// When the series' next episode airs, for the end card of an episode the
  /// library has nothing after yet. The card shows while [_showNextUp] is set
  /// and [_nextUpItem] is null.
  NextAirDate? _nextAirDate;
  int _nextAirDateLookup = 0;
  bool _nextUpDismissed = false;
  String? _lastOutroMarkedItemId;
  bool _isNextUpAdvancing = false;
  int _consecutiveEpisodes = 0;
  StreamSubscription? _positionSub;
  StreamSubscription? _queueSub;
  StreamSubscription<dynamic>? _finishedItemStopSub;
  StreamSubscription<PlayerBackend>? _backendSub;
  StreamSubscription<bool>? _letterboxCropAppliedSub;
  StreamSubscription<Object?>? _letterboxCropGeometrySub;
  StreamSubscription<LetterboxScanResult>? _letterboxScanResultSub;
  bool _letterboxCropApplied = false;
  StreamSubscription<PlaybackBringupState>? _bringupSub;
  StreamSubscription<bool>? _reconnectingSub;
  bool _reconnecting = false;
  StreamSubscription? _pipChangedSub;
  StreamSubscription? _pipActionSub;
  StreamSubscription? _playingSub;
  StreamSubscription? _bufferingSub;
  StreamSubscription<bool>? _subtitleLoadingSub;
  Timer? _subtitleLoadingTimer;
  bool _showSubtitleLoading = false;
  StreamSubscription<Map<String, dynamic>>? _castEventsSub;
  StreamSubscription<Map<String, dynamic>>? _dlnaEventsSub;
  StreamSubscription<Map<String, dynamic>>? _airPlayEventsSub;
  StreamSubscription<Map<String, dynamic>>? _media3ActivityActionSub;
  StreamSubscription<Map<String, dynamic>>? _aetherRemoteCommandSub;
  final Map<String, List<Map<String, dynamic>>> _media3CastPeopleCache = {};

  TrickplayInfo? _trickplayInfo;
  String? _trickplayMediaSourceId;
  String? _castPeopleItemId;
  List<Map<String, dynamic>> _castPeople = const [];
  EpisodeBrowserController? _episodeBrowser;
  ModalRoute<dynamic>? _episodeBrowserRoute;
  ModalRoute<dynamic>? _queuePanelRoute;
  bool _queuePanelOpen = false;
  int _queuePanelGeneration = 0;
  int _trickplayLoadGeneration = 0;
  static const int _trickplayFrameWidth = 320;

  final _overlayFocus = FocusNode();
  final _tvSeekbarFocus = FocusNode(debugLabel: 'video_player_tv_seekbar');
  final _tvSkipSegmentFocus = FocusNode(
    debugLabel: 'video_player_tv_skip_segment',
  );
  final _tvNextUpPlayFocus = FocusNode(
    debugLabel: 'video_player_tv_next_up_play',
  );
  final _tvNextUpDismissFocus = FocusNode(
    debugLabel: 'video_player_tv_next_up_dismiss',
  );
  final _tvTransportFirstFocus = FocusNode(
    debugLabel: 'video_player_tv_transport_first',
  );
  final _primaryPlayFocus = FocusNode(debugLabel: 'video_player_primary_play');
  final _kidsHomeFocus = FocusNode(debugLabel: 'video_player_kids_home');
  final _tvSecondaryFocus = FocusNode(debugLabel: 'video_player_tv_secondary');
  final _tvTransportLastFocus = FocusNode(
    debugLabel: 'video_player_tv_transport_last',
  );
  final _tvSecondaryLastFocus = FocusNode(
    debugLabel: 'video_player_tv_secondary_last',
  );
  bool _seekbarFocused = false;
  bool _isDesktopFullscreen = false;
  bool _isAlwaysOnTop = false;
  bool? _wasAlwaysOnTopOnEntry;
  bool? _wasDesktopFullscreenOnEntry;

  LogicalKeyboardKey? _seekDirection;
  int _seekRepeatCount = 0;

  // A held Left or Right on a TV steps on its own timer, so a remote that
  // repeats keys faster doesn't seek faster.
  LogicalKeyboardKey? _heldSeekKey;
  int _heldSeekBaseMs = 0;
  int _heldSeekCount = 0;
  Timer? _heldSeekTimer;

  /// A Left or Right that wasn't allowed to seek stays blocked while held.
  LogicalKeyboardKey? _clickpadBlockedKey;

  double _brightnessValue = 0.5;
  double _systemVolume = 1.0;
  bool _showVolumeOverlay = false;
  bool _showBrightnessOverlay = false;
  Timer? _volumeOverlayTimer;
  Timer? _persistVolumeTimer;
  Timer? _brightnessOverlayTimer;
  Timer? _zoomModeToastTimer;
  OverlayEntry? _zoomModeToastOverlay;
  StreamSubscription<double>? _brightnessListenerSub;
  StreamSubscription<double>? _volumeListenerSub;
  double? _pendingMobileSystemVolume;
  bool _isApplyingMobileSystemVolume = false;
  double _verticalDragStartY = 0.0;
  double _verticalDragStartValue = 0.0;
  bool _verticalDragIsVolume = false;
  bool _verticalDragIgnored = false;
  // Where a sideways swipe started, set only while that swipe seeks.
  Duration? _swipeSeekFrom;
  double _swipeSeekStartX = 0.0;
  late final _surfaceTaps = PlayerSurfaceTaps(
    onSingleTap: () {
      if (mounted) _toggleControls();
    },
    onDoubleTap: _onSurfaceDoubleTap,
    onTwoFingerTap: () {
      if (mounted) _togglePlayPause();
    },
  );
  DateTime? _lastDesktopClickAt;
  bool _wasPlayingBeforeDesktopClick = false;
  DateTime? _lastSeekTime;
  bool _showSkipForward = false;
  bool _showSkipBackward = false;
  Timer? _skipForwardTimer;
  Timer? _skipBackwardTimer;
  int _skipForwardAccum = 0;
  int _skipBackwardAccum = 0;
  PlaybackBringupState _bringupState = const PlaybackBringupState.idle();
  PlayerState get _state => _manager.state;
  QueueService get _queue => _manager.queueService;

  MediaServerClient _clientForItem(AggregatedItem item) {
    return _clientFactory.getClientIfExists(item.serverId) ??
        GetIt.instance<MediaServerClient>();
  }

  MediaServerClient _clientForQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return _clientForItem(item);
    }
    if (item is Map) {
      final serverId =
          (item['ServerId']?.toString()) ?? (item['serverId']?.toString());
      if (serverId != null && serverId.isNotEmpty) {
        return _clientFactory.getClientIfExists(serverId) ??
            GetIt.instance<MediaServerClient>();
      }
    }
    return GetIt.instance<MediaServerClient>();
  }

  Map<String, dynamic>? _rawDataForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.rawData;
    if (item is Map) return item.cast<String, dynamic>();
    return null;
  }

  String? _itemIdForQueueItem(dynamic item) {
    if (item is AggregatedItem) return item.id;
    if (item is Map) {
      final id = item['Id'] ?? item['id'];
      return id?.toString();
    }
    return null;
  }

  String? _serverIdForQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return item.serverId;
    }
    if (item is Map) {
      final raw = item['ServerId'] ?? item['serverId'];
      return raw?.toString();
    }
    return null;
  }

  bool _isPrerollQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    return raw?['__moonfinIsPreroll'] == true;
  }

  bool get _isCurrentPreroll => _isPrerollQueueItem(_queue.currentItem);

  bool get _isCinemaSkipVisible => _isCurrentPreroll && _cinemaSkip.visible;

  void _configureCinemaSkip() => _cinemaSkip.configure(
    enabled: _prefs.get(UserPreferences.cinemaModeSkipEnabled),
  );

  void _syncCinemaSkip() {
    final item = _queue.currentItem;
    final data = _rawDataForQueueItem(item);
    _cinemaSkip.synchronize(
      item: item,
      index: _queue.currentIndex,
      preroll: data?['__moonfinIsPreroll'] == true ? data : null,
      itemId: _itemIdForQueueItem(item),
      source: _manager.bringupState,
      duration: _manager.backend?.duration ?? Duration.zero,
      playing: _state.isPlaying,
    );
  }

  void _onCinemaSkipChanged() {
    if (!mounted) return;
    setState(() {});
    if (_isCinemaSkipVisible) _focusTvSkipSegment();
  }

  // A dismissed button stays hidden on hover until the next clip, so moving
  // the mouse off the X doesn't bring it straight back.
  int? _cinemaSkipDismissedGeneration;

  void _dismissCinemaSkip() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _cinemaSkipDismissedGeneration = _cinemaSkip.generation;
    _cinemaSkip.hide();
  }

  bool _queueItemIsFavorite(dynamic item) {
    if (item is AggregatedItem) {
      return item.isFavorite;
    }

    final raw = _rawDataForQueueItem(item);
    final userData = raw?['UserData'];
    if (userData is Map) {
      return userData['IsFavorite'] as bool? ?? false;
    }

    return false;
  }

  Future<void> _toggleCurrentItemFavorite() async {
    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) {
      return;
    }

    final isFavorite = _queueItemIsFavorite(item);
    try {
      final mutations = ItemMutationRepository(_clientForQueueItem(item));
      await mutations.setFavorite(itemId, isFavorite: !isFavorite);
      if (!mounted) {
        return;
      }

      setState(() {
        final raw = _rawDataForQueueItem(item);
        if (raw == null) {
          return;
        }
        final existingUserData = raw['UserData'];
        final userData = existingUserData is Map<String, dynamic>
            ? existingUserData
            : (existingUserData is Map
                  ? existingUserData.cast<String, dynamic>()
                  : <String, dynamic>{});
        userData['IsFavorite'] = !isFavorite;
        raw['UserData'] = userData;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      _showThrottledPlaybackError(error.toString());
    }
  }

  void _syncPrerollOsdState() {
    if (!_isCurrentPreroll) return;
    _hideTimer?.cancel();
    if (!_controlsVisible && !_isOsdLocked) return;
    setState(() {
      _controlsVisible = false;
      _isOsdLocked = false;
    });
  }

  MediaSegmentService _createSegmentService([AggregatedItem? item]) {
    final client = item != null
        ? _clientForItem(item)
        : GetIt.instance<MediaServerClient>();
    return MediaSegmentService(client, client.features, _prefs);
  }

  void _ensureDesktopOverlayFocus() {
    if (!(PlatformDetection.isDesktop || PlatformDetection.isWeb)) return;
    if (_overlayFocus.hasFocus) return;
    // A sheet or dialog on top, like the party chat, keeps its focus, or the
    // next Backspace in its text field would act as Back.
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
    _overlayFocus.requestFocus();
  }

  /// Takes key handling back whenever focus falls out of the player.
  ///
  /// Every remote key is read on [_overlayFocus], and the OSD, the skip button
  /// and the next up card are all below it, so they hold focus for it while
  /// they are up. When one of them goes away Flutter hands focus to whatever
  /// held it before, which is this node only if it ever did and is otherwise
  /// the route's own scope, where no player key is read. The remote then does
  /// nothing at all until a direction press walks focus back by itself.
  ///
  /// A dialog opened over the player keeps its focus: requesting it back would
  /// pull the remote out of an open track or cast picker, and the hide timer
  /// runs on regardless of what is on top.
  void _restoreOverlayFocus() {
    if (!mounted || _overlayFocus.hasFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _overlayFocus.hasFocus) return;
      if (ModalRoute.of(context)?.isCurrent != true) return;
      _overlayFocus.requestFocus();
    });
  }

  List<Map<String, dynamic>> _streamMaps(dynamic raw) {
    if (raw is! List) {
      return const <Map<String, dynamic>>[];
    }
    return raw.whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();
  }

  bool get _hasSubtitleStreams =>
      _currentPlaybackMediaStreams().any((s) => s['Type'] == 'Subtitle');

  bool get _hasSubtitleChoices {
    final item = _queue.currentItem;
    return _hasSubtitleStreams ||
        item is AggregatedItem && TrackPicker.canDownloadRemoteSubtitles(item);
  }

  List<Map<String, dynamic>> _currentPlaybackMediaStreams() {
    final resolutionStreams = _manager.currentResolution?.mediaStreams;
    if (resolutionStreams != null && resolutionStreams.isNotEmpty) {
      return resolutionStreams;
    }

    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return item.mediaStreams;
    }

    if (item is String) {
      final offlineMeta = _manager.currentOfflineMetadata;
      return _streamMaps(offlineMeta?['MediaStreams']);
    }

    if (item is Map) {
      return _streamMaps(item['MediaStreams']);
    }

    return const <Map<String, dynamic>>[];
  }

  bool _isHdrPlaybackContent() {
    if (_isCurrentPreroll) {
      return false;
    }

    final streams = _currentPlaybackMediaStreams();
    for (final stream in streams) {
      if (!HdrStreamCapability.isVideoStream(stream)) continue;
      if (HdrStreamCapability.isDolbyVisionVideoStream(stream) ||
          HdrStreamCapability.isHdr10PlusVideoStream(stream)) {
        return true;
      }

      final rangeType =
          (stream['VideoRangeType']?.toString() ??
                  stream['VideoRange']?.toString() ??
                  '')
              .toUpperCase();
      if (rangeType.isEmpty || rangeType == 'SDR') {
        continue;
      }
      if (rangeType.contains('HDR') ||
          rangeType.contains('DOVI') ||
          rangeType.contains('HLG')) {
        return true;
      }
    }

    return false;
  }

  /// White looks far brighter next to an HDR picture, so the controls dim by
  /// the amount set in settings while HDR is on screen.
  Widget _dimForHdr(Widget child) {
    final dimming = _prefs.get(UserPreferences.hdrControlsDimming);
    final resolution = _manager.currentResolution;
    if (dimming <= 0 ||
        !isHdrSubtitleOutput(
          videoRangeType: resolution?.videoRangeType,
          isTranscoding: resolution?.playMethod == StreamPlayMethod.transcode,
        )) {
      return child;
    }
    final keep = (255 * (1 - dimming / 100)).round();
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        Color.fromARGB(255, keep, keep, keep),
        BlendMode.modulate,
      ),
      child: child,
    );
  }

  Future<void> _syncAutoHdrSwitching() async {
    if (!PlatformDetection.isWindows) return;
    // Leaving fullscreen on the way to the mini player must not drop the
    // display out of HDR under the video that carries on there.
    if (_isMinimizing) return;
    final behavior = _prefs.get(UserPreferences.autoHdrSwitchingBehavior);
    final switched = await _autoHdrSwitcher.sync(
      behavior: behavior,
      isHdrContent: _isHdrPlaybackContent(),
      isDesktopFullscreen: _isDesktopFullscreen,
    );
    // Only on a real mode change: the window did not move, so nothing else
    // tells the native path.
    if (switched) {
      _hdrBackend?.refreshNativeHdrForDisplayState();
    }
  }

  @override
  void initState() {
    super.initState();
    _cinemaSkip = CinemaSkipController(onSkip: _manager.nextInQueue);
    _configureCinemaSkip();
    _syncCinemaSkip();
    _cinemaSkip.addListener(_onCinemaSkipChanged);
    _cinemaSkipDurationSub = _state.durationStream.listen(
      (_) => _syncCinemaSkip(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _isCinemaSkipVisible) _focusTvSkipSegment();
    });
    FocusManager.instance.addListener(_restoreOverlayFocus);
    _overlayFocus.addListener(_onOverlayFocusChanged);
    GamepadConnectionStatus.connected.addListener(_onGamepadStatusChanged);
    _tvSeekbarFocus.addListener(_onSeekbarFocusChange);
    // A right-click hides the controls, so the browser's own menu stays shut.
    if (kIsWeb) unawaited(BrowserContextMenu.disableContextMenu());
    if (PlatformDetection.isTV || PlatformDetection.isMobile) {
      // The decoder wants every megabyte a constrained box has, and a stale
      // IME binding swallows d-pad presses mid-playback. Desktop keeps its
      // artwork cache, it has the memory to spare and hops in and out of
      // playback far more often.
      releaseImageMemoryForPlayback();
      detachTextInputForPlayback();
    }
    // Back from the mini player: take the HDR session it held, before the
    // presenter claim below, so the window is never torn down in between.
    VideoMiniPlayerController.instance.playerScreenOpened(this);
    final hdrBackend = _hdrBackend;
    if (hdrBackend != null) {
      // Engagement finishes at the tail of play(), after the last build, and
      // swaps which video surface this screen shows - listen so the swap does
      // not wait for an unrelated rebuild.
      _hdrStatus = hdrBackend.hdrOutput.status
        ..addListener(_onHdrStatusChanged);
      _hdrRendererCycling = hdrBackend.nativeRendererCycling
        ..addListener(_onHdrStatusChanged);
      // Only this screen can present the native window; Live TV and the mini
      // player share the backend but can only render the texture. play() may
      // have run before this screen mounted and been refused for lack of a
      // presenter; decide again now that one exists.
      unawaited(hdrBackend.ensureNativeHdrForPresenter(this));
    }
    _screensaverController.setPlaybackActive(true);
    _screensaverPlayingSub = _state.playingStream.listen(
      _screensaverController.setPlaybackActive,
    );
    if (PlatformDetection.useNativeVideoSurface) {
      _subtitleActive = (_manager.subtitleStreamIndex ?? -1) >= 0;
    }
    _themeMusicService.setExternalAudioActive(true);
    _segmentService = _createSegmentService();
    _zoomMode = _prefs.get(UserPreferences.playerZoomMode);
    unawaited(syncSecondarySubtitleStyle(_manager, _prefs));
    // Media3 only takes the zoom mode from this call, and the backend change it
    // listens for never fires when it was already the one playing.
    unawaited(_syncMedia3ZoomMode());
    _reconnecting = _manager.isReconnecting;
    _reconnectingSub = _manager.reconnectingStream.listen((reconnecting) {
      if (!mounted) return;
      setState(() => _reconnecting = reconnecting);
    });
    _bringupState = _manager.bringupState;
    _bringupSub = _manager.bringupStateStream.listen((state) {
      if (!mounted) return;
      setState(() {
        _bringupState = state;
      });
      _showBringupFailureIfAny(state);
      unawaited(_syncAutoHdrSwitching());
      unawaited(_syncMedia3ZoomMode());
      // Anything earlier still reports the outgoing item's resolution, which
      // would put the HDR palette on an SDR title.
      if (state.phase == PlaybackBringupPhase.ready) {
        _applySubtitleStyle(force: true);
      }
      _syncCinemaSkip();
    });
    _syncPlayManager?.addListener(_onSyncPlayChanged);
    _followingWatchParty = _watchParty?.controlsPlayback == true;
    _partyHoldsStart = _partyHolding;
    _watchParty?.addListener(_onWatchPartyChanged);
    _prefs.addListener(_onPlaybackPrefsChanged);
    _castChanges.addListener(_onCastChanged);
    _syncMediaQueuingPreference();
    _applySubtitleStyle();
    _scheduleHide();
    _startEndsAtTicker();
    setImmersive(true);
    if (PlatformDetection.isMobile) {
      // In a Moonbase party a phone held upright shows the chat under the
      // video, so the player doesn't lock it sideways.
      _forcedLandscape =
          _watchParty?.isMoonbase != true || _watchParty?.room == null;
      _applyMobileOrientations();
    } else if (!PlatformDetection.isTV) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.portraitUp,
      ]);
    }
    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.addListener(this);
    }
    _loadSegmentsForCurrentItem();
    unawaited(_loadNextAirDate());
    unawaited(_syncAutoHdrSwitching());
    _positionSub = _state.positionStream.listen(_onPositionUpdate);
    _endedByServerSub = _manager.endedByServerStream.listen((message) {
      // Throttled like the player's other errors, so a repeat of the same
      // text doesn't stack.
      if (mounted) {
        _showThrottledPlaybackError(
          playbackEndedByServerText(context, message),
        );
      }
    });
    _completedSub = _manager.sessionEndedStream.listen((_) {
      if (!mounted || _isStopping) return;
      unawaited(_exitPlayback());
    });
    _finishedItemStopSub = _manager.finishedItemStopStream.listen(
      _markCurrentItemPlayedForOutroSkip,
    );
    _listenToLetterboxCropState(_activeBackend);
    _backendSub = _manager.backendChangedStream.listen((backend) {
      _listenToLetterboxCropState(backend);
      if (backend is Media3PlayerBackend) {
        unawaited(_syncMedia3ZoomMode());
        _syncMedia3VolumeBoostLevel();
      } else {
        _syncMedia3VolumeBoostLevel(resetWhenUnavailable: true);
      }
      // Re-apply the player volume whenever the backend (re)appears.
      if (PlatformDetection.isDesktop || PlatformDetection.isWeb) {
        unawaited(backend.setVolume(_playerVolume));
      }
      if (!mounted) return;
      _applySubtitleStyle(force: true);
      setState(() {});
    });
    _syncMedia3VolumeBoostLevel(resetWhenUnavailable: true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showControls(focusSeekbar: true);
      if (PlatformDetection.useNativeVideoSurface) {
        _syncSubtitleActive();
      }
      _showBringupFailureIfAny(_bringupState);
      unawaited(_pushMedia3UiMetadata());
      unawaited(_syncAutoHdrSwitching());
    });
    if (PlatformDetection.isAndroid || PlatformDetection.isIOS) {
      _castEventsSub = _nativeCast.googleCastEventStream().listen(
        (e) => _onRemoteEvent(
          e,
          expectedKind: 'googleCast',
          castKind: CastTargetKind.googleCast,
        ),
        onError: (_) {},
      );
      _dlnaEventsSub = _nativeDlna.dlnaEventStream().listen(
        (e) => _onRemoteEvent(
          e,
          expectedKind: 'dlna',
          castKind: CastTargetKind.dlna,
        ),
        onError: (_) {},
      );
      if (PlatformDetection.isIOS) {
        _airPlayEventsSub = _nativeAirPlay.airPlayEventStream().listen(
          _onAirPlayEvent,
          onError: (_) {},
        );
      }
    }
    _queueSub = _queue.queueChangedStream.listen((_) {
      // A quick seek's target belongs to the item it started on.
      _directSeekSettle?.cancel();
      _directSeekTarget = null;
      _closeEpisodeBrowser();
      if (!_queueButtonEligible) _closeQueuePanel();
      _loadSegmentsForCurrentItem();
      unawaited(_loadNextAirDate());
      _manager.suppressAutoNext = false;
      _consecutiveEpisodes++;
      unawaited(_pushMedia3UiMetadata());
      _syncMedia3VolumeBoostLevel();
      unawaited(_syncAutoHdrSwitching());
      final isPreroll = _isCurrentPreroll;
      _syncCinemaSkip();
      _resetSkipSegmentAutoHide();
      setState(() {
        _nextUpDismissed = false;
        _lastOutroMarkedItemId = null;
        _showNextUp = false;
        _skipSegment = null;
        // Stream indexes belong to the file they came from, so the next item
        // must not have a track from the last one put back on it.
        _quickSubtitles.indexBeforeOff = null;
        _rewindSubtitles.reset();
        if (isPreroll) {
          _controlsVisible = false;
          _isOsdLocked = false;
        }
      });
      if (isPreroll) {
        _hideTimer?.cancel();
      }
    });

    _media3ActivityActionSub = Media3PlayerBackend.activityActionStream.listen(
      _onMedia3ActivityAction,
      onError: (_) {},
    );
    // While a video plays, tvOS sends the remote's Play/Pause to Now Playing
    // instead of as a key press. iOS already routes these through the audio
    // handler.
    if (!PlatformDetection.isIOS &&
        GetIt.instance.isRegistered<AetherBackend>()) {
      _aetherRemoteCommandSub = GetIt.instance<AetherBackend>()
          .remoteCommandStream
          .listen(_onAetherRemoteCommand, onError: (_) {});
    }

    final isMobilePlayback =
        (PlatformDetection.isAndroid && !PlatformDetection.isTV) ||
        PlatformDetection.isIOS;

    _displayPlaying = _state.isPlaying;
    _subtitleLoadingSub = _state.subtitleLoadingStream.listen(
      _onSubtitleLoadingChanged,
    );
    _onSubtitleLoadingChanged(_state.isSubtitleLoading);
    _playingSub = _state.playingStream.listen((playing) {
      _updateDisplayPlaying(playing);
      _syncCinemaSkip();
      // The hide timer passes over a player that hasn't started yet, so a
      // start or resume slower than its delay needs it armed again here.
      if (playing && _controlsVisible && !_isSeeking) {
        _scheduleHide();
      }
      if (isMobilePlayback) {
        _pipService.updatePiPActions(isPlaying: playing);
        _syncAirPlayPlaybackState();
      }
    });

    if (isMobilePlayback) {
      _pipChangedSub = _pipService.onPiPChanged.listen(_onPiPChanged);
      _pipActionSub = _pipService.onPiPAction.listen(_onPiPAction);
      if (PlatformDetection.isAndroid) {
        _pipService.enableAutoPiP(true);
        _bufferingSub = _state.bufferingStream.listen((_) {
          _syncAirPlayPlaybackState();
        });
      }
    }

    if (PlatformDetection.isAndroid) {
      _screenLockSub = _pipService.onScreenLock.listen(_onScreenLock);
      if (PlatformDetection.isTV) {
        _userLeftAppSub = _pipService.onUserLeftApp.listen((_) {
          _userLeftApp = true;
        });
      }
    }

    if (PlatformDetection.useDesktopUi) {
      unawaited(_syncDesktopFullscreenState());
      unawaited(_syncAlwaysOnTopState());
    }

    final webVideoBackend = _webVideoBackend;
    if (webVideoBackend != null) {
      _isInBrowserPiP = webVideoBackend.inPictureInPicture.value;
      webVideoBackend.inPictureInPicture.addListener(_onBrowserPiPChanged);
    }

    if (PlatformDetection.isMobile) {
      _initBrightness();
    }
    if (_useSystemVolume) {
      _initSystemVolume();
    } else if (PlatformDetection.isDesktop || PlatformDetection.isWeb) {
      _initDesktopVolume();
    }
  }

  @override
  void dispose() {
    _centerFeedbackTimer?.cancel();
    if (kIsWeb) unawaited(BrowserContextMenu.enableContextMenu());
    _closeQueuePanel();
    _cancelPopAfterBackKeyUp?.call();
    _trickplayLoadGeneration++;
    _hdrStatus?.removeListener(_onHdrStatusChanged);
    _hdrRendererCycling?.removeListener(_onHdrStatusChanged);
    final hdrBackend = _hdrBackend;
    if (hdrBackend != null) {
      // Hands the whole native path back: mpv returns to the texture output,
      // the window is destroyed, and the next playback decides afresh. mpv is
      // a process-lifetime singleton shared with Live TV and the mini player,
      // which can only render the texture.
      unawaited(hdrBackend.releaseNativeHdrPresenter(this));
      unawaited(_hdrOverlayChannel.hide());
    }
    if (_isInPiP && GetIt.instance.isRegistered<PlaybackArbiter>()) {
      GetIt.instance<PlaybackArbiter>().pipActive = false;
    }
    _screensaverPlayingSub?.cancel();
    // A minimized video keeps playing, and the mini bar keeps the display
    // awake from here.
    if (!_isMinimizing) _screensaverController.setPlaybackActive(false);
    _prefs.removeListener(_onPlaybackPrefsChanged);
    _syncPlayManager?.removeListener(_onSyncPlayChanged);
    _watchParty?.removeListener(_onWatchPartyChanged);
    _castChanges.removeListener(_onCastChanged);
    if (_castOwnsTransport) _manager.setTransportInterceptor(null);
    // A minimized video keeps the autoplay setting this screen applied; the
    // mini player resets it when it ends.
    if (!_isMinimizing) _manager.autoAdvanceEnabled = true;
    WidgetsBinding.instance.removeObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    _cancelTemporarySpeed();
    _endHeldSeek();
    _hideTimer?.cancel();
    _skipSegmentAutoHideTimer?.cancel();
    _cinemaSkipDurationSub?.cancel();
    _cinemaSkip.removeListener(_onCinemaSkipChanged);
    _cinemaSkip.dispose();
    _displayPlayingDebounce?.cancel();
    _endsAtTicker?.cancel();
    _clockTick.dispose();
    _volumeOverlayTimer?.cancel();
    _brightnessOverlayTimer?.cancel();
    _ccLongPressTimer?.cancel();
    _zoomModeToastTimer?.cancel();
    _removeZoomModeToastOverlay();
    _skipForwardTimer?.cancel();
    _skipBackwardTimer?.cancel();
    _directSeekSettle?.cancel();
    _surfaceTaps.cancel();
    _persistVolumeTimer?.cancel();
    if (PlatformDetection.isDesktop || PlatformDetection.isWeb) {
      unawaited(_prefs.set(UserPreferences.playerVolume, _playerVolume));
    }
    _volumeListenerSub?.cancel();
    if (_useSystemVolume) {
      VolumeController.instance.removeListener();
    }
    if (PlatformDetection.isMobile) {
      _brightnessListenerSub?.cancel();
      Future.microtask(() async {
        try {
          if (PlatformDetection.isIOS) {
            await ScreenBrightnessPlatform.instance.setAutoReset(true);
          } else {
            await ScreenBrightnessPlatform.instance
                .resetApplicationScreenBrightness();
          }
        } catch (_) {}
      });
    }
    _positionSub?.cancel();
    _queueSub?.cancel();
    _finishedItemStopSub?.cancel();
    _episodeBrowser?.dispose();
    _backendSub?.cancel();
    _letterboxCropAppliedSub?.cancel();
    _letterboxCropGeometrySub?.cancel();
    _letterboxScanResultSub?.cancel();
    _bringupSub?.cancel();
    _reconnectingSub?.cancel();
    _pipChangedSub?.cancel();
    _userLeftAppSub?.cancel();
    _pipActionSub?.cancel();
    _playingSub?.cancel();
    _bufferingSub?.cancel();
    _subtitleLoadingSub?.cancel();
    _subtitleLoadingTimer?.cancel();
    _castEventsSub?.cancel();
    _dlnaEventsSub?.cancel();
    _airPlayEventsSub?.cancel();
    _media3ActivityActionSub?.cancel();
    _aetherRemoteCommandSub?.cancel();
    _screenLockSub?.cancel();
    _completedSub?.cancel();
    _endedByServerSub?.cancel();
    _tvBackgroundExitTimer?.cancel();
    _pausedBackgroundExit.dispose();
    FocusManager.instance.removeListener(_restoreOverlayFocus);
    _overlayFocus.removeListener(_onOverlayFocusChanged);
    GamepadConnectionStatus.connected.removeListener(_onGamepadStatusChanged);
    _tvSeekbarFocus.removeListener(_onSeekbarFocusChange);
    _overlayFocus.dispose();
    _tvSeekbarFocus.dispose();
    _tvSkipSegmentFocus.dispose();
    _tvNextUpPlayFocus.dispose();
    _tvNextUpDismissFocus.dispose();
    _tvTransportFirstFocus.dispose();
    _primaryPlayFocus.dispose();
    _kidsHomeFocus.dispose();
    _tvSecondaryFocus.dispose();
    _tvTransportLastFocus.dispose();
    _tvSecondaryLastFocus.dispose();
    if (!_isMinimizing) unawaited(_autoHdrSwitcher.restore());
    if (!_isMinimizing) TrackPicker.resetDelays();
    _themeMusicService.setExternalAudioActive(false);
    if (!PlatformDetection.isTV) _pipService.enableAutoPiP(false);
    if (_wasAlwaysOnTopOnEntry == false && _isAlwaysOnTop) {
      unawaited(_setAlwaysOnTop(false));
    }
    // Leaving the player stops the video, so its floating window goes too.
    final webVideoBackend = _webVideoBackend;
    if (webVideoBackend != null) {
      webVideoBackend.inPictureInPicture.removeListener(_onBrowserPiPChanged);
      unawaited(webVideoBackend.exitPictureInPicture());
    }
    // The launch coordinator briefly owns this route while Android decides
    // whether to hand the queue to an external player. Keep that prepared
    // queue intact when the internal host is being replaced.
    if (!_isStopping && !_manager.playbackDeferredToExternalPlayer) {
      _manager.stop(userInitiated: false);
    }
    unawaited(_restoreSystemUiForExit());
    super.dispose();
  }

  void _onAirPlayEvent(Map<String, dynamic> event) {
    final kind = event['kind'] as String?;
    if (kind != 'airPlay') return;

    _onRemoteEvent(
      event,
      expectedKind: 'airPlay',
      castKind: CastTargetKind.airPlay,
    );
  }

  void _onRemoteEvent(
    Map<String, dynamic> event, {
    required String expectedKind,
    required CastTargetKind castKind,
  }) {
    final kind = event['kind'] as String?;
    if (kind != expectedKind) return;

    final state = event['state'] as String?;
    switch (state) {
      case 'connected':
        _castService.setActiveKind(castKind);
        _castService.remoteStateNotifier.value = null;
        if (castKind == CastTargetKind.googleCast ||
            castKind == CastTargetKind.dlna) {
          _refreshRemoteVolume();
        }
        if (castKind == CastTargetKind.airPlay) {
          _syncAirPlayPlaybackState();
        }
        unawaited(_pushMedia3UiMetadata());
      case 'disconnected':
        if (_castService.activeKind == castKind) {
          _castService.setActiveKind(null);
          _castService.remoteStateNotifier.value = null;
          _castService.remotePositionNotifier.value = 0;
          _castService.remoteVolumeNotifier.value = null;
          _remotePlaybackState = null;
          _remotePositionTicks = 0;
          _remoteVolume = null;
        }
        unawaited(_pushMedia3UiMetadata());
      case 'playing' || 'paused' || 'buffering' || 'idle':
        final positionTicks = (event['positionTicks'] as int?) ?? 0;
        _castService.remoteStateNotifier.value = state;
        _castService.remotePositionNotifier.value = positionTicks;
        if (mounted) {
          setState(() {
            _remotePlaybackState = state;
            _remotePositionTicks = positionTicks;
          });
        }
        unawaited(_pushMedia3UiMetadata());
      case 'error':
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          final protocolLabel = castKind == CastTargetKind.googleCast
              ? 'Google Cast'
              : 'DLNA';
          final message =
              event['message'] as String? ??
              l10n.castSessionError(protocolLabel);
          _showThrottledCastError(message);
        }
    }
  }

  void _showThrottledCastError(String message) {
    final now = DateTime.now();
    final lastAt = _lastCastErrorAt;
    final repeated = _lastCastErrorMessage == message;
    if (repeated &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }
    _lastCastErrorAt = now;
    _lastCastErrorMessage = message;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _showThrottledPlaybackError(String message) {
    final normalized = message.trim();
    if (normalized.isEmpty) {
      return;
    }

    final now = DateTime.now();
    final lastAt = _lastPlaybackErrorAt;
    final repeated = _lastPlaybackErrorMessage == normalized;
    if (repeated &&
        lastAt != null &&
        now.difference(lastAt) < const Duration(seconds: 3)) {
      return;
    }

    _lastPlaybackErrorAt = now;
    _lastPlaybackErrorMessage = normalized;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(normalized)));
  }

  void _showBringupFailureIfAny(PlaybackBringupState state) {
    final message = playbackFailureText(context, state);
    if (message != null) _showThrottledPlaybackError(message);
  }

  Future<void> _refreshRemoteVolume() async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;

    try {
      final volume = await _castService.getVolume(kind);
      if (!mounted) return;
      _castService.remoteVolumeNotifier.value = volume;
      setState(() {
        _remoteVolume = volume;
      });
      unawaited(_pushMedia3UiMetadata());
    } catch (_) {
      if (!mounted) return;
      _castService.remoteVolumeNotifier.value = null;
      setState(() {
        _remoteVolume = null;
      });
      unawaited(_pushMedia3UiMetadata());
    }
  }

  Future<void> _setRemoteVolume(double volume) async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;
    _castService.remoteVolumeNotifier.value = volume;
    setState(() {
      _remoteVolume = volume;
    });
    unawaited(_pushMedia3UiMetadata());
    try {
      await _castService.setVolume(kind, volume: volume);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      _showThrottledCastError(
        l10n.failedToSetCastVolume(describeError(e, l10n)),
      );
    }
  }

  void _suppressTvLifecycleExit({
    Duration duration = const Duration(seconds: 8),
  }) {
    if (!PlatformDetection.isTV) return;
    _suppressTvLifecycleExitUntil = DateTime.now().add(duration);
    _cancelTvBackgroundExit();
  }

  bool _isTvLifecycleExitSuppressed() {
    if (!PlatformDetection.isTV) return false;
    final until = _suppressTvLifecycleExitUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _scheduleTvBackgroundExit() {
    _tvBackgroundExitTimer?.cancel();
    _tvBackgroundExitTimer = Timer(const Duration(seconds: 2), () {
      if (!mounted || _isStopping) return;
      if (_isTvLifecycleExitSuppressed()) return;
      if (_isInPiP || _pipService.isScreenLocked) return;
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (lifecycle == AppLifecycleState.resumed ||
          lifecycle == AppLifecycleState.inactive) {
        return;
      }
      unawaited(_exitPlayback());
    });
  }

  /// Leaves the player when the viewer has been away long enough that coming
  /// back to a held frame is less use to them than the item they left.
  ///
  /// Returns true when it took over, since the rest of the resume is restoring
  /// a player that is on its way out.
  bool _consumeStaleSuspend() {
    final leftAt = _userLeftAppAt;
    _userLeftAppAt = null;
    if (leftAt == null || _isStopping) return false;
    if (DateTime.now().difference(leftAt) < _staleSuspendExit) return false;
    unawaited(_exitPlayback());
    return true;
  }

  void _cancelTvBackgroundExit() {
    _tvBackgroundExitTimer?.cancel();
    _tvBackgroundExitTimer = null;
  }

  void _suppressBackNavigation({required Duration duration}) {
    _suppressBackNavigationUntil = DateTime.now().add(duration);
  }

  bool _isBackNavigationSuppressed() {
    final until = _suppressBackNavigationUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  DateTime? _suppressHoverControlsUntil;

  void _suppressHoverControls() {
    _suppressHoverControlsUntil = DateTime.now().add(
      const Duration(seconds: 1),
    );
  }

  bool _isHoverControlsSuppressed() {
    final until = _suppressHoverControlsUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  Future<bool> _runSinglePlayerMutation(
    String label,
    FutureOr<void> Function() action, {
    Duration suppressBackFor = const Duration(seconds: 1),
  }) async {
    if (_isPlayerMutationInFlight) {
      return false;
    }
    _isPlayerMutationInFlight = true;
    _suppressBackNavigation(duration: suppressBackFor);
    _suppressTvLifecycleExit();
    try {
      await Future<void>.sync(action);
    } finally {
      _isPlayerMutationInFlight = false;
    }
    return true;
  }

  @override
  void onWindowFocus() {
    _ensureDesktopOverlayFocus();
  }

  // Fullscreen can be entered without the player ever being asked: F11 and
  // Alt+Enter are handled by the global shortcut in app.dart, which calls
  // FullscreenHelper directly, and the title bar, Win+Up and the window menu
  // bypass the app entirely. Listening to the window itself catches all of
  // them, so _isDesktopFullscreen and the auto-HDR switch stay in step
  // whichever route was taken.
  @override
  void onWindowEnterFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  @override
  void onWindowLeaveFullScreen() {
    unawaited(_syncDesktopFullscreenState());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (PlatformDetection.isIOS) {
      _pausedBackgroundExit.onLifecycleChanged(lifecycleState);
    }
    if (lifecycleState != AppLifecycleState.resumed) {
      _cancelTemporarySpeed();
      _endHeldSeek();
    }
    switch (lifecycleState) {
      case AppLifecycleState.inactive:
        // iOS reports inactive for system UI like the AirPlay picker or
        // Control Center, and desktops report it whenever the window loses
        // focus, so nothing should react this early.
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        if (PlatformDetection.isAndroid && !PlatformDetection.isTV) {
          return;
        }
        if (PlatformDetection.isTV) {
          if (_isTvLifecycleExitSuppressed()) return;
          if (_didHandleBackgroundSuspend) return;
          _didHandleBackgroundSuspend = true;
          // Only a leave the viewer chose starts the clock. The screensaver
          // suspends us the same way and should still come back to the player.
          if (_userLeftApp) {
            _userLeftApp = false;
            _userLeftAppAt = DateTime.now();
          }
          if (_state.isPlaying && _activeMedia3Backend == null) {
            _scheduleTvBackgroundExit();
          }
          return;
        }
        if (PlatformDetection.isIOS) {
          _tryStartIosPiPForBackground();
          return;
        }
        // Desktop reaches here, and it keeps the video track running while
        // the window is hidden. Turning it off makes mpv reopen the source on
        // restore, which rewinds server transcodes to the start of their own
        // stream, and window moves and fullscreen toggles on some compositors
        // report hidden long enough to trip that.
        break;
      case AppLifecycleState.resumed:
        _didHandleBackgroundSuspend = false;
        _cancelTvBackgroundExit();
        if (_consumeStaleSuspend()) return;
        _didRequestIosPiPForBackground = false;
        if (PlatformDetection.isIOS && _isInPiP) {
          _pipService.enableAutoPiP(false);
        }
        if (_videoNeedsReattachAfterScreenOff) {
          _videoNeedsReattachAfterScreenOff = false;
          unawaited(_reattachVideoOutput());
        }
        _ensureDesktopOverlayFocus();
        if (PlatformDetection.isMobile) _syncBrightnessFromSystem();
      case AppLifecycleState.detached:
        break;
    }
  }

  void _tryStartIosPiPForBackground() {
    if (_didRequestIosPiPForBackground) return;
    if (_isStartingIosPiPForBackground) return;
    if (_isInPiP || _isStopping || _pipService.isScreenLocked) return;
    _didRequestIosPiPForBackground = true;
    _isStartingIosPiPForBackground = true;
    unawaited(_startIosPiPForBackground());
  }

  Future<void> _startIosPiPForBackground() async {
    try {
      await _pipService.startIosPiP();

      // Re-arm if PiP hasn't started after the method channel returned.
      await Future<void>.delayed(const Duration(milliseconds: 220));
      if (mounted && !_isInPiP) {
        _didRequestIosPiPForBackground = false;
      }
    } finally {
      _isStartingIosPiPForBackground = false;
    }
  }

  /// Turns the video track off and straight back on, which is what makes mpv
  /// rebuild its output against the current surface.
  Future<void> _reattachVideoOutput() async {
    final backend = _activeMediaKitBackend;
    if (backend == null) return;
    await backend.setVideoEnabled(false);
    if (!mounted || _isStopping) return;
    await backend.setVideoEnabled(true);
  }

  void _onScreenLock(bool locked) {
    _lifecycleHandler.setScreenLocked(locked);
    if (locked) {
      // Android phones keep video on in the background so picture in picture
      // has something to show, which leaves mpv bound to the surface the system
      // tears down when the screen goes off.
      if (PlatformDetection.isAndroid && !PlatformDetection.isTV) {
        _videoNeedsReattachAfterScreenOff = true;
      }
      _positionBeforeScreenLock = _activeBackend?.position ?? _state.position;
      _wasPlayingBeforeScreenLock = _state.isPlaying;
      _isRestoringPosition = true;
      if (_wasPlayingBeforeScreenLock) {
        _manager.pause();
      }
      return;
    }

    if (!_isRestoringPosition) return;
    unawaited(_restorePositionAfterScreenLock());
  }

  Future<void> _restorePositionAfterScreenLock() async {
    // AetherEngine handles background teardown and restore internally, so a
    // Dart-side restore seek on top would double-seek.
    if (_activeBackend is AetherBackend) {
      _positionBeforeScreenLock = null;
      _wasPlayingBeforeScreenLock = false;
      return;
    }
    final pos = _positionBeforeScreenLock;
    final shouldResume = _wasPlayingBeforeScreenLock;
    _positionBeforeScreenLock = null;
    _wasPlayingBeforeScreenLock = false;

    try {
      if (pos != null && pos > Duration.zero) {
        await Future.delayed(const Duration(milliseconds: 450));
        if (!mounted || _isStopping) return;

        final currentPos = _activeBackend?.position ?? _state.position;
        final regressed = currentPos + const Duration(seconds: 1) < pos;
        if (regressed) {
          await _activeBackend?.seekTo(pos);
        }
      }

      if (shouldResume && !_state.isPlaying) {
        await _manager.resume();
      }
    } catch (_) {
    } finally {
      if (_isRestoringPosition && mounted) {
        setState(() => _isRestoringPosition = false);
      } else {
        _isRestoringPosition = false;
      }
    }
  }

  void _toggleOrientationLock() {
    setState(() {
      _forcedLandscape = !_forcedLandscape;
      _landscapeLockedByUser = _forcedLandscape;
    });
    _applyMobileOrientations();
  }

  /// The landscape lock the player starts with lets go while a folding phone
  /// is half open, so the window turns with the phone and the picture can sit
  /// above the fold.
  void _applyMobileOrientations() {
    final halfOpen = DeviceHinge.status.value == HingeStatus.partiallyOpen;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
      if (!_forcedLandscape || (halfOpen && !_landscapeLockedByUser))
        DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void didChangeHinge() {
    if (PlatformDetection.isMobile) _applyMobileOrientations();
  }

  void _onPiPChanged(bool isInPiP) {
    if (GetIt.instance.isRegistered<PlaybackArbiter>()) {
      GetIt.instance<PlaybackArbiter>().pipActive = isInPiP;
    }
    if (!mounted) return;
    setState(() => _isInPiP = isInPiP);
    if (!isInPiP) {
      _didRequestIosPiPForBackground = false;
      setImmersive(true);
      if (PlatformDetection.isMobile && _forcedLandscape) {
        _applyMobileOrientations();
      }
      _showControls();
    }
  }

  void _onPiPAction(String action) {
    switch (action) {
      case 'playPause':
        if (_state.isPlaying) {
          _manager.pause();
        } else {
          _manager.resume();
        }
        return;
      case 'play':
        _manager.resume();
        return;
      case 'pause':
        _manager.pause();
        return;
      case 'skipForward':
        _seekRelative(
          _prefs.get(UserPreferences.skipForwardLength),
          showControls: false,
        );
        return;
      case 'skipBackward':
        _seekRelative(
          -_prefs.get(UserPreferences.skipForwardLength),
          showControls: false,
        );
        return;
      case 'dismissed':
        final lifecycle = WidgetsBinding.instance.lifecycleState;
        final isForeground =
            lifecycle == AppLifecycleState.resumed ||
            lifecycle == AppLifecycleState.inactive;
        if (PlatformDetection.isAndroid && isForeground) {
          return;
        }
        _exitPlayback();
        return;
      default:
        return;
    }
  }

  Future<void> _loadSegmentsForCurrentItem() async {
    final item = _queue.currentItem;
    final trickplayLoad = _loadTrickplayInfo(item);
    _applyChapters();
    if (item is AggregatedItem) {
      _segmentService = _createSegmentService(item);
      await _segmentService.loadSegments(item.id);
    }
    unawaited(_ensureChaptersForCurrentItem());
    await trickplayLoad;
    await _pushMedia3UiMetadata();
  }

  /// Caches the current item's chapters and hands their starts to the
  /// manager, which steps previous and next through them before it steps
  /// through the queue. Runs per item, so one with none clears the last.
  void _applyChapters() {
    _chaptersMediaSourceId = _manager.currentResolution?.mediaSourceId;
    _chapters = chaptersForItem(
      _queue.currentItem,
      _manager.currentOfflineMetadata,
      mediaSourceId: _chaptersMediaSourceId,
    );
    _manager.setChapterStarts([
      for (final ms in chapterStartsMs(_chapters)) Duration(milliseconds: ms),
    ]);
  }

  /// Fills in chapters the current item arrived without. A row query leaves
  /// Chapters off, so playing from a library grid would otherwise lose the
  /// chapter button, its menu and the marks.
  Future<void> _ensureChaptersForCurrentItem() async {
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    if (item.chapters.isNotEmpty) return;
    // A title with none would otherwise be asked for every time the queue
    // comes back to it, so each item is tried once.
    if (!_chaptersFetchedItemIds.add(item.id)) return;
    final fetched = await fetchChapters(_clientForQueueItem(item), item.id);
    if (fetched.isEmpty || !mounted) return;
    item.rawData['Chapters'] = fetched;
    setState(_applyChapters);
    unawaited(_pushMedia3UiMetadata());
  }

  /// [hdrTonemapped], [transcodingInfo] and [device] are only read when the
  /// dialog opens, so the Media3 metadata push goes without them.
  List<Map<String, dynamic>> _buildMedia3StreamInfoSections({
    bool hdrTonemapped = false,
    Map<String, dynamic>? transcodingInfo,
    String? device,
  }) {
    final resolution = _manager.currentResolution;
    final item = _queue.currentItem;
    Map<String, dynamic>? mediaSource;
    var streams = const <Map<String, dynamic>>[];
    if (item is AggregatedItem) {
      streams = resolution?.mediaStreams ?? item.mediaStreams;
      final sources = item.mediaSources;
      mediaSource =
          sources
              .where((s) => s['Id'] == resolution?.mediaSourceId)
              .firstOrNull ??
          sources.firstOrNull;
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      streams =
          (meta?['MediaStreams'] as List?)?.cast<Map<String, dynamic>>() ??
          const <Map<String, dynamic>>[];
      mediaSource =
          (meta?['MediaSources'] as List?)?.firstOrNull
              as Map<String, dynamic>?;
    }

    return buildPlaybackInfoSections(
      l10n: AppLocalizations.of(context),
      resolution: resolution,
      mediaStreams: streams,
      mediaSource: mediaSource,
      fallbackPlayMethod: _manager.bringupState.playMethod,
      audioStreamIndex: _manager.audioStreamIndex,
      subtitleStreamIndex: _manager.subtitleStreamIndex,
      transcodingInfo: transcodingInfo,
      offline: _manager.isOfflinePlayback,
      transcodeForced: transcodeForcedBySettings(_manager),
      qualityLimitMbps: userQualityLimitMbps(
        _manager.maxBitrateOverrideMbps,
        _prefs.get(UserPreferences.maxBitrate),
      ),
      localFile: item is String ? item : null,
      player: playerEngineName(_activeBackend),
      device: device,
      audioRoute: playbackAudioRoute(
        resolution?.mediaSourceId ?? mediaSource?['Id']?.toString(),
      ),
      hdrOutput: _hdrOutputRange(hdrTonemapped: hdrTonemapped),
      nativeStatus: switch (_activeBackend) {
        final Media3PlayerBackend media3 => media3.playbackStatus,
        _ => null,
      },
    );
  }

  String _castKindLabel(CastTargetKind kind, AppLocalizations l10n) {
    return switch (kind) {
      CastTargetKind.googleCast => 'Google Cast',
      CastTargetKind.airPlay => 'AirPlay',
      CastTargetKind.dlna => 'DLNA',
      _ => l10n.cast,
    };
  }

  String _castStateLabel(String state, AppLocalizations l10n) {
    final base = state.isEmpty
        ? l10n.unknown
        : '${state[0].toUpperCase()}${state.substring(1)}';
    if (_remotePositionTicks <= 0) {
      return base;
    }
    return '$base · ${formatPlaybackDuration(Duration(microseconds: _remotePositionTicks ~/ 10))}';
  }

  Future<List<Map<String, dynamic>>> _resolveCastPeopleForMetadata(
    dynamic item,
  ) async {
    if (item is! AggregatedItem || !_hasCastCrew(item)) {
      return const <Map<String, dynamic>>[];
    }

    final cacheKey = '${item.serverId}:${item.id}';
    final cached = _media3CastPeopleCache[cacheKey];
    if (cached != null) {
      return cached;
    }

    final imageApi = _clientForItem(item).imageApi;
    final people = await _resolveCastPeople(item);
    final resolved = people
        .map((person) {
          final name = (person['Name'] as String?)?.trim() ?? '';
          if (name.isEmpty) {
            return null;
          }
          final personId = person['Id']?.toString().trim() ?? '';
          final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
          final role = (person['Role'] as String?)?.trim();
          final type = (person['Type'] as String?)?.trim();
          final subtitle = (role != null && role.isNotEmpty)
              ? role
              : ((type != null && type.isNotEmpty) ? type : '');

          String imageUrl = '';
          if (personId.isNotEmpty && imageTag != null && imageTag.isNotEmpty) {
            imageUrl = imageApi.getPrimaryImageUrl(
              personId,
              maxHeight: 200,
              tag: imageTag,
            );
          }

          return <String, dynamic>{
            'name': name,
            'subtitle': subtitle,
            'personId': personId,
            'imageUrl': imageUrl,
            'serverId': item.serverId,
          };
        })
        .whereType<Map<String, dynamic>>()
        .toList(growable: false);

    _media3CastPeopleCache[cacheKey] = resolved;
    return resolved;
  }

  Future<void> _openMedia3CastPerson(Map<String, dynamic> event) async {
    final personId = event['personId']?.toString().trim();
    if (personId == null || personId.isEmpty) return;

    final fromEventServerId = event['serverId']?.toString().trim();
    final fallbackServerId = _serverIdForQueueItem(_queue.currentItem);
    final serverId = (fromEventServerId != null && fromEventServerId.isNotEmpty)
        ? fromEventServerId
        : fallbackServerId;

    await _activeMedia3Backend?.stopNativeActivity();
    if (!mounted) return;

    context.push(Destinations.item(personId, serverId: serverId));
  }

  Future<void> _pushMedia3UiMetadata() async {
    final backend = _activeMedia3Backend;
    if (backend == null || !mounted) return;

    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    final chapters = _chapters;
    final streamInfoSections = _buildMedia3StreamInfoSections();
    final hasCastCrew = _hasCastCrew(item);
    final castPeople = await _resolveCastPeopleForMetadata(item);
    final castKind = _castService.activeKind;
    final canCastControl = castKind != null;
    final castKindLabel = castKind == null
        ? ''
        : _castKindLabel(castKind, l10n);
    final castStateLabel = _remotePlaybackState == null
        ? ''
        : _castStateLabel(_remotePlaybackState!, l10n);
    final artworkUrl = _artworkUrlForQueueItem(item) ?? '';

    String topTitle = '';
    String topSubtitle = '';
    if (item is AggregatedItem) {
      final episodeInfo = item.seasonEpisodeText(l10n);
      topSubtitle = item.seriesName ?? '';
      topTitle = [
        ?episodeInfo,
        item.name,
      ].where((s) => s.isNotEmpty).join(' - ');
    } else if (item is Map) {
      final title = (item['Name'] as String?) ?? '';
      final series = (item['SeriesName'] as String?) ?? '';
      final episodeInfo = mapEpisodeText(l10n, item);
      topSubtitle = series;
      topTitle = [?episodeInfo, title].where((s) => s.isNotEmpty).join(' - ');
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      final title = (meta?['Name'] as String?) ?? item.split('/').last;
      final series = (meta?['SeriesName'] as String?) ?? '';
      final episodeInfo = mapEpisodeText(l10n, meta);
      topSubtitle = series;
      topTitle = [?episodeInfo, title].where((s) => s.isNotEmpty).join(' - ');
    }

    await backend.setUiMetadata(
      hasPrevious: true,
      hasNext: _queue.hasNext,
      chapters: chapters,
      skipBackMs: _prefs.get(UserPreferences.skipBackLength),
      skipForwardMs: _prefs.get(UserPreferences.skipForwardLength),
      topTitle: topTitle,
      topSubtitle: topSubtitle,
      artworkUrl: artworkUrl,
      showClock: false,
      zoomModeLabel: _letterboxCropOsd
          ? l10n.shortcutRecropBlackBars
          : zoomModeLabel(l10n, _zoomMode),
      streamInfoSections: streamInfoSections,
      hasCastCrew: hasCastCrew,
      castPeople: castPeople,
      canCastControl: canCastControl,
      castKindLabel: castKindLabel,
      castStateLabel: castStateLabel,
      castPositionMs: _remotePositionTicks ~/ 10000,
      castVolume: _remoteVolume,
      selectedBitrateMbps: _manager.maxBitrateOverrideMbps,
    );
  }

  void _onAetherRemoteCommand(Map<String, dynamic> command) {
    if (!mounted || _activeBackend is! AetherBackend) return;
    final wantsPlay = switch (command['event']) {
      'play' => true,
      'pause' => false,
      _ => null,
    };
    if (wantsPlay == null) return;
    if (wantsPlay != _state.isPlaying) _togglePlayPause();
    _revealControlsAfterTransport();
  }

  void _onMedia3ActivityAction(Map<String, dynamic> event) {
    if (!mounted || _activeMedia3Backend == null) {
      return;
    }

    final action = event['action'] as String?;
    switch (action) {
      case 'next':
        unawaited(
          _runSinglePlayerMutation(
            'native_activity_next',
            () async => _manager.nextInQueue(),
            suppressBackFor: const Duration(milliseconds: 500),
          ),
        );
        return;
      case 'previous':
        unawaited(
          _runSinglePlayerMutation(
            'native_activity_previous',
            () async => _manager.previous(),
            suppressBackFor: const Duration(milliseconds: 500),
          ),
        );
        return;
      case 'setBitrate':
        final raw = event['bitrateMbps'];
        final selectedBitrate = raw is num ? raw.toInt() : null;
        _manager.changeBitrate(selectedBitrate);
        unawaited(_pushMedia3UiMetadata());
        return;
      case 'toggleZoom':
        if (_letterboxCropOsd) {
          _recropBlackBarsFromUi();
        } else {
          _cyclePlayerZoom();
        }
        return;
      case 'castPlay':
        unawaited(_runCastAction((k) => _castService.play(k)));
        return;
      case 'castPause':
        unawaited(_runCastAction((k) => _castService.pause(k)));
        return;
      case 'castSyncPosition':
        final positionTicks = _state.position.inMicroseconds * 10;
        unawaited(
          _runCastAction(
            (k) => _castService.seek(k, positionTicks: positionTicks),
          ),
        );
        return;
      case 'castStop':
        unawaited(_runCastAction((k) => _castService.stop(k)));
        return;
      case 'castSetVolume':
        final raw = event['volume'];
        if (raw is num) {
          unawaited(_setRemoteVolume(raw.toDouble().clamp(0.0, 1.0)));
        }
        return;
      case 'showCastCrew':
        unawaited(_showCast());
        return;
      case 'openCastPerson':
        unawaited(_openMedia3CastPerson(event));
        return;
      default:
        return;
    }
  }

  Future<void> _loadTrickplayInfo(dynamic item) async {
    final generation = ++_trickplayLoadGeneration;
    final rawData = _rawDataForQueueItem(item);
    final itemId = _itemIdForQueueItem(item);
    final mediaSourceId = _manager.currentResolution?.mediaSourceId;
    _prefetchedTrickplayIndexes.clear();
    _touchTrickplayPrefetchStarted = false;
    _lastTrickplayPreviewPosition = null;
    if (mounted) {
      setState(() {
        _trickplayInfo = null;
        _trickplayMediaSourceId = mediaSourceId;
      });
    }

    if (rawData != null && itemId != null) {
      await mergeServerTrickplay(
        _clientForQueueItem(item),
        itemId,
        rawData,
        mediaSourceId,
      );
    }
    var info = rawData == null
        ? null
        : TrickplayInfo.fromItemData(rawData, mediaSourceId: mediaSourceId);
    if (info == null && itemId != null && itemId.isNotEmpty) {
      final client = _clientForQueueItem(item);
      final trickplayApi = client.trickplayApi;
      if (trickplayApi != null) {
        try {
          final thumbnailSet = await trickplayApi.getThumbnailSet(
            itemId,
            width: _trickplayFrameWidth,
            mediaSourceId: mediaSourceId,
          );
          if (thumbnailSet != null && thumbnailSet.isValid) {
            info = TrickplayInfo.fromThumbnailSet(
              thumbnailSet,
              width: _trickplayFrameWidth,
            );
          }
        } catch (_) {
          // Missing, unavailable, or malformed BIF data is an optional
          // playback enhancement and must never interrupt playback.
        }
      }
    }

    if (!mounted || generation != _trickplayLoadGeneration) return;
    if (_itemIdForQueueItem(_queue.currentItem) != itemId ||
        _manager.currentResolution?.mediaSourceId != mediaSourceId) {
      return;
    }
    setState(() {
      _trickplayInfo = info?.isValid == true ? info : null;
      _trickplayMediaSourceId = mediaSourceId;
    });
    if (_controlsVisible) {
      // Precaching reads MediaQuery through the context, which initState
      // can't do. Reopening a player whose item is already playing finds the
      // info without awaiting anything, so this runs from initState then.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || generation != _trickplayLoadGeneration) return;
        _prefetchTrickplayDirectional(_state.position, forward: true);
      });
    }
  }

  /// A replan or a version change can play another file than the one the
  /// chapters were taken from, so take that file's.
  void _refreshChaptersIfNeeded() {
    final sourceId = _manager.currentResolution?.mediaSourceId;
    if (sourceId == null || sourceId == _chaptersMediaSourceId) return;
    setState(_applyChapters);
  }

  void _refreshTrickplayIfNeeded() {
    final item = _queue.currentItem;
    if (_rawDataForQueueItem(item) == null) return;
    final resolvedSourceId = _manager.currentResolution?.mediaSourceId;
    if (resolvedSourceId != null &&
        resolvedSourceId != _trickplayMediaSourceId) {
      unawaited(_loadTrickplayInfo(item));
    }
  }

  void _handleTrickplayAmbientPrefetch(Duration position) {
    if (_controlsVisible) {
      _prefetchTrickplayDirectional(position, forward: true);
    }
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    if (info == null || !info.isValid) return;
    if (info.usesIndividualFrames) return;
    final duration = _state.duration;
    if (duration <= Duration.zero) return;

    // With the controls hidden nothing else asks for the current sheet, so
    // it goes in with the next one or the first scrub waits for it.
    final current = position >= duration
        ? Duration(milliseconds: duration.inMilliseconds - 1)
        : position;
    _precacheTrickplayIndexes([
      info.resolveTile(current).imageIndex,
      ...TrickplayPrefetchPlanner.planImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        directionForward: true,
        sheetsAhead: 1,
      ),
    ]);
  }

  // Every sheet, nearest first. Held back until the first scrub or hover so
  // a video that is only ever watched costs nothing here, and skipped on TV
  // where the D-pad direction says which sheets are worth having.
  void _prefetchAllTrickplaySheets(Duration position) {
    if (PlatformDetection.isTV || _touchTrickplayPrefetchStarted) return;
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    final duration = _state.duration;
    if (info == null || !info.isValid || duration <= Duration.zero) return;
    _touchTrickplayPrefetchStarted = true;
    _precacheTrickplayIndexes(
      TrickplayPrefetchPlanner.planAllImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        maxSheets: info.usesIndividualFrames ? 7 : 128,
      ),
    );
  }

  // Waiting for the frame collapses a burst of drag events into one prefetch.
  void _prefetchVisibleTrickplayPreview(Duration position) {
    if (_state.duration <= Duration.zero) return;
    final previous = _lastTrickplayPreviewPosition ?? _state.position;
    if (_lastTrickplayPreviewPosition == position) return;
    _lastTrickplayPreviewPosition = position;
    final generation = _trickplayLoadGeneration;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || generation != _trickplayLoadGeneration) return;
      if (_lastTrickplayPreviewPosition != position) return;
      _prefetchTrickplayDirectional(position, forward: position >= previous);
    });
  }

  void _prefetchTrickplayDirectional(
    Duration position, {
    required bool forward,
  }) {
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return;
    }
    final info = _trickplayInfo;
    final duration = _state.duration;
    if (info == null || !info.isValid || duration <= Duration.zero) return;
    _precacheTrickplayIndexes(
      TrickplayPrefetchPlanner.planSeekImageIndexes(
        info: info,
        position: position,
        totalDuration: duration,
        directionForward: forward,
        forwardStepMs: _prefs.get(UserPreferences.skipForwardLength),
        backwardStepMs: _prefs.get(UserPreferences.skipBackLength),
      ),
    );
  }

  void _precacheTrickplayIndexes(List<int> indexes) {
    if (indexes.isEmpty) return;
    final info = _trickplayInfo;
    if (info == null) return;
    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return;
    final client = _clientForQueueItem(item);
    final headers = trickplayImageHeaders(client, withUserAgent: false);
    final generation = _trickplayLoadGeneration;
    for (final index in indexes) {
      if (!_prefetchedTrickplayIndexes.add(index)) continue;
      if (!mounted) return;
      final url = _trickplayImageUrl(
        info: info,
        imageIndex: index,
        itemId: itemId,
        client: client,
      );
      if (url == null) {
        _prefetchedTrickplayIndexes.remove(index);
        continue;
      }
      unawaited(
        precacheImage(
          trickplaySheetProvider(
            url,
            headers,
            sheetWidth: info.width * info.tileWidth,
            sheetHeight: info.height * info.tileHeight,
          ),
          context,
          onError: (_, _) {
            if (generation == _trickplayLoadGeneration) {
              _prefetchedTrickplayIndexes.remove(index);
            }
          },
        ).catchError((_) {}),
      );
    }
  }

  void _onPositionUpdate(Duration position) {
    if (!mounted || _isSeeking || _isRestoringPosition) return;
    if (PlatformDetection.useNativeVideoSurface) {
      _syncSubtitleActive();
    }
    _refreshTrickplayIfNeeded();
    _refreshChaptersIfNeeded();
    _refreshCastPeopleIfNeeded();
    _handleTrickplayAmbientPrefetch(position);
    _syncAirPlayPlaybackState(position: position);
    if (PlatformDetection.isIOS) {
      _pipService.updateIosTimeline(
        positionMs: position.inMilliseconds,
        durationMs: _state.duration.inMilliseconds,
        isPlaying: _state.isPlaying,
      );
    }
    _checkSegments(position);
    _checkNextUp(position);
    _rewindSubtitles.onPosition(position);
  }

  void _syncAirPlayPlaybackState({Duration? position}) {
    if (_castService.activeKind != CastTargetKind.airPlay) return;
    final pos = position ?? _state.position;
    final ticks = pos.inMicroseconds * 10;
    _nativeAirPlay
        .updateAirPlayPlaybackState(
          isPlaying: _state.isPlaying,
          isBuffering: _state.isBuffering,
          positionTicks: ticks,
        )
        .catchError((_) {});
    _castService.remotePositionNotifier.value = ticks;
    _castService.remoteStateNotifier.value = _state.isBuffering
        ? 'buffering'
        : (_state.isPlaying ? 'playing' : 'paused');
  }

  bool _areSeekPromptsSuppressed() {
    final until = _suppressSeekPromptsUntil;
    if (until == null) return false;
    return DateTime.now().isBefore(until);
  }

  void _onPlaybackPrefsChanged() {
    _configureCinemaSkip();
    _syncMediaQueuingPreference();
    if (!mounted) return;
    if (!_queueButtonEligible) _closeQueuePanel();
    _applySubtitleStyle();
    final zoom = _prefs.get(UserPreferences.playerZoomMode);
    if (zoom != _zoomMode) {
      setState(() => _zoomMode = zoom);
      unawaited(_syncMedia3ZoomMode());
    } else {
      setState(() {});
    }
    unawaited(_pushMedia3UiMetadata());
  }

  void _syncMediaQueuingPreference() {
    _manager.autoAdvanceEnabled = _prefs.get(
      UserPreferences.autoplayNextEpisode,
    );
  }

  void _onSyncPlayChanged() {
    if (mounted) setState(() {});
  }

  bool _followingWatchParty = false;

  /// A Watch Party that leaves playing (the host went back to the lobby, the
  /// item finished, the party ended) takes its members back to the room
  /// instead of leaving them on a stopped player.
  void _onWatchPartyChanged() {
    final party = _watchParty;
    if (party == null || !mounted) return;
    final holding = _partyHolding;
    if (holding != _partyHoldsStart) {
      setState(() => _partyHoldsStart = holding);
    }
    if (party.controlsPlayback) {
      if (!_followingWatchParty) setState(() => _followingWatchParty = true);
      return;
    }
    if (!_followingWatchParty) return;
    setState(() => _followingWatchParty = false);
    final navigator = Navigator.of(context, rootNavigator: true);
    unawaited(
      _exitPlayback().then((_) async {
        // Once the player's route is gone: is a room screen underneath?
        await Future<void>.delayed(const Duration(milliseconds: 600));
        if (party.roomScreensOpen > 0 || !navigator.mounted) return;
        unawaited(
          navigator.push(
            MaterialPageRoute<void>(
              builder: (_) => const SiloWatchPartyScreen(),
            ),
          ),
        );
      }),
    );
  }

  void _suppressSeekPrompts({
    Duration duration = _seekPromptSuppressionDuration,
    bool dismissVisiblePrompts = true,
  }) {
    final until = DateTime.now().add(duration);
    final currentUntil = _suppressSeekPromptsUntil;
    if (currentUntil == null || until.isAfter(currentUntil)) {
      _suppressSeekPromptsUntil = until;
    }

    if (!dismissVisiblePrompts || !mounted) return;

    if (_showNextUp) {
      setState(() {
        _showNextUp = false;
        _nextUpItem = null;
      });
      _manager.suppressAutoNext = false;
    }
    if (_skipSegment != null) _clearSkipSegment();
  }

  void _checkSegments(Duration position) {
    // Don't run automatic segment skips or outro actions during Cinema Mode trailers.
    if (_isCurrentPreroll && _cinemaSkip.enabled) return;
    final result = _segmentService.checkPosition(position);
    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    var skipTo = result.skipTo;
    if (skipTo != null &&
        (PlatformDetection.isApple || PlatformDetection.isAppleTV)) {
      skipTo = skipLandingBeforeEnd(skipTo, _state.duration);
    }
    if (result.shouldSkip && skipTo != null) {
      final isOutro = result.segment?.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _showNextUp) {
        return;
      }
      if (isOutro) _markCurrentItemPlayedForOutroSkip();
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
        unawaited(_seekDirect(skipTo));
        _presentNextUpOverlay();
        return;
      }
      if (isOutro &&
          !_hasDistinctQueueNextItem() &&
          outroRunsToEnd(result.skipTo, _state.duration)) {
        unawaited(_exitPlayback(finished: true));
        return;
      }
      _seekDirect(skipTo);
      _clearSkipSegment();
      return;
    }
    if (_areSeekPromptsSuppressed()) {
      if (_skipSegment != null) {
        _clearSkipSegment();
      }
      return;
    }
    if (result.shouldAsk && result.isNew && result.segment != null) {
      final isOutro = result.segment!.type == MediaSegmentType.outro;
      if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
        _presentNextUpOverlay();
        return;
      }
      setState(() {
        _skipSegment = result.segment;
        _skipTo = skipTo;
        _controlsVisible = false;
      });
      _hideTimer?.cancel();
      _scheduleSkipSegmentAutoHide();
      _focusTvSkipSegment();
    } else if (result.isNone && _skipSegment != null) {
      _clearSkipSegment();
    }
  }

  void _checkNextUp(Duration position) {
    final showNextUp = _shouldShowNextUpOverlay();
    if (!showNextUp && !_shouldShowNextAirDate()) {
      return;
    }

    final nextUpBehavior = _prefs.get(UserPreferences.nextUpBehavior);

    final duration = _state.duration;
    if (duration <= Duration.zero) return;

    final remaining = duration - position;
    final threshold = nextUpBehavior == NextUpBehavior.extended
        ? const Duration(seconds: 1)
        : const Duration(milliseconds: 500);

    final activeSegment = _segmentService.activeSegment;
    final inOutro = activeSegment?.type == MediaSegmentType.outro;
    if (inOutro && remaining > threshold) {
      return;
    }

    if (remaining <= threshold) {
      showNextUp ? _presentNextUpOverlay() : _presentNextAirDate();
    }
  }

  /// Looks up when the series' next episode airs, for an episode the queue has
  /// nothing after.
  Future<void> _loadNextAirDate() async {
    final lookup = ++_nextAirDateLookup;
    _nextAirDate = null;
    final item = _queue.currentItem;
    if (item is! AggregatedItem || _hasDistinctQueueNextItem()) return;
    final next = await lookUpNextAirDate(
      item,
      client: _clientForItem(item),
      prefs: _prefs,
    );
    if (mounted && lookup == _nextAirDateLookup) _nextAirDate = next;
  }

  bool _shouldShowNextAirDate() =>
      _nextAirDate != null &&
      !_areSeekPromptsSuppressed() &&
      _prefs.get(UserPreferences.nextUpBehavior) != NextUpBehavior.disabled &&
      !_nextUpDismissed &&
      !_showNextUp &&
      !_hasDistinctQueueNextItem();

  void _presentNextAirDate() {
    // Holds the player on the last frame so the card isn't closed with it.
    _manager.suppressAutoNext = true;
    _resetSkipSegmentAutoHide();
    setState(() {
      _showNextUp = true;
      _nextUpItem = null;
      _controlsVisible = false;
      _skipSegment = null;
      _skipTo = null;
    });
    _hideTimer?.cancel();
    _focusNextUpPlay();
  }

  bool _shouldShowNextUpOverlay() {
    final nextUpBehavior = _prefs.get(UserPreferences.nextUpBehavior);
    if (_areSeekPromptsSuppressed() ||
        nextUpBehavior == NextUpBehavior.disabled ||
        _nextUpDismissed ||
        _showNextUp) {
      return false;
    }

    if (_isPrerollQueueItem(_queue.currentItem)) {
      return false;
    }

    return _nextUpCandidate() != null;
  }

  bool _isEligibleNextQueueItem(dynamic item) {
    if (item is AggregatedItem) {
      return isEligibleNextEpisodeCandidate(item);
    }
    if (item is Map) {
      return isEligibleNextEpisodeCandidateRaw(item.cast<String, dynamic>());
    }
    return true;
  }

  bool _hasDistinctQueueNextItem() {
    if (!_queue.hasNext) {
      return false;
    }

    // Treat repeat-all wraparound as "no real next episode" for Next Up.
    final currentIndex = _queue.currentIndex;
    if (currentIndex < 0 || currentIndex >= _queue.length - 1) {
      return false;
    }

    final nextItem = _queue.peekNext;
    if (nextItem == null) {
      return false;
    }

    if (!_isEligibleNextQueueItem(nextItem)) {
      return false;
    }

    final currentId = _itemIdForQueueItem(_queue.currentItem);
    final nextId = _itemIdForQueueItem(nextItem);
    if (currentId != null && nextId != null && currentId == nextId) {
      return false;
    }

    return true;
  }

  AggregatedItem? _nextUpCandidate() {
    if (!_hasDistinctQueueNextItem()) {
      return null;
    }

    final nextItem = _queue.peekNext;
    return nextItem is AggregatedItem ? nextItem : null;
  }

  void _presentNextUpOverlay() {
    if (!_shouldShowNextUpOverlay()) return;

    final nextItem = _nextUpCandidate();
    if (nextItem == null) return;

    _manager.suppressAutoNext = true;
    _resetSkipSegmentAutoHide();
    setState(() {
      _showNextUp = true;
      _nextUpItem = nextItem;
      _controlsVisible = false;
      _skipSegment = null;
      _skipTo = null;
    });
    _hideTimer?.cancel();
    _focusNextUpPlay();
  }

  Future<void> _handleNextUpPlay() async {
    if (_isNextUpAdvancing) return;
    if (!_hasDistinctQueueNextItem()) {
      _handleNextUpCancel();
      return;
    }
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _isNextUpAdvancing = true;
    setState(() => _showNextUp = false);
    try {
      if (!await _checkStillWatching()) return;
      // The next item, not the next chapter, even when the card came up
      // during one.
      await _manager.nextInQueueAsFinished();
    } finally {
      _isNextUpAdvancing = false;
    }
  }

  void _handleNextUpDismiss() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _manager.suppressAutoNext = false;
    setState(() {
      _showNextUp = false;
      _nextUpDismissed = true;
    });
  }

  void _handleNextUpCancel() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _markCurrentItemPlayedForOutroSkip();
    setState(() {
      _showNextUp = false;
      _nextUpDismissed = true;
    });
    unawaited(_exitPlayback(finished: true));
  }

  void _focusNextUpPlay({int attempt = 0}) {
    if (!_showNextUp) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_showNextUp) return;
      if (ModalRoute.of(context)?.isCurrent != true) return;
      if (_tvNextUpPlayFocus.context != null) {
        _tvNextUpPlayFocus.requestFocus();
        return;
      }
      if (attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusNextUpPlay(attempt: attempt + 1);
        });
      }
    });
  }

  /// A viewer reaching for the remote has answered the prompt's question.
  void _noteViewerActivity() => _consecutiveEpisodes = 0;

  /// Returns false when the caller should drop the queue advance it was about
  /// to make, because the viewer chose to stop or the queue already moved.
  Future<bool> _checkStillWatching() async {
    final behavior = _prefs.get(UserPreferences.stillWatchingBehavior);
    if (behavior == StillWatchingBehavior.disabled) return true;
    if (_consecutiveEpisodes < behavior.episodes) return true;

    final pendingItem = _queue.currentItem;
    _manager.pause();
    final shouldContinue = await StillWatchingDialog.show(context);
    if (!mounted) return false;
    // A group or remote can move the queue while the prompt is up. Stop still
    // stops then, but only the episode it asked about counts as finished.
    final sameItem = identical(_queue.currentItem, pendingItem);
    if (shouldContinue != true) {
      if (sameItem) _markCurrentItemPlayedForOutroSkip();
      unawaited(_exitPlayback(finished: sameItem));
      return false;
    }

    _consecutiveEpisodes = 0;
    // The finished episode is deliberately not resumed. Replaying it lands a
    // late end of track callback on the manager, and once the advance below
    // clears suppressAutoNext that callback ends the session and closes the
    // screen, which looks like continue exiting playback. The advance starts
    // the next episode on its own.
    return sameItem;
  }

  // Skipping the credits counts as finishing, even when they start before the
  // server's own played threshold.
  void _markCurrentItemPlayedForOutroSkip([dynamic targetItem]) {
    final item = targetItem ?? _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return;
    if (_lastOutroMarkedItemId == itemId) return;
    _lastOutroMarkedItemId = itemId;
    try {
      final mutations = ItemMutationRepository(_clientForQueueItem(item));
      unawaited(mutations.setPlayed(itemId, isPlayed: true).catchError((_) {}));
      final raw = _rawDataForQueueItem(item);
      if (raw != null) {
        final existingUserData = raw['UserData'];
        final userData = existingUserData is Map<String, dynamic>
            ? existingUserData
            : (existingUserData is Map
                  ? existingUserData.cast<String, dynamic>()
                  : <String, dynamic>{});
        userData['Played'] = true;
        userData['PlaybackPositionTicks'] = 0;
        userData['PlayedPercentage'] = null;
        raw['UserData'] = userData;
      }
    } catch (_) {}
  }

  void _skipCurrentSegment() {
    // Ignore a Skip Segment press if Cinema Skip has since taken over.
    if (_isCurrentPreroll && _cinemaSkip.enabled) return;
    _noteViewerActivity();
    final replaceSkipOutroWithNextUp = _prefs.get(
      UserPreferences.replaceSkipOutroWithNextUp,
    );
    final isOutro =
        _skipSegment?.type == MediaSegmentType.outro ||
        _segmentService.activeSegment?.type == MediaSegmentType.outro;
    if (isOutro) _markCurrentItemPlayedForOutroSkip();
    if (replaceSkipOutroWithNextUp && isOutro && _shouldShowNextUpOverlay()) {
      final skipTo = _skipTo;
      if (skipTo != null) {
        unawaited(_seekDirect(skipTo));
      }
      _presentNextUpOverlay();
      return;
    }
    if (isOutro &&
        !_hasDistinctQueueNextItem() &&
        outroRunsToEnd(_skipTo, _state.duration)) {
      unawaited(_exitPlayback(finished: true));
      return;
    }

    if (_skipTo != null) {
      _seekDirect(_skipTo!);
    }
    _resetSkipSegmentAutoHide();
    setState(() {
      _skipSegment = null;
      _skipTo = null;
    });
    _showControls(focusSeekbar: true);
  }

  void _dismissSkipSegment() {
    _suppressBackNavigation(duration: const Duration(milliseconds: 500));
    _clearSkipSegment();
  }

  void _clearSkipSegment() {
    final hadFocus = _tvSkipSegmentFocus.hasFocus;
    _resetSkipSegmentAutoHide();
    setState(() {
      _skipSegment = null;
      _skipTo = null;
    });
    // Focus would be lost along with the button, so the controls take it.
    if (hadFocus && _controlsVisible) _focusPreferredTvOverlayTarget();
  }

  void _resetSkipSegmentAutoHide() {
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentAutoHideEnabled = false;
    _skipSegmentAutoHidePending = false;
  }

  /// Whether the skip button is currently drawn. While the auto-hide cooldown
  /// runs it stays up on its own; afterwards it rides along with the OSD.
  /// With auto-hide off it stays up until the segment ends.
  bool get _isSkipSegmentButtonVisible =>
      !(_isCurrentPreroll && _cinemaSkip.enabled) &&
      _skipSegment != null &&
      (!_skipSegmentAutoHideEnabled ||
          _skipSegmentAutoHidePending ||
          _controlsVisible);

  /// Hides the skip button after the user-configured cooldown. Once it has
  /// elapsed the button no longer clears the segment outright: it only hides
  /// while the OSD is up, and reappears whenever the OSD reappears.
  void _scheduleSkipSegmentAutoHide() {
    _skipSegmentAutoHideTimer?.cancel();
    _skipSegmentAutoHideTimer = null;
    _skipSegmentAutoHideEnabled = false;
    _skipSegmentAutoHidePending = false;
    final seconds = _prefs.get(UserPreferences.mediaSegmentAutoHide).seconds;
    if (seconds <= 0) return;
    _skipSegmentAutoHideEnabled = true;
    _skipSegmentAutoHidePending = true;
    _skipSegmentAutoHideTimer = Timer(Duration(seconds: seconds), () {
      _skipSegmentAutoHideTimer = null;
      if (!mounted || _skipSegment == null) return;
      _skipSegmentAutoHidePending = false;
      // If the OSD is hidden the button hides with it; if the OSD is up it
      // stays, and from now on it follows the OSD visibility.
      setState(() {});
    });
  }

  /// [finished] is for leaving by skipping the rest of the item: the stop
  /// then reports its end, so the server counts it played.
  Future<void> _exitPlayback({bool finished = false}) async {
    if (_isStopping) return;
    // A group or remote can move the queue during the awaits below, and only
    // the item exiting now counts as finished.
    final exitingItem = _queue.currentItem;
    setState(() {
      _isStopping = true;
    });
    _cancelTemporarySpeed();
    if (!PlatformDetection.isTV) _pipService.enableAutoPiP(false);
    if (_wasAlwaysOnTopOnEntry == false && _isAlwaysOnTop) {
      await _setAlwaysOnTop(false);
    }
    if (PlatformDetection.useDesktopUi &&
        _wasDesktopFullscreenOnEntry == false) {
      final isFullscreen = await FullscreenHelper.isFullscreen();
      if (isFullscreen) {
        await _setDesktopFullscreen(false);
      }
    }
    await _restoreSystemUiForExit();
    if (mounted) {
      _dismissTopOverlayRouteIfAny();
      setState(() {
        _readyToPop = true;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _cancelPopAfterBackKeyUp = runAfterBackKeyUp(_popPlayerRoute);
      });
    }
    unawaited(
      finished && identical(_queue.currentItem, exitingItem)
          ? _manager.stopAsFinished()
          : _manager.stop(userInitiated: false),
    );
  }

  /// Shrinks the player into the bar along the bottom of the app. Playback
  /// keeps running and the bar's thumbnail takes the picture over, so this
  /// leaves exactly like [_exitPlayback] minus the stop.
  bool get _canMinimize =>
      VideoMiniPlayerController.isSupported &&
      !_isCurrentPreroll &&
      _castService.activeKind == null &&
      _bringupState.phase == PlaybackBringupPhase.ready;

  Future<void> _minimizePlayer() async {
    if (_isStopping || !_canMinimize) return;
    setState(() {
      _isStopping = true;
    });
    // Set before the awaits below: if the route goes away during them, the
    // dispose that skips the stop still leaves a bar to control playback.
    _isMinimizing = true;
    VideoMiniPlayerController.instance.minimize(screen: this);
    // The next up card goes with the screen, and a pending card would keep
    // the manager from advancing on its own.
    _manager.suppressAutoNext = false;
    _showNextUp = false;
    if (_wasAlwaysOnTopOnEntry == false && _isAlwaysOnTop) {
      await _setAlwaysOnTop(false);
    }
    if (PlatformDetection.useDesktopUi &&
        _wasDesktopFullscreenOnEntry == false) {
      final isFullscreen = await FullscreenHelper.isFullscreen();
      if (isFullscreen) {
        await _setDesktopFullscreen(false);
      }
    }
    await _restoreSystemUiForExit();
    if (!mounted) return;
    _dismissTopOverlayRouteIfAny();
    setState(() {
      _readyToPop = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _popPlayerRoute();
    });
  }

  void _popPlayerRoute() {
    // Newer Android sends the system back before the key up reaches here, and
    // that back has already popped the player.
    if (ModalRoute.of(context)?.isCurrent == false) return;
    if (context.canPop()) {
      context.pop();
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _restoreSystemUiForExit() async {
    setImmersive(false);
    // Safari has no screen.orientation.unlock(), so on web this never
    // completes and waiting on it would leave the player stuck.
    final unlock = SystemChrome.setPreferredOrientations([]);
    if (!kIsWeb) await unlock;
  }

  void _updateDisplayPlaying(bool playing) {
    _displayPlayingDebounce?.cancel();
    _displayPlayingDebounce = null;
    if (playing) {
      if (!_displayPlaying && mounted) {
        setState(() => _displayPlaying = true);
      }
      return;
    }
    // The wait rides out a drop nobody asked for, like a buffering blip. A
    // pause the viewer asked for flips the button at once. The engine's own
    // intent decides when it reports one, the manager's record otherwise.
    final pauseAsked = _state.playWhenReady == null
        ? _manager.viewerPaused
        : _state.playWhenReady == false;
    if (pauseAsked) {
      if (_displayPlaying && mounted) {
        setState(() => _displayPlaying = false);
        _clearControlsForPausedDescription();
      }
      return;
    }
    final delay = _state.isBuffering
        ? const Duration(milliseconds: 600)
        : const Duration(milliseconds: 200);
    _displayPlayingDebounce = Timer(delay, () {
      if (mounted && !_state.isPlaying) {
        setState(() => _displayPlaying = false);
        _clearControlsForPausedDescription();
      }
    });
  }

  /// A pause with a description card clears the controls at once, so the card
  /// shows as soon as the player reads as paused.
  void _clearControlsForPausedDescription() {
    if (_controlsVisible && !_isSeeking && _hasPausedDescriptionCard) {
      _scheduleHide(delay: Duration.zero);
    }
  }

  void _startEndsAtTicker() {
    _endsAtTicker?.cancel();
    _endsAtTicker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted ||
          !_controlsVisible ||
          _isOsdLocked ||
          _isCurrentPreroll ||
          _state.duration <= Duration.zero) {
        return;
      }
      _clockTick.value++;
    });
  }

  void _scheduleHide({Duration? delay}) {
    _hideTimer?.cancel();
    final hideDelay = delay ?? _prefs.resolveControlsHideDelay();
    _hideTimer = Timer(hideDelay, () {
      if (!mounted) return;
      // Closing a dialog gives focus back to the button that opened it, so the
      // controls stay up while one is open.
      if (_routeCovered) {
        _scheduleHide(delay: hideDelay);
        return;
      }
      // While a controller is walking the OSD buttons, keep the controls up
      // instead of hiding them from under the focused button. TV keeps its
      // existing timed hide.
      final focused = FocusManager.instance.primaryFocus;
      if (!PlatformDetection.isTV &&
          _controllerUiActive &&
          focused != null &&
          focused != _overlayFocus &&
          focused != FocusManager.instance.rootScope) {
        _scheduleHide(delay: hideDelay);
        return;
      }
      if (!_state.isPlaying && !_hasPausedDescriptionCard) return;
      setState(() => _controlsVisible = false);
    });
  }

  bool get _kidsMode => _prefs.get(UserPreferences.kidsModeEnabled);

  /// Whether OSD buttons use the controller/keyboard focus treatment (focus
  /// ring, D-pad stepping and click activation). On Android and Windows this
  /// is on by default, so a controller connected by Bluetooth or hot-plugged
  /// later can drive the player immediately.
  bool get _osdFocusButtons =>
      PlatformDetection.isTV ||
      (_prefs.get(UserPreferences.gamepadNavigationEnabled) &&
          (PlatformDetection.isAndroid || PlatformDetection.isWindows));

  /// Whether a controller (or TV remote) is actually driving the UI right
  /// now, so automatic focus moves only happen when something can use them.
  bool get _controllerUiActive =>
      PlatformDetection.isTV ||
      (_prefs.get(UserPreferences.gamepadNavigationEnabled) &&
          (PlatformDetection.isAndroid || PlatformDetection.isWindows) &&
          GamepadConnectionStatus.connected.value);

  void _onGamepadStatusChanged() {
    if (mounted) setState(() {});
  }

  /// Key events that came from a controller rather than a keyboard.
  ///
  /// Desktop pads are synthesised by GamepadNavigationScope and carry a
  /// private physical-key range; Android pads arrive as real key events whose
  /// deviceType names the pad/d-pad source.
  bool _isGamepadSourced(KeyEvent event) =>
      GamepadKeySynthesizer.isRemote(event.physicalKey) ||
      GamepadKeySynthesizer.isSynthetic(event.physicalKey) ||
      isGamepadKeyEvent(event);

  // The paused description covers the picture where the controls sit, so
  // with one to show the controls still hide while paused and it shows once
  // they do.
  bool get _hasPausedDescriptionCard =>
      !_kidsMode &&
      _bringupState.phase == PlaybackBringupPhase.ready &&
      _prefs.get(UserPreferences.showDescriptionOnPause) &&
      _currentItemDescription() != null;

  void _onSeekbarFocusChange() {
    if (mounted) setState(() => _seekbarFocused = _tvSeekbarFocus.hasFocus);
  }

  void _focusTvPrimaryButton() {
    if (!_controllerUiActive) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controlsVisible) return;
      _primaryPlayFocus.requestFocus();
    });
  }

  // After a transport action from a remote key, reveal the OSD and focus the
  // seekbar when it was hidden, or the primary button when it was already up.
  void _revealControlsAfterTransport() {
    if (!_controlsVisible) {
      _showControls(focusSeekbar: true);
    } else {
      _showControls();
      _focusTvPrimaryButton();
    }
  }

  void _focusTvSeekbar({int attempt = 0}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controlsVisible || _isOsdLocked) return;
      // A retry lands a few frames late, so a press may already have moved
      // focus on to the buttons. It stays there.
      if (attempt > 0 && FocusManager.instance.primaryFocus != _overlayFocus) {
        return;
      }
      _tvSeekbarFocus.requestFocus();

      if (!_tvSeekbarFocus.hasFocus && attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusTvSeekbar(attempt: attempt + 1);
        });
      }
    });
  }

  void _focusTvSkipSegment({int attempt = 0}) {
    if (!_controllerUiActive ||
        _routeCovered ||
        (!_isSkipSegmentButtonVisible && !_isCinemaSkipVisible)) {
      return;
    }
    final generation = _cinemaSkip.generation;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          _routeCovered ||
          generation != _cinemaSkip.generation ||
          (!_isSkipSegmentButtonVisible && !_isCinemaSkipVisible)) {
        return;
      }
      _tvSkipSegmentFocus.requestFocus();

      if (!_tvSkipSegmentFocus.hasFocus && attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _focusTvSkipSegment(attempt: attempt + 1);
        });
      }
    });
  }

  void _focusPreferredTvOverlayTarget() {
    if (!_controllerUiActive) return;
    if (_showNextUp) {
      _focusNextUpPlay();
      return;
    }
    if (_isSkipSegmentButtonVisible || _isCinemaSkipVisible) {
      _focusTvSkipSegment();
      return;
    }
    // The kid controls have no seek bar, so Play takes the focus.
    if (_kidsMode) {
      _focusTvPrimaryButton();
      return;
    }
    _focusTvSeekbar();
  }

  void _showControls({bool focusSeekbar = false}) {
    if (_isCurrentPreroll) {
      _syncPrerollOsdState();
      return;
    }
    final wasVisible = _controlsVisible;
    setState(() => _controlsVisible = true);
    if (!wasVisible) {
      _prefetchTrickplayDirectional(_state.position, forward: true);
    }
    _scheduleHide();
    if (focusSeekbar) {
      _focusPreferredTvOverlayTarget();
    }
  }

  void _toggleControls() {
    if (_isCurrentPreroll) {
      _syncPrerollOsdState();
      _cinemaSkip.reveal();
      return;
    }
    if (_isOsdLocked) {
      _showControls();
      return;
    }
    if (_controlsVisible) {
      _hideTimer?.cancel();
      setState(() => _controlsVisible = false);
    } else {
      _showControls();
    }
  }

  bool _dismissTopOverlayRouteIfAny() {
    final currentRoute = ModalRoute.of(context);
    if (currentRoute == null) return false;

    final navigator = Navigator.of(context);
    var dismissed = false;
    navigator.popUntil((route) {
      if (route == currentRoute) return true;
      dismissed = true;
      return false;
    });
    return dismissed;
  }

  bool _dismissControlsOrOverlays() {
    if (_isCinemaSkipVisible) {
      _dismissCinemaSkip();
      return true;
    }
    if (_showNextUp) {
      _handleNextUpDismiss();
      return true;
    }
    if (_isSkipSegmentButtonVisible) {
      _dismissSkipSegment();
      return true;
    }
    if (_dismissTopOverlayRouteIfAny()) {
      return true;
    }
    if (_controlsVisible) {
      _suppressBackNavigation(duration: const Duration(milliseconds: 500));
      _hideTimer?.cancel();
      setState(() => _controlsVisible = false);
      return true;
    }
    return false;
  }

  // A skip, a chapter jump or a segment skip lands somewhere the scrub
  // session knows nothing about. Left alone, the session would commit its
  // stale target the next time play is pressed, so it is dropped here and
  // the seek goes straight through.
  Future<void> _seekDirect(Duration target) {
    _dropScrubSession(resume: true);
    _directSeekTarget = target;
    _directSeekSettle?.cancel();
    _directSeekSettle = Timer(
      _scrubSeekConvergeTimeout,
      () => _directSeekTarget = null,
    );
    return _manager.seekTo(target);
  }

  // The player reports its new position a moment after a seek, so a quick
  // follow-up seek has to start from where the last one was going.
  Duration get _seekBasePosition {
    final target = _directSeekTarget;
    final live = _transportPosition;
    if (target == null ||
        (live - target).abs() <= _scrubSeekConvergeTolerance) {
      return live;
    }
    return target;
  }

  void _dropScrubSession({required bool resume}) {
    if (_pendingScrubSeekTarget == null &&
        !_isPausedScrubActive &&
        !_isSeeking) {
      return;
    }
    _scrubSeekCommitId++;
    _pendingScrubSeekTarget = null;
    _isPausedScrubActive = false;
    final wasPlaying = _wasPlayingBeforeScrubPause;
    _wasPlayingBeforeScrubPause = false;
    if (resume && wasPlaying) unawaited(_manager.resume());
    if (mounted) setState(() => _isSeeking = false);
  }

  void _seekRelative(int ms, {bool showControls = true}) {
    _noteViewerActivity();
    _suppressSeekPrompts();
    final from = _seekBasePosition;
    final target = from + Duration(milliseconds: ms);
    final clamped = Duration(
      milliseconds: target.inMilliseconds.clamp(
        0,
        _state.duration.inMilliseconds,
      ),
    );
    _prefetchTrickplayDirectional(clamped, forward: ms > 0);
    _noteSeekForSubtitles(from, clamped);
    _seekDirect(clamped);
    _lastSeekTime = DateTime.now();
    if (showControls) {
      _showControls();
    }
  }

  // While a released commit is still converging, the pending target is
  // already null but _state.position still reads pre-seek. A quick follow-up
  // press or swipe based on it would jump back to the old position.
  Duration get _scrubBasePosition =>
      _pendingScrubSeekTarget ??
      (_isSeeking ? _lastScrubCommitTarget : null) ??
      _seekBasePosition;

  void _seekRelativeAccumulate(int ms) {
    _noteViewerActivity();
    _suppressSeekPrompts();
    final target = _scrubBasePosition + Duration(milliseconds: ms);
    _prefetchTrickplayDirectional(target, forward: ms > 0);
    _accumulateScrub(target);
  }

  bool get _hasTrickplayPreview =>
      _prefs.get(UserPreferences.trickPlayMode) != TrickplayMode.disabled &&
      (_trickplayInfo?.isValid ?? false);

  bool get _pauseDuringScrub =>
      _hasTrickplayPreview &&
      _prefs.get(UserPreferences.trickPlayPauseWhileScrubbing);

  // Pauses playback once per scrub session so the trickplay preview has a
  // stable frozen reference, unless the setting is off. Without a preview,
  // scrubbing leaves playback untouched. The Slider path resumes after its
  // committed seek converges and the D-pad path stays paused until the user
  // presses play. Callers gate this on _pendingScrubSeekTarget being null
  // (see _accumulateScrub), not on _isSeeking - _isSeeking can still be true
  // from an OLDER commit that hasn't finished converging yet when a brand new
  // gesture starts (release, then press again quickly), and that stale state
  // must not block this new gesture's own setup.
  void _beginScrub() {
    // Dragging fires PointerMoveEvents, not hover events, so stale
    // _hoverPosition must be cleared or it flashes the wrong preview on drag end.
    _hoverPosition = null;
    // Invalidates any older in-flight _commitScrubSeek the moment a new
    // gesture starts (not just when a new gesture commits) - otherwise that
    // old commit's eventual convergence can clear _isSeeking (or fire
    // resume()) out from under this new, still-active gesture, snapping the
    // frozen timeline back to live position mid-hold.
    _scrubSeekCommitId++;
    if (_hasTrickplayPreview) {
      _prefetchAllTrickplaySheets(_state.position);
      if (_pauseDuringScrub) {
        _isPausedScrubActive = true;
        // If an earlier still-resolving commit already paused playback for
        // this chain of overlapping gestures, _wasPlayingBeforeScrubPause is
        // already correctly true. Re-reading the player's state now would see
        // "paused" and wrongly conclude nothing needs resuming later.
        // isPlaying reads false while the seek from a Left or Right press with
        // the controls hidden is still buffering, so this checks isPaused.
        if (!_wasPlayingBeforeScrubPause) {
          _wasPlayingBeforeScrubPause = !_state.isPaused;
          if (_wasPlayingBeforeScrubPause) {
            _manager.pause();
          }
        }
      }
    }
  }

  // Purely visual - moves the frozen scrub target without touching the
  // backend; the session's one real seek fires in _commitPendingScrub.
  void _accumulateScrub(Duration target, {bool showControls = true}) {
    final clamped = Duration(
      milliseconds: target.inMilliseconds.clamp(
        0,
        _state.duration.inMilliseconds,
      ),
    );
    if (_pendingScrubSeekTarget == null) {
      _beginScrub();
    }
    setState(() {
      _pendingScrubSeekTarget = clamped;
      _isSeeking = true;
      _seekValue = clamped.inMilliseconds.toDouble();
    });
    if (showControls) {
      _showControls();
    }
  }

  /// Commits whatever scrub target is pending as the one real seek for this
  /// session. Called on Slider drag-end and on play during a paused D-pad
  /// scrub session - the actual "go" signals, not a timer guess.
  void _commitPendingScrub() {
    _noteViewerActivity();
    _isPausedScrubActive = false;
    final pendingTarget = _pendingScrubSeekTarget;
    if (pendingTarget == null) return;
    _pendingScrubSeekTarget = null;
    _lastScrubCommitTarget = pendingTarget;
    _noteSeekForSubtitles(_transportPosition, pendingTarget);
    unawaited(_commitScrubSeek(pendingTarget));
  }

  void _noteSeekForSubtitles(Duration from, Duration to) {
    if (_castOwnsTransport) return;
    _rewindSubtitles.onSeek(
      from,
      to,
      streams: _currentPlaybackMediaStreams(),
      preferredIndex: _quickSubtitles.indexBeforeOff,
    );
  }

  // _isSeeking gates the seekbar between the frozen scrub target and the
  // live position stream (see _buildSeekbar). That stream only updates on
  // the backend's own periodic push, not on seekTo completion, so clearing
  // _isSeeking as soon as the seek is dispatched shows a stale pre-seek
  // position for one frame, then jumps again once the real update arrives.
  //
  // A second commit can still start before an earlier one's wait finishes
  // (e.g. a new gesture beginning right after the previous one committed).
  // Two failure modes if that overlap isn't handled explicitly:
  //  1. positionStream events aren't selective - during overlap the next
  //     one can be a stale event left over from an OLDER, already-abandoned
  //     commit, unrelated to this commit's own target. Waiting for a
  //     reading actually close to *this* target avoids that.
  //  2. An abandoned older commit reaching its resume()/isSeeking-clear
  //     after a newer commit has already taken over must not act at all -
  //     otherwise it can resume playback (or drop the freeze) on the newer
  //     commit's behalf, mid-seek. Checking commitId before every side
  //     effect (not just the final setState) prevents that.
  Future<void> _commitScrubSeek(Duration target) async {
    final commitId = ++_scrubSeekCommitId;
    try {
      await _manager.seekTo(target);
      _lastSeekTime = DateTime.now();
      // .timeout keeps this a real wall-clock deadline: while Strip mode
      // holds the player paused the position stream can go completely
      // silent, and a deadline only checked when an event arrives would
      // never fire.
      await _state.positionStream
          .firstWhere(
            (p) =>
                commitId != _scrubSeekCommitId ||
                (p - target).abs() <= _scrubSeekConvergeTolerance,
          )
          .timeout(_scrubSeekConvergeTimeout);
    } catch (_) {
      // Seek failed, or the real position never converged in time; fall
      // through so the UI doesn't stay frozen on the scrub target forever.
    }
    if (commitId != _scrubSeekCommitId) return;
    if (_wasPlayingBeforeScrubPause) {
      _wasPlayingBeforeScrubPause = false;
      unawaited(_manager.resume());
    }
    if (mounted) {
      setState(() => _isSeeking = false);
    }
  }

  Future<void> _resumeWithConfiguredRewind() async {
    // Every resume control funnels through here. During a paused scrub
    // session, play means "commit the scrubbed target and go" (#1025's
    // press-play-to-continue), not resume-at-the-old-position.
    if (_isPausedScrubActive) {
      _wasPlayingBeforeScrubPause = true;
      _commitPendingScrub();
      return;
    }
    final rewindMs = _prefs.get(UserPreferences.unpauseRewindDuration);
    if (rewindMs > 0) {
      final rewind = Duration(milliseconds: rewindMs);
      final current = _transportPosition;
      final target = current > rewind ? current - rewind : Duration.zero;
      try {
        await _manager.seekTo(target);
      } catch (_) {}
    }
    await _manager.resume();
  }

  void _togglePlayPause() {
    _noteViewerActivity();
    if (_castOwnsTransport
        ? castReportsPlaying(_castService)
        : _state.isPlaying) {
      _manager.pause();
      return;
    }
    _resumeWithConfiguredRewind();
  }

  // A Watch Party's drift nudge sets rates like 1.0399999618530273, so the
  // label rounds to two places.
  String get _speedLabel =>
      ((_state.playbackSpeed * 100).round() / 100).toString();

  // Space is a tap to toggle play/pause and a hold for temporary speed, on
  // any platform with a hardware keyboard.
  bool _isTvTemporarySpeedKey(LogicalKeyboardKey key) {
    return key == LogicalKeyboardKey.space ||
        (PlatformDetection.isTV && key == LogicalKeyboardKey.mediaPause);
  }

  // A dialog that takes focus mid-hold never delivers the key-up.
  void _onOverlayFocusChanged() {
    if (_overlayFocus.hasFocus) return;
    _ccLongPressTimer?.cancel();
    if (_tvTemporarySpeedHoldKey == null) return;
    setState(_cancelTemporarySpeed);
  }

  bool _canUseTemporarySpeed() {
    if (_castService.activeKind != null) return false;
    if (_isCurrentPreroll) return false;
    if (_isOsdLocked) return false;
    if (!_state.isPlaying) return false;
    if (_syncPlayManager?.state.enabled == true) return false;
    if (_watchParty?.controlsPlayback == true) return false;
    return true;
  }

  KeyEventResult _handleTvTemporarySpeedKeyDownOrRepeat(KeyEvent event) {
    final key = event.logicalKey;
    if (!_isTvTemporarySpeedKey(key)) {
      return KeyEventResult.ignored;
    }

    if (event is KeyRepeatEvent) {
      return KeyEventResult.handled;
    }

    // A touch hold already owns the speed and its restore value.
    if (_temporarySpeedActive) return KeyEventResult.handled;

    if (!_canUseTemporarySpeed()) {
      return KeyEventResult.ignored;
    }

    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldKey = key;
    _temporarySpeedActive = false;
    _temporarySpeedRestore = null;
    _tvTemporarySpeedHoldTimer = Timer(_tvTemporarySpeedHoldDelay, () {
      unawaited(_activateTvTemporarySpeedHold(key));
    });
    return KeyEventResult.handled;
  }

  KeyEventResult _handleTvTemporarySpeedKeyUp(KeyUpEvent event) {
    final key = event.logicalKey;
    if (!_isTvTemporarySpeedKey(key) || _tvTemporarySpeedHoldKey != key) {
      return KeyEventResult.ignored;
    }

    final didTriggerHold = _temporarySpeedActive;
    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldTimer = null;
    _tvTemporarySpeedHoldKey = null;

    if (didTriggerHold) {
      setState(_cancelTemporarySpeed);
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.mediaPause) {
      _manager.pause();
      _showControls();
      _focusTvPrimaryButton();
    } else {
      _togglePlayPause();
      _revealControlsAfterTransport();
    }
    return KeyEventResult.handled;
  }

  Future<void> _activateTvTemporarySpeedHold(LogicalKeyboardKey key) async {
    if (!mounted || _tvTemporarySpeedHoldKey != key) return;
    if (!_canUseTemporarySpeed()) return;
    await _startTemporarySpeed();
  }

  Future<void> _startTemporarySpeed() async {
    setState(() => _temporarySpeedActive = true);
    _temporarySpeedRestore ??= _state.playbackSpeed;

    if ((_state.playbackSpeed - _temporarySpeed).abs() < 0.001) {
      return;
    }

    try {
      await _manager.setPlaybackSpeed(_temporarySpeed);
    } catch (_) {}
  }

  Future<void> _restoreTemporarySpeed(double speed) async {
    try {
      await _manager.setPlaybackSpeed(speed);
    } catch (_) {}
  }

  void _cancelTemporarySpeed() {
    _tvTemporarySpeedHoldTimer?.cancel();
    _tvTemporarySpeedHoldTimer = null;
    _tvTemporarySpeedHoldKey = null;

    final shouldRestore = _temporarySpeedActive;
    final restoreSpeed = _temporarySpeedRestore;

    _temporarySpeedActive = false;
    _temporarySpeedRestore = null;

    if (shouldRestore && restoreSpeed != null) {
      unawaited(_restoreTemporarySpeed(restoreSpeed));
    }
  }

  int _accelerateSeekStep(int baseMs, KeyEvent event) {
    final key = event.logicalKey;
    if (event is KeyDownEvent) {
      _seekDirection = key;
      _seekRepeatCount = 0;
      return baseMs;
    }
    if (event is KeyRepeatEvent) {
      if (_seekDirection != key) {
        _seekDirection = key;
        _seekRepeatCount = 0;
        return baseMs;
      }
      _seekRepeatCount++;
      if (_seekRepeatCount > 18) return baseMs * 12;
      if (_seekRepeatCount > 10) return baseMs * 6;
      if (_seekRepeatCount > 4) return baseMs * 2;
      return baseMs;
    }
    return baseMs;
  }

  void _resetSeekAcceleration() {
    _seekDirection = null;
    _seekRepeatCount = 0;
  }

  /// The first step lands now through [firstStep], and the rest scrub on a
  /// timer until the key comes up, or after ten seconds in case the release
  /// never arrives.
  bool _beginHeldSeek(KeyEvent event, ValueChanged<int> firstStep) {
    final key = event.logicalKey;
    if (event is! KeyDownEvent || key == _heldSeekKey) return false;
    _endHeldSeek();
    final back = key == LogicalKeyboardKey.arrowLeft;
    _heldSeekKey = key;
    _heldSeekBaseMs = _prefs.get(
      back ? UserPreferences.skipBackLength : UserPreferences.skipForwardLength,
    );
    _heldSeekCount = 1;
    firstStep(back ? -_heldSeekBaseMs : _heldSeekBaseMs);
    _heldSeekTimer = Timer(_heldSeekStartDelay, () {
      _stepHeldSeek();
      if (_heldSeekKey == null) return;
      _heldSeekTimer = Timer.periodic(_heldSeekStepEvery, (timer) {
        if (_heldSeekStartDelay + _heldSeekStepEvery * timer.tick >
            _heldSeekLimit) {
          _endHeldSeek();
          return;
        }
        _stepHeldSeek();
      });
    });
    return true;
  }

  void _stepHeldSeek() {
    if (!_clickpadSeekAllowed) {
      _endHeldSeek();
      _dropScrubSession(resume: false);
      return;
    }
    final ms = heldSeekStepMs(_heldSeekBaseMs, ++_heldSeekCount);
    _seekRelativeAccumulate(
      _heldSeekKey == LogicalKeyboardKey.arrowLeft ? -ms : ms,
    );
  }

  void _endHeldSeek() {
    _heldSeekTimer?.cancel();
    _heldSeekTimer = null;
    _heldSeekKey = null;
  }

  bool get _clickpadSeekAllowed => _prefs
      .get(UserPreferences.appleTvClickpadSeekMode)
      .allowsSeek(controlsVisible: _controlsVisible, playing: !_state.isPaused);

  SubtitleViewConfiguration _buildSubtitleConfig() =>
      buildSubtitleViewConfiguration(
        context: context,
        prefs: _prefs,
        resolution: _manager.currentResolution,
        subtitleStreamIndex: _manager.subtitleStreamIndex,
      );

  (SubtitleStyle, bool, bool)? _lastSubtitleStyle;

  /// [force] pushes even when nothing changed, for a new stream or backend.
  void _applySubtitleStyle({bool force = false}) {
    final backend = _activeBackend;
    if (backend == null) return;

    final style = SubtitleStyle.forResolution(
      _prefs,
      _manager.currentResolution,
    );
    final embeddedStyles = _prefs.get(
      UserPreferences.subtitlesUseEmbeddedStyles,
    );
    final embeddedFontSizes = _prefs.get(
      UserPreferences.subtitlesUseEmbeddedFontSizes,
    );
    // Every preference write lands here and a push costs several native round
    // trips, so most calls have nothing to do.
    final next = (style, embeddedStyles, embeddedFontSizes);
    if (!force && next == _lastSubtitleStyle) return;
    _lastSubtitleStyle = next;

    // Embedded-style overrides are Media3-specific (Android only) and live on
    // the Media3PlayerBackend's wider signature, not the base PlayerBackend.
    if (backend is Media3PlayerBackend) {
      unawaited(
        backend.configureSubtitleStyle(
          textColor: style.textColor,
          backgroundColor: style.backgroundColor,
          strokeColor: style.strokeColor,
          fontSize: style.fontSize,
          fontWeight: style.fontWeight,
          verticalOffset: style.verticalOffset,
          strokeScale: style.strokeScale,
          shadowColor: style.shadowColor,
          shadowOffset: style.shadowOffset,
          shadowBlur: style.shadowBlur,
          fontFamily: style.fontFamily,
          applyEmbeddedStyles: embeddedStyles,
          applyEmbeddedFontSizes: embeddedFontSizes,
        ),
      );
    } else {
      // MediaKit caches the primary font size synchronously before its first
      // native await. Start the primary update first so the relative secondary
      // scale is calculated against the new size rather than the previous one.
      unawaited(
        backend.configureSubtitleStyle(
          textColor: style.textColor,
          backgroundColor: style.backgroundColor,
          strokeColor: style.strokeColor,
          fontSize: style.fontSize,
          fontWeight: style.fontWeight,
          verticalOffset: style.verticalOffset,
          strokeScale: style.strokeScale,
          shadowColor: style.shadowColor,
          shadowOffset: style.shadowOffset,
          shadowBlur: style.shadowBlur,
          fontFamily: style.fontFamily,
        ),
      );
    }
    unawaited(syncSecondarySubtitleStyle(_manager, _prefs));
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (_isCurrentPreroll) {
      if (_routeCovered && _cinemaSkip.enabled) return KeyEventResult.ignored;
      // A desktop keyboard uses the regular Escape and dismiss shortcuts.
      // Remote Back still hides Cinema Skip before leaving playback.
      if (_cinemaSkip.enabled &&
          PlatformDetection.useDesktopUi &&
          event is KeyDownEvent) {
        final desktopAction = _keyBindings.actionFor(
          event.logicalKey,
          shift: HardwareKeyboard.instance.isShiftPressed,
        );
        if (desktopAction == PlayerAction.escape) {
          unawaited(_leaveFullscreenOrPlayback());
          return KeyEventResult.handled;
        }
        if (desktopAction == PlayerAction.hideControls) {
          if (_dismissControlsOrOverlays()) _suppressHoverControls();
          return KeyEventResult.handled;
        }
      }

      if (event is KeyUpEvent) {
        final temporarySpeedResult = _handleTvTemporarySpeedKeyUp(event);
        if (temporarySpeedResult != KeyEventResult.ignored) {
          return temporarySpeedResult;
        }
        final isBackKey = event.logicalKey.isBackKey;
        if (isBackKey) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }

      if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
        return KeyEventResult.ignored;
      }

      if (event is KeyDownEvent) {
        final isBackKey = event.logicalKey.isBackKey;

        if (isBackKey) {
          if (_isCinemaSkipVisible) {
            _dismissCinemaSkip();
          } else if (!_isBackNavigationSuppressed()) {
            _exitPlayback();
          }
          return KeyEventResult.handled;
        }

        switch (event.logicalKey) {
          case LogicalKeyboardKey.mediaPlay:
            unawaited(_resumeWithConfiguredRewind());
            return KeyEventResult.handled;
          case LogicalKeyboardKey.mediaPause:
            _manager.pause();
            return KeyEventResult.handled;
          case LogicalKeyboardKey.mediaPlayPause:
          case LogicalKeyboardKey.space:
            _togglePlayPause();
            return KeyEventResult.handled;
          case LogicalKeyboardKey.enter:
          case LogicalKeyboardKey.select:
            if (_cinemaSkip.eligible) {
              _cinemaSkip.activate();
            } else {
              _togglePlayPause();
            }
            return KeyEventResult.handled;

          case LogicalKeyboardKey.arrowRight:
            _cinemaSkip.reveal();
            return KeyEventResult.handled;

          case LogicalKeyboardKey.mediaFastForward:
            if (_cinemaSkip.enabled) {
              _cinemaSkip.skip(requireVisible: false);
            } else {
              unawaited(_manager.next());
            }
            return KeyEventResult.handled;

          case LogicalKeyboardKey.mediaRewind:
            unawaited(_seekDirect(Duration.zero));
            _lastSeekTime = DateTime.now();
            unawaited(_manager.resume());
            return KeyEventResult.handled;

          default:
            return KeyEventResult.handled;
        }
      }

      if (event is KeyRepeatEvent) {
        return KeyEventResult.handled;
      }

      return KeyEventResult.ignored;
    }

    if (event is KeyUpEvent) {
      final temporarySpeedResult = _handleTvTemporarySpeedKeyUp(event);
      if (temporarySpeedResult != KeyEventResult.ignored) {
        return temporarySpeedResult;
      }
      final isBackKey = event.logicalKey.isBackKey;
      if (isBackKey) {
        // KeyUp for Back should be consumed to avoid a second route pop.
        return KeyEventResult.handled;
      }
      if (PlatformDetection.isTV && _controlsVisible && !_isOsdLocked) {
        _scheduleHide();
      }
      if (event.logicalKey == LogicalKeyboardKey.closedCaptionToggle &&
          _ccLongPressTimer?.isActive == true) {
        _ccLongPressTimer!.cancel();
        unawaited(_toggleSubtitlesQuick());
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft ||
          event.logicalKey == LogicalKeyboardKey.arrowRight) {
        _resetSeekAcceleration();
        if (event.logicalKey == _heldSeekKey) _endHeldSeek();
        // While the preview holds a paused frame the session survives
        // key-release and play is what commits. Otherwise release commits
        // directly.
        if (!_pauseDuringScrub) {
          if (_clickpadSeekAllowed) {
            _commitPendingScrub();
          } else {
            _dropScrubSession(resume: false);
          }
        }
      }
      return KeyEventResult.ignored;
    }
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    final temporarySpeedResult = _handleTvTemporarySpeedKeyDownOrRepeat(event);
    if (temporarySpeedResult != KeyEventResult.ignored) {
      return temporarySpeedResult;
    }

    final primaryFocus = FocusManager.instance.primaryFocus;
    final fromGamepad = _isGamepadSourced(event);
    final key = event.logicalKey;

    // Cross-platform controller playback shortcuts (Android handheld, Android
    // TV, and Windows). Direct shortcuts work immediately while watching AND
    // shoulder/face controls stay intuitive even while the OSD is open.
    if (fromGamepad) {
      // Dedicated controller buttons that work consistently whether the OSD is
      // hidden or visible (unless a modal dialog owns focus).
      if (event is KeyDownEvent) {
        if (key.isRightBumper) {
          if (_queue.hasNext) {
            unawaited(_manager.nextInQueue());
            _showPlayerToast(AppLocalizations.of(context).next);
          } else {
            unawaited(_manager.next());
            _showPlayerToast(AppLocalizations.of(context).next);
          }
          _triggerCenterFeedback(
            Icons.skip_next_rounded,
            label: AppLocalizations.of(context).next,
          );
          return KeyEventResult.handled;
        }
        if (key.isLeftBumper) {
          unawaited(_manager.previous());
          _showPlayerToast(AppLocalizations.of(context).playerTooltipPrevious);
          _triggerCenterFeedback(
            Icons.skip_previous_rounded,
            label: AppLocalizations.of(context).playerTooltipPrevious,
          );
          return KeyEventResult.handled;
        }
        if (key.isRightTrigger) {
          _skipWithIndicator(_prefs.get(UserPreferences.skipForwardLength));
          return KeyEventResult.handled;
        }
        if (key.isLeftTrigger) {
          _skipWithIndicator(-_prefs.get(UserPreferences.skipBackLength));
          return KeyEventResult.handled;
        }
        if (key.isGameButtonX || key == LogicalKeyboardKey.contextMenu) {
          if (_isCinemaSkipVisible) {
            _cinemaSkip.skip();
            return KeyEventResult.handled;
          }
          if (_isSkipSegmentButtonVisible) {
            _skipCurrentSegment();
            return KeyEventResult.handled;
          }
          if (_hasSubtitleChoices) {
            _showControls();
            _showTrackSelector(audio: false);
            return KeyEventResult.handled;
          }
        }
        if (key.isGameButtonY) {
          _cyclePlayerZoom();
          return KeyEventResult.handled;
        }
        if (key.isStartButton) {
          if (_controlsVisible) {
            _dismissControlsOrOverlays();
          } else {
            _showControls();
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted || !_controlsVisible || _showNextUp) return;
              _primaryPlayFocus.requestFocus();
            });
          }
          return KeyEventResult.handled;
        }
        if (key.isSelectButton) {
          setState(() => _playbackStatsVisible = !_playbackStatsVisible);
          return KeyEventResult.handled;
        }
      }

      // Gamepad B / Back always dismisses overlays -> hides OSD -> exits.
      if (key.isBackKey) {
        if (event is KeyRepeatEvent) return KeyEventResult.handled;
        if (_isBackNavigationSuppressed()) return KeyEventResult.handled;
        if (_dismissControlsOrOverlays()) return KeyEventResult.handled;
        _exitPlayback();
        return KeyEventResult.handled;
      }

      if (!PlatformDetection.isTV &&
          (key.isDirectional ||
              key == LogicalKeyboardKey.select ||
              key == LogicalKeyboardKey.gameButtonA ||
              key == LogicalKeyboardKey.enter)) {
        // Next Up owns navigation ahead of playback controls.
        if (_showNextUp) {
          if (key == LogicalKeyboardKey.arrowRight) {
            _tvNextUpDismissFocus.requestFocus();
          } else if (key == LogicalKeyboardKey.arrowLeft ||
              (primaryFocus != _tvNextUpPlayFocus &&
                  primaryFocus != _tvNextUpDismissFocus)) {
            _tvNextUpPlayFocus.requestFocus();
          } else if (key == LogicalKeyboardKey.select ||
              key == LogicalKeyboardKey.gameButtonA ||
              key == LogicalKeyboardKey.enter) {
            return KeyEventResult.ignored;
          }
          return KeyEventResult.handled;
        }
        if (_quickSubtitleUp(event)) return KeyEventResult.handled;

        // Direct Playback Mode (OSD hidden or focus on video surface):
        // - A: INSTANT Play/Pause, no questions asked!
        // - D-pad Right / Left: INSTANT skip forward / back!
        // - D-pad Down / Up: Reveal OSD & focus controls (Down -> Play/Options,
        //   Up -> Seekbar).
        if (!_controlsVisible || primaryFocus == _overlayFocus) {
          if (key == LogicalKeyboardKey.select ||
              key == LogicalKeyboardKey.gameButtonA ||
              key == LogicalKeyboardKey.enter) {
            if (event is KeyRepeatEvent) return KeyEventResult.handled;
            final willPause = _isPlayingShown;
            _togglePlayPause();
            _triggerCenterFeedback(
              willPause ? Icons.pause_rounded : Icons.play_arrow_rounded,
            );
            if (willPause) {
              _showControls();
            } else if (_controlsVisible) {
              _scheduleHide(delay: const Duration(milliseconds: 1200));
            }
            return KeyEventResult.handled;
          }
          if (key == LogicalKeyboardKey.arrowRight ||
              key == LogicalKeyboardKey.arrowLeft) {
            final isForward = key == LogicalKeyboardKey.arrowRight;
            final deltaMs = isForward
                ? _prefs.get(UserPreferences.skipForwardLength)
                : -_prefs.get(UserPreferences.skipBackLength);
            _skipWithIndicator(deltaMs);
            return KeyEventResult.handled;
          }
          // Up or Down opens the full OSD so all player options are reachable.
          final focusSeek = key == LogicalKeyboardKey.arrowUp;
          _showControls(focusSeekbar: focusSeek);
          if (!focusSeek) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted ||
                  !_controlsVisible ||
                  _showNextUp ||
                  ModalRoute.of(context)?.isCurrent != true) {
                return;
              }
              _primaryPlayFocus.requestFocus();
            });
          }
          return KeyEventResult.handled;
        }
        _scheduleHide();
        return KeyEventResult.ignored;
      }
    }

    if (PlatformDetection.isTV || fromGamepad) {
      // The timer does the stepping, so repeats would only move focus around
      // while the seek bar is still taking it.
      if (event is KeyRepeatEvent && event.logicalKey == _heldSeekKey) {
        return KeyEventResult.handled;
      }
      if (_showNextUp) {
        switch (event.logicalKey) {
          case LogicalKeyboardKey.arrowLeft:
            if (primaryFocus == _tvNextUpDismissFocus) {
              _tvNextUpPlayFocus.requestFocus();
            }
            return KeyEventResult.handled;
          case LogicalKeyboardKey.arrowRight:
            if (primaryFocus == _tvNextUpPlayFocus) {
              _tvNextUpDismissFocus.requestFocus();
            }
            return KeyEventResult.handled;
          case LogicalKeyboardKey.arrowUp:
          case LogicalKeyboardKey.arrowDown:
            return KeyEventResult.handled;
          default:
            break;
        }
      }

      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        if (primaryFocus == _tvSecondaryLastFocus) {
          if (_tvTransportFirstFocus.context != null) {
            _tvTransportFirstFocus.requestFocus();
          }
          return KeyEventResult.handled;
        }
        final isBoundaryFocus =
            primaryFocus == _tvTransportLastFocus ||
            primaryFocus == _tvSeekbarFocus;
        if (isBoundaryFocus && _isSkipSegmentButtonVisible) {
          _focusTvSkipSegment();
          return KeyEventResult.handled;
        }
        if (isBoundaryFocus || primaryFocus == _tvSkipSegmentFocus) {
          _showControls();
          return KeyEventResult.handled;
        }
      }

      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        if (primaryFocus == _tvSkipSegmentFocus) {
          if (_kidsMode) {
            _showControls();
            _focusTvPrimaryButton();
          } else {
            _focusTvSeekbar();
          }
          return KeyEventResult.handled;
        }
        if (primaryFocus == _tvTransportFirstFocus ||
            primaryFocus == _tvSecondaryFocus) {
          _showControls();
          return KeyEventResult.handled;
        }
      }

      switch (event.logicalKey) {
        case LogicalKeyboardKey.goBack:
        case LogicalKeyboardKey.escape:
        case LogicalKeyboardKey.browserBack:
        case LogicalKeyboardKey.gameButtonB:
        case LogicalKeyboardKey.backspace:
          if (event is KeyRepeatEvent) {
            return KeyEventResult.handled;
          }
          if (_isBackNavigationSuppressed()) {
            return KeyEventResult.handled;
          }
          if (_dismissControlsOrOverlays()) {
            return KeyEventResult.handled;
          }
          _exitPlayback();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.arrowLeft:
        case LogicalKeyboardKey.arrowRight:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            if (_kidsMode) {
              _showControls(focusSeekbar: true);
            } else if (!_clickpadSeekAllowed) {
              _clickpadBlockedKey = event.logicalKey;
              _showControls(focusSeekbar: true);
            } else if (_beginHeldSeek(
              event,
              (ms) => _seekRelative(ms, showControls: false),
            )) {
              _showControls(focusSeekbar: true);
            }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.arrowUp:
        case LogicalKeyboardKey.arrowDown:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (_quickSubtitleUp(event)) return KeyEventResult.handled;
          if (!_controlsVisible) {
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.select:
        case LogicalKeyboardKey.enter:
        case LogicalKeyboardKey.gameButtonA:
          if (_showNextUp) {
            return KeyEventResult.ignored;
          }
          if (!_controlsVisible) {
            final willPause = _isPlayingShown;
            _togglePlayPause();
            _triggerCenterFeedback(
              willPause ? Icons.pause_rounded : Icons.play_arrow_rounded,
            );
            _showControls(focusSeekbar: true);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        case LogicalKeyboardKey.mediaPlay:
          unawaited(_resumeWithConfiguredRewind());
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaPause:
          _manager.pause();
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaPlayPause:
        case LogicalKeyboardKey.space:
          _togglePlayPause();
          _revealControlsAfterTransport();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaStop:
          _exitPlayback();
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaTrackNext:
          unawaited(_manager.next());
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaTrackPrevious:
          unawaited(_manager.previous());
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaFastForward:
          _seekRelative(_prefs.get(UserPreferences.skipForwardLength));
          _showControls(focusSeekbar: PlatformDetection.isTV);
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaRewind:
          _seekRelative(-_prefs.get(UserPreferences.skipBackLength));
          _showControls(focusSeekbar: PlatformDetection.isTV);
          return KeyEventResult.handled;
        case LogicalKeyboardKey.closedCaptionToggle:
          // A short press toggles on release, holding opens the picker.
          if (_prefs.get(UserPreferences.quickSubtitleToggle)) {
            if (event is KeyDownEvent) {
              _ccLongPressTimer?.cancel();
              _ccLongPressTimer = Timer(const Duration(milliseconds: 450), () {
                if (_hasSubtitleChoices) {
                  _showTrackSelector(
                    audio: false,
                    closeKeys: {LogicalKeyboardKey.closedCaptionToggle},
                  );
                }
              });
            }
            return KeyEventResult.handled;
          }
          if (event is KeyDownEvent && _hasSubtitleChoices) {
            _showTrackSelector(audio: false, closeKeys: {event.logicalKey});
          }
          return KeyEventResult.handled;
        case LogicalKeyboardKey.mediaAudioTrack:
          if (event is KeyDownEvent) {
            _showTrackSelector(audio: true, closeKeys: {event.logicalKey});
          }
          return KeyEventResult.handled;
        default:
          return KeyEventResult.ignored;
      }
    }

    // The keys themselves live in PlayerKeyBindings, shared with the shortcut
    // list, so this only decides what each action does.
    final action = _keyBindings.actionFor(
      event.logicalKey,
      shift: HardwareKeyboard.instance.isShiftPressed,
    );
    switch (action) {
      case null:
        return KeyEventResult.ignored;
      case PlayerAction.playPause:
        _togglePlayPause();
        _showControls();
        return KeyEventResult.handled;
      case PlayerAction.play:
        unawaited(_resumeWithConfiguredRewind());
        _showControls();
        _focusTvPrimaryButton();
        return KeyEventResult.handled;
      case PlayerAction.pause:
        _manager.pause();
        _showControls();
        _focusTvPrimaryButton();
        return KeyEventResult.handled;
      case PlayerAction.stop:
        if (event is! KeyRepeatEvent) {
          _exitPlayback();
        }
        return KeyEventResult.handled;
      case PlayerAction.next:
        if (event is! KeyRepeatEvent) unawaited(_manager.next());
        return KeyEventResult.handled;
      case PlayerAction.previous:
        if (event is! KeyRepeatEvent) unawaited(_manager.previous());
        return KeyEventResult.handled;
      case PlayerAction.skipSegment:
        if (!_isSkipSegmentButtonVisible) return KeyEventResult.ignored;
        if (event is! KeyRepeatEvent) _skipCurrentSegment();
        return KeyEventResult.handled;
      case PlayerAction.skipForward:
        _seekRelative(_prefs.get(UserPreferences.skipForwardLength));
        _showControls(focusSeekbar: PlatformDetection.isTV);
        return KeyEventResult.handled;
      case PlayerAction.skipBack:
        _seekRelative(-_prefs.get(UserPreferences.skipBackLength));
        _showControls(focusSeekbar: PlatformDetection.isTV);
        return KeyEventResult.handled;
      case PlayerAction.seekBack:
        _keyboardSeek(
          -_accelerateSeekStep(
            _prefs.get(UserPreferences.skipBackLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case PlayerAction.seekForward:
        _keyboardSeek(
          _accelerateSeekStep(
            _prefs.get(UserPreferences.skipForwardLength),
            event,
          ),
        );
        return KeyEventResult.handled;
      case PlayerAction.volumeUp:
        _changeVolumeBy(0.05);
        _showControls();
        return KeyEventResult.handled;
      case PlayerAction.volumeDown:
        _changeVolumeBy(-0.05);
        _showControls();
        return KeyEventResult.handled;
      case PlayerAction.toggleFullscreen:
        if (PlatformDetection.useDesktopUi) {
          unawaited(_toggleDesktopFullscreen());
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      case PlayerAction.mute:
        _toggleMute();
        _showControls();
        return KeyEventResult.handled;
      case PlayerAction.toggleSubtitles:
        if (event is! KeyRepeatEvent) {
          unawaited(_toggleSubtitlesQuick());
        }
        return KeyEventResult.handled;
      case PlayerAction.slowDown:
        _stepPlaybackSpeed(-1);
        return KeyEventResult.handled;
      case PlayerAction.speedUp:
        _stepPlaybackSpeed(1);
        return KeyEventResult.handled;
      case PlayerAction.mpvStats:
        final backend = _mpvStatsBackend;
        if (backend == null) return KeyEventResult.ignored;
        if (event is! KeyRepeatEvent) unawaited(backend.toggleMpvStats());
        return KeyEventResult.handled;
      case PlayerAction.playbackInfo:
        _showStreamInfo();
        _showControls();
        return KeyEventResult.handled;
      case PlayerAction.escape:
        // A held Escape would leave fullscreen and then stop playback on the
        // repeat.
        if (event is KeyRepeatEvent) {
          return KeyEventResult.handled;
        }
        if (PlatformDetection.useDesktopUi) {
          unawaited(_leaveFullscreenOrPlayback());
          return KeyEventResult.handled;
        }
        _exitPlayback();
        return KeyEventResult.handled;
      case PlayerAction.hideControls:
        if (event is! KeyRepeatEvent && _dismissControlsOrOverlays()) {
          _suppressHoverControls();
        }
        return KeyEventResult.handled;
      case PlayerAction.showControlsOrPlayPause:
        if (_isSkipSegmentButtonVisible) {
          if (event is! KeyRepeatEvent) _skipCurrentSegment();
        } else if (_controlsVisible) {
          _togglePlayPause();
        } else {
          _showControls();
        }
        return KeyEventResult.handled;
      case PlayerAction.recropBlackBars:
        if (event is KeyRepeatEvent) return KeyEventResult.handled;
        if (!_letterboxCropOsd) return KeyEventResult.ignored;
        _recropBlackBarsFromUi();
        return KeyEventResult.handled;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hideOsdForPreroll = _isCurrentPreroll;
    // Kids Mode turns the surface gestures off, since a small child would only
    // set them off by accident.
    final kidsMode = _kidsMode;
    // Volume and brightness ride on the vertical swipe, which is easy to brush
    // by accident when a phone changes hands, so it turns off on its own
    // rather than by locking the whole OSD.
    final swipeGestures =
        PlatformDetection.useMobileUi &&
        !kidsMode &&
        !_isOsdLocked &&
        _prefs.get(UserPreferences.playerSwipeGestures);
    // Only with the controls down, so a slow press on a button isn't taken
    // for a hold. It stays on while held, or the release would never arrive.
    final holdForSpeed =
        _temporarySpeedActive ||
        (PlatformDetection.useMobileUi &&
            !kidsMode &&
            !_controlsVisible &&
            _canUseTemporarySpeed());
    // Only with the controls down, since the seek bar is there otherwise. It
    // stays on while a swipe seeks, or the release would never arrive.
    final swipeSeek =
        _swipeSeekFrom != null ||
        (PlatformDetection.useMobileUi &&
            !kidsMode &&
            !_controlsVisible &&
            !_isOsdLocked &&
            !hideOsdForPreroll &&
            _prefs.get(UserPreferences.playerSwipeSeek));
    if (_isInPiP) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(fit: StackFit.expand, children: [_buildVideoSurface()]),
      );
    }

    return PopScope(
      canPop: _readyToPop,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_isBackNavigationSuppressed()) {
          return;
        }
        if (_dismissControlsOrOverlays()) {
          return;
        }
        _exitPlayback();
      },
      child: Scaffold(
        // Overlay mode: black - the capture sits inside the body, so the
        // background is not part of it. DWM mode: transparent while the video
        // shows through - the video window sits behind a see-through runner
        // window, so any opaque pixel here would cover it.
        backgroundColor: HdrComposition.videoBehindFlutter && _videoShowsThrough
            ? Colors.transparent
            : Colors.black,
        body: Focus(
          focusNode: _overlayFocus,
          autofocus: true,
          onKeyEvent: _handleKeyEvent,
          child: GestureDetector(
            onTapUp: PlatformDetection.isTV ? null : _onSurfaceTapUp,
            onSecondaryTap: PlatformDetection.isTV
                ? null
                : _onSurfaceSecondaryTap,
            onVerticalDragStart: swipeGestures ? _onVerticalDragStart : null,
            onVerticalDragUpdate: swipeGestures ? _onVerticalDragUpdate : null,
            onVerticalDragEnd: swipeGestures ? _onVerticalDragEnd : null,
            onVerticalDragCancel: swipeGestures ? _onVerticalDragCancel : null,
            onHorizontalDragStart: swipeSeek ? _onSwipeSeekStart : null,
            onHorizontalDragUpdate: swipeSeek ? _onSwipeSeekUpdate : null,
            onHorizontalDragEnd: swipeSeek ? _onSwipeSeekEnd : null,
            onLongPressStart: holdForSpeed ? _onSurfaceLongPressStart : null,
            onLongPressEnd: holdForSpeed
                ? (_) => _onSurfaceLongPressEnd()
                : null,
            onLongPressCancel: holdForSpeed ? _onSurfaceLongPressEnd : null,
            behavior: HitTestBehavior.opaque,
            child: Listener(
              onPointerDown: PlatformDetection.useMobileUi
                  ? _surfaceTaps.pointerDown
                  : null,
              onPointerUp: PlatformDetection.useMobileUi
                  ? _surfaceTaps.pointerUp
                  : null,
              onPointerCancel: PlatformDetection.useMobileUi
                  ? _surfaceTaps.pointerUp
                  : null,
              onPointerSignal: PlatformDetection.useDesktopUi
                  ? _handleScrollSignal
                  : null,
              child: MouseRegion(
                cursor:
                    PlatformDetection.useDesktopUi &&
                        !_controlsVisible &&
                        !_isCinemaSkipVisible
                    ? SystemMouseCursors.none
                    : SystemMouseCursors.basic,
                onHover: (_) {
                  if (PlatformDetection.useDesktopUi) {
                    if (_isHoverControlsSuppressed()) return;
                    if (_isCurrentPreroll && _cinemaSkip.eligible) {
                      if (_cinemaSkipDismissedGeneration !=
                          _cinemaSkip.generation) {
                        _cinemaSkip.reveal();
                      }
                    } else if (_controlsVisible) {
                      _scheduleHide();
                    } else {
                      _showControls();
                    }
                  }
                },
                // Everything this screen draws is mirrored into the layered
                // window, not just the chrome - the OSDs, next-up,
                // skip-segment and the locked overlay are siblings below.
                // Routes above this screen (pickers, the info sheet) are
                // outside this subtree and cannot be mirrored; both the
                // capture and the video window stand down while one is open.
                //
                // Wrapped unconditionally so the subtree keeps one element
                // identity; toggling a wrapper re-parents it and the player
                // loses its focus node.
                child: HdrOverlayCapture(
                  enabled:
                      // In DWM mode the compositor already draws Flutter over
                      // the video.
                      !HdrComposition.videoBehindFlutter &&
                      _nativeHdrEngaged &&
                      !_routeCovered,
                  channel: _hdrOverlayChannel,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Transparent while mpv owns the video window: this
                      // capture is drawn over the picture, so black here would
                      // paint it out.
                      Positioned.fill(
                        child: ColoredBox(
                          color: _videoShowsThrough
                              ? Colors.transparent
                              : Colors.black,
                        ),
                      ),
                      _buildVideoSurface(),
                      if (PlatformDetection.isWeb)
                        const Positioned.fill(
                          child: ColoredBox(color: Colors.transparent),
                        ), // Workaround for a Flutter web issue where the video surface can block pointer events.
                      if (_castOwnsTransport) _buildCastingCover(),
                      _buildTrickplayVideoCover(),
                      _buildBringupOverlay(context),
                      if (_isRestoringPosition)
                        const Positioned.fill(
                          child: ColoredBox(color: Colors.black),
                        ),
                      _buildPausedDescriptionOverlay(),
                      if (_controlsVisible &&
                          !_isOsdLocked &&
                          !hideOsdForPreroll)
                        // Hidden rather than removed while the subtitle delay
                        // is open, so closing it can hand focus back to the
                        // button that opened it.
                        Positioned.fill(
                          child: _dimForHdr(
                            Visibility(
                              visible: !_subtitleDelayOpen,
                              maintainState: true,
                              maintainAnimation: true,
                              maintainSize: true,
                              maintainFocusability: true,
                              child: Stack(
                                children: [
                                  // The chrome stays in the tree while mpv owns
                                  // its own window: both native windows are
                                  // WS_EX_TRANSPARENT, so these widgets are still
                                  // what gets hit-tested. Only their pixels are
                                  // re-sent by HdrOverlayCapture.
                                  if (kidsMode)
                                    Positioned.fill(child: _buildKidsControls())
                                  else ...[
                                    _buildTopOverlay(context),
                                    if (!PlatformDetection.useLeanbackUi &&
                                        !_transportDocked &&
                                        !_partyHoldsStart)
                                      Positioned.fill(
                                        top:
                                            DeviceHinge.laptopFoldY(context) ??
                                            0,
                                        child: Center(
                                          child: _leftToRight(
                                            _buildCenterTransportControls(),
                                          ),
                                        ),
                                      ),
                                    _buildBottomOverlay(context),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),
                      // Above the controls so the dim doesn't cover it.
                      ?_buildPlaybackStatsOverlay(
                        context,
                        controlsUp:
                            _controlsVisible &&
                            !_isOsdLocked &&
                            !hideOsdForPreroll,
                      ),
                      // The controls carry the indicator while they're up.
                      // Once they hide it stays in the corner, since the wait
                      // can outlast the controls by minutes.
                      if (_showSubtitleLoading &&
                          !hideOsdForPreroll &&
                          (!_controlsVisible || _isOsdLocked) &&
                          !_isBringupInProgress(_bringupState.phase))
                        Positioned(
                          left: AppSpacing.spaceLg,
                          right: AppSpacing.spaceLg,
                          bottom:
                              MediaQuery.of(context).padding.bottom +
                              AppSpacing.spaceLg,
                          child: _buildSubtitleLoadingIndicator(
                            standalone: true,
                          ),
                        ),
                      if (_followingWatchParty)
                        WatchPartyPlayerOverlay(
                          bottomInset: _controlsVisible
                              ? _bottomOverlayHeight ?? 0
                              : 0,
                        ),
                      _buildBufferingIndicator(),
                      _buildVolumeOverlay(),
                      if (PlatformDetection.useMobileUi)
                        _buildBrightnessOverlay(),
                      _buildSkipIndicatorOverlay(),
                      _buildCenterFeedbackOverlay(),
                      if (_temporarySpeedActive && !PlatformDetection.isTV)
                        _buildTemporarySpeedOverlay(),
                      _buildSwipeSeekOverlay(),
                      if (_isOsdLocked && !hideOsdForPreroll)
                        _buildLockedOverlay(),
                      if (_isSkipSegmentButtonVisible)
                        SkipSegmentOverlay(
                          segment: _skipSegment!,
                          onSkip: _skipCurrentSegment,
                          focusNode: _tvSkipSegmentFocus,
                          onDismiss: _clearSkipSegment,
                          positionStream: _state.positionStream,
                          initialPosition: _state.position,
                          nextItem: _nextUpItem,
                          bottomInset:
                              (_bottomOverlayHeight ??
                                  TrickplayPreviewLayout
                                      .verticalTravelBottomMargin) +
                              AppSpacing.spaceXs,
                        ),
                      if (_isCinemaSkipVisible)
                        SkipSegmentOverlay(
                          key: ValueKey(
                            'cinema-preroll-${_cinemaSkip.generation}',
                          ),
                          segment: MediaSegment(
                            id: '__cinema_preroll__${_cinemaSkip.generation}',
                            itemId:
                                _itemIdForQueueItem(_queue.currentItem) ?? '',
                            type: MediaSegmentType.preview,
                            start: Duration.zero,
                            end: _cinemaSkip.duration,
                          ),
                          actionLabel: AppLocalizations.of(context)
                              .settingsSkip,
                          focusNode: _tvSkipSegmentFocus,
                          onSkip: _cinemaSkip.skip,
                          onDismiss: _dismissCinemaSkip,
                          positionStream: _state.positionStream,
                          initialPosition: _state.position,
                          rightInset:
                              24.0 +
                              (PlatformDetection.isMobile &&
                                      !PlatformDetection.isTV
                                  ? MediaQuery.viewPaddingOf(context).right
                                  : 0),
                          bottomInset:
                              MediaQuery.viewPaddingOf(context).bottom +
                              (PlatformDetection.isMobile &&
                                      !PlatformDetection.isTV
                                  ? 16
                                  : 24),
                        ),
                      if (_showNextUp && _nextUpItem != null)
                        NextUpOverlay(
                          nextItem: _nextUpItem!,
                          isMinimal:
                              _prefs.get(UserPreferences.nextUpBehavior) ==
                              NextUpBehavior.minimal,
                          imageUrl:
                              _nextUpItem!.primaryImageTag != null &&
                                  _prefs.get(UserPreferences.nextUpBehavior) !=
                                      NextUpBehavior.minimal
                              ? _clientForItem(_nextUpItem!).imageApi
                                    .getPrimaryImageUrl(
                                      _nextUpItem!.id,
                                      maxWidth: 400,
                                      tag: _nextUpItem!.primaryImageTag,
                                    )
                              : null,
                          timeoutMs: _prefs.get(UserPreferences.nextUpTimeout),
                          onPlayNext: _handleNextUpPlay,
                          // TV dismisses with Back, so its X exits the player.
                          onDismiss: PlatformDetection.isTV
                              ? _handleNextUpCancel
                              : _handleNextUpDismiss,
                          onTimeout:
                              _prefs.get(UserPreferences.autoplayNextEpisode)
                              ? _handleNextUpPlay
                              : _handleNextUpCancel,
                          focusNode: _tvNextUpPlayFocus,
                          dismissFocusNode: _tvNextUpDismissFocus,
                        )
                      else if (_showNextUp && _nextAirDate != null)
                        NextUpOverlay.airDate(
                          airDate: _nextAirDate!.info,
                          airDateTitle: _nextAirDate!.title,
                          reminder: _nextAirDate!.reminder,
                          isMinimal:
                              _prefs.get(UserPreferences.nextUpBehavior) ==
                              NextUpBehavior.minimal,
                          timeoutMs: _prefs.get(UserPreferences.nextUpTimeout),
                          // The episode has ended, so there's nothing to go
                          // back to.
                          onDismiss: _handleNextUpCancel,
                          onTimeout: _handleNextUpCancel,
                          focusNode: _tvNextUpPlayFocus,
                          dismissFocusNode: _tvNextUpDismissFocus,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  BoxFit _zoomToFit(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => BoxFit.contain,
    ZoomMode.autoCrop => BoxFit.cover,
    ZoomMode.stretch => BoxFit.fill,
  };

  void _syncSubtitleActive() {
    if (!PlatformDetection.useNativeVideoSurface || !mounted) return;
    final active = (_manager.subtitleStreamIndex ?? -1) >= 0;
    if (active != _subtitleActive) {
      setState(() {
        _subtitleActive = active;
      });
    }
  }

  void _onVoReady() {
    if (!mounted || !_subtitleActive) return;
    final idx = _manager.subtitleStreamIndex;
    if (idx == null || idx < 0) return;
    unawaited(_manager.changeSubtitleTrack(idx, userInitiated: false));
    if (_subtitleReapplyRetryScheduled || _state.duration > Duration.zero) {
      return;
    }
    _subtitleReapplyRetryScheduled = true;
    unawaited(
      Future<void>.delayed(const Duration(milliseconds: 250)).then((_) async {
        _subtitleReapplyRetryScheduled = false;
        if (!mounted || !_subtitleActive || _state.duration > Duration.zero) {
          return;
        }
        final retryIdx = _manager.subtitleStreamIndex;
        if (retryIdx == null || retryIdx < 0) return;
        await _manager.changeSubtitleTrack(retryIdx, userInitiated: false);
      }),
    );
  }

  Widget _buildTrickplayVideoCover() {
    if (!_isSeeking) return const SizedBox.shrink();
    if (_prefs.get(UserPreferences.trickPlayMode) != TrickplayMode.full) {
      return const SizedBox.shrink();
    }
    final seekPosition = Duration(milliseconds: _seekValue.round());
    final tile = _getTrickplayTile(seekPosition);
    if (tile == null) return const SizedBox.shrink();
    return Positioned.fill(
      bottom: _pictureBottomInset,
      child: Padding(
        padding: trickplayHousingInset(
          keepClear: _keepVideoClearOfHousing,
          viewPadding: MediaQuery.viewPaddingOf(context),
        ),
        child: Trickplay(
          fillFrame: true,
          content: (_) => FittedBox(
            fit: _zoomToFit(_effectiveZoomMode),
            child: SizedBox(
              width: tile.thumbWidth,
              height: tile.thumbHeight,
              child: _trickplayTileImage(tile),
            ),
          ),
        ),
      ),
    );
  }

  bool get _keepVideoClearOfHousing =>
      PlatformDetection.isIOS &&
      _prefs.get(UserPreferences.keepVideoClearOfDynamicIsland);

  /// Half open like a laptop, the picture stays above the fold and the
  /// transport sits below it, under the hands.
  double get _pictureBottomInset {
    final fold = DeviceHinge.laptopFoldY(context);
    return fold == null ? 0 : fold + DeviceHinge.creaseGap / 2;
  }

  Widget _buildVideoSurface() {
    if (PlatformDetection.isApple || PlatformDetection.isAppleTV) {
      return Positioned.fill(
        bottom: _pictureBottomInset,
        child: AetherVideoView(
          key: _videoSurfaceKey,
          zoomMode: _effectiveZoomMode.name,
          keepClearOfHousing: _keepVideoClearOfHousing,
        ),
      );
    }

    final prefersMedia3 =
        _prefs.get(UserPreferences.playbackEnginePreference) ==
        PlaybackEnginePreference.media3;
    final prewarmMedia3 = _activeBackend == null && prefersMedia3;
    if (_activeMedia3Backend != null || prewarmMedia3) {
      return Positioned.fill(
        child: Media3VideoView(key: _videoSurfaceKey, fill: Colors.black),
      );
    }

    final htmlBackend = _activeHtmlVideoBackend;
    if (htmlBackend != null) {
      // The element has to stay mounted under the label: taking it out of
      // the page closes the browser's floating window.
      return Positioned.fill(
        child: Stack(
          fit: StackFit.expand,
          children: [
            htmlBackend.buildView(fit: _zoomToFit(_effectiveZoomMode)),
            if (_isInBrowserPiP)
              ColoredBox(
                color: Colors.black,
                // Above the transport in the middle, so the two don't overlap.
                child: Align(
                  alignment: const Alignment(0, -0.4),
                  child: Text(
                    AppLocalizations.of(context)
                        .playerPlayingInPictureInPicture,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 28),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    final mediaKitBackend = _activeMediaKitBackend ?? _backend;
    if (mediaKitBackend == null) {
      return const Positioned.fill(child: ColoredBox(color: Colors.black));
    }

    // Native HDR output: mpv draws into its own window, so nothing is painted
    // here - but the rect is measured from the same layout so the window can
    // follow it.
    if (mediaKitBackend.hdrOutput.isEngaged) {
      return Positioned.fill(
        child: HdrVideoGeometry(
          key: _videoSurfaceKey,
          // In overlay mode the video stands down under a route (pickers,
          // sheets) so Flutter can draw it; in DWM mode Flutter draws over
          // the video anyway.
          showVideo: HdrComposition.videoBehindFlutter || !_routeCovered,
          onGeometry: (rect) =>
              unawaited(mediaKitBackend.hdrOutput.window.claim(this, rect)),
          onDetached: () =>
              unawaited(mediaKitBackend.hdrOutput.window.release(this)),
        ),
      );
    }
    final hwDecodingEnabled = _prefs.get(UserPreferences.hardwareDecoding);
    const selectedVo = 'gpu';
    if (PlatformDetection.useNativeVideoSurface) {
      return Positioned.fill(
        child: NativeVideoView(
          player: mediaKitBackend.player,
          zoomMode: _nativeZoomMode(_effectiveZoomMode),
          fill: Colors.black,
          videoOutput: selectedVo,
          hardwareDecodingEnabled: hwDecodingEnabled,
          onVoReady: _onVoReady,
        ),
      );
    }

    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final controller = mediaKitBackend.videoController;
          if (controller == null) {
            return const ColoredBox(color: Colors.black);
          }
          final video = Video(
            key: _videoSurfaceKey,
            controller: controller,
            wakelock: false,
            controls: NoVideoControls,
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            fit: _zoomToFit(_effectiveZoomMode),
            fill: Colors.black,
            pauseUponEnteringBackgroundMode:
                !PlatformDetection.isIOS && !PlatformDetection.isAndroid,
            subtitleViewConfiguration: _buildSubtitleConfig(),
          );
          final window = mediaKitBackend.hdrOutput.window;
          return HdrTextureGeometry(
            onGeometry: (rect) => window.textureShown(this, rect),
            onDetached: () => window.textureGone(this),
            child: video,
          );
        },
      ),
    );
  }

  NativeVideoZoomMode _nativeZoomMode(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => NativeVideoZoomMode.fit,
    ZoomMode.autoCrop => NativeVideoZoomMode.zoomToFill,
    ZoomMode.stretch => NativeVideoZoomMode.stretch,
  };

  String _media3ZoomModeWire(ZoomMode mode) => switch (mode) {
    ZoomMode.fit => 'fit',
    ZoomMode.autoCrop => 'zoomToFill',
    ZoomMode.stretch => 'stretch',
  };

  Future<void> _syncMedia3ZoomMode() async {
    final backend = _activeMedia3Backend;
    if (backend == null) return;
    await backend.setZoomMode(_media3ZoomModeWire(_effectiveZoomMode));
  }

  bool _isBringupInProgress(PlaybackBringupPhase phase) {
    return phase.isInProgress;
  }

  String _bringupLabel() {
    final l10n = AppLocalizations.of(context);
    if (_reconnecting) {
      return l10n.watchPartyReconnecting;
    }
    switch (_bringupState.phase) {
      case PlaybackBringupPhase.preparing:
        return l10n.playerLoadingStream;
      case PlaybackBringupPhase.stoppingPrevious:
        return l10n.playerStoppingPrevious;
      case PlaybackBringupPhase.resolving:
      case PlaybackBringupPhase.opening:
      case PlaybackBringupPhase.waitingForReady:
        return l10n.playerLoadingStream;
      case PlaybackBringupPhase.seekingResume:
        return l10n.playerRestoringPosition;
      default:
        return l10n.playerLoadingStream;
    }
  }

  Widget _buildBringupOverlay(BuildContext context) {
    if (!_isBringupInProgress(_bringupState.phase)) {
      return const SizedBox.shrink();
    }

    return _withDisplayMatchFps((fps) {
      final label = fps == null
          ? _bringupLabel()
          : AppLocalizations.of(context)
                .playerMatchingDisplayRate(frameRateLabel(fps));
      return Positioned.fill(
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.45),
            ),
            child: PlacedPlayerLoadingOverlay(label: label),
          ),
        ),
      );
    });
  }

  Widget _buildBufferingIndicator() {
    return StreamBuilder<bool>(
      stream: _state.bufferingStream,
      initialData: _state.isBuffering,
      builder: (context, snap) {
        // Between reconnect attempts the player has failed rather than
        // buffering, and the wait still needs saying.
        if ((snap.data != true && !_reconnecting) ||
            _isBringupInProgress(_bringupState.phase)) {
          return const SizedBox.shrink();
        }
        final label = _reconnecting
            ? AppLocalizations.of(context).watchPartyReconnecting
            : AppLocalizations.of(context).playerLoadingStream;
        final hasTrickplay = _trickplayInfo != null && _trickplayInfo!.isValid;
        final recentlySought =
            _lastSeekTime != null &&
            DateTime.now().difference(_lastSeekTime!) <
                const Duration(seconds: 3);
        if (hasTrickplay && (_isSeeking || recentlySought)) {
          return const SizedBox.shrink();
        }
        return Positioned.fill(
          child: _withDisplayMatchFps((fps) {
            // While the TV switches to the video's rate, say so instead.
            final shown = fps == null
                ? label
                : AppLocalizations.of(context)
                      .playerMatchingDisplayRate(frameRateLabel(fps));
            return PlacedPlayerLoadingOverlay(label: shown);
          }),
        );
      },
    );
  }

  /// Rebuilds with the rate the display is switching to, while the start
  /// waits for the TV.
  Widget _withDisplayMatchFps(Widget Function(double? fps) builder) {
    final notifier = _activeMedia3Backend?.displayMatchFps;
    if (notifier == null) return builder(null);
    return ValueListenableBuilder<double?>(
      valueListenable: notifier,
      builder: (context, fps, _) => builder(fps),
    );
  }

  void _onSubtitleLoadingChanged(bool loading) {
    _subtitleLoadingTimer?.cancel();
    _subtitleLoadingTimer = null;
    if (!mounted) return;
    if (!loading) {
      if (_showSubtitleLoading) setState(() => _showSubtitleLoading = false);
    } else if (!_showSubtitleLoading) {
      // A cached subtitle shouldn't flash the indicator.
      _subtitleLoadingTimer = Timer(const Duration(milliseconds: 500), () {
        _subtitleLoadingTimer = null;
        if (mounted) setState(() => _showSubtitleLoading = true);
      });
    }
  }

  Widget _buildSubtitleLoadingIndicator({bool standalone = false}) {
    Widget status = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          width: AppTypography.fontSizeLg,
          height: AppTypography.fontSizeLg,
          child: _SubtitleLoadingSpinner(),
        ),
        const SizedBox(width: AppSpacing.spaceSm),
        Flexible(
          child: Text(
            AppLocalizations.of(context).fetchingSubtitles,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: AppTypography.fontSizeXs,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
    if (standalone) {
      // Without the controls' gradient behind it, it needs its own backing to
      // stay readable over a bright picture.
      status = DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: AppRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.spaceMd,
            vertical: AppSpacing.spaceXs,
          ),
          child: status,
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceLg),
      child: IgnorePointer(
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          child: status,
        ),
      ),
    );
  }

  Widget _buildPausedDescriptionOverlay() {
    if (_kidsMode || !_prefs.get(UserPreferences.showDescriptionOnPause)) {
      return const SizedBox.shrink();
    }
    final description = _currentItemDescription();
    if (description == null) return const SizedBox.shrink();
    final title = _currentItemTitle();
    return StreamBuilder<bool>(
      stream: _state.playingStream,
      initialData: _state.isPlaying,
      builder: (context, snap) {
        final isPlaying = _isPlayingShown;
        final controlsShowing = _controlsVisible && !_isOsdLocked;
        // Laid out on the settings preview's 960 by 540 screen and scaled to
        // this one by height, so a wide phone keeps the whole block on screen.
        // It's sized by the screen alone, so UI Scaling and the system font
        // size stay out of it.
        final u = MediaQuery.sizeOf(context).shortestSide / 540;
        TextStyle text(double size, FontWeight weight) => TextStyle(
          color: Colors.white,
          fontSize: size * u,
          fontWeight: weight,
          shadows: const [Shadow(blurRadius: 6, color: Colors.black)],
        );
        return Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 220),
              opacity: isPlaying || controlsShowing ? 0.0 : 1.0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.85),
                      Colors.black.withValues(alpha: 0.3),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      48 * u,
                      110 * u,
                      48 * u,
                      0,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 460 * u),
                        child: MediaQuery.withNoTextScaling(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppLocalizations.of(context).paused
                                    .toUpperCase(),
                                style: text(13, FontWeight.w700),
                              ),
                              if (title.isNotEmpty) ...[
                                SizedBox(height: 8 * u),
                                Text(
                                  title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: text(32, FontWeight.w700),
                                ),
                              ],
                              SizedBox(height: 8 * u),
                              Text(
                                description,
                                maxLines: 8,
                                overflow: TextOverflow.ellipsis,
                                style: text(
                                  15,
                                  FontWeight.w500,
                                ).copyWith(height: 1.4),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _currentItemTitle() {
    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return _firstNonEmptyText([item.seriesName, item.name]) ?? '';
    }
    if (item is Map) {
      return _firstNonEmptyText([
            item['SeriesName'] as String?,
            item['Name'] as String?,
          ]) ??
          '';
    }
    if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      return _firstNonEmptyText([
            meta?['SeriesName'] as String?,
            meta?['Name'] as String?,
          ]) ??
          item.split('/').last;
    }
    return '';
  }

  String? _currentItemDescription() {
    final item = _queue.currentItem;
    if (item is AggregatedItem) {
      return _firstNonEmptyText([item.overview, item.tagline]);
    }
    if (item is Map) {
      return _firstNonEmptyText([
        item['Overview'] as String?,
        (item['Taglines'] as List?)?.firstOrNull as String?,
      ]);
    }
    if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      return _firstNonEmptyText([
        meta?['Overview'] as String?,
        (meta?['Taglines'] as List?)?.firstOrNull as String?,
      ]);
    }
    return null;
  }

  String? _firstNonEmptyText(List<String?> candidates) {
    for (final s in candidates) {
      if (s != null && s.isNotEmpty) return s;
    }
    return null;
  }

  void _scheduleOverlayMeasurement() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final topBox =
          _topOverlayKey.currentContext?.findRenderObject() as RenderBox?;
      final bottomBox =
          _bottomOverlayKey.currentContext?.findRenderObject() as RenderBox?;
      final newTop = topBox?.hasSize == true ? topBox!.size.height : null;
      final newBottom = bottomBox?.hasSize == true
          ? bottomBox!.size.height
          : null;
      if ((newTop != null && newTop != _topOverlayHeight) ||
          (newBottom != null && newBottom != _bottomOverlayHeight)) {
        setState(() {
          if (newTop != null) _topOverlayHeight = newTop;
          if (newBottom != null) _bottomOverlayHeight = newBottom;
        });
      }
    });
  }

  Widget? _buildPlaybackStatsOverlay(
    BuildContext context, {
    required bool controlsUp,
  }) {
    final backend = _activeBackend;
    if (!_playbackStatsVisible || backend is! PlaybackNetworkStatsSource) {
      return null;
    }
    // The interface isn't a PlayerBackend, so the check doesn't promote.
    final statsSource = backend as PlaybackNetworkStatsSource;
    // TVs can overscan, so it keeps to the margins the TV top bar uses.
    final tv = PlatformDetection.useLeanbackUi;
    final top = MediaQuery.of(context).padding.top;
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 200),
      left: tv ? 48 : AppSpacing.spaceLg,
      right: tv ? 48 : AppSpacing.spaceLg,
      // Below the top bar while it's up, so the title isn't covered.
      top: controlsUp
          ? (_topOverlayHeight ?? top) + AppSpacing.spaceSm
          : top + (tv ? 27 : AppSpacing.spaceLg),
      child: Align(
        alignment: Alignment.topLeft,
        child: ExcludeFocus(
          child: IgnorePointer(
            child: PlaybackStatsOverlay(
              // A new item starts with empty graphs. Offline items are bare
              // paths with no id, so the path keys them. The server is part
              // of the key because ids can repeat across servers.
              key: ValueKey((
                _serverIdForQueueItem(_queue.currentItem),
                _itemIdForQueueItem(_queue.currentItem) ?? _queue.currentItem,
              )),
              read: () => statsSource.networkStats,
              serverBitrate: _manager.currentResolution?.servedBitrate,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopOverlay(BuildContext context) {
    _scheduleOverlayMeasurement();
    final l10n = AppLocalizations.of(context);
    final padding = MediaQuery.of(context).padding;
    final compact = _isCompactPlayerViewport(context);
    final fourByThree = _isFourByThreeViewport(context);
    // Apple TV reports its overscan margins as side insets, so a TV keeps the
    // same fixed margin as its bottom bar.
    final sides = PlatformDetection.isTV ? EdgeInsets.zero : padding;
    final horizontalPad = compact ? 14.0 : AppSpacing.spaceLg;
    final speed = _state.playbackSpeed;
    final zoomMode = _prefs.get(UserPreferences.playerZoomMode);
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: RepaintBoundary(
        child: Container(
          key: _topOverlayKey,
          padding: EdgeInsets.only(
            top: padding.top + (compact ? 8 : AppSpacing.spaceMd),
            left: math.max(horizontalPad, sides.left),
            right: math.max(horizontalPad, sides.right),
            bottom: compact ? 18 : 28,
          ),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 0.55, 1.0],
              colors: [Color(0xD9000000), Color(0x6E000000), Colors.transparent],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (!PlatformDetection.useLeanbackUi && !PlatformDetection.isTV)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.36),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.14),
                    ),
                  ),
                  child: IconButton(
                    onPressed: _exitPlayback,
                    visualDensity: compact
                        ? VisualDensity.compact
                        : VisualDensity.standard,
                    tooltip: PlatformDetection.useDesktopUi
                        ? _tooltipMessage(l10n.back, shortcut: 'Esc')
                        : null,
                    icon: AdaptiveIcon(
                      Icons.arrow_back_rounded,
                      color: Colors.white,
                      size: (compact ? 20 : 22) * _osdButtonScale,
                    ),
                  ),
                ),
              SizedBox(width: compact ? 10 : AppSpacing.spaceMd),
              Expanded(child: _buildTitleInfo(compact: compact)),
              if ((speed - 1.0).abs() > 0.01) ...[
                const SizedBox(width: 8),
                _buildPlayerStatusChip(
                  '${speed.toStringAsFixed(speed == speed.roundToDouble() ? 0 : 2)}x',
                  accent: true,
                  compact: compact,
                ),
              ],
              if (zoomMode != ZoomMode.fit && !fourByThree) ...[
                const SizedBox(width: 6),
                _buildPlayerStatusChip(
                  zoomModeLabel(l10n, zoomMode),
                  compact: compact,
                ),
              ],
              if (_canMinimize) ...[
                const SizedBox(width: 6),
                IconButton(
                  onPressed: _minimizePlayer,
                  visualDensity: compact
                      ? VisualDensity.compact
                      : VisualDensity.standard,
                  tooltip: l10n.playerTooltipMinimize,
                  icon: AdaptiveIcon(
                    Icons.picture_in_picture_alt_rounded,
                    color: Colors.white,
                    size: (compact ? 22 : 26) * _osdButtonScale,
                  ),
                ),
              ],
              if (PlatformDetection.useMobileUi &&
                  _prefs.get(UserPreferences.osdLockEnabled)) ...[
                const SizedBox(width: 4),
                IconButton(
                  onPressed: () {
                    _hideTimer?.cancel();
                    setState(() {
                      _controlsVisible = false;
                      _isOsdLocked = true;
                    });
                  },
                  visualDensity: compact
                      ? VisualDensity.compact
                      : VisualDensity.standard,
                  icon: AdaptiveIcon(
                    Icons.lock_outline,
                    color: Colors.white,
                    size: compact ? 20 : 22,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlayerStatusChip(
    String label, {
    bool accent = false,
    bool compact = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: accent
            ? AppColorScheme.accent.withValues(alpha: 0.24)
            : Colors.black.withValues(alpha: 0.48),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: accent
              ? AppColorScheme.accent.withValues(alpha: 0.65)
              : Colors.white.withValues(alpha: 0.16),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: compact ? 11 : 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }

  Widget _buildTitleInfo({bool compact = false}) {
    final item = _queue.currentItem;
    if (item == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);

    final String title;
    final String? seriesName;
    final String? episodeInfo;
    if (item is AggregatedItem) {
      title = item.name;
      seriesName = item.seriesName;
      episodeInfo = item.seasonEpisodeText(l10n);
    } else if (item is Map) {
      title = (item['Name'] ?? '') as String;
      seriesName = item['SeriesName'] as String?;
      episodeInfo = mapEpisodeText(l10n, item);
    } else if (item is String) {
      final meta = _manager.currentOfflineMetadata;
      title = (meta?['Name'] as String?) ?? item.split('/').last;
      seriesName = meta?['SeriesName'] as String?;
      episodeInfo = mapEpisodeText(l10n, meta);
    } else {
      title = item.toString();
      seriesName = null;
      episodeInfo = null;
    }

    final titleText = [
      ?episodeInfo,
      title,
    ].where((s) => s.isNotEmpty).join(' · ');
    final logoUrl = _logoUrlForQueueItem(item);
    final titleFontSize = compact
        ? AppTypography.fontSizeMd
        : AppTypography.fontSizeLg;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (logoUrl != null) ...[
          PlayerLogo(
            maxHeight: compact ? 34 : 50,
            image: offlineAwareImageProvider(
              logoUrl,
              headers: serverImageHeaders,
            ),
            errorBuilder: (_, _, _) => Text(
              seriesName ?? titleText,
              style: TextStyle(
                color: Colors.white,
                fontSize: titleFontSize,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (episodeInfo != null) ...[
            SizedBox(height: compact ? 2 : 4),
            Text(
              titleText,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: compact ? 13 : 15,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ] else ...[
          if (seriesName != null)
            Text(
              seriesName,
              style: TextStyle(
                color: Colors.white70,
                fontSize: compact ? 11.5 : AppTypography.fontSizeSm,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          Text(
            titleText,
            style: TextStyle(
              color: Colors.white,
              fontSize: titleFontSize,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  String _timeSlotLabel(
    PlaybackTimeSlot slot, {
    required Duration position,
    required Duration duration,
    required bool use24Hour,
  }) {
    return formatPlaybackTimeSlot(
      context,
      slot: slot,
      position: position,
      duration: duration,
      use24Hour: use24Hour,
      playbackSpeed: _state.playbackSpeed,
    );
  }

  Widget _buildTimeSlotRow({
    required String left,
    required String center,
    required String right,
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.spaceLg),
      child: PlaybackTimeRow(
        left: left,
        center: center,
        right: right,
        bold: bold,
      ),
    );
  }

  String? _logoUrlForQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    if (raw == null) return null;

    String? logoItemId;
    String? logoTag;
    final type = (raw['Type'] as String?)?.trim();

    if (type == 'Episode') {
      logoItemId =
          (raw['ParentLogoItemId']?.toString()) ??
          (raw['SeriesId']?.toString());
      logoTag = raw['ParentLogoImageTag'] as String?;
    } else {
      final imageTags = raw['ImageTags'];
      if (imageTags is Map) {
        logoTag = imageTags['Logo'] as String?;
      }
      logoTag ??= raw['LogoImageTag'] as String?;
      logoItemId = _itemIdForQueueItem(item) ?? (raw['Id']?.toString());
    }

    final normalizedItemId = logoItemId?.trim();
    final normalizedTag = logoTag?.trim();
    if (normalizedItemId == null ||
        normalizedItemId.isEmpty ||
        normalizedTag == null ||
        normalizedTag.isEmpty) {
      return null;
    }

    return _clientForQueueItem(item).imageApi
        .getLogoImageUrl(normalizedItemId, maxWidth: 420, tag: normalizedTag);
  }

  String? _artworkUrlForQueueItem(dynamic item) {
    final raw = _rawDataForQueueItem(item);
    final itemId = _itemIdForQueueItem(item);
    if (raw == null || itemId == null || itemId.isEmpty) {
      return null;
    }

    final imageApi = _clientForQueueItem(item).imageApi;
    return nowPlayingArtworkUrl(
          imageApi,
          raw,
          itemId: itemId,
          maxWidth: 960,
          maxHeight: 420,
        ) ??
        imageApi.getPrimaryImageUrl(itemId, maxHeight: 420);
  }

  /// Time runs left to right along the seek bar in every language, so the
  /// transport and the buttons under the bar keep that order too.
  Widget _leftToRight(Widget child) =>
      Directionality(textDirection: TextDirection.ltr, child: child);

  Widget _buildBottomOverlay(BuildContext context) {
    if (PlatformDetection.isTV) {
      return _leftToRight(_buildTvBottomOverlay(context));
    }
    return _leftToRight(_buildStandardBottomOverlay(context));
  }

  Widget _buildStandardBottomOverlay(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final compact = _isCompactPlayerViewport(context);
    final sideInset = compact ? 12.0 : AppSpacing.spaceLg;
    final sidePadding = EdgeInsets.only(
      left: math.max(sideInset, padding.left),
      right: math.max(sideInset, padding.right),
    );
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: RepaintBoundary(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(padding: sidePadding, child: _buildTrickplaySeekPreview()),
            Container(
              key: _bottomOverlayKey,
              padding: sidePadding.copyWith(
                top: compact ? 12 : 20,
                bottom: padding.bottom + (compact ? 8 : AppSpacing.spaceMd),
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: [0.0, 0.65, 1.0],
                  colors: [
                    Color(0xDB000000),
                    Color(0x66000000),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      compact ? 10 : 16,
                      compact ? 6 : 10,
                      compact ? 10 : 16,
                      compact ? 6 : 9,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xD60D1017),
                      borderRadius: AppRadius.circular(compact ? 16 : 20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.13),
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x73000000),
                          blurRadius: 20,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildSeekbar(),
                        SizedBox(height: compact ? 2 : AppSpacing.spaceXs),
                        if (_transportDocked)
                          _withSeekbarUpTarget(_buildDockedControlsRow())
                        else
                          _withSeekbarUpTarget(_buildSecondaryControlsRow()),
                      ],
                    ),
                  ),
                  if (_controllerUiActive) ...[
                    SizedBox(height: compact ? 5 : 7),
                    _buildControllerHintBar(compact: compact),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTvBottomOverlay(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final compact = _isCompactPlayerViewport(context);
    final sideInset = compact ? 14.0 : AppSpacing.spaceLg;
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: RepaintBoundary(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.only(left: sideInset, right: sideInset),
              child: _buildTrickplaySeekPreview(),
            ),
            Container(
              key: _bottomOverlayKey,
              padding: EdgeInsets.only(
                top: compact ? 12 : 20,
                bottom: padding.bottom + (compact ? 8 : AppSpacing.spaceMd),
                left: sideInset,
                right: sideInset,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  stops: [0.0, 0.65, 1.0],
                  colors: [
                    Color(0xDB000000),
                    Color(0x66000000),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      compact ? 10 : 16,
                      compact ? 6 : 10,
                      compact ? 10 : 16,
                      compact ? 6 : 9,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xD60D1017),
                      borderRadius: AppRadius.circular(compact ? 16 : 20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.13),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildSeekbar(),
                        SizedBox(height: compact ? 2 : AppSpacing.spaceXs),
                        _buildTvBottomControlsRow(),
                      ],
                    ),
                  ),
                  if (_controllerUiActive) ...[
                    SizedBox(height: compact ? 5 : 7),
                    _buildControllerHintBar(compact: compact),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControllerHintBar({required bool compact}) {
    final hints = <(String, String)>[
      ('A', _isPlayingShown ? 'Pause' : 'Play'),
      ('◄►', 'Seek'),
      ('LB/RB', 'Episode'),
      if (!compact) ('X', 'Subs'),
      if (!compact) ('Y', 'Zoom'),
      ('B', 'Back'),
    ];
    return IgnorePointer(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < hints.length; i++) ...[
              if (i > 0) SizedBox(width: compact ? 10 : 14),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.22),
                      ),
                    ),
                    child: Text(
                      hints[i].$1,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: compact ? 10 : 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    hints[i].$2,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.72),
                      fontSize: compact ? 10.5 : 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The time slots can show the clock, so the once-a-second tick rebuilds
  /// just the seek bar, not the whole player.
  Widget _buildSeekbar() => ValueListenableBuilder<int>(
    valueListenable: _clockTick,
    builder: (_, _, _) => _buildSeekbarContent(),
  );

  Widget _buildSeekbarContent() {
    // The slot layout only changes from the settings screen, so resolve it
    // here instead of on every position tick inside the stream builders.
    final aboveLeftSlot = _prefs.get(UserPreferences.playbackTimeAboveLeft);
    final aboveCenterSlot = _prefs.get(UserPreferences.playbackTimeAboveCenter);
    final aboveRightSlot = _prefs.get(UserPreferences.playbackTimeAboveRight);
    final belowLeftSlot = _prefs.get(UserPreferences.playbackTimeBelowLeft);
    final belowCenterSlot = _prefs.get(UserPreferences.playbackTimeBelowCenter);
    final belowRightSlot = _prefs.get(UserPreferences.playbackTimeBelowRight);
    final use24Hour = _prefs.get(UserPreferences.use24HourClock);
    final showChapterMarks = _prefs.get(UserPreferences.showChapterMarkers);
    return StreamBuilder<Duration>(
      stream: _state.positionStream,
      initialData: _state.position,
      builder: (context, posSnap) {
        return StreamBuilder<Duration>(
          stream: _state.durationStream,
          initialData: _state.duration,
          builder: (context, durSnap) {
            return StreamBuilder<Duration>(
              stream: _state.bufferStream,
              initialData: _state.buffer,
              builder: (context, bufferSnap) {
                final position = _castOwnsTransport
                    ? _transportPosition
                    : posSnap.data ?? Duration.zero;
                final duration = durSnap.data ?? Duration.zero;
                final buffer = bufferSnap.data ?? Duration.zero;
                final durationMs = math
                    .max(duration.inMilliseconds, 1)
                    .toDouble();
                final double positionMs = _isSeeking
                    ? _seekValue
                    : position.inMilliseconds
                          .clamp(0, duration.inMilliseconds)
                          .toDouble();
                final double bufferMs = buffer.inMilliseconds
                    .clamp(0, duration.inMilliseconds)
                    .toDouble();
                final seekPosition = Duration(milliseconds: positionMs.round());
                final livePosition = _isSeeking ? seekPosition : position;
                final aboveLeft = _timeSlotLabel(
                  aboveLeftSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final aboveCenter = _timeSlotLabel(
                  aboveCenterSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final aboveRight = _timeSlotLabel(
                  aboveRightSlot,
                  position: livePosition,
                  duration: duration,
                  use24Hour: use24Hour,
                );
                final hasAboveRow =
                    aboveLeft.isNotEmpty ||
                    aboveCenter.isNotEmpty ||
                    aboveRight.isNotEmpty;

                return LayoutBuilder(
                  builder: (context, seekbarConstraints) {
                    final trackWidth = seekbarConstraints.maxWidth;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_showSubtitleLoading &&
                            !_isBringupInProgress(_bringupState.phase)) ...[
                          _buildSubtitleLoadingIndicator(),
                          const SizedBox(height: AppSpacing.spaceMd),
                        ],
                        if (hasAboveRow)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.spaceXs,
                            ),
                            child: _buildTimeSlotRow(
                              left: aboveLeft,
                              center: aboveCenter,
                              right: aboveRight,
                              bold: true,
                            ),
                          ),
                        MouseRegion(
                          opaque: false,
                          onHover: PlatformDetection.useDesktopUi
                              ? (event) => _handleSeekbarHover(
                                  event,
                                  trackWidth: trackWidth,
                                  duration: duration,
                                )
                              : null,
                          onExit: PlatformDetection.useDesktopUi
                              ? (_) => _clearSeekbarHover()
                              : null,
                          child: Focus(
                            focusNode: _tvSeekbarFocus,
                            onKeyEvent: (node, event) {
                              if (!_osdFocusButtons ||
                                  (event is! KeyDownEvent &&
                                      event is! KeyRepeatEvent)) {
                                return KeyEventResult.ignored;
                              }
                              switch (event.logicalKey) {
                                case LogicalKeyboardKey.arrowLeft:
                                case LogicalKeyboardKey.arrowRight:
                                  if (event is KeyRepeatEvent &&
                                      event.logicalKey == _clickpadBlockedKey) {
                                    return KeyEventResult.handled;
                                  }
                                  if (!_clickpadSeekAllowed) {
                                    _clickpadBlockedKey = event.logicalKey;
                                    _showControls();
                                    return KeyEventResult.handled;
                                  }
                                  _beginHeldSeek(
                                    event,
                                    _seekRelativeAccumulate,
                                  );
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.arrowUp:
                                  // The skip button sits just above the
                                  // seek bar, so Up is how you get back to it.
                                  _focusTvSkipSegment();
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.arrowDown:
                                  if (_primaryPlayFocus.context != null) {
                                    _primaryPlayFocus.requestFocus();
                                  }
                                  return KeyEventResult.handled;
                                case LogicalKeyboardKey.select:
                                case LogicalKeyboardKey.enter:
                                case LogicalKeyboardKey.gameButtonA:
                                case LogicalKeyboardKey.accept:
                                  _togglePlayPause();
                                  _showControls(focusSeekbar: true);
                                  return KeyEventResult.handled;
                                default:
                                  return KeyEventResult.ignored;
                              }
                            },
                            child: ExcludeFocus(
                              excluding: _osdFocusButtons,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  _buildSeekSlider(
                                    positionMs: positionMs,
                                    durationMs: durationMs,
                                    bufferMs: bufferMs,
                                  ),
                                  // Over the slider, so a mark stays visible
                                  // where it crosses the played part.
                                  ChapterMarkerTrack(
                                    positionsMs: showChapterMarks
                                        ? chapterMarkerPositions(
                                            _chapters,
                                            duration.inMilliseconds,
                                          )
                                        : const [],
                                    durationMs: duration.inMilliseconds,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        _buildTimeSlotRow(
                          left: _timeSlotLabel(
                            belowLeftSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                          center: _timeSlotLabel(
                            belowCenterSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                          right: _timeSlotLabel(
                            belowRightSlot,
                            position: livePosition,
                            duration: duration,
                            use24Hour: use24Hour,
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  /// The seek bar slider itself, lifted out so the marker layer can stack
  /// over it without pushing the whole tree past the line limit.
  Widget _buildSeekSlider({
    required double positionMs,
    required double durationMs,
    required double bufferMs,
  }) {
    return SliderTheme(
      data: osdSeekBarTheme(thumbFocused: _seekbarFocused),
      child: Slider(
        value: positionMs.clamp(0.0, durationMs),
        secondaryTrackValue: bufferMs.clamp(0.0, durationMs),
        max: durationMs,
        onChangeStart: (v) {
          _suppressSeekPrompts(duration: _seekDragPromptSuppressionDuration);
          _pendingScrubSeekTarget = null;
          _beginScrub();
          setState(() {
            _isSeeking = true;
            _seekValue = v;
          });
          _hideTimer?.cancel();
        },
        onChanged: (v) {
          _suppressSeekPrompts(
            duration: _seekDragPromptSuppressionDuration,
            dismissVisiblePrompts: false,
          );
          setState(() => _seekValue = v);
          _prefetchVisibleTrickplayPreview(Duration(milliseconds: v.round()));
        },
        onChangeEnd: (v) {
          _suppressSeekPrompts();
          _accumulateScrub(
            Duration(milliseconds: v.round()),
            showControls: false,
          );
          _commitPendingScrub();
          _scheduleHide();
        },
      ),
    );
  }

  Duration _durationForTrackX(
    double localX,
    double trackWidth,
    Duration duration,
  ) {
    const thumbRadius = TrickplayPreviewLayout.seekThumbRadius;
    final usable = math.max(trackWidth - 2 * thumbRadius, 1.0);
    final fraction = ((localX - thumbRadius) / usable).clamp(0.0, 1.0);
    return Duration(milliseconds: (fraction * duration.inMilliseconds).round());
  }

  void _handleSeekbarHover(
    PointerHoverEvent event, {
    required double trackWidth,
    required Duration duration,
  }) {
    if (_isSeeking || duration <= Duration.zero) return;
    final position = _durationForTrackX(
      event.localPosition.dx,
      trackWidth,
      duration,
    );
    if (_hoverPosition == null) _prefetchAllTrickplaySheets(position);
    if (position != _hoverPosition) setState(() => _hoverPosition = position);
  }

  void _clearSeekbarHover() {
    if (_hoverPosition != null) setState(() => _hoverPosition = null);
  }

  Widget _buildTrickplaySeekPreview() {
    return StreamBuilder<Duration>(
      stream: _state.durationStream,
      initialData: _state.duration,
      builder: (context, durSnap) {
        final duration = durSnap.data ?? Duration.zero;
        final durationMs = math.max(duration.inMilliseconds, 1).toDouble();
        final trickplayMode = _prefs.get(UserPreferences.trickPlayMode);
        final coverActive = _isSeeking && trickplayMode == TrickplayMode.full;
        final hoverActive =
            !_isSeeking &&
            PlatformDetection.useDesktopUi &&
            _hoverPosition != null &&
            trickplayMode != TrickplayMode.disabled &&
            trickplayMode != TrickplayMode.full;
        final previewPosition = _isSeeking
            ? Duration(milliseconds: _seekValue.round())
            : (hoverActive ? _hoverPosition : null);
        final previewTile = previewPosition != null && !coverActive
            ? _getTrickplayTile(previewPosition)
            : null;
        if (previewTile == null || previewPosition == null) {
          return const SizedBox.shrink();
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            return _buildTrickplayPreviewArea(
              referenceTile: previewTile,
              isStrip: trickplayMode == TrickplayMode.strip,
              seekPosition: previewPosition,
              totalDuration: duration,
              positionMs: previewPosition.inMilliseconds.toDouble(),
              durationMs: durationMs,
              trackWidth: constraints.maxWidth,
              showTimeLabel: !_isSeeking,
            );
          },
        );
      },
    );
  }

  Widget _buildTrickplayPreviewArea({
    required TrickplayTile referenceTile,
    required bool isStrip,
    required Duration seekPosition,
    required Duration totalDuration,
    required double positionMs,
    required double durationMs,
    required double trackWidth,
    required bool showTimeLabel,
  }) {
    final timeLabel = showTimeLabel
        ? formatPlaybackDuration(seekPosition)
        : null;
    final scalePercent = _prefs.get(
      UserPreferences.trickPlayPreviewScalePercent,
    );
    final followScrub = _prefs.get(
      UserPreferences.trickPlayFollowScrubPosition,
    );

    final resolvedBottomMargin =
        _bottomOverlayHeight ??
        TrickplayPreviewLayout.verticalTravelBottomMargin;
    final resolvedTopMargin =
        _topOverlayHeight ?? TrickplayPreviewLayout.verticalTravelTopMargin;

    const spacing = AppSpacing.spaceXs;
    final plan = TrickplayPreviewLayout.plan(
      trackWidth: trackWidth,
      scalePercent: scalePercent,
      aspect: referenceTile.thumbHeight / referenceTile.thumbWidth,
      maxHeightBudget:
          MediaQuery.sizeOf(context).height -
          resolvedBottomMargin -
          resolvedTopMargin,
      positionMs: positionMs,
      durationMs: durationMs,
      followScrub: followScrub,
      verticalPositionPercent: _prefs.get(
        UserPreferences.trickPlayVerticalPositionPercent,
      ),
      isStrip: isStrip,
      spacing: spacing,
      overflowMargin: AppSpacing.spaceLg,
      seekPosition: seekPosition,
      totalDuration: totalDuration,
      stepMs: math.max(_prefs.get(UserPreferences.skipForwardLength), 1),
    );
    final previewHeight = plan.tileHeight;
    final verticalTravel = plan.verticalTravel;
    final leftOffset = plan.leftOffset;
    final previewWidget = Trickplay(
      leftCount: plan.leftCount,
      rightCount: plan.rightCount,
      timeLabel: timeLabel,
      tileWidth: plan.tileWidth,
      tileHeight: plan.tileHeight,
      slotSpacing: spacing,
      content: (slotIndex) {
        if (slotIndex == 0) return _trickplayTileImage(referenceTile);
        final target = plan.slotsByIndex[slotIndex]?.targetPosition;
        if (target == null) return null;
        final tile = _getTrickplayTile(target);
        return tile == null ? null : _trickplayTileImage(tile);
      },
    );

    final allowOverflow = isStrip;

    final positioned = Transform.translate(
      offset: Offset(leftOffset, 0),
      child: previewWidget,
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.spaceSm),
      child: Transform.translate(
        offset: Offset(0, -verticalTravel),
        child: SizedBox(
          width: trackWidth > 0 ? trackWidth : null,
          height: previewHeight,
          child: allowOverflow
              ? OverflowBox(
                  minWidth: 0,
                  maxWidth: double.infinity,
                  alignment: Alignment.topLeft,
                  child: positioned,
                )
              : Align(alignment: Alignment.topLeft, child: positioned),
        ),
      ),
    );
  }

  Widget _trickplayTileImage(TrickplayTile tile) {
    return TrickplayTileImage(
      sheet: trickplaySheetProvider(
        tile.url,
        tile.headers,
        sheetWidth: (tile.thumbWidth * tile.tileWidth).round(),
        sheetHeight: (tile.thumbHeight * tile.tileHeight).round(),
      ),
      sourceRect: tile.sourceRect,
      thumbWidth: tile.thumbWidth,
      thumbHeight: tile.thumbHeight,
      tileWidth: tile.tileWidth,
      tileHeight: tile.tileHeight,
    );
  }

  TrickplayTile? _getTrickplayTile(Duration position) {
    if (_prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      return null;
    }

    final info = _trickplayInfo;
    if (info == null || !info.isValid) return null;

    final item = _queue.currentItem;
    final itemId = _itemIdForQueueItem(item);
    if (itemId == null || itemId.isEmpty) return null;

    final duration = _state.duration;
    final resolvePosition = duration > Duration.zero && position >= duration
        ? Duration(milliseconds: duration.inMilliseconds - 1)
        : position;
    final resolution = info.resolveTile(resolvePosition);
    final trickplayClient = _clientForQueueItem(item);
    final url = _trickplayImageUrl(
      info: info,
      imageIndex: resolution.imageIndex,
      itemId: itemId,
      client: trickplayClient,
      resolution: resolution,
    );
    if (url == null) return null;
    final headers = trickplayImageHeaders(trickplayClient);

    return TrickplayTile(url: url, headers: headers, resolution: resolution);
  }

  String? _trickplayImageUrl({
    required TrickplayInfo info,
    required int imageIndex,
    required String itemId,
    required MediaServerClient client,
    TrickplayTileResolution? resolution,
  }) {
    final String? url;
    if (!info.usesIndividualFrames) {
      url = client.imageApi.getTrickplayTileImageUrl(
        itemId,
        width: info.width,
        index: imageIndex,
        mediaSourceId: _trickplayMediaSourceId,
      );
    } else if (imageIndex < 0 || imageIndex >= info.frames.length) {
      return null;
    } else {
      final frame = info.frames[imageIndex];
      url = client.trickplayApi?.getFrameImageUrl(
        itemId,
        width: info.width,
        positionTicks: resolution?.positionTicks ?? frame.positionTicks,
        imageTag: resolution?.imageTag ?? frame.imageTag,
        mediaSourceId: _trickplayMediaSourceId,
      );
    }
    // The browser loads these through an element that leaves our headers
    // behind, and the server guards them, so the token travels in the url.
    return kIsWeb ? tokenAuthedUrl(client, url) : url;
  }

  /// The buttons follow the UI scale the way the text around them already
  /// does through the text scaler. A phone keeps its sizes like the rest of
  /// the app.
  double get _osdButtonScale => PlatformDetection.useMobileUi
      ? 1.0
      : _prefs.get(UserPreferences.desktopUiScale).scaleFactor;

  bool get _transportDocked =>
      !PlatformDetection.isTV &&
      _prefs.get(UserPreferences.playerTransportPosition) ==
          PlayerTransportPosition.docked;

  /// Lets Up from the OSD buttons on phone/desktop layouts reach the seek bar,
  /// matching the TV bottom row wrapper. Without it the controller had no way
  /// up to scrubbing when the transport was not docked.
  Widget _withSeekbarUpTarget(Widget child) {
    if (!_osdFocusButtons) return child;
    return Focus(
      skipTraversal: true,
      canRequestFocus: false,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _tvSeekbarFocus.requestFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: child,
    );
  }

  /// The transport leads the bottom row the way it does on TV. A phone held
  /// upright hasn't the width for both, so there it sits on its own line.
  Widget _buildDockedControlsRow() {
    if (PlatformDetection.useMobileUi &&
        MediaQuery.of(context).orientation == Orientation.portrait) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [_buildDockedTransportRow(), _buildSecondaryControlsRow()],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildDockedTransportRow(),
        const SizedBox(width: AppSpacing.spaceXs),
        Expanded(child: _buildSecondaryControlsRow()),
      ],
    );
  }

  Widget _buildDockedTransportRow() {
    final l10n = AppLocalizations.of(context);
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final compact = _isCompactPlayerViewport(context);

    return FocusTraversalGroup(
      policy: ReadingOrderTraversalPolicy(),
      child: osdDockedTransport(
        landscape: isLandscape,
        scale: _osdButtonScale,
        compact: compact,
        build: (button, size, extent) => switch (button) {
          OsdTransportButton.previous => _controlButton(
            Icons.skip_previous_rounded,
            onPressed: _manager.previous,
            size: size,
            extent: extent,
            focusNode: _tvTransportFirstFocus,
            tooltip: l10n.playerTooltipPrevious,
          ),
          OsdTransportButton.seekBack => _controlButton(
            seekBackIcon(_prefs.get(UserPreferences.skipBackLength)),
            onPressed: () =>
                _seekRelative(-_prefs.get(UserPreferences.skipBackLength)),
            size: size,
            extent: extent,
            tooltip: _tooltipMessage(
              l10n.playerTooltipSeekBack,
              shortcut: 'Left',
            ),
          ),
          OsdTransportButton.playPause => StreamBuilder<bool>(
            stream: _state.playingStream,
            initialData: _state.isPlaying,
            builder: (context, snap) {
              final isPlaying = _isPlayingShown;
              return _controlButton(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                onPressed: () => isPlaying
                    ? _manager.pause()
                    : _resumeWithConfiguredRewind(),
                size: size,
                extent: extent,
                focusNode: _primaryPlayFocus,
                emphasized: true,
                tooltip: _tooltipMessage(
                  isPlaying ? l10n.pause : l10n.play,
                  shortcut: 'Space',
                ),
              );
            },
          ),
          OsdTransportButton.seekForward => _controlButton(
            seekForwardIcon(_prefs.get(UserPreferences.skipForwardLength)),
            onPressed: () =>
                _seekRelative(_prefs.get(UserPreferences.skipForwardLength)),
            size: size,
            extent: extent,
            tooltip: _tooltipMessage(
              l10n.playerTooltipSeekForward,
              shortcut: 'Right',
            ),
          ),
          // Always here, because it steps chapters before it steps the
          // queue, so it has something to do on a lone movie too.
          OsdTransportButton.next => _controlButton(
            Icons.skip_next_rounded,
            onPressed: _manager.next,
            size: size,
            extent: extent,
            focusNode: _tvTransportLastFocus,
            tooltip: l10n.next,
          ),
        },
      ),
    );
  }

  Widget _buildTvBottomControlsRow() {
    return Focus(
      skipTraversal: true,
      canRequestFocus: false,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _tvSeekbarFocus.requestFocus();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildDockedTransportRow(),
          const SizedBox(width: AppSpacing.spaceXs),
          Expanded(child: _buildSecondaryControlsRow()),
        ],
      ),
    );
  }

  /// The ends of the secondary row carry the TV focus nodes, so they follow
  /// whatever order the buttons are in. Without a stop on the last one, right
  /// walks focus out of the row and into the overlay above it.
  List<Widget> _wireTvSecondaryEnds(List<Widget> buttons) {
    if (!PlatformDetection.isTV) return buttons;
    final first = buttons.indexWhere((button) => button is _TvFocusButton);
    if (first < 0) return buttons;
    final last = buttons.lastIndexWhere((button) => button is _TvFocusButton);

    final wired = [...buttons];
    if (first != last) {
      wired[first] = _withTvFocusNode(
        wired[first] as _TvFocusButton,
        _tvSecondaryFocus,
      );
    }
    wired[last] = _withTvFocusNode(
      wired[last] as _TvFocusButton,
      _tvSecondaryLastFocus,
      onRightBoundary: () {},
    );
    return wired;
  }

  _TvFocusButton _withTvFocusNode(
    _TvFocusButton button,
    FocusNode focusNode, {
    VoidCallback? onRightBoundary,
  }) => _TvFocusButton(
    focusNode: focusNode,
    extent: button.extent,
    tooltip: button.tooltip,
    onPressed: button.onPressed,
    onRightBoundary: onRightBoundary,
    child: button.child,
  );

  Widget _buildSecondaryControlsRow() {
    return ValueListenableBuilder<CastTargetKind?>(
      valueListenable: _castService.activeKindNotifier,
      builder: (context, _, _) {
        final l10n = AppLocalizations.of(context);
        final item = _queue.currentItem;
        final canFavorite =
            !_isPrerollQueueItem(item) &&
            ((_itemIdForQueueItem(item)?.isNotEmpty) ?? false);
        final isFavorite = canFavorite && _queueItemIsFavorite(item);
        final hasChapters =
            item is AggregatedItem && _playingChapters(item).isNotEmpty;
        final canBrowse = _canBrowseEpisodes(item);
        final hasCast = _hasCastCrew(item);
        final showSubtitleButton = _hasSubtitleChoices;
        final quickSubtitles =
            !PlatformDetection.isTV &&
            _hasSubtitleStreams &&
            _prefs.get(UserPreferences.quickSubtitleToggle);
        final subtitleButtonIcon = _hasSubtitleStreams
            ? Icons.subtitles_outlined
            : Icons.download_rounded;
        final hidden = osdButtonLayout.hidden(_prefs);
        bool shows(OsdButton button) => !hidden.contains(button.id);

        final isLandscape =
            MediaQuery.of(context).orientation == Orientation.landscape;
        final compact = _isCompactPlayerViewport(context);
        final scale = _osdButtonScale;
        final rowSize = osdRowButtonSize(
          landscape: isLandscape,
          compact: compact,
        );
        final secondaryIconSize = rowSize.icon * scale;
        final secondaryExtent = rowSize.extent * scale;
        final secondaryTextSize = isLandscape
            ? AppTypography.fontSizeMd
            : AppTypography.fontSizeSm;

        final Widget? speedButton;
        if (!shows(OsdButton.speed)) {
          speedButton = null;
        } else if (PlatformDetection.isTV) {
          speedButton = _TvFocusButton(
            extent: secondaryExtent,
            tooltip: l10n.playerTooltipPlaybackSpeed,
            onPressed: () {
              _showControls();
              _showSpeedSelector();
            },
            child: Text(
              '${_speedLabel}x',
              style: TextStyle(
                color: Colors.white,
                fontSize: secondaryTextSize,
              ),
            ),
          );
        } else {
          speedButton = _buildSpeedButton(
            extent: secondaryExtent,
            textSize: secondaryTextSize,
            tooltip: l10n.playerTooltipPlaybackSpeed,
          );
        }

        final byButton = <OsdButton, Widget>{
          if (shows(OsdButton.syncPlay) &&
              _syncPlayManager?.state.enabled == true)
            OsdButton.syncPlay: SyncPlayPlayerButton(
              size: secondaryIconSize,
              extent: secondaryExtent,
            )
          else if (shows(OsdButton.syncPlay) &&
              _watchParty?.controlsPlayback == true)
            OsdButton.syncPlay: WatchPartyPlayerButton(
              size: secondaryIconSize,
              extent: secondaryExtent,
            ),
          if (canFavorite && shows(OsdButton.favorite))
            OsdButton.favorite: _controlButton(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              onPressed: _toggleCurrentItemFavorite,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: isFavorite
                  ? l10n.contextMenuRemoveFromFavorites
                  : l10n.contextMenuAddToFavorites,
              iconColor: isFavorite
                  ? Theme.of(context).colorScheme.error
                  : Colors.white,
            ),
          OsdButton.speed: ?speedButton,
          if (hasChapters && shows(OsdButton.chapters))
            OsdButton.chapters: _controlButton(
              Icons.bookmark_outline_rounded,
              onPressed: _showChapters,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.chapters,
            ),
          if (shows(OsdButton.queue) && _queueButtonEligible)
            OsdButton.queue: _controlButton(
              Icons.playlist_play_rounded,
              onPressed: _showQueue,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.playerQueue,
            ),
          if (canBrowse && shows(OsdButton.episodes))
            OsdButton.episodes: _controlButton(
              Icons.video_library_outlined,
              onPressed: _showEpisodes,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.episodes,
            ),
          if (showSubtitleButton && shows(OsdButton.subtitles))
            OsdButton.subtitles: _controlButton(
              subtitleButtonIcon,
              onPressed: quickSubtitles
                  ? () => unawaited(_toggleSubtitlesQuick())
                  : () => _showTrackSelector(audio: false),
              onLongPress: quickSubtitles
                  ? () => _showTrackSelector(audio: false)
                  : null,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.subtitles,
            ),
          if (shows(OsdButton.audio))
            OsdButton.audio: _controlButton(
              Icons.audiotrack_outlined,
              onPressed: () => _showTrackSelector(audio: true),
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.audio,
            ),
          if (hasCast && shows(OsdButton.castAndCrew))
            OsdButton.castAndCrew: _controlButton(
              Icons.people_outline_rounded,
              onPressed: () {
                unawaited(_showCast());
              },
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.castAndCrew,
            ),
          if (!PlatformDetection.isTV && shows(OsdButton.cast))
            OsdButton.cast: _controlButton(
              Icons.cast,
              onPressed: _castToDevice,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.cast,
            ),
          // The controls for an active cast answer to the same switch, hiding
          // the cast button and keeping its controls would read as a bug.
          if (!PlatformDetection.isTV &&
              _castService.activeKind != null &&
              shows(OsdButton.cast))
            OsdButton.castControls: _controlButton(
              switch (_castService.activeKind!) {
                CastTargetKind.googleCast => Icons.cast_connected,
                CastTargetKind.airPlay => Icons.airplay,
                _ => Icons.router,
              },
              onPressed: _showCastControls,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: l10n.playerTooltipCastControls,
            ),
          if (PlatformDetection.useDesktopUi &&
              _castService.activeKind == null &&
              shows(OsdButton.volume))
            OsdButton.volume: _buildVolumeButton(
              extent: secondaryExtent,
              iconSize: secondaryIconSize,
              tooltip: l10n.playerTooltipVolume,
            ),
          if (shows(OsdButton.quality))
            OsdButton.quality: _buildBitrateButton(
              extent: secondaryExtent,
              iconSize: secondaryIconSize,
              tooltip: l10n.playerTooltipPlaybackQuality,
            ),
          if (shows(OsdButton.zoom))
            OsdButton.zoom: _buildZoomButton(
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _letterboxCropOsd
                  ? _tooltipMessage(
                      l10n.shortcutRecropBlackBars,
                      shortcut: _recropShortcutLabel(l10n),
                    )
                  : l10n.playerZoomMode,
            ),
          if (PlatformDetection.isMobile && shows(OsdButton.orientation))
            OsdButton.orientation: _controlButton(
              _forcedLandscape
                  ? Icons.screen_lock_landscape_outlined
                  : Icons.screen_rotation_outlined,
              onPressed: _toggleOrientationLock,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _forcedLandscape
                  ? l10n.playerTooltipUnlockOrientation
                  : l10n.playerTooltipLockLandscape,
            ),
          if (shows(OsdButton.info))
            OsdButton.info: _controlButton(
              Icons.info_outline_rounded,
              onPressed: _showStreamInfo,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _tooltipMessage(l10n.playbackInformation, shortcut: 'I'),
            ),
          if (shows(OsdButton.pictureInPicture) &&
              !_castOwnsTransport &&
              (_activeHtmlVideoBackend?.supportsPictureInPicture ?? false))
            OsdButton.pictureInPicture: _controlButton(
              _isInBrowserPiP
                  ? Icons.picture_in_picture_rounded
                  : Icons.picture_in_picture_alt_rounded,
              onPressed: _toggleBrowserPiP,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _isInBrowserPiP
                  ? _tooltipMessage(l10n.playerTooltipExitPictureInPicture)
                  : _tooltipMessage(l10n.playerTooltipPictureInPicture),
            ),
          if (PlatformDetection.useDesktopUi && shows(OsdButton.fullscreen))
            OsdButton.fullscreen: _controlButton(
              _isDesktopFullscreen
                  ? Icons.fullscreen_exit_rounded
                  : Icons.fullscreen_rounded,
              onPressed: _toggleDesktopFullscreen,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _isDesktopFullscreen
                  ? _tooltipMessage(
                      l10n.playerTooltipExitFullscreen,
                      shortcut: 'Esc',
                    )
                  : _tooltipMessage(
                      l10n.playerTooltipEnterFullscreen,
                      shortcut: 'F11',
                    ),
            ),
          if (PlatformDetection.useDesktopUi &&
              !PlatformDetection.isWeb &&
              !_isDesktopFullscreen &&
              shows(OsdButton.floatOnTop))
            OsdButton.floatOnTop: _controlButton(
              _isAlwaysOnTop ? Icons.push_pin : Icons.push_pin_outlined,
              onPressed: _toggleAlwaysOnTop,
              size: secondaryIconSize,
              extent: secondaryExtent,
              tooltip: _isAlwaysOnTop
                  ? _tooltipMessage(l10n.playerTooltipExitFloatOnTop)
                  : _tooltipMessage(l10n.playerTooltipFloatOnTop),
            ),
        };

        final secondaryButtons = _wireTvSecondaryEnds([
          for (final button in osdButtonLayout.ordered(
            OsdButton.values,
            (button) => button.id,
            _prefs,
          ))
            ?byButton[button],
        ]);

        final orderedSecondaryButtons = PlatformDetection.isTV
            ? List<Widget>.generate(
                secondaryButtons.length,
                (index) => FocusTraversalOrder(
                  order: NumericFocusOrder(index.toDouble()),
                  child: secondaryButtons[index],
                ),
              )
            : secondaryButtons;

        final layoutBuilder = osdButtonRow(
          buttons: orderedSecondaryButtons,
          extent: secondaryExtent,
          landscape: isLandscape,
        );

        if (PlatformDetection.isTV) {
          return Focus(
            skipTraversal: true,
            canRequestFocus: false,
            onKeyEvent: (node, event) {
              if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                _tvSeekbarFocus.requestFocus();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: FocusTraversalGroup(
              policy: OrderedTraversalPolicy(),
              child: layoutBuilder,
            ),
          );
        }

        return layoutBuilder;
      },
    );
  }

  Future<void> _syncDesktopFullscreenState() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
      unawaited(_syncAutoHdrSwitching());
    } catch (_) {}
  }

  /// Asks the window rather than reading [_isDesktopFullscreen], because
  /// fullscreen can be toggled from outside this screen and the flag only
  /// catches up when a window event lands. A flag that says "not fullscreen"
  /// while the window is turns Escape into stopping playback.
  Future<void> _leaveFullscreenOrPlayback() async {
    bool fullscreen;
    try {
      fullscreen = await FullscreenHelper.isFullscreen();
    } catch (_) {
      fullscreen = _isDesktopFullscreen;
    }
    if (!mounted) return;
    if (fullscreen) {
      await _setDesktopFullscreen(false);
      return;
    }
    await _exitPlayback();
  }

  Future<void> _setDesktopFullscreen(bool full) async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      await FullscreenHelper.setFullscreen(full);
      if (!mounted) return;
      setState(() => _isDesktopFullscreen = full);
      unawaited(_syncAutoHdrSwitching());
    } catch (_) {}
  }

  Future<void> _toggleDesktopFullscreen() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final full = await FullscreenHelper.isFullscreen();
      _wasDesktopFullscreenOnEntry ??= full;
      await _setDesktopFullscreen(!full);
    } catch (_) {}
  }

  Future<void> _syncAlwaysOnTopState() async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      final onTop = await windowManager.isAlwaysOnTop();
      _wasAlwaysOnTopOnEntry ??= onTop;
      if (!mounted) return;
      setState(() => _isAlwaysOnTop = onTop);
    } catch (_) {}
  }

  Future<void> _setAlwaysOnTop(bool value) async {
    if (!PlatformDetection.useDesktopUi) return;
    try {
      await windowManager.setAlwaysOnTop(value);
      if (!mounted) return;
      setState(() => _isAlwaysOnTop = value);
    } catch (_) {}
  }

  Future<void> _toggleAlwaysOnTop() async {
    if (!PlatformDetection.useDesktopUi) return;
    if (_wasAlwaysOnTopOnEntry == null) {
      await _syncAlwaysOnTopState();
      _wasAlwaysOnTopOnEntry ??= _isAlwaysOnTop;
    }
    await _setAlwaysOnTop(!_isAlwaysOnTop);
  }

  void _syncMedia3VolumeBoostLevel({bool resetWhenUnavailable = false}) {
    final backend = _activeMedia3Backend;
    if (backend == null) {
      if (resetWhenUnavailable && _media3VolumeBoostLevel != 0) {
        if (mounted) {
          setState(() => _media3VolumeBoostLevel = 0);
        } else {
          _media3VolumeBoostLevel = 0;
        }
      }
      return;
    }

    final next = backend.volumeBoostLevel.clamp(0, 10).toInt();
    if (next != _media3VolumeBoostLevel) {
      if (mounted) {
        setState(() => _media3VolumeBoostLevel = next);
      } else {
        _media3VolumeBoostLevel = next;
      }
    }
  }

  Future<void> _setMedia3VolumeBoostLevel(int level) async {
    final backend = _activeMedia3Backend;
    if (backend == null) {
      return;
    }

    final clampedLevel = level.clamp(0, 10).toInt();
    if (_media3VolumeBoostLevel != clampedLevel) {
      if (mounted) {
        setState(() => _media3VolumeBoostLevel = clampedLevel);
      } else {
        _media3VolumeBoostLevel = clampedLevel;
      }
    }

    await backend.setVolumeBoostLevel(clampedLevel);
  }

  // Desktop drives the player's own (mpv) volume, independent of the OS volume
  // like mpv/vlc; only mobile attenuates the system volume.
  bool get _useSystemVolume => PlatformDetection.isMobile;

  Future<void> _changeVolumeBy(double delta) async {
    final castKind = _castService.activeKind;
    if (castKind != null) {
      final current = _remoteVolume ?? 1.0;
      final next = (current + delta).clamp(0.0, 1.0);
      await _setRemoteVolume(next);
      return;
    }

    if (_useSystemVolume) {
      final media3Backend = _activeMedia3Backend;
      if (media3Backend != null) {
        _syncMedia3VolumeBoostLevel();
        final effectiveVolume =
            _systemVolume + (_media3VolumeBoostLevel / 10.0);
        final nextEffective = (effectiveVolume + delta)
            .clamp(0.0, 2.0)
            .toDouble();
        final nextSystemVolume = nextEffective.clamp(0.0, 1.0).toDouble();
        final nextBoostLevel = nextEffective <= 1.0
            ? 0
            : ((nextEffective - 1.0) * 10.0).round().clamp(0, 10).toInt();
        await _setMedia3VolumeBoostLevel(nextBoostLevel);
        unawaited(
          _setMobileSystemVolume(nextSystemVolume, syncFromSystem: true),
        );
      } else {
        final next = (_systemVolume + delta).clamp(0.0, 1.0);
        unawaited(_setMobileSystemVolume(next, syncFromSystem: true));
      }
      _showVolumeIndicator();
      return;
    }

    final backend = _manager.backend;
    if (backend == null) return;

    final next = (_playerVolume + (delta * 100.0)).clamp(0.0, maxPlayerVolume);
    _playerVolume = next;
    await backend.setVolume(next);
    _persistPlayerVolume();
    _reportVolumeToManager();
    _showVolumeIndicator();
  }

  void _handleScrollSignal(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    final dy = event.scrollDelta.dy;
    if (dy == 0) return;
    final action = _prefs.get(UserPreferences.desktopScrollWheelAction);
    if (action == DesktopScrollWheelAction.off) return;
    // A mouse wheel notch arrives as one event of forty to sixty logical
    // pixels depending on the platform, but a trackpad spreads the same
    // motion over a stream of tiny ones, and stepping on every event slams
    // the volume to an end stop on a single swipe. Deltas pool until they
    // add up to a notch, and each notch is one step.
    if (dy.sign != _scrollWheelAccumulated.sign) {
      _scrollWheelAccumulated = 0.0;
    }
    _scrollWheelAccumulated += dy;
    // Scroll sensitivity scales mouse deltas but leaves a trackpad alone, so
    // the notch follows the same rule. Without it a turned down setting would
    // take several turns to move one step, and a turned up one would make a
    // trackpad swipe a long way for the same.
    final notch = event.kind == PointerDeviceKind.mouse
        ? _scrollWheelNotch * ScrollSensitivityBinding.current
        : _scrollWheelNotch;
    if (_scrollWheelAccumulated.abs() < notch) return;
    // scrollDelta.dy is negative when scrolling up / away from the user.
    final scrollingUp = _scrollWheelAccumulated < 0;
    _scrollWheelAccumulated = 0.0;
    switch (action) {
      case DesktopScrollWheelAction.off:
        return;
      case DesktopScrollWheelAction.volume:
        unawaited(_changeVolumeBy(scrollingUp ? 0.05 : -0.05));
        _showControls();
      case DesktopScrollWheelAction.seek:
        final step = scrollingUp
            ? _prefs.get(UserPreferences.skipForwardLength)
            : _prefs.get(UserPreferences.skipBackLength);
        _seekRelative(scrollingUp ? step : -step);
    }
  }

  void _initBrightness() {
    final brightness = ScreenBrightnessPlatform.instance;

    Future.microtask(() async {
      try {
        if (PlatformDetection.isIOS) {
          await brightness.setAutoReset(true);
          final current = await brightness.system;
          if (mounted) {
            setState(() => _brightnessValue = current);
          }
          _brightnessListenerSub = brightness.onSystemScreenBrightnessChanged
              .listen((value) {
                if (mounted && (value - _brightnessValue).abs() > 0.01) {
                  setState(() => _brightnessValue = value);
                }
              });
        } else {
          await brightness.setAutoReset(false);
          final current = await brightness.application;
          if (mounted) {
            setState(() => _brightnessValue = current);
          }
          _brightnessListenerSub = brightness
              .onApplicationScreenBrightnessChanged
              .listen((value) {
                if (mounted && (value - _brightnessValue).abs() > 0.01) {
                  setState(() => _brightnessValue = value);
                }
              });
        }
      } catch (_) {}
    });
  }

  void _syncBrightnessFromSystem() {
    Future.microtask(() async {
      try {
        final current = PlatformDetection.isIOS
            ? await ScreenBrightnessPlatform.instance.system
            : await ScreenBrightnessPlatform.instance.application;
        if (mounted && (current - _brightnessValue).abs() > 0.01) {
          setState(() => _brightnessValue = current);
        }
      } catch (_) {}
    });
  }

  void _initSystemVolume() {
    final vc = VolumeController.instance;
    vc.showSystemUI = false;

    _playerVolume = 100.0;
    unawaited(_manager.backend?.setVolume(100.0));

    _volumeListenerSub = listenToSystemVolume((value) {
      if (mounted && (value - _systemVolume).abs() > 0.01) {
        setState(() => _systemVolume = value);
        _reportVolumeToManager();
      }

      if (value < 0.99 &&
          _media3VolumeBoostLevel > 0 &&
          _activeMedia3Backend != null) {
        unawaited(_setMedia3VolumeBoostLevel(0));
      }
    });
  }

  void _initDesktopVolume() {
    _playerVolume = _prefs
        .get(UserPreferences.playerVolume)
        .clamp(0.0, maxPlayerVolume)
        .toDouble();
    unawaited(_manager.backend?.setVolume(_playerVolume));
    _reportVolumeToManager();
    // A session remote sets the backend and reports its level without coming
    // through here, so the slider follows it and a new backend keeps it.
    _volumeListenerSub = _manager.volumeStream.listen((level) {
      if (!mounted || (level - _playerVolume).abs() < 0.5) return;
      setState(() => _playerVolume = level);
      _persistPlayerVolume();
    });
  }

  void _persistPlayerVolume() {
    if (!PlatformDetection.isDesktop && !PlatformDetection.isWeb) return;
    _persistVolumeTimer?.cancel();
    _persistVolumeTimer = Timer(const Duration(milliseconds: 400), () {
      unawaited(_prefs.set(UserPreferences.playerVolume, _playerVolume));
    });
  }

  /// Puts the volume where the progress report can carry it to a remote
  /// controller. Reads [_osdVolume] because a phone's volume is the system one
  /// and a desktop's is the player's.
  void _reportVolumeToManager() {
    final level = (_osdVolume * 100).clamp(0.0, maxPlayerVolume).toDouble();
    _manager.reportVolumeState(volume: level, isMuted: level <= 0);
  }

  Future<void> _setMobileSystemVolume(
    double value, {
    bool syncFromSystem = false,
  }) async {
    final clamped = value.clamp(0.0, 1.0);

    if (mounted && (clamped - _systemVolume).abs() > 0.01) {
      setState(() => _systemVolume = clamped);
      _reportVolumeToManager();
    }

    _pendingMobileSystemVolume = clamped;
    if (_isApplyingMobileSystemVolume) {
      return;
    }

    _isApplyingMobileSystemVolume = true;

    try {
      while (_pendingMobileSystemVolume != null) {
        final next = _pendingMobileSystemVolume!;
        _pendingMobileSystemVolume = null;
        await VolumeController.instance.setVolume(next);
      }

      if (syncFromSystem) {
        final actual = await VolumeController.instance.getVolume();
        if (mounted && (actual - _systemVolume).abs() > 0.01) {
          setState(() => _systemVolume = actual);
        }
      }
    } catch (_) {
    } finally {
      _isApplyingMobileSystemVolume = false;
    }
  }

  void _showVolumeIndicator() {
    setState(() => _showVolumeOverlay = true);
    _volumeOverlayTimer?.cancel();
    _volumeOverlayTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _showVolumeOverlay = false);
    });
  }

  void _showBrightnessIndicator() {
    setState(() => _showBrightnessOverlay = true);
    _brightnessOverlayTimer?.cancel();
    _brightnessOverlayTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _showBrightnessOverlay = false);
    });
  }

  Future<void> _setBrightness(double value) async {
    try {
      final clamped = value.clamp(0.0, 1.0);
      if (PlatformDetection.isIOS) {
        await ScreenBrightnessPlatform.instance.setSystemScreenBrightness(
          clamped,
        );
      } else {
        await ScreenBrightnessPlatform.instance.setApplicationScreenBrightness(
          clamped,
        );
      }
    } catch (_) {}
  }

  // Kids Mode leaves it off like the other surface gestures, which also lets a
  // tap bring the controls up at once instead of after the double-tap wait.
  bool get _surfaceDoubleTapSeeks =>
      PlatformDetection.useMobileUi &&
      !_isOsdLocked &&
      !_isCurrentPreroll &&
      !_kidsMode;

  // onDoubleTap holds back every tap under it, the controls included, until
  // the double-tap timeout runs out. So the desktop double-click is timed here
  // and the mobile double-tap goes through _surfaceTaps.
  void _onSurfaceTapUp(TapUpDetails details) {
    if (PlatformDetection.useDesktopUi) {
      _onDesktopClick();
    } else if (_surfaceDoubleTapSeeks) {
      _surfaceTaps.tapUp(details);
    } else {
      _toggleControls();
    }
  }

  void _onDesktopClick() {
    final now = clock.now();
    final last = _lastDesktopClickAt;
    _lastDesktopClickAt = now;
    if (last != null && now.difference(last) < kDoubleTapTimeout) {
      _lastDesktopClickAt = null;
      // The first click already played or paused, so the second puts playback
      // back the way it was.
      unawaited(
        _wasPlayingBeforeDesktopClick ? _manager.resume() : _manager.pause(),
      );
      unawaited(_toggleDesktopFullscreen());
      return;
    }
    _wasPlayingBeforeDesktopClick = _state.isPlaying;
    _togglePlayPause();
    _showControls();
  }

  void _onSurfaceSecondaryTap() {
    if (_dismissControlsOrOverlays()) {
      _suppressHoverControls();
    }
  }

  void _handleControlButtonPress(VoidCallback onPressed) {
    onPressed();
    _showControls();
  }

  void _onSurfaceDoubleTap(Offset localPosition) {
    // The OSD can lock or a preroll start between the two taps.
    if (!_surfaceDoubleTapSeeks) return;
    final screenWidth = MediaQuery.sizeOf(context).width;
    _doubleTapSkip(forward: localPosition.dx >= screenWidth / 2);
  }

  void _onSurfaceLongPressStart(LongPressStartDetails _) {
    if (!_canUseTemporarySpeed()) return;
    _surfaceTaps.cancel();
    unawaited(_startTemporarySpeed());
  }

  // Also called for every press that never became a hold.
  void _onSurfaceLongPressEnd() {
    if (!_temporarySpeedActive) return;
    setState(_cancelTemporarySpeed);
  }

  void _doubleTapSkip({required bool forward}) {
    final ms = _prefs.get(
      forward
          ? UserPreferences.skipForwardLength
          : UserPreferences.skipBackLength,
    );
    _skipWithIndicator(forward ? ms : -ms);
  }

  // A seek with the controls hidden keeps them hidden and only shows how far
  // it went, so the picture stays in view.
  void _keyboardSeek(int ms) {
    if (_controlsVisible) {
      _seekRelative(ms);
    } else {
      _skipWithIndicator(ms);
    }
  }

  void _skipWithIndicator(int ms) {
    _seekRelative(ms, showControls: false);
    if (ms > 0) {
      _skipForwardAccum += ms;
      setState(() => _showSkipForward = true);
      _skipForwardTimer?.cancel();
      _skipForwardTimer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _showSkipForward = false;
            _skipForwardAccum = 0;
          });
        }
      });
    } else {
      _skipBackwardAccum -= ms;
      setState(() => _showSkipBackward = true);
      _skipBackwardTimer?.cancel();
      _skipBackwardTimer = Timer(const Duration(milliseconds: 600), () {
        if (mounted) {
          setState(() {
            _showSkipBackward = false;
            _skipBackwardAccum = 0;
          });
        }
      });
    }
  }

  void _onVerticalDragStart(DragStartDetails details) {
    final size = MediaQuery.sizeOf(context);
    _verticalDragStartY = details.localPosition.dy;
    _verticalDragIgnored = startsInSystemEdgeStrip(
      _verticalDragStartY,
      size.height,
      MediaQuery.paddingOf(context),
    );
    if (_verticalDragIgnored) return;
    _verticalDragIsVolume = details.localPosition.dx > size.width / 2;
    if (_verticalDragIsVolume) {
      final baseVolume = PlatformDetection.isMobile
          ? _systemVolume
          : _playerVolume / 100.0;
      final includeBoost =
          PlatformDetection.isMobile && _activeMedia3Backend != null;
      _verticalDragStartValue = includeBoost
          ? baseVolume + (_media3VolumeBoostLevel / 10.0)
          : baseVolume;
      return;
    }
    _verticalDragStartValue = _brightnessValue;
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    if (_verticalDragIgnored) return;
    final screenHeight = MediaQuery.sizeOf(context).height;
    final deltaY = _verticalDragStartY - details.localPosition.dy;
    final deltaValue = deltaY / (screenHeight * 0.7);

    if (_verticalDragIsVolume) {
      if (PlatformDetection.isMobile) {
        final media3Backend = _activeMedia3Backend;
        if (media3Backend != null) {
          final rawEffective = (_verticalDragStartValue + deltaValue)
              .clamp(0.0, 2.0)
              .toDouble();
          final newSystemVolume = rawEffective.clamp(0.0, 1.0).toDouble();
          final newBoostLevel = rawEffective <= 1.0
              ? 0
              : ((rawEffective - 1.0) * 10.0).round().clamp(0, 10).toInt();
          unawaited(_setMedia3VolumeBoostLevel(newBoostLevel));
          unawaited(_setMobileSystemVolume(newSystemVolume));
        } else {
          final newVolume = (_verticalDragStartValue + deltaValue)
              .clamp(0.0, 1.0)
              .toDouble();
          unawaited(_setMobileSystemVolume(newVolume));
        }
      } else {
        final newVolume = (_verticalDragStartValue + deltaValue)
            .clamp(0.0, maxPlayerVolume / 100)
            .toDouble();
        _playerVolume = newVolume * 100.0;
        _manager.backend?.setVolume(_playerVolume);
        _persistPlayerVolume();
        _reportVolumeToManager();
      }
      _showVolumeIndicator();
    } else {
      final newBrightness = (_verticalDragStartValue + deltaValue).clamp(
        0.0,
        1.0,
      );
      _brightnessValue = newBrightness;
      _setBrightness(newBrightness);
      _showBrightnessIndicator();
    }
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_verticalDragIgnored) return;
    if (_verticalDragIsVolume && PlatformDetection.isMobile) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  void _onVerticalDragCancel() {
    if (_verticalDragIgnored) return;
    if (_verticalDragIsVolume && PlatformDetection.isMobile) {
      unawaited(_setMobileSystemVolume(_systemVolume, syncFromSystem: true));
    }
  }

  void _onSwipeSeekStart(DragStartDetails details) {
    if (_state.duration <= Duration.zero ||
        startsInSystemEdgeStrip(
          details.localPosition.dy,
          MediaQuery.sizeOf(context).height,
          MediaQuery.paddingOf(context),
        )) {
      return;
    }
    _suppressSeekPrompts(duration: _seekDragPromptSuppressionDuration);
    final from = _scrubBasePosition;
    _swipeSeekFrom = from;
    _swipeSeekStartX = details.localPosition.dx;
    _accumulateScrub(from, showControls: false);
  }

  void _onSwipeSeekUpdate(DragUpdateDetails details) {
    final from = _swipeSeekFrom;
    if (from == null) return;
    // A full-width sweep covers the larger of 90 seconds or a twelfth of the
    // runtime, the same as the native Apple player.
    final sweepMs = math.max(90000, _state.duration.inMilliseconds ~/ 12);
    final dx = details.localPosition.dx - _swipeSeekStartX;
    final offsetMs = dx / MediaQuery.sizeOf(context).width * sweepMs;
    _accumulateScrub(
      from + Duration(milliseconds: offsetMs.round()),
      showControls: false,
    );
    _prefetchVisibleTrickplayPreview(_pendingScrubSeekTarget!);
  }

  void _onSwipeSeekEnd(DragEndDetails _) {
    if (_swipeSeekFrom == null) return;
    setState(() => _swipeSeekFrom = null);
    _suppressSeekPrompts();
    _commitPendingScrub();
  }

  Widget _buildVolumeOverlay() {
    final displayVolume = _useSystemVolume
        ? _systemVolume
        : _playerVolume / 100.0;
    final usingMedia3Boost =
        PlatformDetection.isMobile && _activeMedia3Backend != null;
    final overlayProgress = usingMedia3Boost
        ? ((displayVolume * 100.0) + (_media3VolumeBoostLevel * 10.0)).clamp(
                0.0,
                200.0,
              ) /
              200.0
        : (displayVolume * 100 / maxPlayerVolume).clamp(0.0, 1.0);
    final overlayLabel = usingMedia3Boost && _media3VolumeBoostLevel > 0
        ? 'Volume +$_media3VolumeBoostLevel'
        : '${(displayVolume * 100).round()}%';
    final inverted =
        _prefs.get(UserPreferences.gestureIndicatorPlacement) ==
        GestureIndicatorPlacement.inverted;
    final alignmentX = inverted ? -0.85 : 0.85;
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _showVolumeOverlay ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: IgnorePointer(
          child: Align(
            alignment: Alignment(alignmentX, 0.0),
            child: _buildGestureIndicator(
              icon: displayVolume <= 0
                  ? Icons.volume_off_rounded
                  : displayVolume < 0.5
                  ? Icons.volume_down_rounded
                  : Icons.volume_up_rounded,
              value: overlayProgress,
              label: overlayLabel,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrightnessOverlay() {
    final inverted =
        _prefs.get(UserPreferences.gestureIndicatorPlacement) ==
        GestureIndicatorPlacement.inverted;
    final alignmentX = inverted ? 0.85 : -0.85;
    return Positioned.fill(
      child: AnimatedOpacity(
        opacity: _showBrightnessOverlay ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: IgnorePointer(
          child: Align(
            alignment: Alignment(alignmentX, 0.0),
            child: _buildGestureIndicator(
              icon: _brightnessValue <= 0.25
                  ? Icons.brightness_low_rounded
                  : _brightnessValue >= 0.75
                  ? Icons.brightness_high_rounded
                  : Icons.brightness_medium_rounded,
              value: _brightnessValue,
              label: '${(_brightnessValue * 100).round()}%',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeSeekOverlay() {
    final from = _swipeSeekFrom;
    if (from == null) return const SizedBox.shrink();
    final target = _pendingScrubSeekTarget ?? from;
    final offset = Duration(seconds: target.inSeconds - from.inSeconds);
    final sign = offset.isNegative ? '-' : '+';
    return _buildTopPill(
      Text(
        '${formatPlaybackDuration(target)} / '
        '${formatPlaybackDuration(_state.duration)}   '
        '$sign${formatPlaybackDuration(offset.abs())}',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontFeatures: [FontFeature.tabularFigures()],
        ),
      ),
    );
  }

  Widget _buildTemporarySpeedOverlay() {
    return _buildTopPill(
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${_temporarySpeed.toStringAsFixed(0)}x',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 6),
          const AdaptiveIcon(
            Icons.fast_forward_rounded,
            color: Colors.white,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildTopPill(Widget child) {
    return Positioned(
      top: MediaQuery.paddingOf(context).top + AppSpacing.spaceLg,
      left: 0,
      right: 0,
      child: IgnorePointer(
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.6),
              borderRadius: AppRadius.circular(14),
            ),
            child: child,
          ),
        ),
      ),
    );
  }

  Widget _buildGestureIndicator({
    required IconData icon,
    required double value,
    required String label,
  }) {
    const barHeight = 120.0;
    final fillHeight = barHeight * value.clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.6),
        borderRadius: AppRadius.circular(14),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AdaptiveIcon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 10),
          SizedBox(
            height: barHeight,
            width: 4,
            child: ClipRRect(
              borderRadius: AppRadius.circular(2),
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: ColoredBox(color: Colors.white24),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: fillHeight,
                    child: const ColoredBox(color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 88,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkipIndicatorOverlay() {
    if (!_showSkipForward && !_showSkipBackward) return const SizedBox.shrink();
    final isForward = _showSkipForward;
    final accum = isForward ? _skipForwardAccum : _skipBackwardAccum;
    final seconds = accum ~/ 1000;
    if (seconds <= 0) return const SizedBox.shrink();
    final compact = _isCompactPlayerViewport(context);
    return Positioned.fill(
      child: IgnorePointer(
        child: Align(
          alignment: isForward
              ? const Alignment(0.58, 0.0)
              : const Alignment(-0.58, 0.0),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 16 : 22,
              vertical: compact ? 10 : 13,
            ),
            decoration: BoxDecoration(
              color: const Color(0xD80D1017),
              borderRadius: AppRadius.circular(40),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x80000000),
                  blurRadius: 18,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AdaptiveIcon(
                  isForward
                      ? Icons.fast_forward_rounded
                      : Icons.fast_rewind_rounded,
                  color: AppColorScheme.accent,
                  size: compact ? 24 : 28,
                ),
                const SizedBox(width: 8),
                Text(
                  AppLocalizations.of(context).secondsCount(seconds),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: compact ? 13 : 15,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterFeedbackOverlay() {
    final icon = _centerFeedbackIcon;
    if (icon == null) return const SizedBox.shrink();
    final compact = _isCompactPlayerViewport(context);
    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: TweenAnimationBuilder<double>(
            key: ValueKey('$icon:${_centerFeedbackLabel ?? ''}'),
            tween: Tween(begin: 0.86, end: 1.0),
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            builder: (context, scale, child) => Transform.scale(
              scale: scale,
              child: child,
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: _centerFeedbackLabel == null
                    ? (compact ? 18 : 22)
                    : (compact ? 18 : 24),
                vertical: compact ? 14 : 18,
              ),
              decoration: BoxDecoration(
                color: const Color(0xD80D1017),
                shape: _centerFeedbackLabel == null
                    ? BoxShape.circle
                    : BoxShape.rectangle,
                borderRadius: _centerFeedbackLabel == null
                    ? null
                    : AppRadius.circular(36),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.18),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x88000000),
                    blurRadius: 22,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AdaptiveIcon(
                    icon,
                    color: Colors.white,
                    size: compact ? 30 : 38,
                  ),
                  if (_centerFeedbackLabel != null) ...[
                    const SizedBox(width: 10),
                    Text(
                      _centerFeedbackLabel!,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: compact ? 13 : 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLockedOverlay() {
    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _showControls,
        child: SafeArea(
          child: Align(
            alignment: AlignmentDirectional.topEnd,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(
                top: AppSpacing.spaceSm,
                end: AppSpacing.spaceLg,
              ),
              child: GestureDetector(
                onLongPress: () {
                  setState(() {
                    _isOsdLocked = false;
                    _controlsVisible = true;
                  });
                  _scheduleHide();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.spaceLg,
                    vertical: AppSpacing.spaceMd,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.72),
                    borderRadius: AppRadius.circular(20),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.cardBorder.copyWith(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AdaptiveIcon(
                        Icons.lock,
                        color: Colors.white70,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        AppLocalizations.of(context).longPressToUnlock,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterTransportControls() {
    // Hide the center controls while scrubbing with a trickplay preview so the
    // preview is not covered by the play and pause buttons.
    final hasTrickplay = _trickplayInfo != null && _trickplayInfo!.isValid;
    if (_isSeeking && hasTrickplay) {
      return const SizedBox.shrink();
    }
    return _withSeekbarUpTarget(
      StreamBuilder<bool>(
        stream: _state.playingStream,
        initialData: _state.isPlaying,
        builder: (context, snap) {
          final l10n = AppLocalizations.of(context);
          final isPlaying = _isPlayingShown;

          final compact = _isCompactPlayerViewport(context);
          return osdCenterTransport(
            _osdButtonScale,
            compact: compact,
            (button, size, extent) => switch (button) {
              OsdTransportButton.previous => _controlButton(
                Icons.skip_previous_rounded,
                onPressed: _manager.previous,
                size: size,
                extent: extent,
                tooltip: l10n.playerTooltipPrevious,
              ),
              OsdTransportButton.seekBack => _controlButton(
                seekBackIcon(_prefs.get(UserPreferences.skipBackLength)),
                onPressed: () =>
                    _seekRelative(-_prefs.get(UserPreferences.skipBackLength)),
                size: size,
                extent: extent,
                tooltip: _tooltipMessage(
                  l10n.playerTooltipSeekBack,
                  shortcut: 'Left',
                ),
              ),
              OsdTransportButton.playPause => _controlButton(
                isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                onPressed: () => isPlaying
                    ? _manager.pause()
                    : _resumeWithConfiguredRewind(),
                size: size,
                extent: extent,
                focusNode: _primaryPlayFocus,
                emphasized: true,
                tooltip: _tooltipMessage(
                  isPlaying ? l10n.pause : l10n.play,
                  shortcut: 'Space',
                ),
              ),
              OsdTransportButton.seekForward => _controlButton(
                seekForwardIcon(_prefs.get(UserPreferences.skipForwardLength)),
                onPressed: () => _seekRelative(
                  _prefs.get(UserPreferences.skipForwardLength),
                ),
                size: size,
                extent: extent,
                tooltip: _tooltipMessage(
                  l10n.playerTooltipSeekForward,
                  shortcut: 'Right',
                ),
              ),
              OsdTransportButton.next => _controlButton(
                Icons.skip_next_rounded,
                onPressed: _manager.next,
                size: size,
                extent: extent,
                tooltip: l10n.next,
              ),
            },
          );
        },
      ),
    );
  }

  Widget _buildKidsControls() {
    _scheduleOverlayMeasurement();
    final item = _queue.currentItem;
    final logoUrl = item == null ? null : _logoUrlForQueueItem(item);
    final episodeName = item is AggregatedItem && item.seriesName != null
        ? item.name
        : null;
    final next = _nextUpCandidate();
    final audioStreams = _currentPlaybackMediaStreams()
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final spoken =
        audioStreams.firstWhere(
              (s) => s['Index'] == _manager.audioStreamIndex,
              orElse: () => const <String, dynamic>{},
            )['Language']
            as String?;
    final wordsOn = (_manager.subtitleStreamIndex ?? -1) >= 0;
    final wordsTarget = _kidsWordsIndex(spoken);
    final languages = kidsAudioLanguageChoices(audioStreams);
    return StreamBuilder<bool>(
      stream: _state.playingStream,
      initialData: _state.isPlaying,
      builder: (context, _) {
        final isPlaying = _isPlayingShown;
        return KidsPlayerControls(
          showName: _currentItemTitle(),
          episodeName: episodeName,
          logo: logoUrl == null
              ? null
              : offlineAwareImageProvider(logoUrl, headers: serverImageHeaders),
          tick: _clockTick,
          progress: () {
            final duration = _state.duration.inMilliseconds;
            if (duration <= 0) return 0;
            // A skip while paused reports its new spot only once playback
            // runs again, so the star follows the seek target until then.
            return _seekBasePosition.inMilliseconds / duration;
          },
          isPlaying: isPlaying,
          playFocusNode: _primaryPlayFocus,
          homeFocusNode: _kidsHomeFocus,
          panelKey: _bottomOverlayKey,
          onHome: () => unawaited(_exitPlayback()),
          onPlayPause: () => _handleControlButtonPress(
            () => isPlaying
                ? _manager.pause()
                : unawaited(_resumeWithConfiguredRewind()),
          ),
          onBack: () =>
              _seekRelative(-_prefs.get(UserPreferences.skipBackLength)),
          onForward: () =>
              _seekRelative(_prefs.get(UserPreferences.skipForwardLength)),
          wordsOn: wordsOn,
          onToggleWords: wordsOn || wordsTarget != null
              ? () => unawaited(_toggleKidsWords(wordsTarget))
              : null,
          languageName: languages.isEmpty || spoken == null
              ? null
              : languageOwnName(spoken),
          onNextLanguage: languages.isEmpty
              ? null
              : () => unawaited(_nextKidsLanguage(languages, spoken)),
          upNext: next == null
              ? null
              : KidsUpNext(
                  title: next.name,
                  number: next.indexNumber,
                  image: next.primaryImageTag == null
                      ? null
                      : offlineAwareImageProvider(
                          _clientForItem(next).imageApi.getPrimaryImageUrl(
                            next.id,
                            maxWidth: 400,
                            tag: next.primaryImageTag,
                          ),
                          headers: serverImageHeaders,
                        ),
                  onPlay: () => unawaited(_manager.next()),
                ),
        );
      },
    );
  }

  int? _kidsWordsIndex(String? spokenLanguage) {
    final secondary = _manager.secondarySubtitleStreamIndex;
    return selectKidsSubtitleIndex(
      subtitleStreams: _currentPlaybackMediaStreams()
          .where((s) => s['Type'] == 'Subtitle' && s['Index'] != secondary)
          .toList(),
      spokenLanguage: spokenLanguage,
      appLanguage: Localizations.localeOf(context).languageCode,
      prefs: _prefs,
    );
  }

  Future<void> _toggleKidsWords(int? target) async {
    _showControls();
    if ((_manager.subtitleStreamIndex ?? -1) >= 0) {
      await _runSinglePlayerMutation(
        'subtitles_off',
        _manager.disableSubtitles,
      );
    } else if (target != null) {
      await _runSinglePlayerMutation(
        'subtitles_on_$target',
        () => _manager.changeSubtitleTrack(target),
      );
    }
    if (!mounted) return;
    _syncSubtitleActive();
    setState(() {});
  }

  Future<void> _nextKidsLanguage(
    List<({int index, String language})> choices,
    String? spokenLanguage,
  ) async {
    _showControls();
    final at = choices.indexWhere(
      (c) => matchLang(c.language, spokenLanguage ?? ''),
    );
    final next = choices[(at + 1) % choices.length];
    await _runSinglePlayerMutation(
      'audio_${next.index}',
      () => _manager.changeAudioTrack(next.index),
    );
    if (!mounted) return;
    // Words that are on follow the new voices.
    final words = _kidsWordsIndex(next.language);
    final current = _manager.subtitleStreamIndex ?? -1;
    if (current >= 0 && words != null && words != current) {
      await _runSinglePlayerMutation(
        'subtitles_on_$words',
        () => _manager.changeSubtitleTrack(words),
      );
    }
    if (!mounted) return;
    _syncSubtitleActive();
    setState(() {});
  }

  Widget _controlButton(
    IconData icon, {
    required VoidCallback onPressed,
    VoidCallback? onLongPress,
    double size = 24,
    double extent = 48,
    String? tooltip,
    FocusNode? focusNode,
    Color iconColor = Colors.white,
    VoidCallback? onRightBoundary,
    bool emphasized = false,
  }) {
    if (PlatformDetection.isTV) {
      return _TvFocusButton(
        focusNode: focusNode,
        extent: extent,
        tooltip: tooltip,
        emphasized: emphasized,
        onPressed: () => _handleControlButtonPress(onPressed),
        onRightBoundary: onRightBoundary,
        child: AdaptiveIcon(icon, color: iconColor, size: size),
      );
    }
    final button = _OsdIconButton(
      focusNode: focusNode,
      extent: extent,
      tooltip: PlatformDetection.useDesktopUi ? tooltip : null,
      emphasized: emphasized,
      onPressed: () => _handleControlButtonPress(onPressed),
      icon: AdaptiveIcon(icon, color: iconColor, size: size),
    );
    if (onLongPress == null) return button;
    return GestureDetector(
      onLongPress: () => _handleControlButtonPress(onLongPress),
      child: button,
    );
  }

  double get _osdVolume =>
      _useSystemVolume ? _systemVolume : _playerVolume / 100.0;

  void _setOsdVolume(double fraction) {
    final clamped = fraction.clamp(0.0, maxPlayerVolume / 100).toDouble();
    if (_useSystemVolume) {
      unawaited(_setMobileSystemVolume(clamped, syncFromSystem: true));
    } else {
      setState(() => _playerVolume = clamped * 100.0);
      _manager.backend?.setVolume(_playerVolume);
      _persistPlayerVolume();
      _reportVolumeToManager();
    }
    _showControls();
  }

  void _toggleMute() {
    if (_osdVolume > 0) {
      _volumeBeforeMute = _osdVolume;
      _setOsdVolume(0);
    } else {
      _setOsdVolume(_volumeBeforeMute > 0 ? _volumeBeforeMute : 1.0);
    }
  }

  Widget _buildVolumeButton({
    double extent = 48,
    double iconSize = 24,
    String? tooltip,
  }) {
    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(
          Colors.black.withValues(alpha: 0.85),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: AppRadius.circular(12)),
        ),
        padding: const WidgetStatePropertyAll(EdgeInsets.zero),
      ),
      menuChildren: [_buildVolumeSliderMenu()],
      builder: (context, controller, child) {
        return SizedBox(
          width: extent,
          height: extent,
          child: IconButton(
            tooltip: tooltip,
            onPressed: () {
              _showControls();
              if (controller.isOpen) {
                controller.close();
              } else {
                controller.open();
              }
            },
            icon: AdaptiveIcon(
              volumeIconFor(_osdVolume),
              color: Colors.white,
              size: iconSize,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        );
      },
    );
  }

  Widget _buildVolumeSliderMenu() {
    return StatefulBuilder(
      builder: (context, setMenuState) {
        void apply(double v) {
          setMenuState(() {});
          _setOsdVolume(v);
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: SizedBox(
            width: 220,
            child: Row(
              children: [
                IconButton(
                  tooltip: _osdVolume <= 0
                      ? AppLocalizations.of(context).unmute
                      : AppLocalizations.of(context).mute,
                  onPressed: () {
                    setMenuState(() {});
                    _toggleMute();
                  },
                  icon: AdaptiveIcon(
                    volumeIconFor(_osdVolume),
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                Expanded(
                  child: SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColorScheme.accent,
                      inactiveTrackColor: Colors.white24,
                      thumbColor: Colors.white,
                      overlayColor: Colors.white24,
                    ),
                    child: Slider(
                      value: _osdVolume.clamp(0.0, maxPlayerVolume / 100),
                      max: maxPlayerVolume / 100,
                      onChanged: apply,
                    ),
                  ),
                ),
                SizedBox(
                  width: 38,
                  child: Text(
                    '${(_osdVolume * 100).round()}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSpeedButton({
    double extent = 48,
    double textSize = AppTypography.fontSizeSm,
    String? tooltip,
  }) {
    return SizedBox(
      width: extent,
      height: extent,
      child: Tooltip(
        message: PlatformDetection.useDesktopUi ? (tooltip ?? '') : '',
        child: InkWell(
          borderRadius: AppRadius.circular(extent / 2),
          onTap: () {
            _showControls();
            _showSpeedSelector();
          },
          child: Center(
            child: Text(
              '${_speedLabel}x',
              style: TextStyle(color: Colors.white, fontSize: textSize),
            ),
          ),
        ),
      ),
    );
  }

  /// Apple's engine holds video at 2x, since AVPlayer gets unstable past it.
  late final List<double> _speedSteps = [
    0.5,
    0.75,
    1.0,
    1.25,
    1.5,
    1.75,
    2.0,
    if (!PlatformDetection.isApple && !PlatformDetection.isAppleTV) ...[
      2.5,
      3.0,
      3.5,
      4.0,
      5.0,
    ],
  ];

  /// Nudges the playback speed one step along the same ladder the speed
  /// picker offers, from whichever step sits nearest the current speed.
  void _stepPlaybackSpeed(int direction) {
    final current = _state.playbackSpeed;
    var nearest = 0;
    for (var i = 1; i < _speedSteps.length; i++) {
      if ((current - _speedSteps[i]).abs() <
          (current - _speedSteps[nearest]).abs()) {
        nearest = i;
      }
    }
    final target = (nearest + direction).clamp(0, _speedSteps.length - 1);
    final speed = _speedSteps[target];
    if ((current - speed).abs() < 0.001) return;
    unawaited(() async {
      final changed = await _runSinglePlayerMutation(
        'speed_$speed',
        () async => _manager.setPlaybackSpeed(speed),
      );
      if (changed && mounted) {
        setState(() {});
      }
    }());
    _showControls();
  }

  /// With Quick Subtitle Toggle on, a notification replaces the controls. The
  /// selector opens when no track can be picked, so a press always shows
  /// something.
  Future<void> _toggleSubtitlesQuick() async {
    final quick = _prefs.get(UserPreferences.quickSubtitleToggle);
    final l10n = AppLocalizations.of(context);
    void notify(String message) {
      if (quick &&
          mounted &&
          _prefs.get(UserPreferences.quickSubtitleToggleToast)) {
        _showPlayerToast(message);
      }
    }

    final streams = _currentPlaybackMediaStreams();
    var picking = false;
    final shown = await _quickSubtitles.press(
      streams: streams,
      run: _runSinglePlayerMutation,
      onNothingToPick: () {
        picking = true;
        if (quick && !_hasSubtitleChoices) {
          notify(l10n.playerNoSubtitlesAvailable);
        } else {
          _showTrackSelector(audio: false);
        }
      },
    );
    if (picking) return;
    if (shown != null) notify(subtitleToggleMessage(l10n, streams, shown));
    _syncSubtitleActive();
    if (!quick) _showControls();
  }

  bool _quickSubtitleUp(KeyEvent event) {
    if (_controlsVisible ||
        event.logicalKey != LogicalKeyboardKey.arrowUp ||
        !_prefs.get(UserPreferences.quickSubtitleToggle)) {
      return false;
    }
    if (event is! KeyRepeatEvent) unawaited(_toggleSubtitlesQuick());
    return true;
  }

  void _showSpeedSelector() {
    final l10n = AppLocalizations.of(context);
    final options = _speedSteps
        .map((s) => TrackOption(label: '${s}x'))
        .toList();
    final currentIdx = _speedSteps.indexWhere(
      (s) => (_state.playbackSpeed - s).abs() < 0.001,
    );
    unawaited(() async {
      final result = await TrackSelectorDialog.show(
        context,
        title: l10n.playerTooltipPlaybackSpeed,
        options: options,
        selectedIndex: currentIdx >= 0 ? currentIdx : null,
      );
      if (result == null || !mounted) return;
      final speed = _speedSteps[result];
      final changed = await _runSinglePlayerMutation(
        'speed_$speed',
        () async => _manager.setPlaybackSpeed(speed),
        suppressBackFor: const Duration(seconds: 3),
      );
      if (changed && mounted) {
        setState(() {});
      }
    }());
    _showControls();
  }

  void _showBitrateSelector() {
    final l10n = AppLocalizations.of(context);
    final options = <int?>[null, 40, 20, 12, 8, 4, 2];
    final current = _manager.maxBitrateOverrideMbps;

    String label(int? mbps) =>
        mbps == null ? l10n.auto : l10n.bitrateValueMbps(mbps);

    final trackOptions = options
        .map((mbps) => TrackOption(label: label(mbps)))
        .toList();
    final currentIdx = options.indexWhere((mbps) => mbps == current);

    unawaited(() async {
      final result = await TrackSelectorDialog.show(
        context,
        title: l10n.bitrate,
        options: trackOptions,
        selectedIndex: currentIdx >= 0 ? currentIdx : null,
      );
      if (result == null || !mounted) return;
      final selectedBitrate = options[result];
      _manager.changeBitrate(selectedBitrate);
      unawaited(_pushMedia3UiMetadata());
    }());
    _showControls();
  }

  Widget _buildBitrateButton({
    double extent = 48,
    double iconSize = 24,
    String? tooltip,
    FocusNode? focusNode,
    VoidCallback? onRightBoundary,
  }) {
    final current = _manager.maxBitrateOverrideMbps;
    return _controlButton(
      Icons.video_settings_outlined,
      onPressed: _showBitrateSelector,
      size: iconSize,
      extent: extent,
      tooltip: tooltip,
      focusNode: focusNode,
      onRightBoundary: onRightBoundary,
      iconColor: current != null ? AppColorScheme.accent : Colors.white,
    );
  }

  void _showTrackSelector({
    required bool audio,
    bool secondary = false,
    Set<LogicalKeyboardKey> closeKeys = const {},
  }) {
    _ccLongPressTimer?.cancel();
    unawaited(
      TrackPicker.show(
        context,
        manager: _manager,
        audio: audio,
        secondary: secondary,
        closeKeys: closeKeys,
        clientFor: _clientForItem,
        useRootNavigator: false,
        runMutation: _runSinglePlayerMutation,
        onSubtitlesChanged: () {
          if (mounted) _syncSubtitleActive();
        },
        // The controls sit over the subtitles, so they step aside while the
        // delay is set and come back when it closes.
        onSubtitleDelayOpenChanged: (open) {
          if (!mounted) return;
          setState(() => _subtitleDelayOpen = open);
          if (!open && _controlsVisible) _scheduleHide();
        },
      ),
    );
    _showControls();
  }

  bool get _letterboxCropOsd =>
      _prefs.get(UserPreferences.cropBlackBars) &&
      (_activeBackend?.supportsLetterboxCrop ?? false);

  void _listenToLetterboxCropState(PlayerBackend? backend) {
    _letterboxCropAppliedSub?.cancel();
    _letterboxCropGeometrySub?.cancel();
    _letterboxCropGeometrySub = null;
    final cropper = backend?.letterboxCropper;
    _letterboxCropApplied = cropper?.isApplied ?? false;
    if (cropper == null) return;
    _letterboxCropAppliedSub = cropper.appliedStream.listen((applied) {
      if (!mounted) return;
      setState(() => _letterboxCropApplied = applied);
      unawaited(_syncMedia3ZoomMode());
    });
    // A new crop can change the fill without touching the applied flag.
    if (cropper is MpvLetterboxCropper) {
      _letterboxCropGeometrySub = cropper.geometryStream.listen((_) {
        if (mounted) setState(() {});
      });
    }
  }

  /// Nothing cropped: the user's zoom mode. A fullscreen display covers an
  /// mpv crop that is wider than the screen, since fit would show bars again.
  /// A window and a narrower crop keep the whole picture. Media3 zooms into
  /// its crop.
  ZoomMode get _effectiveZoomMode {
    if (!_letterboxCropApplied) return _zoomMode;
    final fullscreen = !PlatformDetection.useDesktopUi || _isDesktopFullscreen;
    final cropper = _activeMediaKitBackend?.letterboxCropper;
    if (cropper is MpvLetterboxCropper) {
      final screen = MediaQuery.sizeOf(context);
      return fullscreen &&
              cropper.fillsWindow(width: screen.width, height: screen.height)
          ? ZoomMode.autoCrop
          : ZoomMode.fit;
    }
    return fullscreen ? ZoomMode.autoCrop : _zoomMode;
  }

  String? _recropShortcutLabel(AppLocalizations l10n) {
    final keys = _keyBindings.keysFor(PlayerAction.recropBlackBars);
    if (keys.isEmpty) return null;
    return keyBindingLabel(keys.first, l10n);
  }

  void _recropBlackBarsFromUi() {
    final cropper = _activeBackend?.letterboxCropper;
    if (cropper == null || !cropper.isSupported) return;
    // Toasts the result of this press's scan. A later press replaces it.
    _letterboxScanResultSub?.cancel();
    _letterboxScanResultSub = null;
    if (cropper is MpvLetterboxCropper &&
        _prefs.get(UserPreferences.cropBlackBarsIntervalSeconds) == 0) {
      _letterboxScanResultSub = cropper.scanResults.listen((result) {
        _letterboxScanResultSub?.cancel();
        _letterboxScanResultSub = null;
        if (!mounted) return;
        final l10n = AppLocalizations.of(context);
        _showPlayerToast(switch (result) {
          LetterboxScanResult.cropped => l10n.playerBlackBarsCropped,
          LetterboxScanResult.noBars => l10n.playerNoBlackBarsFound,
          LetterboxScanResult.inconclusive => l10n.playerBlackBarsNotDetected,
        });
      });
    }
    unawaited(cropper.recrop());
    if (!mounted) return;
    _showPlayerToast(AppLocalizations.of(context).playerRecroppingBlackBars);
  }

  void _cyclePlayerZoom() {
    final modes = ZoomMode.values;
    final next = modes[(_zoomMode.index + 1) % modes.length];
    setState(() => _zoomMode = next);
    _prefs.set(UserPreferences.playerZoomMode, next);
    _showZoomModeToast(next);
    unawaited(_syncMedia3ZoomMode());
    unawaited(_pushMedia3UiMetadata());
  }

  Widget _buildZoomButton({
    double size = 24,
    double extent = 48,
    String? tooltip,
    FocusNode? focusNode,
    VoidCallback? onRightBoundary,
  }) {
    if (_letterboxCropOsd) {
      return _controlButton(
        Icons.crop_16_9_outlined,
        size: size,
        extent: extent,
        onPressed: _recropBlackBarsFromUi,
        tooltip: tooltip,
        focusNode: focusNode,
        onRightBoundary: onRightBoundary,
      );
    }
    return _controlButton(
      osdZoomIcon(_zoomMode),
      size: size,
      extent: extent,
      onPressed: _cyclePlayerZoom,
      tooltip: tooltip,
      focusNode: focusNode,
      onRightBoundary: onRightBoundary,
    );
  }

  void _showZoomModeToast(ZoomMode mode) {
    final l10n = AppLocalizations.of(context);
    _showPlayerToast('${l10n.playerZoomMode}: ${zoomModeLabel(l10n, mode)}');
  }

  void _showPlayerToast(String message) {
    final overlay = Overlay.of(context, rootOverlay: true);
    _zoomModeToastTimer?.cancel();
    _removeZoomModeToastOverlay();

    _zoomModeToastOverlay = OverlayEntry(
      builder: (overlayContext) => Positioned(
        top: MediaQuery.paddingOf(overlayContext).top + 12,
        left: 0,
        right: 0,
        child: IgnorePointer(
          child: Align(
            alignment: Alignment.topCenter,
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xD91A2230),
                  borderRadius: AppRadius.circular(10),
                  border: Border.all(color: const Color(0x668FA8CC), width: 1),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D000000),
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFE4ECF7),
                    fontSize: AppTypography.fontSizeSm,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    overlay.insert(_zoomModeToastOverlay!);
    _zoomModeToastTimer = Timer(
      const Duration(seconds: 3),
      _removeZoomModeToastOverlay,
    );
  }

  void _removeZoomModeToastOverlay() {
    _zoomModeToastOverlay?.remove();
    _zoomModeToastOverlay = null;
  }

  String _tooltipMessage(String label, {String? shortcut}) {
    if (shortcut == null || shortcut.isEmpty || PlatformDetection.isTV) {
      return label;
    }
    return '$label ($shortcut)';
  }

  void _showChapters() {
    final l10n = AppLocalizations.of(context);
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    final chapters = _playingChapters(item);
    if (chapters.isEmpty) return;
    int startTicks(Map<String, dynamic> ch) =>
        ch['StartPositionTicks'] as int? ?? 0;
    final positionTicks = _state.position.inMicroseconds * 10;
    final current = math.max(
      0,
      chapters.lastIndexWhere((ch) => startTicks(ch) <= positionTicks),
    );

    final imageApi = _clientForItem(item).imageApi;
    String? imageUrl(int i) {
      final tag = chapters[i]['ImageTag'] as String?;
      if (tag == null || tag.isEmpty) return null;
      final url = imageApi.getChapterImageUrl(
        item.id,
        index: i,
        maxWidth: 400,
        tag: tag,
      );
      return url.isEmpty ? null : url;
    }

    unawaited(() async {
      final result = await showStyledPlayerDialog<int>(
        context,
        title: l10n.chapters,
        maxWidth: 900,
        builder: (dialogCtx) => _ChapterRow(
          count: chapters.length,
          initialIndex: current,
          itemBuilder: (i) {
            final ch = chapters[i];
            return _PlayerRowTile(
              name: (ch['Name'] as String?) ?? l10n.chapterNumber(i + 1),
              subtitle: formatPlaybackDuration(
                Duration(microseconds: startTicks(ch) ~/ 10),
              ),
              imageUrl: imageUrl(i),
              landscape: true,
              current: i == current,
              autofocus: i == current,
              onPressed: () => Navigator.of(dialogCtx).pop(i),
            );
          },
        ),
      );
      if (result == null || !mounted) return;
      _suppressSeekPrompts();
      _seekDirect(Duration(microseconds: startTicks(chapters[result]) ~/ 10));
    }());
    _showControls();
  }

  bool get _queueButtonEligible =>
      isQueueButtonVisible(_prefs, _queue, offline: _manager.isOfflinePlayback);

  // A watch party, SyncPlay or a cast device moves the queue for everyone,
  // so then the panel only shows it.
  bool _canNavigateQueue() =>
      mounted &&
      !_manager.bringupState.phase.isInProgress &&
      _syncPlayManager?.state.enabled != true &&
      _watchParty?.controlsPlayback != true &&
      !_castOwnsTransport;

  void _showQueue() {
    if (_queuePanelOpen || !_queueButtonEligible) return;
    _queuePanelOpen = true;
    final opening = ++_queuePanelGeneration;
    unawaited(() async {
      try {
        await showStyledPlayerDialog<void>(
          context,
          title: AppLocalizations.of(context).playerQueue,
          maxWidth: 760,
          showCancel: true,
          builder: (dialogCtx) {
            final route = ModalRoute.of(dialogCtx);
            // Closed before it was built, so it takes itself down.
            if (!mounted ||
                opening != _queuePanelGeneration ||
                !_queueButtonEligible) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (route?.isActive == true) {
                  route!.navigator?.removeRoute(route);
                }
              });
              return const SizedBox.shrink();
            }
            _queuePanelRoute = route;
            return VideoQueuePanel(
              queue: _queue,
              canNavigate: _canNavigateQueue,
              navigationChanges: Listenable.merge([
                _syncPlayManager,
                _watchParty,
                _castService.activeKindNotifier,
              ]),
              onSelect: (index) async {
                _dropScrubSession(resume: false);
                await _manager.playFromQueue(index);
                if (mounted) _noteViewerActivity();
              },
            );
          },
        );
      } finally {
        if (opening == _queuePanelGeneration) {
          _queuePanelRoute = null;
          _queuePanelOpen = false;
        }
        if (mounted && !_queuePanelOpen) _showControls();
      }
    }());
    _showControls();
  }

  void _closeQueuePanel() {
    _queuePanelGeneration++;
    _queuePanelOpen = false;
    final route = _queuePanelRoute;
    _queuePanelRoute = null;
    if (route == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (route.isActive) route.navigator?.removeRoute(route);
    });
  }

  bool _canBrowseEpisodes(dynamic item) => canBrowseEpisodes(
    item,
    offline: _manager.isOfflinePlayback,
    inSyncPlay:
        _syncPlayManager?.state.enabled == true ||
        _watchParty?.controlsPlayback == true,
  );

  void _showEpisodes() {
    final item = _queue.currentItem;
    if (item is! AggregatedItem || !_canBrowseEpisodes(item)) return;
    final client = _clientForItem(item);
    final existing = _episodeBrowser;
    final browser = existing != null && existing.isFor(item)
        ? existing
        : EpisodeBrowserController(client: client, playing: item);
    if (!identical(browser, existing)) {
      existing?.dispose();
      _episodeBrowser = browser;
    }
    browser.open(item);
    final logoUrl = _logoUrlForQueueItem(item);
    final sidePanel = PlatformDetection.useMobileUi;
    unawaited(() async {
      final picked = await showStyledPlayerDialog<AggregatedItem>(
        context,
        title: item.seriesName ?? AppLocalizations.of(context).episodes,
        titleImage: logoUrl == null
            ? null
            : offlineAwareImageProvider(logoUrl, headers: serverImageHeaders),
        maxWidth: 760,
        sidePanel: sidePanel,
        builder: (dialogCtx) {
          _episodeBrowserRoute = ModalRoute.of(dialogCtx);
          return EpisodeBrowserPanel(
            controller: browser,
            imageApi: client.imageApi,
            fillHeight: sidePanel,
            onSelect: (episode) {
              _episodeBrowserRoute = null;
              Navigator.of(dialogCtx).pop(episode);
            },
          );
        },
      );
      _episodeBrowserRoute = null;
      browser.close();
      if (picked == null || !mounted || picked.id == browser.playing.id) return;
      // A scrub left pending on this episode would commit its target on the
      // next one the moment play is pressed.
      _dropScrubSession(resume: false);
      // The pick was made in the dialog, out of reach of the player's own
      // key handling, so it counts as the viewer being here now.
      if (await browser.play(_manager, picked)) _noteViewerActivity();
    }());
    _showControls();
  }

  /// A new item starting takes the browser with it, so it never offers the
  /// last one as the episode that's playing.
  void _closeEpisodeBrowser() {
    final route = _episodeBrowserRoute;
    _episodeBrowserRoute = null;
    if (route != null && route.isActive) route.navigator?.removeRoute(route);
  }

  bool _hasCastCrew(dynamic item) {
    if (item is! AggregatedItem) return false;
    if (item.people.isNotEmpty) return true;
    if (item.type == 'Episode' &&
        ((item.seriesId != null && item.seriesId!.isNotEmpty) ||
            (item.seasonId != null && item.seasonId!.isNotEmpty))) {
      return true;
    }
    return item.id == _castPeopleItemId && _castPeople.isNotEmpty;
  }

  /// Settles the cast list for whatever is playing, since a row hands over an
  /// item with no people on it. The id guard means it runs once per item.
  void _refreshCastPeopleIfNeeded() {
    final item = _queue.currentItem;
    if (item is! AggregatedItem || item.id.isEmpty) return;
    if (item.id == _castPeopleItemId) return;
    _castPeopleItemId = item.id;
    _castPeople = const [];
    unawaited(_prefetchCastPeople(item));
  }

  Future<void> _prefetchCastPeople(AggregatedItem item) async {
    final people = await _resolveCastPeople(item);
    // Set an empty answer too, or the button carries over from the last item.
    if (!mounted || _castPeopleItemId != item.id) return;
    setState(() => _castPeople = people);
  }

  Future<List<Map<String, dynamic>>> _resolveCastPeople(
    AggregatedItem item,
  ) async {
    if (item.id == _castPeopleItemId && _castPeople.isNotEmpty) {
      return _castPeople;
    }

    if (item.type != 'Episode') {
      if (item.people.isNotEmpty) {
        return item.people;
      }
      if (item.type == 'Season' &&
          item.seriesId != null &&
          item.seriesId!.isNotEmpty) {
        final client = _clientForItem(item);
        final parentCast = await resolveParentCast(
          client: client,
          seriesId: item.seriesId,
        );
        if (parentCast.isNotEmpty) return parentCast;
      }
      if (item.type == 'Movie' && item.id.isNotEmpty) {
        try {
          final client = _clientForItem(item);
          final data = await client.itemsApi.getItem(item.id);
          final people = (data['People'] as List?)
              ?.whereType<Map>()
              .map((p) => p.cast<String, dynamic>())
              .toList(growable: false);
          if (people != null && people.isNotEmpty) {
            return people;
          }
        } catch (_) {}
      }
      return const <Map<String, dynamic>>[];
    }

    final client = _clientForItem(item);
    final parentActors = await resolveParentCast(
      client: client,
      seasonId: item.seasonId,
      seriesId: item.seriesId,
    );

    return mergeEpisodePeople(
      episodePeople: item.people,
      parentActors: parentActors,
    );
  }

  Future<void> _showCast() async {
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;
    final people = await _resolveCastPeople(item);
    if (!mounted) return;
    if (people.isEmpty) return;

    final imageApi = _clientForItem(item).imageApi;

    void openPersonDetails(BuildContext routeContext, String personId) {
      if (_state.isPlaying) {
        _manager.pause();
      }
      Navigator.of(routeContext).pop();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.push(Destinations.item(personId, serverId: item.serverId));
      });
    }

    Widget personCard(
      BuildContext routeContext,
      Map<String, dynamic> person, {
      bool autofocus = false,
    }) {
      final name = (person['Name'] as String?) ?? '';
      final role = person['Role'] as String?;
      final type = person['Type'] as String?;
      final subtitle = (role != null && role.isNotEmpty) ? role : (type ?? '');
      final personId = person['Id']?.toString();
      final tag = person['PrimaryImageTag'] as String?;

      String? imageUrl;
      if (personId != null && tag != null && tag.isNotEmpty) {
        imageUrl = imageApi.getPrimaryImageUrl(
          personId,
          maxHeight: 200,
          tag: tag,
        );
      }

      return _PlayerRowTile(
        name: name,
        subtitle: subtitle,
        imageUrl: imageUrl,
        autofocus: autofocus,
        onPressed: personId == null
            ? null
            : () => openPersonDetails(routeContext, personId),
      );
    }

    unawaited(() async {
      final title = AppLocalizations.of(context).castAndCrew;
      final scrollController = ScrollController();
      try {
        await showStyledPlayerDialog<void>(
          context,
          title: title,
          titleBuilder: PlatformDetection.useDesktopUi
              ? (_) => Row(
                  children: [
                    Expanded(child: Text(title, style: playerDialogTitleStyle)),
                    HorizontalScrollControls(controller: scrollController),
                  ],
                )
              : null,
          maxWidth: 680,
          builder: (dialogCtx) => SizedBox(
            height: 210,
            child: ListView.separated(
              controller: scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.spaceXl,
                AppSpacing.spaceSm,
                AppSpacing.space2xl,
                AppSpacing.spaceSm,
              ),
              itemCount: people.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (ctx, i) =>
                  personCard(dialogCtx, people[i], autofocus: i == 0),
            ),
          ),
        );
      } finally {
        scrollController.dispose();
      }
    }());
    _showControls();
  }

  Future<void> _castToDevice() async {
    final item = _queue.currentItem;
    if (item is! AggregatedItem) return;

    if (_manager.isOfflinePlayback) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.castingUnavailableOffline)));
      return;
    }

    final positionTicks = _state.position.inMicroseconds * 10;
    final startIndex = _queue.currentIndex < 0 ? 0 : _queue.currentIndex;
    final queueItems = _queue.items
        .skip(startIndex)
        .whereType<AggregatedItem>()
        .toList(growable: false);

    await showRemotePlayToSessionDialog(
      context,
      item: item,
      queueItems: queueItems.length > 1 ? queueItems : null,
      startPositionTicks: positionTicks,
      audioStreamIndex: _manager.audioStreamIndex,
      subtitleStreamIndex: _manager.subtitleStreamIndex,
    );
    await pauseLocalPlaybackForCastHandoff();
    _takeCastTransport(item);
  }

  // Once the receiver has this item, the player's own controls drive it
  // rather than the paused copy on this device. AirPlay plays through the
  // local player, so it needs none of this.
  void _takeCastTransport(AggregatedItem item) {
    if (!mounted || _castOwnsTransport || _manager.hasTransportInterceptor) {
      return;
    }
    final kind = _castService.activeKind;
    if (kind == null || kind == CastTargetKind.airPlay) return;
    if (_castService.castItemNotifier.value?.id != item.id) return;
    _manager.setTransportInterceptor(_castTransport);
    setState(() => _castOwnsTransport = true);
    // The copy here is paused under the casting cover, so it can't float.
    unawaited(_activeHtmlVideoBackend?.exitPictureInPicture());
  }

  void _onCastChanged() {
    if (!_castOwnsTransport) return;
    if (_castService.activeKind == null) {
      _manager.setTransportInterceptor(null);
      _castOwnsTransport = false;
    }
    setState(() {});
  }

  Future<bool> _castTransport(TransportAction action, {Duration? position}) =>
      runCastTransport(
        _castService,
        action,
        _runCastAction,
        position: position,
      );

  bool get _isPlayingShown =>
      _castOwnsTransport ? castReportsPlaying(_castService) : _displayPlaying;

  Duration get _transportPosition => _castOwnsTransport
      ? Duration(microseconds: _castService.remotePositionNotifier.value ~/ 10)
      : _state.position;

  Widget _buildCastingCover() {
    final l10n = AppLocalizations.of(context);
    final label = switch (_castService.activeKind) {
      CastTargetKind.googleCast => l10n.castingToGoogleCast,
      CastTargetKind.dlna => l10n.castingViaDlna,
      _ => l10n.remotePlayback,
    };
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cast_connected, size: 64, color: Colors.white70),
              const SizedBox(height: AppSpacing.spaceMd),
              Text(
                label,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCastControls() {
    final kind = _castService.activeKind;
    if (kind == null) return;

    _refreshRemoteVolume();

    final l10n = AppLocalizations.of(context);
    final label = switch (kind) {
      CastTargetKind.googleCast => 'Google Cast',
      CastTargetKind.airPlay => 'AirPlay',
      CastTargetKind.dlna => 'DLNA',
      _ => l10n.cast,
    };

    final playbackSubtitle = _remotePlaybackState != null
        ? '${_remotePlaybackState![0].toUpperCase()}${_remotePlaybackState!.substring(1)}'
              ' · ${formatPlaybackDuration(Duration(microseconds: _remotePositionTicks ~/ 10))}'
        : null;

    unawaited(() async {
      await showStyledPlayerDialog<void>(
        context,
        title: l10n.castControlsTitle(label),
        subtitle: playbackSubtitle,
        showCancel: true,
        builder: (dialogCtx) {
          double? localVolume = _remoteVolume;
          return StatefulBuilder(
            builder: (_, setDialogState) {
              Widget actionRow(IconData icon, String text, VoidCallback onTap) {
                return InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        AdaptiveIcon(
                          icon,
                          color: Colors.white.withValues(alpha: 0.8),
                          size: 20,
                        ),
                        const SizedBox(width: 14),
                        Text(
                          text,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (kind == CastTargetKind.googleCast ||
                        kind == CastTargetKind.dlna) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                        child: Row(
                          children: [
                            const AdaptiveIcon(
                              Icons.volume_up_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.deviceVolume,
                              style: const TextStyle(color: Colors.white),
                            ),
                            if (localVolume != null) ...[
                              const Spacer(),
                              Text(
                                '${(localVolume! * 100).round()}%',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (localVolume == null)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              l10n.unavailable,
                              style: const TextStyle(color: Colors.white54),
                            ),
                          ),
                        )
                      else
                        SliderTheme(
                          data: SliderTheme.of(dialogCtx).copyWith(
                            activeTrackColor: AppColorScheme.accent,
                            inactiveTrackColor: Colors.white24,
                            thumbColor: Colors.white,
                            overlayColor: Colors.white24,
                          ),
                          child: Slider(
                            value: localVolume!.clamp(0.0, 1.0),
                            min: 0,
                            max: 1,
                            onChanged: (v) {
                              localVolume = v;
                              setDialogState(() {});
                              _setRemoteVolume(v);
                            },
                          ),
                        ),
                      Container(
                        height: 1,
                        color: Colors.white.withValues(alpha: 0.08),
                        margin: const EdgeInsets.symmetric(vertical: 4),
                      ),
                    ],
                    actionRow(Icons.play_arrow_rounded, l10n.play, () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.play(k)));
                    }),
                    actionRow(Icons.pause_rounded, l10n.pause, () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.pause(k)));
                    }),
                    actionRow(Icons.sync_rounded, l10n.syncPosition, () {
                      Navigator.pop(dialogCtx);
                      final positionTicks = _state.position.inMicroseconds * 10;
                      unawaited(
                        _runCastAction(
                          (k) => _castService.seek(
                            k,
                            positionTicks: positionTicks,
                          ),
                        ),
                      );
                    }),
                    actionRow(Icons.stop_rounded, l10n.stopCast(label), () {
                      Navigator.pop(dialogCtx);
                      unawaited(_runCastAction((k) => _castService.stop(k)));
                    }),
                  ],
                ),
              );
            },
          );
        },
      );
    }());
  }

  Future<void> _runCastAction(
    Future<void> Function(CastTargetKind kind) action,
  ) async {
    final kind = _castService.activeKind;
    if (kind == null || !mounted) return;

    try {
      await action(kind);
    } catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final label = switch (kind) {
        CastTargetKind.googleCast => 'Google Cast',
        CastTargetKind.airPlay => 'AirPlay',
        CastTargetKind.dlna => 'DLNA',
        _ => l10n.cast,
      };
      _showThrottledCastError(
        l10n.castActionFailed(label, describeError(e, l10n)),
      );
    }
  }

  void _showStreamInfo() {
    unawaited(_showStreamInfoAsync());
  }

  Future<void> _showStreamInfoAsync() async {
    final item = _queue.currentItem;
    // Live display state: the session stays "active" on an SDR monitor, so
    // the row must not claim HDR while the screen shows SDR.
    final (live, transcodingInfo, device) = await (
      _hdrBackend?.isCurrentOutputHdr() ?? Future<bool?>.value(),
      item is AggregatedItem
          ? fetchOwnTranscodingInfo(
              _clientForQueueItem(item),
              _manager.currentResolution,
            )
          : Future<Map<String, dynamic>?>.value(),
      playbackDeviceLabel(),
    ).wait;
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final streamInfoSections = _buildMedia3StreamInfoSections(
      hdrTonemapped: live == false,
      transcodingInfo: transcodingInfo,
      device: device,
    );
    // mpv's own statistics overlay, the Shift+I one, offered as a button so
    // it can be found without knowing the key.
    final mediaKit = _mpvStatsBackend;
    final hasPlaybackStats = _activeBackend is PlaybackNetworkStatsSource;
    unawaited(
      showStreamInfoDialog(
        context: context,
        title: l10n.playbackInformation,
        streamInfoSections: streamInfoSections,
        actions: [
          if (mediaKit != null)
            (
              label: mediaKit.mpvStatsVisible
                  ? l10n.hideMpvStats
                  : l10n.showMpvStats,
              icon: Icons.query_stats_rounded,
              onPressed: () {
                // Close first: in the overlay-capture arrangement a route
                // above the player stands the video down.
                Navigator.of(context, rootNavigator: true).pop();
                unawaited(mediaKit.toggleMpvStats());
              },
            ),
          if (hasPlaybackStats)
            (
              label: _playbackStatsVisible
                  ? l10n.hidePlaybackStats
                  : l10n.showPlaybackStats,
              icon: Icons.network_check_rounded,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop();
                if (!mounted) return;
                setState(() => _playbackStatsVisible = !_playbackStatsVisible);
              },
            ),
          // The same list ? and F1 open, for whoever does not know those keys.
          if (PlatformDetection.useDesktopUi)
            (
              label: l10n.keyboardShortcutsTitle,
              icon: Icons.keyboard_outlined,
              onPressed: () {
                Navigator.of(context, rootNavigator: true).pop();
                unawaited(showKeyboardShortcutsDialog(context));
                _showControls();
              },
            ),
        ],
      ),
    );
    _showControls();
  }
}

class _OsdIconButton extends StatefulWidget {
  const _OsdIconButton({
    required this.extent,
    required this.icon,
    this.focusNode,
    this.tooltip,
    this.onPressed,
    this.emphasized = false,
  });

  final FocusNode? focusNode;
  final double extent;
  final Widget icon;
  final String? tooltip;
  final VoidCallback? onPressed;
  final bool emphasized;

  @override
  State<_OsdIconButton> createState() => _OsdIconButtonState();
}

class _OsdIconButtonState extends State<_OsdIconButton> {
  FocusNode? _ownedNode;
  bool _focused = false;

  FocusNode get _node =>
      widget.focusNode ?? (_ownedNode ??= FocusNode(debugLabel: 'osd_button'));

  @override
  void initState() {
    super.initState();
    _node.addListener(_onFocusChanged);
    _focused = _node.hasFocus;
  }

  @override
  void didUpdateWidget(_OsdIconButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      final oldNode = oldWidget.focusNode ?? _ownedNode;
      oldNode?.removeListener(_onFocusChanged);
      if (oldWidget.focusNode == null) {
        _ownedNode?.dispose();
        _ownedNode = null;
      }
      _node.addListener(_onFocusChanged);
      _focused = _node.hasFocus;
    }
  }

  @override
  void dispose() {
    _node.removeListener(_onFocusChanged);
    _ownedNode?.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!mounted) return;
    setState(() => _focused = _node.hasFocus);
    if (_focused) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_node.hasFocus) return;
        Scrollable.ensureVisible(
          context,
          alignment: 0.5,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final ring = widget.emphasized ? Colors.white : AppColorScheme.accent;
    return RepaintBoundary(
      child: Focus(
        canRequestFocus: false,
        skipTraversal: true,
        onKeyEvent: (_, event) {
          if (!event.logicalKey.isSelectKey || widget.onPressed == null) {
            return KeyEventResult.ignored;
          }
          if (event is KeyDownEvent) widget.onPressed!();
          return KeyEventResult.handled;
        },
        child: AnimatedScale(
          scale: _focused ? 1.08 : 1.0,
          duration: const Duration(milliseconds: 140),
          curve: Curves.easeOutCubic,
          child: SizedBox(
            width: widget.extent,
            height: widget.extent,
            child: Stack(
              alignment: Alignment.center,
              children: [
                IgnorePointer(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 140),
                    curve: Curves.easeOutCubic,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.emphasized
                          ? AppColorScheme.accent.withValues(
                              alpha: _focused ? 1.0 : 0.88,
                            )
                          : (_focused
                                ? Colors.white.withValues(alpha: 0.22)
                                : Colors.transparent),
                      border: _focused
                          ? Border.all(color: ring, width: 2)
                          : null,
                      boxShadow: _focused
                          ? [
                              BoxShadow(
                                color: ring.withValues(alpha: 0.32),
                                blurRadius: 10,
                                spreadRadius: 0.5,
                              ),
                            ]
                          : null,
                    ),
                  ),
                ),
                IconButton(
                  focusNode: _node,
                  onPressed: widget.onPressed,
                  tooltip: widget.tooltip,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  icon: widget.icon,
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tightFor(
                    width: widget.extent,
                    height: widget.extent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TvFocusButton extends StatefulWidget {
  const _TvFocusButton({
    required this.extent,
    required this.child,
    this.focusNode,
    this.tooltip,
    this.onPressed,
    this.onRightBoundary,
    this.emphasized = false,
  });

  final FocusNode? focusNode;
  final double extent;
  final String? tooltip;
  final VoidCallback? onPressed;
  final VoidCallback? onRightBoundary;

  /// Draws the button as the primary action (the filled accent play button).
  final bool emphasized;
  final Widget child;

  @override
  State<_TvFocusButton> createState() => _TvFocusButtonState();
}

class _TvFocusButtonState extends State<_TvFocusButton> {
  late FocusNode _effectiveNode;
  bool _ownsNode = false;
  bool _focused = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    if (widget.focusNode != null) {
      _effectiveNode = widget.focusNode!;
    } else {
      _effectiveNode = FocusNode();
      _ownsNode = true;
    }
    _effectiveNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(_TvFocusButton old) {
    super.didUpdateWidget(old);
    final newNode = widget.focusNode;
    final oldNode = old.focusNode;
    if (newNode != oldNode) {
      _effectiveNode.removeListener(_onFocusChange);
      if (_ownsNode) {
        _effectiveNode.dispose();
        _ownsNode = false;
      }
      if (newNode != null) {
        _effectiveNode = newNode;
      } else {
        _effectiveNode = FocusNode();
        _ownsNode = true;
      }
      _effectiveNode.addListener(_onFocusChange);
    }
  }

  @override
  void dispose() {
    _effectiveNode.removeListener(_onFocusChange);
    if (_ownsNode) _effectiveNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!mounted) return;
    final hasFocus = _effectiveNode.hasFocus;
    if (_focused != hasFocus) {
      setState(() => _focused = hasFocus);
    }

    if (hasFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_effectiveNode.hasFocus) return;
        Scrollable.ensureVisible(
          context,
          alignment: 0.5,
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tooltipText = widget.tooltip;
    final hasTooltip = tooltipText != null && tooltipText.isNotEmpty;
    final active = _focused || _hovered;
    final ringColor = widget.emphasized ? Colors.white : AppColorScheme.accent;
    final focusWidget = Focus(
      focusNode: _effectiveNode,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent || event is KeyRepeatEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            final moved = FocusScope.of(context).previousFocus();
            return moved ? KeyEventResult.handled : KeyEventResult.ignored;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
            if (widget.onRightBoundary != null) {
              widget.onRightBoundary!();
              return KeyEventResult.handled;
            }
            final moved = FocusScope.of(context).nextFocus();
            return moved ? KeyEventResult.handled : KeyEventResult.ignored;
          }
        }
        if (widget.onPressed != null &&
            event is KeyDownEvent &&
            event.logicalKey.isSelectKey) {
          widget.onPressed!();
          return KeyEventResult.handled;
        }
        if (event is KeyUpEvent && event.logicalKey.isSelectKey) {
          return _focused ? KeyEventResult.handled : KeyEventResult.ignored;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        cursor: widget.onPressed != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) {
          if (!_hovered) setState(() => _hovered = true);
        },
        onExit: (_) {
          if (_hovered) setState(() => _hovered = false);
        },
        child: AnimatedScale(
          scale: _focused ? 1.08 : 1.0,
          duration: const Duration(milliseconds: 130),
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 130),
            curve: Curves.easeOut,
            width: widget.extent,
            height: widget.extent,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.emphasized
                  ? AppColorScheme.accent.withValues(alpha: active ? 1.0 : 0.88)
                  : (_focused
                        ? Colors.white.withValues(alpha: 0.22)
                        : (_hovered
                              ? Colors.white.withValues(alpha: 0.12)
                              : Colors.transparent)),
              border: _focused
                  ? Border.fromBorderSide(
                      ThemeRegistry.active.borders.focusBorder.copyWith(
                        color: ringColor,
                        width: 2,
                      ),
                    )
                  : null,
              boxShadow: _focused
                  ? [
                      BoxShadow(
                        color: ringColor.withValues(alpha: 0.35),
                        blurRadius: 14,
                        spreadRadius: 1,
                      ),
                    ]
                  : (widget.emphasized
                        ? [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null),
            ),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
    final button = widget.onPressed != null
        ? GestureDetector(onTap: widget.onPressed, child: focusWidget)
        : focusWidget;

    final showTooltip =
        hasTooltip &&
        (_focused || (PlatformDetection.useDesktopUi && _hovered));
    if (!showTooltip) {
      return button;
    }

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        button,
        Positioned(
          bottom: widget.extent + 8,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.78),
                borderRadius: AppRadius.circular(8),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.focusBorder.copyWith(
                    color: Colors.white.withValues(alpha: 0.45),
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Text(
                  tooltipText,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: AppTypography.fontSizeXs,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// A horizontal chapter row that opens scrolled to [initialIndex], so the
/// lazy list builds that card and its autofocus can land.
class _ChapterRow extends StatefulWidget {
  final int count;
  final int initialIndex;
  final Widget Function(int index) itemBuilder;

  const _ChapterRow({
    required this.count,
    required this.initialIndex,
    required this.itemBuilder,
  });

  @override
  State<_ChapterRow> createState() => _ChapterRowState();
}

class _ChapterRowState extends State<_ChapterRow> {
  static const _gap = 16.0;
  static const _padding = AppSpacing.spaceLg;
  ScrollController? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: LayoutBuilder(
        builder: (context, constraints) {
          const stride = _PlayerRowTile.landscapeWidth + _gap;
          final viewport = constraints.maxWidth;
          final content = 2 * _padding + widget.count * stride - _gap;
          final centered =
              _padding +
              widget.initialIndex * stride -
              (viewport - _PlayerRowTile.landscapeWidth) / 2;
          _controller ??= ScrollController(
            initialScrollOffset: centered.clamp(
              0.0,
              math.max(0.0, content - viewport),
            ),
          );
          return ListView.separated(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              _padding,
              AppSpacing.spaceSm,
              _padding,
              AppSpacing.spaceSm,
            ),
            itemCount: widget.count,
            separatorBuilder: (_, _) => const SizedBox(width: _gap),
            itemBuilder: (_, i) => widget.itemBuilder(i),
          );
        },
      ),
    );
  }
}

/// A card in the player's cast and chapter rows. [landscape] draws a 16:9
/// chapter frame in place of a round portrait.
class _PlayerRowTile extends StatefulWidget {
  static const landscapeWidth = 200.0;

  final String name;
  final String subtitle;
  final String? imageUrl;
  final bool autofocus;
  final bool landscape;
  final bool current;
  final VoidCallback? onPressed;

  const _PlayerRowTile({
    required this.name,
    required this.subtitle,
    required this.imageUrl,
    required this.autofocus,
    this.landscape = false,
    this.current = false,
    this.onPressed,
  });

  @override
  State<_PlayerRowTile> createState() => _PlayerRowTileState();
}

class _PlayerRowTileState extends State<_PlayerRowTile> {
  static const _nameStyle = TextStyle(
    color: Colors.white,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  final _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    if (widget.autofocus) {
      // On TV a navigator observer focuses a new route's first focusable
      // after autofocus resolves, so the card meant to open focused takes
      // it back here.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Widget _landscapeImage(Widget placeholder) {
    final url = widget.imageUrl;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: ColoredBox(
          color: Colors.white.withValues(alpha: 0.1),
          child: url == null
              ? Center(child: placeholder)
              : Image(
                  image: NetworkImage(url, headers: serverImageHeaders),
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Center(child: placeholder),
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final focusSide = ThemeRegistry.active.borders.focusBorder;
    final border = _focused
        ? Border.fromBorderSide(
            focusSide.copyWith(color: Colors.white, width: 2),
          )
        : widget.current
        ? Border.fromBorderSide(
            focusSide.copyWith(color: AppColorScheme.accent, width: 2),
          )
        : null;
    final placeholder = AdaptiveIcon(
      widget.landscape ? Icons.movie : Icons.person,
      color: Colors.white54,
      size: 32,
    );
    return Focus(
      focusNode: _focusNode,
      canRequestFocus: widget.onPressed != null,
      autofocus: widget.autofocus,
      onFocusChange: (f) => setState(() => _focused = f),
      onKeyEvent: (_, event) {
        if (widget.onPressed != null && isActivateKey(event)) {
          widget.onPressed!();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _focused ? 1.06 : 1.0,
          duration: const Duration(milliseconds: 120),
          alignment: Alignment.topCenter,
          child: SizedBox(
            width: widget.landscape ? _PlayerRowTile.landscapeWidth : 110,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: widget.landscape
                        ? BoxShape.rectangle
                        : BoxShape.circle,
                    borderRadius: widget.landscape
                        ? BorderRadius.circular(10)
                        : null,
                    border: border,
                  ),
                  child: widget.landscape
                      ? _landscapeImage(placeholder)
                      : CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.white.withValues(alpha: 0.1),
                          backgroundImage: widget.imageUrl != null
                              ? NetworkImage(
                                  widget.imageUrl!,
                                  headers: serverImageHeaders,
                                )
                              : null,
                          child: widget.imageUrl == null ? placeholder : null,
                        ),
                ),
                const SizedBox(height: 8),
                if (widget.landscape && _focused)
                  MarqueeText(
                    text: widget.name,
                    style: _nameStyle,
                    textAlign: TextAlign.center,
                  )
                else
                  Text(
                    widget.name,
                    style: _nameStyle,
                    textAlign: TextAlign.center,
                    maxLines: widget.landscape ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (widget.subtitle.isNotEmpty)
                  Text(
                    widget.subtitle,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
