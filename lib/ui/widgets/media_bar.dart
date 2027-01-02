import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:moonfin/ui/widgets/top_toolbar.dart';

import 'bidi_text.dart';
import 'offline_aware_image.dart';
import 'package:flutter/foundation.dart'
    show kIsWeb, listEquals, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:server_core/server_core.dart';

import 'mediabar/cinema_hero_motion.dart';
import '../../data/models/media_bar_slide_item.dart';
import '../../data/models/media_bar_state.dart';
import '../../data/repositories/item_mutation_repository.dart';
import '../../data/services/background_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../data/services/sponsorblock_service.dart';
import '../../data/services/youtube_stream_resolver.dart';
import '../../data/viewmodels/media_bar_view_model.dart';
import '../../preference/media_bar_style.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../navigation/app_router.dart';
import '../navigation/destinations.dart';
import '../screensaver/screensaver_controller.dart';
import '../../util/artwork_request_size.dart';
import '../../util/language_matching.dart';
import '../../util/overlay_color_palette.dart';
import '../../util/overview_text.dart';
import '../../util/device_performance.dart';
import '../../util/platform_detection.dart';
import '../../l10n/app_localizations.dart';
import '../util/error_message.dart';
import '../../playback/appletv_preview_player.dart';
import '../../playback/html_video_backend_profile.dart';
import '../../playback/mpv_client_certificate.dart';
import '../../playback/mpv_player_registry.dart';
import '../../playback/silo_plugin_for.dart';
import 'fullscreen_backdrop_switcher.dart';
import 'navigation_layout.dart';
import 'mediabar/bookshelf_layout.dart';
import 'mediabar/aya_media_bar.dart';
import 'mediabar/banner_media_bar.dart';
import 'mediabar/gallery_coverflow.dart';
import 'mediabar/gallery_layout.dart';
import 'mediabar/media_bar_nav_arrow.dart';
import 'mediabar/media_bar_status_focus.dart';
import 'mediabar/media_bar_new_release_label.dart';
import 'mediabar/makd_classic.dart';
import 'mediabar/media_bar_layout.dart';
import '../layout_tree/layout_scrim.dart';
import '../layout_tree/layout_tree_view.dart';
import '../layout_tree/screen_layout.dart';
import 'mediabar/mobile_chrome_insets.dart';
import 'mediabar/media_bar_title.dart';
import 'rating_display.dart';
import 'settings/settings_panel.dart';
import 'web_local_trailer.dart';
import 'web_youtube_trailer.dart';

final Logger _trailerLog = Logger();

List<Shadow> get _textShadows => [
  Shadow(blurRadius: 4, color: AppColorScheme.scrim.withValues(alpha: 0.54)),
];

class MediaBar extends StatefulWidget {
  /// The slide on screen, for the Mosaic sidebar's Home tile.
  static final featuredSlide = ValueNotifier<MediaBarSlideItem?>(null);

  /// The decode width of the backdrop layer, shared by the widget and every
  /// precache of a neighbouring slide. Built from the screen rather than the
  /// layer's own constraints so a precache issued before the layer exists
  /// still lands on the key the layer will look up.
  static int backdropDecodeWidth(BuildContext context, {int? maxWidth}) =>
      ArtworkDecode.widthFor(
        MediaQuery.sizeOf(context).width,
        MediaQuery.devicePixelRatioOf(context),
        minWidth: 640,
        maxWidth: maxWidth ?? (isBackdropDesktop ? screenBackdropMaxWidth : 1280),
      );

  static const _slidesAhead = 11;

  /// How many slides past the current one the background precache reaches. A
  /// desktop's backdrops can be 2560 wide, about 15 MB each once decoded, so
  /// there it only reaches as far as half of [cacheBytes] holds.
  @visibleForTesting
  static int backdropSlidesAhead(int backdropWidth, int cacheBytes) {
    if (!isBackdropDesktop) return _slidesAhead;
    final slideBytes = backdropWidth * backdropWidth * 9 ~/ 16 * 4;
    // The window starts two slides behind the current one.
    return (cacheBytes ~/ 2 ~/ slideBytes - 2).clamp(4, _slidesAhead);
  }

  /// The widest logo box any layout paints. A precache at this width is the
  /// desktop layout's exact key and, for the narrower mobile boxes, still
  /// warms the disk cache so the slide change only decodes.
  static const logoBoxWidth = 280.0;

  static int logoDecodeWidth(BuildContext context) => ArtworkDecode.widthFor(
    logoBoxWidth,
    MediaQuery.devicePixelRatioOf(context),
  );

  /// Where a slide opens. Outside titles open in Seerr like their Home cards.
  static String destinationFor(
    MediaBarSlideItem item, {
    bool autoPlay = false,
  }) {
    if (item.isExternal) {
      return Destinations.seerrMedia(
        item.tmdbId ?? item.itemId,
        mediaType: item.itemType == 'Series' ? 'tv' : 'movie',
        title: item.title,
      );
    }
    return Destinations.item(
      item.itemId,
      serverId: item.serverId,
      autoPlay: autoPlay,
    );
  }

  static bool isHomePath(String path) =>
      path == Destinations.home || path.startsWith('${Destinations.home}/');

  static List<String> idsOf(List<MediaBarSlideItem> items) => [
    for (final item in items) item.itemId,
  ];

  /// On TV the slides only turn while the bar has focus.
  static bool waitsForFocus(FocusNode? focusNode) =>
      PlatformDetection.isTV && focusNode?.hasFocus == false;

  final MediaBarViewModel viewModel;
  final UserPreferences prefs;
  final bool externallyPaused;
  // Holds back the trailer only, so the slides keep advancing.
  final bool trailerPaused;
  final double height;
  // How much of the bar's bottom a peeking home row covers. The Moonfin and
  // MakD layouts keep their art full height and lift their content above it.
  final double rowPeek;
  final Future<void> Function()? onNavigateDown;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateLeft;
  final FocusNode? focusNode;

  const MediaBar({
    super.key,
    required this.viewModel,
    required this.prefs,
    this.externallyPaused = false,
    this.trailerPaused = false,
    this.height = 220,
    this.rowPeek = 0,
    this.onNavigateDown,
    this.onNavigateUp,
    this.onNavigateLeft,
    this.focusNode,
  });

  @override
  State<MediaBar> createState() => _MediaBarState();
}

class _MediaBarState extends State<MediaBar>
    with WidgetsBindingObserver
    implements AudioOwnable {
  static const _openTimeout = Duration(seconds: 10);
  static const _previewRevealDelay = Duration(seconds: 3);
  static const _trailerPrepareDebounce = Duration(milliseconds: 500);
  static const _trailerResolveTimeout = Duration(seconds: 10);
  static const _mediaKitTrailerReadyTimeout = Duration(seconds: 15);
  static const _youtubeRevealBufferDelay = Duration(milliseconds: 900);
  static const _trailerFailureRetryDelay = Duration(minutes: 5);
  // Longer than the embedded player's own autoplay timeout plus the reveal
  // buffer, so its failure path always gets to run first.
  static const _trailerRevealWatchdogTimeout = Duration(seconds: 12);
  static const _embedFailuresBeforeGivingUp = 3;
  // A stream trailer is looked up and opened before it can play, which on a
  // TV can outlast the slide interval.
  static const _trailerPrepareHold = Duration(seconds: 20);
  // A still pointer stops holding the bar after this, since X11 counts one
  // parked over the window as hovering and a remote-driven TV box never moves
  // it off.
  static const _hoverPauseHold = Duration(seconds: 15);

  final _backgroundService = GetIt.instance<BackgroundService>();
  final _playbackManager = GetIt.instance<PlaybackManager>();
  final _audioArbiter = GetIt.instance<PlaybackArbiter>();
  final _screensaverController = GetIt.instance<ScreensaverController>();
  final _sponsorBlockService = SponsorBlockService();
  final _sponsorBlockSession = SponsorBlockSkipSession();
  bool _isHomeRouteActive = true;
  bool _isHomeRouteTopmost = true;

  Timer? _autoAdvanceTimer;
  Timer? _hoverPauseTimer;
  bool _isPaused = false;
  bool _barFocused = false;
  int _currentIndex = 0;
  List<String> _slideIds = const [];

  List<MediaBarSlideItem>? _hookedSlides;

  DateTime? _keyDownTime;
  static const _keyLongPressThreshold = Duration(milliseconds: 500);

  Player? _trailerPlayer;
  VideoController? _trailerController;
  AppleTvPreviewPlayer? _appleTvTrailerPlayer;
  StreamSubscription<void>? _appleTvTrailerCompletedSub;
  bool _trailerUsingAppleTv = false;
  StreamSubscription<bool>? _mainPlaybackSub;
  StreamSubscription<bool>? _trailerCompletedSub;
  StreamSubscription<Duration>? _trailerPositionSub;
  Timer? _trailerRevealTimer;
  Timer? _trailerPrepareTimer;
  Timer? _mainPlaybackInactiveTimer;
  Timer? _youTubeRevealTimer;
  Timer? _trailerRevealWatchdog;
  double _trailerVideoOpacity = 0.0;
  String? _activeTrailerItemId;
  String? _pendingTrailerItemId;
  DateTime? _trailerPendingSince;
  int _trailerResolveId = 0;
  bool _trailerRevealArmed = false;
  bool _isTrailerPlayingValue = false;
  bool get _isTrailerPlaying => _isTrailerPlayingValue;
  set _isTrailerPlaying(bool value) {
    _isTrailerPlayingValue = value;
    _publishTrailerImmersive(value);
  }

  /// Turns the slide on a fling, or once a drag's [travel] passes 50 px.
  void _swipeSlides(DragEndDetails details, int count, {double travel = 0}) {
    final velocity = details.primaryVelocity ?? 0;
    if ((velocity < -300 || travel < -50) && _currentIndex < count - 1) {
      _goToPage(_currentIndex + 1);
    } else if ((velocity > 300 || travel > 50) && _currentIndex > 0) {
      _goToPage(_currentIndex - 1);
    }
  }

  /// Whether a trailer's video is showing over the art.
  bool get _trailerVideoShown =>
      (_activeYouTubeVideoId != null ||
          _activeWebTrailerUrl != null ||
          _trailerController != null) &&
      _trailerVideoOpacity > 0;

  /// Mirrors the trailer-playing state into the chrome-fade notifier. Writes
  /// defer to post-frame mid-build (cancel runs from deactivate) so the
  /// ancestor NavigationLayout is not marked dirty during build.
  void _publishTrailerImmersive(bool value) {
    // Keep the screensaver from arming while a trailer plays on any backend.
    _screensaverController.setMediaBarTrailerActive(value);
    if (NavigationLayout.trailerImmersiveNotifier.value == value) return;
    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.idle ||
        phase == SchedulerPhase.postFrameCallbacks) {
      NavigationLayout.trailerImmersiveNotifier.value = value;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Re-derive the value because the state may have changed again
        // within the frame.
        NavigationLayout.trailerImmersiveNotifier.value =
            mounted && _isTrailerPlayingValue;
      });
    }
  }
  bool _mainPlaybackActive = false;
  String? _activeYouTubeVideoId;
  String? _pendingYouTubeVideoId;
  String? _retainedYouTubeVideoId;
  String? _activeWebTrailerUrl;
  String? _pendingWebTrailerUrl;
  bool _embeddedYouTubeAvailable = true;
  int _embedFailuresInARow = 0;
  bool _sponsorBlockSeekInFlight = false;
  int _sponsorBlockToken = 0;
  bool _makdFocused = false;
  bool _makdHovered = false;
  int _makdButton = 0;
  double _makdDragDx = 0;
  final Map<String, bool> _makdFavorites = {};
  String? _dismissedTrailerItemId;
  bool _bookshelfLoadingOverlay = false;
  bool _galleryLoadingOverlay = false;
  // Failure times per item. Mobile gets another try after
  // _trailerFailureRetryDelay because timeouts there are usually transient.
  // Other platforms stay blocked for the rest of the session.
  final Map<String, DateTime> _failedTrailerAt = <String, DateTime>{};
  late bool _lastHardwareDecodingEnabled;

  // The left sidebar is drawn over the media bar, so content starts past it.
  double get _sidebarInset =>
      !PlatformDetection.useMobileUi &&
          widget.prefs.get(UserPreferences.navbarPosition) ==
              NavbarPosition.left
      ? 56.0
      : 0.0;

  /// Fades the backdrop out toward the bar's bottom edge, so the rows below
  /// it, or one peeking up into it, meet a soft fade instead of a hard line.
  /// Desktop and web only, since the mask redraws with every frame of the
  /// backdrop's slow zoom.
  Widget _fadeBackdropBottom(Widget backdrop) {
    if (!PlatformDetection.useDesktopUi) return backdrop;
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) {
        final fade = widget.rowPeek > 0
            ? widget.rowPeek * 1.5
            : bounds.height * 0.2;
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: const [Colors.white, Colors.transparent],
          stops: [(1 - fade / bounds.height).clamp(0.0, 1.0), 1.0],
        ).createShader(bounds);
      },
      child: backdrop,
    );
  }

  Color _mediaBarOverlayColor() {
    return OverlayColorPalette.resolveColor(
      widget.prefs.get(UserPreferences.mediaBarOverlayColor),
    );
  }

  double _mediaBarOverlayOpacity() {
    final value = widget.prefs
        .get(UserPreferences.mediaBarOverlayOpacity)
        .toDouble();
    return value.clamp(0.0, 100.0) / 100.0;
  }

  @override
  void initState() {
    super.initState();
    _lastHardwareDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    _mainPlaybackActive = _playbackManager.state.isPlaying;
    _mainPlaybackSub = _playbackManager.state.playingStream.listen(
      _onMainPlaybackChanged,
    );
    _isHomeRouteActive = _isHomeRouteCurrent();
    _slideIds = MediaBar.idsOf(widget.viewModel.items);
    _barFocused = widget.focusNode?.hasFocus ?? false;
    widget.focusNode?.addListener(_onBarFocusChanged);
    appRouter.routerDelegate.addListener(_syncHomeRouteActive);
    PlayerRouteObserver.instance.isPlayerActive
        .addListener(_onPlayerRouteChanged);
    widget.viewModel.addListener(_onStateChanged);
    widget.prefs.addListener(_onPrefsChanged);
    _screensaverController.visible.addListener(_onScreensaverVisibleChanged);
    WidgetsBinding.instance.addObserver(this);
    _audioArbiter.register(this);
    // The slides are often in before the bar mounts, as when the home list
    // recycles it or saved slides land first, so the next notify can be a
    // long way off or never come.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (widget.viewModel.items.isNotEmpty) _startAutoAdvance();
      if (PlatformDetection.isMobile) _scheduleTrailerForCurrentSlide();
    });
  }

  // _scheduleTrailerPreview re-checks the route and the prefs itself, so the
  // pause is the only guard left to apply here.
  void _scheduleTrailerForCurrentSlide() {
    if (widget.externallyPaused) return;
    final items = widget.viewModel.items;
    if (_currentIndex >= items.length) return;
    _scheduleTrailerPreview(items[_currentIndex]);
  }

  // Stop any playing trailer when the screensaver comes up so its audio does
  // not keep sounding behind the overlay.
  void _onScreensaverVisibleChanged() {
    if (_screensaverController.visible.value) {
      _cancelTrailerPreview();
    }
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.mediaBarTrailer;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    _cancelTrailerPreview();
    // The native preview player's stop only pauses, so its decode pipeline
    // and frame pump stay resident. Fine across an ambient handoff, but main
    // playback is about to build its own pipeline, so release the player
    // outright. A new one is created per trailer anyway.
    if (PlatformDetection.useApplePreviewPlayer &&
        reason != RevokeReason.ambientHandoff) {
      await _disposeTrailerPlayer();
      return;
    }
    try {
      await _trailerPlayer?.stop();
    } catch (_) {}
    try {
      await _appleTvTrailerPlayer?.stop();
    } catch (_) {}
  }

  @override
  void deactivate() {
    // Stop playback if the widget is recycled before the async dispose() runs.
    _cancelTrailerPreview(rebuild: false);
    super.deactivate();
  }

  @override
  void dispose() {
    _isTrailerPlayingValue = false;
    _publishTrailerImmersive(false);
    _audioArbiter.unregister(this);
    _autoAdvanceTimer?.cancel();
    _hoverPauseTimer?.cancel();
    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    _mainPlaybackInactiveTimer?.cancel();
    _youTubeRevealTimer?.cancel();
    _trailerRevealWatchdog?.cancel();
    _mainPlaybackSub?.cancel();
    unawaited(_disposeTrailerPlayer());
    widget.viewModel.removeListener(_onStateChanged);
    widget.prefs.removeListener(_onPrefsChanged);
    widget.focusNode?.removeListener(_onBarFocusChanged);
    _screensaverController.visible.removeListener(_onScreensaverVisibleChanged);
    WidgetsBinding.instance.removeObserver(this);
    appRouter.routerDelegate.removeListener(_syncHomeRouteActive);
    PlayerRouteObserver.instance.isPlayerActive
        .removeListener(_onPlayerRouteChanged);
    super.dispose();
  }

  // Stop any trailer the new route now covers. Main playback already cancels through
  // the audio arbiter, but a player route with no audio of its own, like the
  // photo viewer, does not.
  //
  // The trailer player is freed outright rather than just stopped. A stopped
  // mpv instance keeps its render texture resident behind the full screen
  // player, and this widget is never disposed while a player route merely
  // sits on top of home, so nothing else would ever let go of it. The next
  // trailer builds a fresh player on demand.
  void _onPlayerRouteChanged() {
    if (!mounted) return;
    if (PlayerRouteObserver.instance.isPlayerActive.value) {
      _cancelTrailerPreview(rebuild: false);
      unawaited(_disposeTrailerPlayer());
    }
    setState(() {});
  }

  bool _isHomeRouteCurrent() {
    return _isHomeRouteTopmost &&
        MediaBar.isHomePath(
          appRouter.routerDelegate.currentConfiguration.uri.path,
        );
  }

  /// Whether a trailer may play right now. Re-checked after every await in the
  /// reveal pipeline so a leave-event aborts the reveal even before
  /// _cancelTrailerPreview() runs.
  ///
  /// The player route check stays separate from _isHomeRouteCurrent because a
  /// pushed route leaves the router's reported uri on the home path, so that
  /// check still reads as current while a player sits on top. Pausing then
  /// clears _mainPlaybackActive and a trailer would start behind the player.
  bool _trailerShouldBeActive() {
    return mounted &&
        !widget.externallyPaused &&
        !widget.trailerPaused &&
        !PlayerRouteObserver.instance.isPlayerActive.value &&
        _isHomeRouteCurrent() &&
        !_mainPlaybackActive;
  }

  void _onMainPlaybackChanged(bool isPlaying) {
    if (isPlaying) {
      _mainPlaybackInactiveTimer?.cancel();
      _mainPlaybackInactiveTimer = null;
      _setMainPlaybackActive(true);
      return;
    }
    // Debounce the drop to false: buffering, a scrub, and queue auto-advance all
    // report a brief isPlaying=false, and a real stop stays false past the
    // timer.
    if (!_mainPlaybackActive || _mainPlaybackInactiveTimer != null) return;
    _mainPlaybackInactiveTimer = Timer(const Duration(seconds: 1), () {
      _mainPlaybackInactiveTimer = null;
      _setMainPlaybackActive(false);
    });
  }

  void _setMainPlaybackActive(bool active) {
    if (_mainPlaybackActive == active) return;
    _mainPlaybackActive = active;
    if (active) {
      _cancelTrailerPreview();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final topmost = ModalRoute.isCurrentOf(context) ?? true;
    if (topmost == _isHomeRouteTopmost) return;
    _isHomeRouteTopmost = topmost;
    _syncHomeRouteActive();
  }

  @override
  void didUpdateWidget(MediaBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.focusNode != oldWidget.focusNode) {
      oldWidget.focusNode?.removeListener(_onBarFocusChanged);
      widget.focusNode?.addListener(_onBarFocusChanged);
      _onBarFocusChanged();
    }
    if (widget.externallyPaused != oldWidget.externallyPaused) {
      if (widget.externallyPaused) {
        _autoAdvanceTimer?.cancel();
        _cancelTrailerPreview();
      } else {
        _startAutoAdvance();
        final items = widget.viewModel.items;
        if (_isHomeRouteActive && _currentIndex < items.length) {
          _scheduleTrailerPreview(items[_currentIndex]);
        }
      }
    }
    if (widget.trailerPaused != oldWidget.trailerPaused) {
      if (widget.trailerPaused) {
        _cancelTrailerPreview();
      } else {
        _scheduleTrailerForCurrentSlide();
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb);

    if (isBackground) {
      _cancelTrailerPreview();
      _autoAdvanceTimer?.cancel();
      // A stopped player still holds its render texture, so it's let go for a
      // real stay in the background. Overlays like voice search only make the
      // app inactive and keep it.
      if (state != AppLifecycleState.inactive) {
        unawaited(_disposeTrailerPlayer());
      }
    } else if (state == AppLifecycleState.resumed) {
      _startAutoAdvance();
      // Backgrounding cancelled the trailer, so bring it back rather than
      // leaving a frozen slide behind.
      if (PlatformDetection.isMobile) {
        _scheduleTrailerForCurrentSlide();
      }
    }
  }

  void _onStateChanged() {
    if (!mounted) return;
    setState(() {});
    final state = widget.viewModel.state;
    // A different set starts over on a fresh interval, but one that still
    // leads with the slide on screen keeps it so its trailer plays on.
    final ids = state is MediaBarReady ? MediaBar.idsOf(state.items) : null;
    if (ids != null && !listEquals(ids, _slideIds)) {
      final keepsSlide =
          _currentIndex == 0 &&
          ids.isNotEmpty &&
          _slideIds.isNotEmpty &&
          ids.first == _slideIds.first;
      _slideIds = ids;
      if (keepsSlide) {
        _startAutoAdvance();
      } else {
        _onPageChanged(0);
      }
    }

    // A refresh hands over new slides without a loading state between, so
    // every new set takes its favorites from the fresh data. Labels landing
    // on the same slides leave a heart that was just toggled alone.
    if (state is MediaBarReady &&
        !state.labelsOnly &&
        !identical(state.items, _hookedSlides)) {
      _hookedSlides = state.items;
      _makdFavorites.clear();
      _prefetchAround(state.items, _currentIndex);
      _prefetchAllInBackground(state.items, _currentIndex);
      if (_isGalleryMode()) {
        _prefetchGalleryWindow(state.items, _currentIndex);
      }
    }
    if (state is MediaBarReady && _failedTrailerAt.isNotEmpty) {
      final knownItemIds = state.items.map((item) => item.itemId).toSet();
      _failedTrailerAt.removeWhere((id, _) => !knownItemIds.contains(id));
    }
    if (_isHomeRouteActive &&
        state is MediaBarReady &&
        state.items.isNotEmpty) {
      // Ratings and details notify as each one lands, and restarting the
      // timer for every one would hold the first slide well past its time.
      if (_autoAdvanceTimer?.isActive != true) _startAutoAdvance();
      final current = state.items.elementAtOrNull(_currentIndex);
      if (_activeTrailerItemId == null && current != null) {
        _scheduleTrailerPreview(current);
      }
    }
  }

  void _markTrailerFailed(String? itemId) {
    if (itemId == null || itemId.isEmpty) return;
    _failedTrailerAt[itemId] = DateTime.now();
    if (_failedTrailerAt.length <= 256) return;
    _failedTrailerAt.remove(_failedTrailerAt.keys.first);
  }

  bool _isTrailerBlockedByFailure(String itemId) {
    final failedAt = _failedTrailerAt[itemId];
    if (failedAt == null) return false;
    if (!PlatformDetection.isMobile) return true;
    return DateTime.now().difference(failedAt) < _trailerFailureRetryDelay;
  }

  bool _isMakdMode() =>
      activeMediaBarLayout(widget.prefs) == null &&
      drawnMediaBarStyle(widget.prefs) == MediaBarStyle.makd;

  void _prefetchAllInBackground(
    List<MediaBarSlideItem> items,
    int centerIndex,
  ) {
    if (!mounted || items.isEmpty) return;
    final dpr = MediaQuery.devicePixelRatioOf(context);

    // Calculate dimensions matching layout constraints exactly to maximize memory cache hits.
    final isMobile = PlatformDetection.useMobileUi;
    final contentHeight = widget.height - (isMobile ? 108.0 : 0.0);
    final activeBookHeight = contentHeight * 0.84;
    final activeBookWidth = activeBookHeight * 0.72;
    final posterCacheW = (activeBookWidth * 0.88 * dpr).round().clamp(150, 400);
    final backdropCacheW = _backdropCacheWidth();
    final logoCacheW = MediaBar.logoDecodeWidth(context);

    final warmIndices = <int>{
      centerIndex,
      if (centerIndex + 1 < items.length) centerIndex + 1,
      if (centerIndex + 2 < items.length) centerIndex + 2,
      if (centerIndex + 3 < items.length) centerIndex + 3,
      if (centerIndex - 1 >= 0) centerIndex - 1,
      if (centerIndex - 2 >= 0) centerIndex - 2,
    };

    final isBookshelf = _isBookshelfMode();
    final image = mediaBarArtImage(widget.prefs);

    final ahead = isBookshelf
        ? MediaBar._slidesAhead
        : MediaBar.backdropSlidesAhead(
            backdropCacheW,
            PaintingBinding.instance.imageCache.maximumSizeBytes,
          );
    final windowStart = (centerIndex - 2).clamp(0, items.length);
    final windowEnd = (centerIndex + ahead).clamp(0, items.length);

    Future<void>(() async {
      // Allow active and adjacent images to load first without network contention
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      for (var i = windowStart; i < windowEnd; i++) {
        if (warmIndices.contains(i)) continue;

        final item = items[i];
        if (!mounted) return;

        // Add a brief delay between items to prevent clogging the network queue
        await Future<void>.delayed(const Duration(milliseconds: 200));
        if (!mounted) return;

        try {
          if (isBookshelf) {
            if (item.posterUrl != null) {
              await precacheImage(
                ArtworkDecode.provider(item.posterUrl!, width: posterCacheW),
                context,
              );
            }
          } else {
            final art = item.artUrl(image: image);
            if (art != null) {
              await precacheImage(
                ArtworkDecode.provider(art, width: backdropCacheW),
                context,
              );
              if (!mounted) return;
            }
            if (item.logoUrl != null) {
              await precacheImage(
                ArtworkDecode.provider(item.logoUrl!, width: logoCacheW),
                context,
              );
            }
          }
        } catch (_) {}
      }
    });
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    SettingsPanel.rebuildWhenVisible(context);

    if (!mediaBarPlaysTrailers(widget.prefs)) {
      _cancelTrailerPreview();
      return;
    }

    final trailerPreviewEnabled = widget.prefs.resolveMediaBarTrailerPreview();

    final hardwareDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    final hardwareDecodingChanged =
        hardwareDecodingEnabled != _lastHardwareDecodingEnabled;

    if (hardwareDecodingChanged) {
      _lastHardwareDecodingEnabled = hardwareDecodingEnabled;
      _cancelTrailerPreview();
      unawaited(_disposeTrailerPlayer());
    }

    if (!trailerPreviewEnabled) {
      if (!hardwareDecodingChanged) {
        _cancelTrailerPreview();
      }
    } else if (_trailerUsingAppleTv) {
      unawaited(_appleTvTrailerPlayer?.setVolume(_trailerVolume));
    } else if (_trailerPlayer != null) {
      _trailerPlayer?.setVolume(_trailerVolume);
    }
  }

  double get _trailerVolume =>
      widget.prefs.get(UserPreferences.mediaBarTrailerAudio)
      ? widget.prefs.get(UserPreferences.trailerVolume).toDouble()
      : 0;

  void _syncHomeRouteActive() {
    final isHome = _isHomeRouteCurrent();
    if (_isHomeRouteActive == isHome) return;

    _isHomeRouteActive = isHome;
    if (_cinemaTree && mounted) setState(() {});
    if (!_isHomeRouteActive) {
      _autoAdvanceTimer?.cancel();
      _cancelTrailerPreview();
      return;
    }

    if (_activeTrailerItemId != null) {
      _cancelTrailerPreview();
    }

    _startAutoAdvance();
    final items = widget.viewModel.items;
    if (_currentIndex < items.length) {
      _scheduleTrailerPreview(items[_currentIndex]);
    }
  }

  // Focus coming back starts a full interval, and leaving stops the slides.
  void _onBarFocusChanged() {
    final focused = widget.focusNode?.hasFocus ?? false;
    if (focused == _barFocused) return;
    _barFocused = focused;
    if (_cinemaTree && mounted) setState(() {});
    if (PlatformDetection.isTV) _startAutoAdvance();
  }

  void _startAutoAdvance() {
    _autoAdvanceTimer?.cancel();
    if (!widget.prefs.get(UserPreferences.mediaBarAutoAdvance)) return;
    if (widget.externallyPaused) return;
    if (MediaBar.waitsForFocus(widget.focusNode)) return;
    if (_isTrailerPlaying) return;
    if (!_isHomeRouteActive) return;
    final intervalMs = widget.prefs.get(UserPreferences.mediaBarIntervalMs);
    _autoAdvanceTimer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (_isPaused ||
          (_cinemaTree && _makdFocused) ||
          _isTrailerPlaying ||
          !mounted ||
          widget.externallyPaused ||
          !_isHomeRouteActive) {
        return;
      }
      final items = widget.viewModel.items;
      if (items.isEmpty) return;
      if (_trailerStillPreparing(items)) return;
      if (_isBookshelfMode() && _currentIndex >= items.length - 1) {
        _autoAdvanceTimer?.cancel();
        return;
      }
      final nextIndex = (_currentIndex + 1) % items.length;
      _goToPage(nextIndex);
    });
  }

  /// Whether the current slide's trailer is still on its way, so the bar
  /// waits for it rather than moving on first.
  bool _trailerStillPreparing(List<MediaBarSlideItem> items) {
    final since = _trailerPendingSince;
    return since != null &&
        _pendingTrailerItemId != null &&
        _pendingTrailerItemId == items.elementAtOrNull(_currentIndex)?.itemId &&
        DateTime.now().difference(since) < _trailerPrepareHold;
  }

  void _goToPage(int index) {
    if (_currentIndex != index) {
      _onPageChanged(index);
    }
  }

  List<Widget> _buildNavArrows(
    BuildContext context,
    int itemCount, {
    double leftInset = 0,
    double rightInset = 0,
  }) => mediaBarNavArrows(
    context,
    onPrevious: _currentIndex > 0 ? () => _goToPage(_currentIndex - 1) : null,
    onNext: () => _goToPage((_currentIndex + 1) % itemCount),
    leftInset: leftInset,
    rightInset: rightInset,
    bottomInset: widget.rowPeek,
  );

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
    _dismissedTrailerItemId = null;
    _startAutoAdvance();
    // Keep the booted WebView across the slide change so the next YouTube
    // trailer starts fast.
    _cancelTrailerPreview(retainYouTubePlayer: true);
    final items = widget.viewModel.items;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _prefetchAround(items, index);
      if (_isGalleryMode()) {
        _prefetchGalleryWindow(items, index);
      }
      if (index < items.length) {
        _scheduleTrailerPreview(items[index]);
      }
    });
  }

  void _prefetchAround(List<MediaBarSlideItem> items, int centerIndex) {
    if (!mounted || items.isEmpty) return;
    final dpr = MediaQuery.devicePixelRatioOf(context);

    // Calculate dimensions matching layout constraints exactly to maximize memory cache hits.
    final isMobile = PlatformDetection.useMobileUi;
    final contentHeight = widget.height - (isMobile ? 108.0 : 0.0);
    final activeBookHeight = contentHeight * 0.84;
    final activeBookWidth = activeBookHeight * 0.72;
    final posterCacheW = (activeBookWidth * 0.88 * dpr).round().clamp(150, 400);
    final backdropCacheW = _backdropCacheWidth();
    final logoCacheW = MediaBar.logoDecodeWidth(context);

    final isBookshelf = _isBookshelfMode();
    final image = mediaBarArtImage(widget.prefs);

    // Prefetch close items (next 2 slides and previous 2 slides)
    final indicesToPrefetch = [
      centerIndex + 1,
      centerIndex + 2,
      centerIndex - 1,
      centerIndex - 2,
    ];
    for (final idx in indicesToPrefetch) {
      if (idx >= 0 && idx < items.length) {
        final item = items[idx];

        if (isBookshelf) {
          if (item.posterUrl != null) {
            precacheImage(
              ArtworkDecode.provider(item.posterUrl!, width: posterCacheW),
              context,
            );
          }
        } else {
          final art = item.artUrl(image: image);
          if (art != null) {
            precacheImage(
              ArtworkDecode.provider(art, width: backdropCacheW),
              context,
            );
          }

          if (item.logoUrl != null) {
            precacheImage(
              ArtworkDecode.provider(item.logoUrl!, width: logoCacheW),
              context,
            );
          }
        }
      }
    }
  }

  void _setPaused(bool paused) {
    _hoverPauseTimer?.cancel();
    if (paused) {
      _hoverPauseTimer = Timer(_hoverPauseHold, () => _setPaused(false));
    }
    if (_isPaused == paused) return;
    _isPaused = paused;
    if (paused) {
      _autoAdvanceTimer?.cancel();
    } else {
      _startAutoAdvance();
    }
  }

  void _handleFocusChange(bool _) {
    _keyDownTime = null;
  }

  bool _isBookshelfMode() =>
      drawnMediaBarStyle(widget.prefs) == MediaBarStyle.bookshelf;

  bool _isGalleryMode() =>
      drawnMediaBarStyle(widget.prefs) == MediaBarStyle.gallery;

  bool get _cinemaTree => ThemeRegistry.cinemaPresentation &&
      activeMediaBarLayout(widget.prefs) != null;

  bool get _cinemaReduced => _cinemaTree &&
      widget.prefs.resolveDevicePerformanceTier() == DevicePerformanceTier.reduced;

  List<MakdButton> _treeButtons(MediaBarSlideItem item) => _cinemaTree
      ? [if (!item.isExternal) MakdButton.play, MakdButton.info]
      : makdButtonsFor(item);

  int _backdropCacheWidth() => _isGalleryMode()
      ? GalleryLayout.kBackdropDecodeWidth
      : MediaBar.backdropDecodeWidth(
          context,
          maxWidth: _cinemaTree ? (_cinemaReduced ? 960 : 1280) : null,
        );

  void _scheduleTrailerPreview(MediaBarSlideItem item) {
    if (!mediaBarPlaysTrailers(widget.prefs)) {
      _cancelTrailerPreview();
      return;
    }
    if (!widget.prefs.resolveMediaBarTrailerPreview()) {
      return;
    }
    if (!_isHomeRouteActive || widget.trailerPaused) {
      return;
    }
    if (_mainPlaybackActive) {
      return;
    }
    if (PlayerRouteObserver.instance.isPlayerActive.value) {
      return;
    }
    if (_screensaverController.visible.value) {
      return;
    }
    if (_isTrailerBlockedByFailure(item.itemId) ||
        item.itemId == _dismissedTrailerItemId) {
      return;
    }
    if (_activeTrailerItemId == item.itemId && _trailerVideoOpacity > 0) {
      return;
    }
    if (_pendingTrailerItemId == item.itemId) {
      return;
    }

    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    final resolveId = ++_trailerResolveId;
    _pendingTrailerItemId = item.itemId;
    _trailerPendingSince = DateTime.now();
    _trailerRevealArmed = false;
    // Let slide flips settle so intermediate items never fire the trailer
    // resolution network chain. Reveal still waits _previewRevealDelay.
    _trailerPrepareTimer = Timer(_trailerPrepareDebounce, () {
      if (!mounted || resolveId != _trailerResolveId) return;
      unawaited(_prepareTrailerPreview(item, resolveId));
    });
    _trailerRevealTimer = Timer(_previewRevealDelay, () async {
      if (!mounted || resolveId != _trailerResolveId) return;
      if (!widget.prefs.resolveMediaBarTrailerPreview()) return;
      _trailerRevealArmed = true;
      await _tryRevealPreparedTrailer(item, resolveId);
    });
  }

  /// [retainYouTubePlayer] keeps the booted WebView alive (dormant) for the
  /// next YouTube trailer. Only slide-to-slide transitions pass true; every
  /// leave or disable path releases the WebView entirely.
  void _cancelTrailerPreview({
    bool rebuild = true,
    bool retainYouTubePlayer = false,
  }) {
    final wasTrailerPlaying = _isTrailerPlaying;
    final wasUsingAppleTv = _trailerUsingAppleTv;
    _trailerRevealTimer?.cancel();
    _trailerPrepareTimer?.cancel();
    _youTubeRevealTimer?.cancel();
    _trailerRevealWatchdog?.cancel();
    _trailerResolveId++;
    _trailerRevealArmed = false;
    _isTrailerPlaying = false;
    _trailerUsingAppleTv = false;
    // Stop both media-bar-owned players unconditionally: the flags can desync
    // from what is actually playing.
    _trailerPlayer?.stop();
    unawaited(_appleTvTrailerPlayer?.stop());
    _activeTrailerItemId = null;
    _pendingTrailerItemId = null;
    _pendingYouTubeVideoId = null;
    _pendingWebTrailerUrl = null;
    _clearSponsorBlockTracking();
    final releaseRetainedYouTube =
        !retainYouTubePlayer && _retainedYouTubeVideoId != null;
    if (_activeYouTubeVideoId != null ||
        _activeWebTrailerUrl != null ||
        releaseRetainedYouTube ||
        _trailerVideoOpacity != 0.0 ||
        wasUsingAppleTv) {
      _activeYouTubeVideoId = null;
      _activeWebTrailerUrl = null;
      if (releaseRetainedYouTube) {
        _retainedYouTubeVideoId = null;
      }
      _trailerVideoOpacity = 0.0;
      // deactivate() runs during the build phase, where setState() would throw.
      if (rebuild && mounted) setState(() {});
    }
    if (rebuild && wasTrailerPlaying && mounted) {
      _startAutoAdvance();
    }
  }

  Future<void> _prepareTrailerPreview(
    MediaBarSlideItem item,
    int resolveId,
  ) async {
    if (!_trailerShouldBeActive()) {
      // An aborted prepare must not keep claiming the pending slot, or the
      // reschedule on unpause early-returns forever.
      if (PlatformDetection.isMobile && _pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }
    final client = _clientForServer(item.serverId);
    String? streamUrl;
    bool useYouTubeHeaders = false;
    String? youTubeAudioLanguage;
    String? youTubeVideoId;
    String? sponsorBlockVideoId;
    StreamResolutionResult? localRes;
    final webOnly = PlatformDetection.isWeb;
    final supportsEmbeddedYouTube = _supportsEmbeddedYouTubePreview();

    // Negotiate local trailers through the shared PlaybackInfo path (direct-play
    // when compatible, transcode otherwise) instead of a hand-built URL.
    try {
      // Outside titles aren't on the server, so they have no local trailer.
      final trailers = item.isExternal
          ? const <Map<String, dynamic>>[]
          : await client.itemsApi.getLocalTrailers(item.itemId);
      if (!mounted || resolveId != _trailerResolveId) return;

      final trailer = _preferredLocalTrailer(trailers);
      if (trailer != null) {
        localRes = await _resolverForClient(client)
            .resolve(
              trailer,
              deviceProfile: _trailerDeviceProfile(),
              enableDirectPlay: true,
              enableDirectStream: true,
              enableTranscoding: true,
            )
            .timeout(_trailerResolveTimeout);
        if (!mounted || resolveId != _trailerResolveId) return;
        streamUrl = localRes.streamUrl;
      }
    } catch (error, stack) {
      _trailerLog.w(
        'Local trailer resolution failed for ${item.itemId}',
        error: error,
        stackTrace: stack,
      );
    }

    List<Map<String, dynamic>> remoteTrailers = item.remoteTrailers;
    // Plex items never carry trailer links, so there's nothing to fetch and
    // one is searched for instead.
    if (!client.features.supportsRemoteTrailers) {
      if (streamUrl == null) {
        final url = await YouTubeStreamResolver.searchTrailer(
          item.title,
          year: item.year,
        );
        if (!mounted || resolveId != _trailerResolveId) return;
        if (url != null) {
          remoteTrailers = [
            {'Url': url},
          ];
        }
      }
    } else if (remoteTrailers.isEmpty && !item.isExternal) {
      try {
        final fullItem = await client.itemsApi.getItem(item.itemId);
        if (!mounted || resolveId != _trailerResolveId) return;
        remoteTrailers =
            (fullItem['RemoteTrailers'] as List?)
                ?.cast<Map<String, dynamic>>() ??
            const [];
      } catch (_) {}
    }

    if (streamUrl == null && remoteTrailers.isNotEmpty) {
      for (final trailer in remoteTrailers) {
        final url = trailer['Url'] as String?;
        if (url == null) continue;
        final videoId = YouTubeStreamResolver.extractVideoId(url);
        if (videoId != null) {
          sponsorBlockVideoId = videoId;
          if (supportsEmbeddedYouTube) {
            youTubeVideoId = videoId;
            break;
          }
          if (!webOnly) {
            final stream = await YouTubeStreamResolver.resolveFromUrl(
              url,
            ).timeout(_trailerResolveTimeout, onTimeout: () => null);
            streamUrl = stream?.url;
            if (streamUrl != null) {
              useYouTubeHeaders = true;
              youTubeAudioLanguage = stream?.audioLanguage;
            }
          }
        } else if (!webOnly) {
          streamUrl = url;
        }
        if (!mounted || resolveId != _trailerResolveId) return;
        if (streamUrl != null) break;
      }
    }

    if (!mounted || resolveId != _trailerResolveId) return;

    if (youTubeVideoId != null) {
      _activeTrailerItemId = item.itemId;
      _pendingTrailerItemId = null;
      _pendingYouTubeVideoId = youTubeVideoId;
      await _tryRevealPreparedTrailer(item, resolveId);
      return;
    }

    if (webOnly) {
      // No media_kit/mpv backend in the browser; a local trailer plays through
      // an HTML <video> element (YouTube trailers use the iframe path above).
      if (streamUrl != null) {
        _activeTrailerItemId = item.itemId;
        _pendingTrailerItemId = null;
        _pendingWebTrailerUrl = streamUrl;
        if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
          _startSponsorBlockTracking(sponsorBlockVideoId, resolveId);
        } else {
          _clearSponsorBlockTracking();
        }
        await _tryRevealPreparedTrailer(item, resolveId);
      } else if (_pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }

    if (streamUrl == null) {
      if (_pendingTrailerItemId == item.itemId) {
        _pendingTrailerItemId = null;
      }
      return;
    }

    final localHeaders = useYouTubeHeaders
        ? YouTubeStreamResolver.youtubeHeaders
        : (localRes?.requestHeaders ?? const <String, String>{});

    try {
      if (PlatformDetection.useApplePreviewPlayer) {
        _trailerUsingAppleTv = true;
        final player = _ensureAppleTvTrailerPlayer();
        await player
            .open(
              streamUrl,
              headers: localHeaders.isNotEmpty ? localHeaders : null,
              volume: 0,
              audioLanguage: youTubeAudioLanguage,
            )
            .timeout(_openTimeout);
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          await player.stop();
          return;
        }
        if (mounted) setState(() {});
      } else {
        final player = _ensureTrailerPlayer();
        await player.setVolume(0);
        if (!mounted || resolveId != _trailerResolveId) return;

        await YouTubeStreamResolver.preferAudioLanguage(
          player,
          youTubeAudioLanguage,
        );
        final media = await YouTubeStreamResolver.previewMedia(
          player,
          streamUrl,
          youTube: useYouTubeHeaders,
          headers: localHeaders,
          audioLanguage: youTubeAudioLanguage,
        );
        if (!mounted || resolveId != _trailerResolveId) return;
        await applyMpvClientCertificate(player, streamUrl);
        await player.open(media).timeout(_openTimeout);
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          await player.stop();
          return;
        }
      }

      setState(() {
        _activeTrailerItemId = item.itemId;
        _pendingTrailerItemId = null;
        _trailerVideoOpacity = 0;
      });

      if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
        _startSponsorBlockTracking(sponsorBlockVideoId, resolveId);
      } else {
        _clearSponsorBlockTracking();
      }

      await _tryRevealPreparedTrailer(item, resolveId);
    } catch (error, stack) {
      _trailerLog.w(
        'Trailer preview playback failed for ${item.itemId}',
        error: error,
        stackTrace: stack,
      );
      _markTrailerFailed(item.itemId);
      // This item's stream failed; the bar keeps cycling.
      if (mounted) _cancelTrailerPreview(retainYouTubePlayer: true);
    }
  }

  Future<void> _tryRevealPreparedTrailer(
    MediaBarSlideItem item,
    int resolveId,
  ) async {
    if (!mounted || resolveId != _trailerResolveId) return;
    if (!_trailerRevealArmed) return;
    if (_activeTrailerItemId != item.itemId) return;
    if (!_trailerShouldBeActive()) return;

    await _audioArbiter.acquire(AudioProducer.mediaBarTrailer);
    if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
      _cancelTrailerPreview();
      return;
    }

    if (_pendingYouTubeVideoId != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      setState(() {
        _activeYouTubeVideoId = _pendingYouTubeVideoId;
        // Native keeps the WebView booted between trailers; web recreates
        // per video (see the overlay key).
        if (!PlatformDetection.isWeb) {
          _retainedYouTubeVideoId = _pendingYouTubeVideoId;
        }
        _trailerVideoOpacity = PlatformDetection.isWeb ? 1.0 : 0.0;
      });
      _pendingYouTubeVideoId = null;
      // Auto-advance is off until the player reports back. If that never
      // happens the bar would park on this slide forever.
      if (PlatformDetection.isMobile) {
        _trailerRevealWatchdog?.cancel();
        _trailerRevealWatchdog = Timer(_trailerRevealWatchdogTimeout, () {
          if (!mounted ||
              _activeYouTubeVideoId == null ||
              _trailerVideoOpacity > 0) {
            return;
          }
          _markTrailerFailed(item.itemId);
          _cancelTrailerPreview(retainYouTubePlayer: true);
        });
      }
      return;
    }

    if (_activeYouTubeVideoId != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      return;
    }

    if (_pendingWebTrailerUrl != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      setState(() {
        _activeWebTrailerUrl = _pendingWebTrailerUrl;
        _trailerVideoOpacity = 1.0;
      });
      _pendingWebTrailerUrl = null;
      return;
    }

    if (_activeWebTrailerUrl != null) {
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      return;
    }

    if (_trailerUsingAppleTv) {
      final player = _appleTvTrailerPlayer;
      if (player == null) return;
      try {
        await player.setVolume(_trailerVolume);
        if (!mounted || resolveId != _trailerResolveId) return;
        await player.resume();
        if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
          _cancelTrailerPreview();
          return;
        }
      } catch (_) {
        _markTrailerFailed(item.itemId);
        _cancelTrailerPreview();
        return;
      }
      _isTrailerPlaying = true;
      _autoAdvanceTimer?.cancel();
      if (_trailerVideoOpacity != 1) {
        setState(() => _trailerVideoOpacity = 1);
      }
      return;
    }

    final player = _trailerPlayer;
    if (player == null) return;

    try {
      await player.setVolume(_trailerVolume);
      if (!mounted || resolveId != _trailerResolveId) return;

      await player.play();
      if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
        _cancelTrailerPreview();
        return;
      }
    } catch (_) {
      _markTrailerFailed(item.itemId);
      _cancelTrailerPreview();
      return;
    }

    _isTrailerPlaying = true;
    _autoAdvanceTimer?.cancel();
    final ready = await _waitForMediaKitTrailerReady(player, resolveId);
    if (resolveId != _trailerResolveId || !_trailerShouldBeActive()) {
      _cancelTrailerPreview();
      return;
    }
    if (!ready) {
      _markTrailerFailed(item.itemId);
      _cancelTrailerPreview();
      return;
    }

    if (_trailerVideoOpacity != 1) {
      setState(() => _trailerVideoOpacity = 1);
    }
  }

  /// mpv reports a stream as playing before any of it has arrived, so a
  /// trailer only counts as ready once its position moves. YouTube's HLS takes
  /// several seconds to get there, which the backdrop covers.
  Future<bool> _waitForMediaKitTrailerReady(
    Player player,
    int resolveId,
  ) async {
    if (!mounted || resolveId != _trailerResolveId) return false;
    try {
      await player.stream.position
          .firstWhere((position) => position > Duration.zero)
          .timeout(_mediaKitTrailerReadyTimeout);
      return true;
    } catch (_) {
      return false;
    }
  }

  AppleTvPreviewPlayer _ensureAppleTvTrailerPlayer() {
    final existing = _appleTvTrailerPlayer;
    if (existing != null) return existing;
    final player = AppleTvPreviewPlayer();
    _appleTvTrailerPlayer = player;
    _appleTvTrailerCompletedSub = player.completedStream.listen(
      (_) => _onTrailerCompleted(true),
    );
    return player;
  }

  Player _ensureTrailerPlayer() {
    final existing = _trailerPlayer;
    if (existing != null) return existing;

    final player = MpvPlayerRegistry.instance.create(
      configuration: const PlayerConfiguration(libass: false),
    );
    _trailerPlayer = player;
    _trailerCompletedSub = player.stream.completed.listen(_onTrailerCompleted);
    _trailerController = VideoController(
      player,
      configuration: VideoControllerConfiguration(
        hwdec: _trailerHwdecSetting(),
      ),
    );

    try {
      final native = player.platform;
      final dynamic dyn = native;
      dyn.setProperty('sub-margin-y', '108');
    } catch (_) {}

    return player;
  }

  String? _trailerHwdecSetting() {
    if (!widget.prefs.get(UserPreferences.hardwareDecoding)) {
      return 'no';
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      return 'auto';
    }
    if (PlatformDetection.isLinux) {
      return 'auto-safe';
    }
    return null;
  }

  Future<void> _disposeTrailerPlayer() async {
    _clearSponsorBlockTracking();
    _trailerCompletedSub?.cancel();
    _trailerCompletedSub = null;
    _appleTvTrailerCompletedSub?.cancel();
    _appleTvTrailerCompletedSub = null;
    if (_trailerUsingAppleTv) {
      _trailerUsingAppleTv = false;
    }
    final appleTvPlayer = _appleTvTrailerPlayer;
    _appleTvTrailerPlayer = null;
    unawaited(appleTvPlayer?.dispose());
    // Capture and null fields before the await so any code that wakes during
    // the async pause (e.g. a concurrent _loadTrailer call) sees null and
    // creates a fresh player rather than grabbing this half-disposed one.
    // This matches how the main video player already handles teardown.
    final player = _trailerPlayer;
    _trailerPlayer = null;
    _trailerController = null;
    await player?.stop();
    if (player != null) {
      unawaited(MpvPlayerRegistry.instance.dispose(player));
    }
  }

  void _clearSponsorBlockTracking() {
    _sponsorBlockToken++;
    _trailerPositionSub?.cancel();
    _trailerPositionSub = null;
    _sponsorBlockSeekInFlight = false;
    _sponsorBlockSession.clear();
  }

  void _startSponsorBlockTracking(String videoId, int resolveId) {
    _clearSponsorBlockTracking();
    final token = ++_sponsorBlockToken;

    final player = _trailerPlayer;
    if (player == null) {
      return;
    }
    _trailerPositionSub = player.stream.position.listen((position) {
      _handleSponsorBlockPosition(position);
    });

    unawaited(() async {
      final segments = await _sponsorBlockService.fetchSegments(
        videoId,
        categories: sponsorBlockDefaultCategories,
      );
      if (!mounted ||
          resolveId != _trailerResolveId ||
          token != _sponsorBlockToken) {
        return;
      }
      _sponsorBlockSession.setSegments(segments);
    }());
  }

  void _handleSponsorBlockPosition(Duration position) {
    if (_sponsorBlockSeekInFlight || !_isTrailerPlaying) {
      return;
    }

    final decision = _sponsorBlockSession.checkPosition(position);
    if (!decision.shouldSkip || decision.skipTo == null) {
      return;
    }

    final skipTo = decision.skipTo!;
    if (skipTo <= position + const Duration(milliseconds: 500)) {
      return;
    }

    _sponsorBlockSeekInFlight = true;
    unawaited(() async {
      try {
        await _trailerPlayer?.seek(skipTo);
      } catch (_) {
      } finally {
        _sponsorBlockSeekInFlight = false;
      }
    }());
  }

  void _onTrailerCompleted(bool completed) {
    if (!completed || !mounted) return;
    if (!_isTrailerPlaying || _activeTrailerItemId == null) return;

    _cancelTrailerPreview(retainYouTubePlayer: true);

    if (!_isHomeRouteActive || widget.externallyPaused || _isPaused) return;
    final items = widget.viewModel.items;
    if (items.length <= 1) return;

    final nextIndex = (_currentIndex + 1) % items.length;
    _goToPage(nextIndex);
  }

  MediaServerClient _clientForServer(String serverId) {
    final active = GetIt.instance<MediaServerClient>();
    if (active.baseUrl == serverId || serverId.isEmpty) {
      return active;
    }
    final factory = GetIt.instance<MediaServerClientFactory>();
    return factory.getClientIfExists(serverId) ?? active;
  }

  bool _supportsEmbeddedYouTubePreview() {
    // Prefer the iframe on every WebView platform (Android incl. TV); when no
    // WebView is available it reports unavailable and the resolved stream plays.
    return _embeddedYouTubeAvailable &&
        (PlatformDetection.isWeb ||
            PlatformDetection.isAndroid ||
            PlatformDetection.isIOS ||
            PlatformDetection.isMacOS);
  }

  void _handleEmbeddedYouTubeUnavailable() {
    if (PlatformDetection.isWeb) {
      _markTrailerFailed(_activeTrailerItemId);
      _cancelTrailerPreview();
      return;
    }
    if (!_embeddedYouTubeAvailable) {
      return;
    }
    // One video refusing the embed says nothing about the next, so that title
    // goes without a trailer and the embed stays on for the rest. Several in a
    // row mean the embed doesn't work on this device, and only then do
    // trailers move to the stream path.
    if (++_embedFailuresInARow < _embedFailuresBeforeGivingUp) {
      _markTrailerFailed(_activeTrailerItemId);
      _cancelTrailerPreview(retainYouTubePlayer: true);
      return;
    }
    _embeddedYouTubeAvailable = false;

    final currentItem = widget.viewModel.items.elementAtOrNull(_currentIndex);
    final shouldRetryCurrentItem =
        _isHomeRouteActive &&
        !widget.externallyPaused &&
        currentItem != null &&
        _activeTrailerItemId == currentItem.itemId;

    _cancelTrailerPreview();

    if (!shouldRetryCurrentItem) {
      return;
    }

    _scheduleTrailerPreview(currentItem);
  }

  void _onYouTubePlaybackStarted() {
    if (!mounted || _activeYouTubeVideoId == null) {
      return;
    }
    _embedFailuresInARow = 0;

    _trailerRevealWatchdog?.cancel();
    _youTubeRevealTimer?.cancel();
    _youTubeRevealTimer = Timer(_youtubeRevealBufferDelay, () {
      if (!mounted || _activeYouTubeVideoId == null || !_isTrailerPlaying) {
        return;
      }
      if (_trailerVideoOpacity == 1) {
        return;
      }
      setState(() {
        _trailerVideoOpacity = 1;
      });
    });
  }

  void _handleYouTubeAutoplayFailed() {
    if (!mounted || _activeYouTubeVideoId == null) {
      return;
    }
    _handleEmbeddedYouTubeUnavailable();
  }

  /// Picks the local trailer item (raw map) to play, preferring one whose audio
  /// matches the user's default audio language and falling back to the first.
  Map<String, dynamic>? _preferredLocalTrailer(
    List<Map<String, dynamic>> items,
  ) {
    Map<String, dynamic>? firstWithId;
    for (final item in items) {
      final id = item['Id']?.toString();
      if (id != null && id.isNotEmpty) {
        firstWithId = item;
        break;
      }
    }
    if (firstWithId == null) {
      return null;
    }

    final preferred = widget.prefs
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    if (preferred.isEmpty) {
      return firstWithId;
    }

    final preferredNormalized = normalizeLanguage(preferred);
    if (preferredNormalized.isEmpty) {
      return firstWithId;
    }
    final preferredIso3 = toIso3Language(preferredNormalized);

    for (final item in items) {
      final id = item['Id']?.toString();
      if (id == null || id.isEmpty) {
        continue;
      }

      final audioStreams = _audioStreamsFromRawTrailer(item);
      final hasMatch = audioStreams.any(
        (stream) => languageMatchesPreferred(
          (stream['Language'] as String?)?.trim(),
          preferredNormalized,
          preferredIso3,
        ),
      );
      if (hasMatch) {
        return item;
      }
    }

    return firstWithId;
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
      ServerType.plex => PlexMediaStreamResolver(client),
      ServerType.silo => siloPluginFor(client).createStreamResolver(),
    };
  }

  Map<String, dynamic> _trailerDeviceProfile() {
    if (PlatformDetection.isWeb) {
      return buildHtmlVideoBackendDeviceProfile(widget.prefs);
    }
    // Reuse the real profile from the active backend so the preview advertises
    // the codecs, resolution, and bitrate the device supports instead of a bare
    // profile that makes the server fall back to a tiny transcode.
    return GetIt.instance<PlayerBackend>().getDeviceProfile();
  }

  List<Map<String, dynamic>> _audioStreamsFromRawTrailer(
    Map<String, dynamic> raw,
  ) {
    final List<Map<String, dynamic>> audio = <Map<String, dynamic>>[];

    final streams = (raw['MediaStreams'] as List?)?.whereType<Map>();
    if (streams != null) {
      for (final stream in streams) {
        final casted = stream.cast<String, dynamic>();
        if (casted['Type'] == 'Audio') {
          audio.add(casted);
        }
      }
    }

    final sources = (raw['MediaSources'] as List?)?.whereType<Map>();
    if (sources != null) {
      for (final source in sources) {
        final sourceStreams =
            (source['MediaStreams'] as List?)?.whereType<Map>() ??
            const <Map>[];
        for (final stream in sourceStreams) {
          final casted = stream.cast<String, dynamic>();
          if (casted['Type'] == 'Audio') {
            audio.add(casted);
          }
        }
      }
    }

    return audio;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = widget.viewModel.state;
    final tree = activeMediaBarLayout(widget.prefs);
    _publishFeaturedSlide(
      state is MediaBarReady ? state.items.elementAtOrNull(_currentIndex) : null,
    );

    return switch (state) {
      MediaBarLoading() => _wrapStatusFocus(
          SizedBox(
            height: widget.height,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ),
      MediaBarDisabled() => const SizedBox.shrink(),
      MediaBarError(:final error) => _wrapStatusFocus(
          _buildStatusPanel(
            context,
            title: l10n.mediaBarError,
            detail: describeError(error, l10n),
            showRetry: true,
          ),
          onSelect: () => widget.viewModel.load(context: context, force: true),
        ),
      MediaBarReady(items: final items) =>
        items.isEmpty
            ? const SizedBox.shrink()
            : tree != null
            ? _buildTreeSlideshow(context, items, tree)
            : switch (drawnMediaBarStyle(widget.prefs)) {
                MediaBarStyle.aya => _buildAyaSlideshow(context, items),
                MediaBarStyle.gallery => _buildGallerySlideshow(context, items),
                MediaBarStyle.bookshelf => _buildBookshelfSlideshow(
                  context,
                  items,
                ),
                MediaBarStyle.makd => _buildMakdSlideshow(context, items),
                MediaBarStyle.moonfin ||
                MediaBarStyle.banner ||
                MediaBarStyle.off => _buildSlideshow(context, items),
              },
    };
  }

  /// Runs from build, so the write waits for the frame to end. The sidebar
  /// can't rebuild in the middle of this one.
  void _publishFeaturedSlide(MediaBarSlideItem? item) {
    if (identical(MediaBar.featuredSlide.value, item)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) MediaBar.featuredSlide.value = item;
    });
  }

  Widget _wrapStatusFocus(Widget child, {VoidCallback? onSelect}) {
    return MediaBarStatusFocus(
      focusNode: widget.focusNode,
      skipTraversal: true,
      onNavigateUp: widget.onNavigateUp,
      onNavigateDown: widget.onNavigateDown,
      onNavigateLeft: widget.onNavigateLeft,
      onSelect: onSelect,
      child: child,
    );
  }

  Widget _buildStatusPanel(
    BuildContext context, {
    required String title,
    String? detail,
    bool showRetry = false,
  }) {
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorScheme.scrim.withValues(alpha: 0.35),
            borderRadius: AppRadius.circular(12),
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.cardBorder,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Icon(Icons.slideshow, color: AppColorScheme.accent),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppColorScheme.onSurface,
                        ),
                      ),
                      if (detail != null && detail.isNotEmpty)
                        Text(
                          detail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColorScheme.onSurface.withValues(
                                  alpha: 0.85,
                                ),
                              ),
                        ),
                    ],
                  ),
                ),
                if (showRetry)
                  TextButton(
                    onPressed: () =>
                        widget.viewModel.load(context: context, force: true),
                    child: Text(AppLocalizations.of(context).retry),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlideshow(BuildContext context, List<MediaBarSlideItem> items) {
    final overlayColor = _mediaBarOverlayColor();
    final overlayOpacity = _mediaBarOverlayOpacity();
    final currentItem = items.elementAtOrNull(_currentIndex);

    final isMobile = PlatformDetection.useMobileUi;
    final isTablet =
        isMobile && MediaQuery.of(context).size.shortestSide >= 600;
    final g = _MoonfinGeometry(
      context,
      widget.prefs,
      widget.height,
      widget.rowPeek,
    );
    final logoLeftInset = g.logoLeftInset;
    final infoHorizontalInset = g.infoHorizontalInset;
    final chrome = g.chrome;
    final toolbarInset = g.toolbarInset;

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onHover: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: () => _navigateToItemAndPlay(context, items),
          child: Padding(
            padding: EdgeInsets.only(top: toolbarInset),
            child: SizedBox(
              height: widget.height - toolbarInset,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AnimatedOpacity(
                    opacity: _trailerVideoShown ? 0 : 1,
                    duration: const Duration(milliseconds: 250),
                    child: _fadeBackdropBottom(
                      _BackdropLayer(items: items, currentIndex: _currentIndex),
                    ),
                  ),
                  ..._buildVideoOverlays(),
                  if (items.length > 1 && !_isTrailerPlaying)
                    Positioned(
                      bottom: 8 + widget.rowPeek + chrome.bottom,
                      left: 0,
                      right: 0,
                      child: Center(
                        // A long slideshow on a phone shrinks its dots to fit.
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _IndicatorDots(
                            count: items.length,
                            current: _currentIndex,
                            overlayColor: overlayColor,
                            overlayOpacity: overlayOpacity,
                          ),
                        ),
                      ),
                    ),
                  if (currentItem != null && (!isMobile || isTablet))
                    Positioned(
                      top: g.logoTop,
                      left: logoLeftInset,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Column(
                          key: ValueKey('logo_${currentItem.itemId}'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: MediaBar.logoBoxWidth,
                              height: 120,
                              child: _buildLogoWithShadow(
                                currentItem.logoUrl,
                                currentItem.title,
                              ),
                            ),
                            if (currentItem.newRelease case final release?) ...[
                              const SizedBox(height: 8),
                              // Wider than the logo, so the label still fits
                              // on one row in a longer language.
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: MediaBar.logoBoxWidth * 1.6,
                                ),
                                child: MediaBarNewReleaseLine(
                                  release: release,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  if (currentItem != null)
                    // While a trailer has the peeking row out of the way, the
                    // shrunken card drops back down out of the picture.
                    ListenableBuilder(
                      listenable: NavigationLayout.trailerChromeListenable,
                      builder: (context, child) => AnimatedPositioned(
                        duration: const Duration(milliseconds: 200),
                        bottom: NavigationLayout.trailerHidesChrome
                            ? 0
                            : widget.rowPeek + chrome.bottom,
                        left: 0,
                        right: 0,
                        child: child!,
                      ),
                      child: GestureDetector(
                        behavior: PlatformDetection.useMobileUi
                            ? HitTestBehavior.translucent
                            : HitTestBehavior.deferToChild,
                        onHorizontalDragEnd: PlatformDetection.useMobileUi
                            ? (details) => _swipeSlides(details, items.length)
                            : null,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: Column(
                            key: ValueKey(
                              '${currentItem.itemId}_${_isTrailerPlaying ? 'compact' : 'full'}',
                            ),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isMobile && !isTablet)
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 16,
                                    bottom: 8,
                                  ),
                                  child: SizedBox(
                                    width: 180,
                                    height: 70,
                                    child: _buildLogoWithShadow(
                                      currentItem.logoUrl,
                                      currentItem.title,
                                    ),
                                  ),
                                ),
                              _SlideInfo(
                                item: currentItem,
                                // Desktop and TV carry it under the logo.
                                showRelease: isMobile && !isTablet,
                                ratings: _slideRatings(currentItem),
                                compact: _isTrailerPlaying,
                                overlayColor: overlayColor,
                                overlayOpacity: overlayOpacity,
                                leftInset: infoHorizontalInset,
                                rightInset: infoHorizontalInset,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  if (items.length > 1 && !PlatformDetection.useMobileUi)
                    ..._buildNavArrows(
                      context,
                      items.length,
                      leftInset: _sidebarInset,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// A theme's own media bar: its tree laid over the Moonfin slideshow, which
  /// keeps the timing, trailers, swipes and keys.
  Widget _buildTreeSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
    LayoutContainer tree,
  ) {
    final theme = Theme.of(context);
    final item = items.elementAtOrNull(_currentIndex);
    final overlayColor = _mediaBarOverlayColor();
    final overlayOpacity = _mediaBarOverlayOpacity();
    final isMobile = PlatformDetection.useMobileUi;
    final phone = isMobile && MediaQuery.sizeOf(context).shortestSide < 600;
    final placed = {for (final block in tree.blocks) block.id: block};
    final makd = tree.look == 'makd' ? _makdMetrics(context) : null;

    final buttons = item == null || !placed.containsKey('buttons')
        ? const <MakdButton>[]
        : _treeButtons(item);
    final ring = _makdRing(buttons);

    // Arrows a tree leaves out still sit at the edges, since a mouse has no
    // other way to turn a slide.
    final showArrows = items.length > 1 && !isMobile;
    final root = showArrows && !placed.containsKey('arrows')
        ? tree.withBlocks(const ['arrows'])
        : tree;
    final pairArrows = placed['arrows']?.options['style'] == 'pair';
    // A look keeps its own slide marks unless the tree asks for the other
    // kind.
    final dotsStyle = placed['dots']?.options['style'];
    Widget slideBars() =>
        MediaBarIndicatorBars(count: items.length, current: _currentIndex);
    Widget slideDots() => _IndicatorDots(
      count: items.length,
      current: _currentIndex,
      overlayColor: overlayColor,
      overlayOpacity: overlayOpacity,
    );
    final arrowsOnBar =
        showArrows &&
        !pairArrows &&
        root.children.any((c) => c is LayoutBlock && c.id == 'arrows');

    final chrome = mobileChromeInsets(context, widget.prefs, widget.height);
    final topInset = isMobile
        ? chrome.top
        : topBarInset(context, widget.prefs);
    final bottomInset = widget.rowPeek + chrome.bottom;
    final arrowRoom = arrowsOnBar ? 64.0 : 0.0;

    double alignX(String id, {double fallback = -1}) =>
        placed[id]?.align?.start ?? fallback;
    // A block keeps its own height, so the overlay can still place it up and
    // down, and sits across its space the way its align says.
    Widget hug(String id, Widget child, {double fallback = -1}) => Align(
      alignment: AlignmentDirectional(
        makd == null
            ? alignX(id, fallback: fallback)
            : (makd.touchPortrait ? 0 : -1),
        0,
      ),
      heightFactor: 1,
      child: child,
    );
    TextAlign textAlign(String id) => switch (alignX(id)) {
      < 0 => TextAlign.start,
      > 0 => TextAlign.end,
      _ => TextAlign.center,
    };
    // Everything but the art and the arrows steps aside for a trailer.
    Widget stepAside(Widget child) => IgnorePointer(
      ignoring: _isTrailerPlaying,
      child: AnimatedOpacity(
        opacity: _isTrailerPlaying ? 0 : 1,
        duration: _cinemaTree && MediaQuery.disableAnimationsOf(context)
            ? Duration.zero : const Duration(milliseconds: 300),
        child: child,
      ),
    );
    // A block that changes with the slide crossfades to the next one.
    Widget perSlide(String id, Widget child) => stepAside(
      AnimatedSwitcher(
        duration: Duration(milliseconds: _cinemaTree ? 0 : (makd == null ? 300 : 500)),
        layoutBuilder: (current, previous) => Stack(
          alignment: AlignmentDirectional.topStart,
          children: [...previous, ?current],
        ),
        child: KeyedSubtree(
          key: ValueKey('${id}_${item?.itemId}'),
          child: hug(id, child),
        ),
      ),
    );

    Widget backdrop({required bool whole}) {
      final position = layoutPositionOf(placed['backdrop']);
      final layer = _BackdropLayer(
        items: items,
        currentIndex: _currentIndex,
        image: placed['backdrop']?.options['image'],
        cinema: _cinemaTree,
        cinemaPaused: _makdFocused || _makdHovered || _barFocused ||
            widget.externallyPaused || !_isHomeRouteActive || _isTrailerPlaying,
        cinemaMotion: _cinemaTree && !_cinemaReduced,
        decodeWidth: _cinemaTree ? _backdropCacheWidth() : null,
        crossfade: !_cinemaTree
            ? const Duration(milliseconds: 600)
            : _cinemaReduced || MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 600),
        alignment:
            position?.resolve(Directionality.of(context)) ?? Alignment.center,
      );
      final art = Stack(
        fit: StackFit.expand,
        children: [
          AnimatedOpacity(
            opacity: _trailerVideoShown ? 0 : 1,
            duration: _cinemaTree && MediaQuery.disableAnimationsOf(context)
                ? Duration.zero : const Duration(milliseconds: 250),
            child: whole ? _fadeBackdropBottom(layer) : layer,
          ),
          AnimatedOpacity(
            opacity: _isTrailerPlaying ? 0 : 1,
            duration: _cinemaTree && MediaQuery.disableAnimationsOf(context)
                ? Duration.zero : const Duration(milliseconds: 250),
            child: scrimLayer(
              layoutScrimOf(placed['backdrop'], LayoutScrim.none),
              overlayColor.withValues(alpha: overlayOpacity),
            ),
          ),
          if (whole) ..._buildVideoOverlays(),
        ],
      );
      // Anywhere but across the whole bar it's a picture, like the details
      // page's backdrop block.
      return whole ? art : layoutPicture(art);
    }

    final overview = item == null ? '' : cleanOverview(item.overview);
    final overviewStyle = (isMobile
            ? theme.textTheme.bodySmall
            : theme.textTheme.bodyMedium)
        ?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: 0.9),
          shadows: _textShadows,
        );
    final overviewLines = isMobile ? 2 : 3;

    final blocks = <String, Widget>{
      if (placed['backdrop'] case final block?)
        'backdrop': backdrop(whole: root.children.contains(block)),
      if (item != null) ...{
        'logo': perSlide(
          'logo',
          SizedBox(
            width: phone ? 180 : MediaBar.logoBoxWidth,
            height: _cinemaTree ? (phone ? 42 : 52) : (phone ? 70 : 120),
            child: _buildLogoWithShadow(
              item.logoUrl,
              item.title,
              alignment: AlignmentDirectional(
                alignX('logo'),
                0,
              ).resolve(Directionality.of(context)),
            ),
          ),
        ),
        if (item.newRelease case final release?)
          'release': perSlide(
            'release',
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: MediaBar.logoBoxWidth * 1.6,
              ),
              child: MediaBarNewReleaseLine(
                release: release,
                showMessage: !phone,
              ),
            ),
          ),
        'info': perSlide('info', _MetadataRow(item: item, cinema: _cinemaTree)),
        if (_slideRatings(item) case final ratings?)
          'ratings': perSlide('ratings', ratings),
        if (overview.isNotEmpty)
          'overview': perSlide(
            'overview',
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              // A set height, so the blocks under it hold still from one
              // slide to the next.
              child: SizedBox(
                height: (overviewStyle?.fontSize ?? 14) * 1.4 * overviewLines,
                child: Text(
                  overview,
                  style: overviewStyle,
                  textAlign: textAlign('overview'),
                  maxLines: overviewLines,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        if (buttons.isNotEmpty)
          'buttons': stepAside(
            hug(
              'buttons',
              MediaBarTreeButtons(
                item: item,
                isFavorite: _isMakdFavorite(item),
                kinds: _cinemaTree ? buttons : null,
                focused: ring,
                onPressed: (button) =>
                    _pressMakdButton(context, items, item, button),
              ),
            ),
          ),
      },
      if (items.length > 1)
        'dots': stepAside(
          hug(
            'dots',
            // A long slideshow in a narrow spot shrinks its marks to fit.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: dotsStyle == 'bars' ? slideBars() : slideDots(),
            ),
            fallback: 0,
          ),
        ),
      if (showArrows)
        'arrows': Padding(
          // Across the whole bar they keep clear of the sidebar and of a
          // peeking row, as the Moonfin arrows do.
          padding: arrowsOnBar
              ? EdgeInsets.only(
                  left: _sidebarInset,
                  top: topInset,
                  bottom: bottomInset,
                )
              : EdgeInsets.zero,
          child: MediaBarTreeArrows(
            pair: pairArrows,
            onPrevious: _currentIndex > 0
                ? () => _goToPage(_currentIndex - 1)
                : null,
            onNext: () => _goToPage((_currentIndex + 1) % items.length),
          ),
        ),
    };

    Widget Function(Widget) card = (child) => stepAside(
      layoutCard(
        child,
        color: overlayColor.withValues(
          alpha: ((kIsWeb ? 1.0 : 0.75) * overlayOpacity).clamp(0.0, 1.0),
        ),
      ),
    );
    double Function(LayoutNode, LayoutNode)? spacing;
    Widget Function(LayoutNode, Widget)? place;
    Widget? wholeArt;
    Map<String, Widget> Function(MediaBarSlideItem slide)? ayaPieces;
    final banner = tree.look == 'banner';
    final wholeBackdrop = root.children.contains(placed['backdrop']);
    var lookTop = 0.0;
    if (_cinemaTree) {
      blocks.remove('arrows');
      if (showArrows) {
        blocks['arrows'] = Padding(
          padding: EdgeInsets.only(top: topInset, left: _sidebarInset),
          child: MediaBarTreeArrows(
            pair: false,
            onPrevious: _currentIndex > 0
                ? () => _goToPage(_currentIndex - 1)
                : null,
            onNext: () => _goToPage((_currentIndex + 1) % items.length),
          ),
        );
      }
    } else if (tree.look == 'moonfin') {
      final g = _MoonfinGeometry(
        context,
        widget.prefs,
        widget.height,
        widget.rowPeek,
      );
      lookTop = g.toolbarInset;
      if (item != null) {
        if (blocks['logo'] case final logo? when phone) {
          blocks['logo'] = Padding(
            padding: const EdgeInsets.only(left: 16),
            child: logo,
          );
        }
        // On a phone the label opens the info card, with no room to spare.
        if (item.newRelease case final release? when phone) {
          blocks['release'] = perSlide(
            'release',
            MediaBarNewReleaseLine(release: release, showMessage: false),
          );
        }
        blocks['overview'] = perSlide('overview', _SlideOverview(item: item));
      }
      if (blocks['dots'] case final dots?) {
        blocks['dots'] = Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: dots,
        );
      }
      if (showArrows && !pairArrows) {
        blocks['arrows'] = Stack(
          children: _buildNavArrows(
            context,
            items.length,
            leftInset: _sidebarInset,
          ),
        );
      }
      spacing = (before, after) => switch ((
        before is LayoutBlock ? before.id : null,
        after is LayoutBlock ? after.id : null,
      )) {
        (_, 'ratings') || ('release', 'info') => 6,
        _ => 8,
      };
      place = (child, built) {
        final align = child.align ?? AlignmentDirectional.topStart;
        return Positioned.fill(
          child: Padding(
            padding: align.y > 0
                ? EdgeInsets.only(bottom: bottomInset)
                : EdgeInsetsDirectional.only(
                    start: g.logoLeftInset,
                    end: g.logoLeftInset,
                    top: align.y < 0 ? g.logoTop : 0,
                  ),
            child: Align(alignment: align, child: built),
          ),
        );
      };
      card = (child) => stepAside(
        _SlideInfoCard(
          compact: false,
          overlayColor: overlayColor,
          overlayOpacity: overlayOpacity,
          leftInset: g.infoHorizontalInset,
          rightInset: g.infoHorizontalInset,
          child: child,
        ),
      );
    } else if (makd case final m?) {
      wholeArt = Stack(
        fit: StackFit.expand,
        children: _makdArt(
          items,
          m,
          image: placed['backdrop']?.options['image'],
          alignment: layoutPositionOf(
            placed['backdrop'],
          )?.resolve(Directionality.of(context)),
        ),
      );
      if (wholeBackdrop) blocks['backdrop'] = wholeArt;
      void put(String id, Widget? piece) {
        if (piece == null) {
          blocks.remove(id);
        } else {
          blocks[id] = perSlide(id, piece);
        }
      }

      if (item != null) {
        final pieces = MakdPieces(
          item: item,
          m: m,
          ratings: widget.viewModel.ratingsFor(item.itemId),
          enableAdditionalRatings: widget.prefs.get(
            UserPreferences.mediaBarEnableAdditionalRatings,
          ),
          enabledRatings: widget.prefs.get(
            UserPreferences.mediaBarEnabledRatings,
          ),
          use24Hour: widget.prefs.get(UserPreferences.use24HourClock),
        );
        put('logo', pieces.logo());
        put('release', pieces.release());
        final facts = pieces.facts(
          context,
          scores: !placed.containsKey('ratings'),
        );
        final genres = pieces.genres();
        put(
          'info',
          facts == null && genres == null
              ? null
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: m.gap,
                  children: [?facts, ?genres],
                ),
        );
        put('ratings', pieces.facts(context, rest: false));
        put('overview', pieces.plot());
        if (buttons.isNotEmpty) {
          blocks['buttons'] = stepAside(
            hug(
              'buttons',
              pieces.buttons(
                isFavorite: _isMakdFavorite(item),
                focused: ring,
                onPressed: (button) =>
                    _pressMakdButton(context, items, item, button),
              ),
            ),
          );
        }
      }
      if (items.length > 1) {
        blocks['dots'] = stepAside(
          dotsStyle == 'bars'
              ? slideBars()
              : MakdDots(count: items.length, current: _currentIndex, m: m),
        );
      }
      if (showArrows && !pairArrows) {
        blocks['arrows'] = stepAside(Stack(children: _makdArrows(items, m)));
      }
      spacing = (_, _) => m.gap;
      // The text column and the dots sit where MakD's do, both centered on a
      // phone held upright.
      place = (child, built) {
        final dots = child is LayoutBlock && child.id == 'dots';
        final align = child.align ?? AlignmentDirectional.topStart;
        final x = m.touchPortrait ? 0.0 : align.start;
        return Positioned.fill(
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: m.touchPortrait || dots && align.start > 0
                  ? 0
                  : m.gutter + _sidebarInset,
              end: m.touchPortrait ? 0 : (dots ? 0.03 * m.w : m.gutter),
              top: align.y < 0 ? m.topInset + 0.05 * m.h : 0,
              bottom: align.y > 0
                  ? widget.height - (dots ? m.dotsBottom : m.contentBottom)
                  : 0,
            ),
            child: Align(
              alignment: AlignmentDirectional(x, align.y),
              child: dots
                  ? built
                  : SizedBox(
                      width: m.contentWidth,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: m.maxContentHeight,
                        ),
                        child: built,
                      ),
                    ),
            ),
          ),
        );
      };
    } else if (tree.look == 'aya') {
      // Aya's frame draws the art, and each slide's logo and label crossfade
      // with it.
      if (wholeBackdrop) blocks.remove('backdrop');
      blocks
        ..remove('logo')
        ..remove('release');
      ayaPieces = (slide) => {
        'logo': hug('logo', AyaMediaBar.logo(theme, slide)),
        if (slide.newRelease case final release?)
          'release': hug('release', AyaMediaBar.release(release)),
      };
      if (!PlatformDetection.useDesktopUi) {
        blocks.remove('arrows');
      } else if (showArrows && !pairArrows) {
        blocks['arrows'] = Stack(
          children: _buildNavArrows(context, items.length),
        );
      }
      if (items.length > 1) {
        blocks['dots'] = stepAside(
          FittedBox(
            fit: BoxFit.scaleDown,
            child: dotsStyle == 'dots' ? slideDots() : slideBars(),
          ),
        );
      }
      spacing = (_, _) => AyaMediaBar.gap;
      place = (child, built) => Positioned.fill(
        child: Padding(
          padding: child is LayoutBlock && child.id == 'dots'
              ? AyaMediaBar.indicatorInsets
              : AyaMediaBar.contentInsets,
          child: LayoutBuilder(
            builder: (context, box) => OverflowBox(
              alignment: child.align ?? AlignmentDirectional.topStart,
              minWidth: 0,
              minHeight: 0,
              maxWidth: math.max(box.maxWidth, AyaMediaBar.contentWidth),
              child: built,
            ),
          ),
        ),
      );
    } else if (banner) {
      // Banner's art swaps with no crossfade, and its frame holds the tree.
      final arrows = items.length > 1 && PlatformDetection.useDesktopUi;
      wholeArt = Stack(
        fit: StackFit.expand,
        children: [if (item != null) ...BannerMediaBar.art(context, item)],
      );
      if (wholeBackdrop) blocks['backdrop'] = wholeArt;
      void put(String id, Widget? piece) {
        if (piece == null) {
          blocks.remove(id);
        } else {
          blocks[id] = hug(id, piece);
        }
      }

      if (item != null) {
        // The banner carries the title already.
        put(
          'logo',
          BannerMediaBar.bannerOf(item) == null
              ? BannerMediaBar.logo(item)
              : null,
        );
        put('release', switch (item.newRelease) {
          final release? => BannerMediaBar.release(release),
          null => null,
        });
        put('info', BannerMediaBar.meta(context, item));
        put(
          'ratings',
          BannerMediaBar.ratings(
            item,
            widget.viewModel.ratingsFor(item.itemId),
            widget.prefs,
          ),
        );
      }
      if (items.length > 1) {
        blocks['dots'] = dotsStyle == 'bars'
            ? slideBars()
            : BannerDots(count: items.length, active: _currentIndex);
      }
      if (!arrows) {
        blocks.remove('arrows');
      } else if (!pairArrows) {
        blocks['arrows'] = Stack(
          children: mediaBarNavArrows(
            context,
            onPrevious: _currentIndex > 0
                ? () => _goToPage(_currentIndex - 1)
                : null,
            onNext: () => _goToPage((_currentIndex + 1) % items.length),
          ),
        );
      }
      spacing = (_, after) => after is LayoutBlock && after.id == 'info'
          ? BannerMediaBar.metaGap
          : BannerMediaBar.gap;
      place = (child, built) => Positioned.fill(
        child: Padding(
          padding: child is LayoutBlock && child.id == 'dots'
              ? BannerMediaBar.dotsInsets
              : BannerMediaBar.contentInsets(arrows: arrows),
          child: Align(
            alignment: child.align ?? AlignmentDirectional.topStart,
            child: built,
          ),
        ),
      );
    }

    LayoutTreeView view(Map<String, Widget> blocks) => LayoutTreeView(
      root: root,
      blocks: blocks,
      fill: {'backdrop', if (!pairArrows) 'arrows'},
      bleed: const {'backdrop', 'arrows'},
      previewScreen: 'mediaBar',
      rootInsets: EdgeInsets.only(
        left: _sidebarInset + arrowRoom,
        right: arrowRoom,
        top: topInset,
        bottom: bottomInset,
      ),
      card: card,
      spacing: spacing,
      place: place,
    );
    late final trailer = _buildVideoOverlays();

    return MouseRegion(
      onEnter: (_) {
        _setPaused(true);
        if (makd != null || _cinemaTree) setState(() => _makdHovered = true);
      },
      onHover: (_) => _setPaused(true),
      onExit: (_) {
        _setPaused(false);
        if (makd != null || _cinemaTree) setState(() => _makdHovered = false);
      },
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _onMakdFocusChange,
        onKeyEvent: (node, event) => buttons.isNotEmpty
            ? _handleMakdKey(event, items)
            : _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: item == null || item.isExternal
              ? null
              : () => _navigateToItemAndPlay(context, items),
          onHorizontalDragEnd: isMobile
              ? (details) => _swipeSlides(details, items.length)
              : null,
          child: switch (ayaPieces) {
            final pieces? => AyaMediaBar(
              items: items,
              activeIndex: _currentIndex.clamp(0, items.length - 1),
              height: widget.height,
              padding: AyaMediaBar.insets(context, widget.prefs, widget.height),
              focusExpansionEnabled: widget.prefs.get(
                UserPreferences.cardFocusExpansion,
              ),
              trailerOverlay: trailer.isEmpty
                  ? null
                  : Stack(fit: StackFit.expand, children: trailer),
              indicators: false,
              image: placed['backdrop']?.options['image'],
              content: (slide) => view({
                for (final id in const {
                  'backdrop',
                  'info',
                  'ratings',
                  'overview',
                  'buttons',
                })
                  id: ?blocks[id],
                ...pieces(slide),
              }),
              // The dots and arrows hold still over the slides, as Aya's own
              // do, and show over a poster too.
              navArrows: [
                Positioned.fill(
                  child: view({
                    for (final id in const {'dots', 'arrows'})
                      id: ?blocks[id],
                  }),
                ),
              ],
            ),
            null when banner => Padding(
              padding: BannerMediaBar.insets(
                context,
                widget.prefs,
                widget.height,
              ),
              child: BannerFrame(
                focused: _makdFocused,
                height: widget.height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (!placed.containsKey('backdrop')) wholeArt!,
                    view(blocks),
                  ],
                ),
              ),
            ),
            null => Padding(
              padding: EdgeInsets.only(top: lookTop),
              child: SizedBox(
                height: widget.height - lookTop,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (!placed.containsKey('backdrop'))
                      wholeArt ?? backdrop(whole: true),
                    // The bar doesn't grow, so a tree too tall for it is cut
                    // off here rather than drawn over Home's rows.
                    ClipRect(child: view(blocks)),
                  ],
                ),
              ),
            ),
          },
        ),
      ),
    );
  }

  Widget _buildMakdSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final m = _makdMetrics(context);
    final item = items.elementAtOrNull(_currentIndex);
    final buttons = item == null ? const <MakdButton>[] : makdButtonsFor(item);
    final ring = _makdRing(buttons);
    final dots = MakdDots(count: items.length, current: _currentIndex, m: m);

    return MouseRegion(
      onEnter: (_) {
        _setPaused(true);
        setState(() => _makdHovered = true);
      },
      onHover: (_) => _setPaused(true),
      onExit: (_) {
        _setPaused(false);
        setState(() => _makdHovered = false);
      },
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _onMakdFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: item == null || item.isExternal
              ? null
              : () => _navigateToItemAndPlay(context, items),
          onHorizontalDragStart: PlatformDetection.useMobileUi
              ? (_) => _makdDragDx = 0
              : null,
          onHorizontalDragUpdate: PlatformDetection.useMobileUi
              ? (details) => _makdDragDx += details.delta.dx
              : null,
          // A fling or 50 px of travel turns the slide, as the original's
          // swipe does.
          onHorizontalDragEnd: PlatformDetection.useMobileUi
              ? (details) =>
                    _swipeSlides(details, items.length, travel: _makdDragDx)
              : null,
          child: SizedBox(
            height: widget.height,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ..._makdArt(items, m),
                if (item != null)
                  Positioned(
                    left: m.touchPortrait
                        ? (m.w - m.contentWidth) / 2
                        : m.gutter + _sidebarInset,
                    width: m.contentWidth,
                    bottom: widget.height - m.contentBottom,
                    child: AnimatedOpacity(
                      opacity: _isTrailerPlaying ? 0 : 1,
                      duration: const Duration(milliseconds: 250),
                      child: IgnorePointer(
                        ignoring: _isTrailerPlaying,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          layoutBuilder: (current, previous) => Stack(
                            alignment: m.touchPortrait
                                ? Alignment.bottomCenter
                                : Alignment.bottomLeft,
                            children: [...previous, ?current],
                          ),
                          child: MakdContent(
                            key: ValueKey('makd_content_${item.itemId}'),
                            item: item,
                            m: m,
                            ratings: widget.viewModel.ratingsFor(item.itemId),
                            enableAdditionalRatings: widget.prefs.get(
                              UserPreferences.mediaBarEnableAdditionalRatings,
                            ),
                            enabledRatings: widget.prefs.get(
                              UserPreferences.mediaBarEnabledRatings,
                            ),
                            use24Hour: widget.prefs.get(
                              UserPreferences.use24HourClock,
                            ),
                            isFavorite: _isMakdFavorite(item),
                            focused: ring,
                            onPressed: (button) =>
                                _pressMakdButton(context, items, item, button),
                          ),
                        ),
                      ),
                    ),
                  ),
                if (items.length > 1 && !_isTrailerPlaying)
                  m.touchPortrait
                      ? Positioned(
                          left: 0,
                          right: 0,
                          bottom: widget.height - m.dotsBottom,
                          child: Center(child: dots),
                        )
                      : Positioned(
                          right: 0.03 * m.w,
                          bottom: widget.height - m.dotsBottom,
                          child: dots,
                        ),
                if (items.length > 1 && !_isTrailerPlaying)
                  ..._makdArrows(items, m),
              ],
            ),
          ),
        ),
      ),
    );
  }

  MakdMetrics _makdMetrics(BuildContext context) => MakdMetrics(
    Size(MediaQuery.sizeOf(context).width, widget.height),
    rowPeek: widget.rowPeek,
    topInset: mobileChromeInsets(context, widget.prefs, widget.height).top,
  );

  /// MakD's art and wash. A trailer plays full screen, with the art, the wash
  /// and the text all stepped aside.
  List<Widget> _makdArt(
    List<MediaBarSlideItem> items,
    MakdMetrics m, {
    String? image,
    Alignment? alignment,
  }) => [
    AnimatedOpacity(
      opacity: _trailerVideoShown ? 0 : 1,
      duration: const Duration(milliseconds: 250),
      child: _BackdropLayer(
        items: items,
        currentIndex: _currentIndex,
        image: image,
        alignment: alignment ?? const Alignment(0, -0.6),
        crossfade: const Duration(milliseconds: 500),
        zoomDuration: const Duration(seconds: 12),
        decorate: (image) => MakdSlideIn(blur: !m.tv, child: image),
      ),
    ),
    ..._buildVideoOverlays(),
    AnimatedOpacity(
      opacity: _isTrailerPlaying ? 0 : 1,
      duration: const Duration(milliseconds: 250),
      child: MakdWash(
        flat: m.touchPortrait,
        color: _mediaBarOverlayColor(),
        opacity: _mediaBarOverlayOpacity(),
      ),
    ),
  ];

  List<Widget> _makdArrows(List<MediaBarSlideItem> items, MakdMetrics m) =>
      makdArrows(
        m,
        visible:
            !m.touchPortrait &&
            (PlatformDetection.isTV ? _makdFocused : _makdHovered),
        onPrevious: () =>
            _goToPage((_currentIndex - 1 + items.length) % items.length),
        onNext: () => _goToPage((_currentIndex + 1) % items.length),
      );

  bool _isMakdFavorite(MediaBarSlideItem item) =>
      _makdFavorites[item.itemId] ?? item.isFavorite;

  void _pressMakdButton(
    BuildContext context,
    List<MediaBarSlideItem> items,
    MediaBarSlideItem item,
    MakdButton button,
  ) {
    switch (button) {
      case MakdButton.info:
        _navigateToItem(context, items);
      case MakdButton.play:
        _navigateToItemAndPlay(context, items);
      case MakdButton.favorite:
        unawaited(_toggleMakdFavorite(item));
    }
  }

  Future<void> _toggleMakdFavorite(MediaBarSlideItem item) async {
    final next = !_isMakdFavorite(item);
    setState(() => _makdFavorites[item.itemId] = next);
    try {
      await GetIt.instance<ItemMutationRepository>().setFavorite(
        item.itemId,
        isFavorite: next,
      );
    } catch (_) {
      if (mounted) setState(() => _makdFavorites[item.itemId] = !next);
    }
  }

  /// [item]'s ratings by the media bar's rating settings, or null when it
  /// has none.
  RatingsRow? _slideRatings(MediaBarSlideItem item, {bool? showBadges}) =>
      RatingsRow.forMediaBar(
        item: item,
        ratings: widget.viewModel.ratingsFor(item.itemId),
        prefs: widget.prefs,
        showBadges: showBadges,
      );

  /// The button the remote is on, ringed only while keys drive focus.
  MakdButton? _makdRing(List<MakdButton> buttons) =>
      _makdFocused &&
          buttons.isNotEmpty &&
          FocusManager.instance.highlightMode == FocusHighlightMode.traditional
      ? buttons[_makdButton.clamp(0, buttons.length - 1)]
      : null;

  void _onMakdFocusChange(bool focused) {
    _handleFocusChange(focused);
    setState(() {
      _makdFocused = focused;
      if (focused) _makdButton = 0;
    });
  }

  /// Left and Right walk Info, Play and Favorite, and step the slide past
  /// either end with the same button kept, as the original's keys do. A
  /// docked left nav takes Left from Info on any slide, so it's never more
  /// than three presses away.
  KeyEventResult _handleMakdKey(
    KeyEvent event,
    List<MediaBarSlideItem> items,
  ) {
    final key = event.logicalKey;
    final item = items.elementAtOrNull(_currentIndex);
    final buttons = item == null ? const <MakdButton>[] : _treeButtons(item);
    final index = buttons.isEmpty
        ? 0
        : _makdButton.clamp(0, buttons.length - 1);

    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      if (event is KeyDownEvent) {
        _keyDownTime = DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) {
        final downTime = _keyDownTime;
        _keyDownTime = null;
        if (downTime == null) return KeyEventResult.handled;
        if (item != null) {
          _pressMakdButton(context, items, item, buttons[index]);
        }
      }
      return KeyEventResult.handled;
    }

    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      // Over a full screen trailer the first press ends it and brings the bar
      // back, and it stays off for this slide.
      if (_isTrailerPlaying) {
        _dismissedTrailerItemId = _activeTrailerItemId;
        _cancelTrailerPreview(retainYouTubePlayer: true);
        return KeyEventResult.handled;
      }
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final forward = (key == LogicalKeyboardKey.arrowRight) != isRtl;
      if (forward) {
        if (index < buttons.length - 1) {
          setState(() => _makdButton = index + 1);
        } else {
          _goToPage((_currentIndex + 1) % items.length);
        }
      } else if (index > 0) {
        setState(() => _makdButton = index - 1);
      } else if (key == LogicalKeyboardKey.arrowLeft &&
          widget.onNavigateLeft != null) {
        widget.onNavigateLeft!();
      } else {
        _goToPage((_currentIndex - 1 + items.length) % items.length);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown && widget.onNavigateDown != null) {
      unawaited(widget.onNavigateDown!());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  Widget _buildBookshelfSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);
    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final chrome = mobileChromeInsets(context, widget.prefs, widget.height);

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onHover: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              BookshelfLayout(
                items: items,
                activeIndex: clampedIndex,
                onSelect: _selectSlide,
                onInfo: () => _navigateToItem(context, items),
                topInset: chrome.top,
                bottomInset: chrome.bottom,
              ),
              if (_bookshelfLoadingOverlay)
                const Positioned.fill(child: _TheaterLoadingOverlay()),
            ],
          ),
        ),
      ),
    );
  }

  void _playFromBookshelf(BuildContext context, List<MediaBarSlideItem> items) {
    if (items.elementAtOrNull(_currentIndex)?.isExternal ?? false) {
      _navigateToItem(context, items);
      return;
    }
    if (mounted) {
      setState(() => _bookshelfLoadingOverlay = true);
    }
    _navigateToItemAndPlay(context, items);
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted && _bookshelfLoadingOverlay) {
        setState(() => _bookshelfLoadingOverlay = false);
      }
    });
  }

  Widget _buildGallerySlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);
    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final activeItem = items[clampedIndex];
    final useCoverflow =
        PlatformDetection.useMobileUi &&
        MediaQuery.of(context).orientation == Orientation.portrait;
    if (!useCoverflow &&
        widget.viewModel.galleryDetailFor(activeItem.itemId) == null) {
      unawaited(widget.viewModel.ensureGalleryDetail(activeItem.itemId));
    }
    unawaited(widget.viewModel.ensureRatings(activeItem.itemId));

    final activeRatings = _slideRatings(activeItem, showBadges: false);

    final trailerOverlays = _buildVideoOverlays();
    final activeTrailer = trailerOverlays.isEmpty
        ? null
        : Stack(fit: StackFit.expand, children: trailerOverlays);

    final chrome = mobileChromeInsets(context, widget.prefs, widget.height);
    final Widget gallery = useCoverflow
        ? GalleryCoverflow(
            items: items,
            activeIndex: clampedIndex,
            onSelect: _selectSlide,
            onInfo: () => _navigateToItem(context, items),
            onPlay: () => _playFromGallery(context, items),
            activeRatings: activeRatings,
            activeTrailer: activeTrailer,
            trailerActive: _trailerVideoShown,
            // Narrow web reaches the coverflow through useMobileUi too, so
            // keep the band on native mobile.
            fullWidthTrailer: PlatformDetection.isMobile,
            topInset: chrome.top,
          )
        : GalleryLayout(
            items: items,
            activeIndex: clampedIndex,
            onSelect: _selectSlide,
            onInfo: () => _navigateToItem(context, items),
            detailFor: widget.viewModel.galleryDetailFor,
            activeRatings: activeRatings,
            activeTrailer: activeTrailer,
            trailerActive: _trailerVideoShown,
            leftInset: _sidebarInset,
            topInset: chrome.top,
            bottomInset: chrome.bottom,
          );

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onHover: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: _handleFocusChange,
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              gallery,
              if (_galleryLoadingOverlay)
                const Positioned.fill(child: _TheaterLoadingOverlay()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAyaSlideshow(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final clampedIndex = _currentIndex.clamp(0, items.length - 1);

    if (clampedIndex != _currentIndex) {
      _currentIndex = clampedIndex;
    }

    final trailerOverlays = _buildVideoOverlays();

    return MouseRegion(
      onEnter: (_) => _setPaused(true),
      onHover: (_) => _setPaused(true),
      onExit: (_) => _setPaused(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.focusNode == null && PlatformDetection.useLeanbackUi,
        skipTraversal: true,
        onFocusChange: (focused) {
          _handleFocusChange(focused);

          if (!focused) {
            return;
          }

          final backdropUrl = items[clampedIndex].artUrl(
            image: mediaBarArtImage(widget.prefs),
          );

          if (backdropUrl == null || backdropUrl.isEmpty) {
            return;
          }

          _backgroundService.setBackgroundUrl(
            backdropUrl,
            context: BlurContext.browsing,
          );
        },
        onKeyEvent: (node, event) => _handleKeyEvent(event, items),
        child: GestureDetector(
          onTap: () => _navigateToItem(context, items),
          onLongPress: () => _navigateToItemAndPlay(context, items),
          onHorizontalDragEnd: PlatformDetection.useMobileUi
              ? (details) => _swipeSlides(details, items.length)
              : null,
          child: AyaMediaBar(
            items: items,
            activeIndex: clampedIndex,
            height: widget.height,
            padding: AyaMediaBar.insets(context, widget.prefs, widget.height),
            focusExpansionEnabled: widget.prefs.get(
              UserPreferences.cardFocusExpansion,
            ),
            navArrows: items.length > 1 && PlatformDetection.useDesktopUi
                ? _buildNavArrows(context, items.length)
                : const <Widget>[],
            trailerOverlay: trailerOverlays.isEmpty
                ? null
                : Stack(fit: StackFit.expand, children: trailerOverlays),
            onAmbientArtworkChanged: (artworkUrl) {
              if (artworkUrl == null || artworkUrl.isEmpty) {
                return;
              }

              _backgroundService.setBackgroundUrl(
                artworkUrl,
                context: BlurContext.browsing,
              );
            },
          ),
        ),
      ),
    );
  }

  void _selectSlide(int index) {
    if (index < 0 || index >= widget.viewModel.items.length) return;
    _goToPage(index);
  }

  void _playFromGallery(BuildContext context, List<MediaBarSlideItem> items) {
    if (items.elementAtOrNull(_currentIndex)?.isExternal ?? false) {
      _navigateToItem(context, items);
      return;
    }
    if (mounted) {
      setState(() => _galleryLoadingOverlay = true);
    }
    _navigateToItemAndPlay(context, items);
    Future<void>.delayed(const Duration(milliseconds: 1400), () {
      if (mounted && _galleryLoadingOverlay) {
        setState(() => _galleryLoadingOverlay = false);
      }
    });
  }

  void _prefetchGalleryWindow(List<MediaBarSlideItem> items, int centerIndex) {
    if (!mounted || items.isEmpty) return;
    final pageSize = GalleryLayout.pageSize;
    final start = (centerIndex ~/ pageSize) * pageSize;
    final end = (start + pageSize * 2).clamp(0, items.length);
    for (var i = start; i < end; i++) {
      final url = items[i].backdropUrl;
      if (url == null) continue;
      precacheImage(
        ResizeImage(
          offlineAwareImageProvider(url),
          width: GalleryLayout.kBackdropDecodeWidth,
        ),
        context,
      );
    }
  }

  KeyEventResult _handleKeyEvent(
    KeyEvent event,
    List<MediaBarSlideItem> items,
  ) {
    if (_isMakdMode()) return _handleMakdKey(event, items);
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.select || key == LogicalKeyboardKey.enter) {
      if (event is KeyDownEvent) {
        _keyDownTime = DateTime.now();
        return KeyEventResult.handled;
      }
      if (event is KeyUpEvent) {
        final downTime = _keyDownTime;
        _keyDownTime = null;
        // A press that started elsewhere, like a menu that just handed focus
        // here, isn't ours to finish.
        if (downTime == null) return KeyEventResult.handled;
        if (DateTime.now().difference(downTime) >= _keyLongPressThreshold) {
          if (_isBookshelfMode()) {
            _playFromBookshelf(context, items);
          } else if (_isGalleryMode()) {
            _playFromGallery(context, items);
          } else {
            _navigateToItemAndPlay(context, items);
          }
        } else {
          _navigateToItem(context, items);
        }
      }
      return KeyEventResult.handled;
    }

    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.arrowRight) {
      final isRtl = Directionality.of(context) == TextDirection.rtl;
      final isPhysicalLeftKey = key == LogicalKeyboardKey.arrowLeft;
      final advances = isPhysicalLeftKey == isRtl;
      final beforeIndex = _currentIndex;
      if (advances) {
        if (_isBookshelfMode()) {
          if (_currentIndex < items.length - 1) {
            _goToPage(_currentIndex + 1);
          }
        } else {
          _goToPage((_currentIndex + 1) % items.length);
        }
      } else if (_currentIndex > 0) {
        _goToPage(_currentIndex - 1);
      }
      if (_currentIndex == beforeIndex &&
          isPhysicalLeftKey &&
          widget.onNavigateLeft != null) {
        widget.onNavigateLeft!();
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown && widget.onNavigateDown != null) {
      unawaited(widget.onNavigateDown!());
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onNavigateUp?.call();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _navigateToItem(BuildContext context, List<MediaBarSlideItem> items) {
    final item = items.elementAtOrNull(_currentIndex);
    if (item != null) {
      _cancelTrailerPreview();
      context.push(MediaBar.destinationFor(item));
    }
  }

  List<Widget> _buildVideoOverlays() {
    return [
      if (_trailerController != null ||
          (_trailerUsingAppleTv && _appleTvTrailerPlayer?.textureId != null))
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _trailerVideoOpacity,
              duration: const Duration(milliseconds: 800),
              child: _trailerUsingAppleTv
                  ? FittedBox(
                      fit: BoxFit.cover,
                      clipBehavior: Clip.hardEdge,
                      child: SizedBox(
                        width: 1920,
                        height: 1080,
                        child: Texture(
                          textureId: _appleTvTrailerPlayer!.textureId!,
                        ),
                      ),
                    )
                  : Video(
                      controller: _trailerController!,
                      wakelock: false,
                      controls: NoVideoControls,
                      fit: BoxFit.cover,
                      pauseUponEnteringBackgroundMode: false,
                      fill: Colors.transparent,
                    ),
            ),
          ),
        ),
      if (_activeYouTubeVideoId != null || _retainedYouTubeVideoId != null)
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              // The retained (dormant) WebView must stay hidden even while a
              // local trailer reveals underneath at shared opacity.
              opacity: _activeYouTubeVideoId != null
                  ? _trailerVideoOpacity
                  : 0.0,
              duration: const Duration(milliseconds: 800),
              child: ClipRect(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const overscan = 1.03;
                    final w = constraints.maxWidth * overscan;
                    final h = constraints.maxHeight * overscan;
                    return OverflowBox(
                      minWidth: w,
                      minHeight: h,
                      maxWidth: w,
                      maxHeight: h,
                      child: WebYouTubeTrailer(
                        // Web swaps videos only via widget recreation; native
                        // keeps one WebView and swaps via loadVideoById.
                        key: PlatformDetection.isWeb
                            ? ValueKey(_activeYouTubeVideoId)
                            : const ValueKey('media-bar-embedded-yt'),
                        videoId:
                            (_activeYouTubeVideoId ?? _retainedYouTubeVideoId)!,
                        suspended: _activeYouTubeVideoId == null,
                        muted: !widget.prefs.get(
                          UserPreferences.mediaBarTrailerAudio,
                        ),
                        showControls: false,
                        showCaptions: widget.prefs.get(
                          UserPreferences.mediaBarTrailerCaptions,
                        ),
                        ignorePointer: true,
                        // Loop only when this is the sole slide. Otherwise an
                        // ended trailer should advance rather than replay.
                        loop: widget.viewModel.items.length <= 1,
                        onPlaybackStarted: _onYouTubePlaybackStarted,
                        onCompleted: () => _onTrailerCompleted(true),
                        onAutoplayFailed: _handleYouTubeAutoplayFailed,
                        onEmbeddedUnavailable:
                            _handleEmbeddedYouTubeUnavailable,
                        autoplayTimeout: const Duration(seconds: 7),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      if (_activeWebTrailerUrl != null)
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _trailerVideoOpacity,
              duration: const Duration(milliseconds: 800),
              child: ClipRect(
                child: WebLocalTrailer(
                  key: ValueKey(_activeWebTrailerUrl),
                  url: _activeWebTrailerUrl!,
                  muted: !widget.prefs.get(
                    UserPreferences.mediaBarTrailerAudio,
                  ),
                  ignorePointer: true,
                  onCompleted: () => _onTrailerCompleted(true),
                  onError: () {
                    _markTrailerFailed(_activeTrailerItemId);
                    _cancelTrailerPreview();
                  },
                ),
              ),
            ),
          ),
        ),
    ];
  }

  void _navigateToItemAndPlay(
    BuildContext context,
    List<MediaBarSlideItem> items,
  ) {
    final item = items.elementAtOrNull(_currentIndex);
    if (item != null) {
      _cancelTrailerPreview();
      context.push(MediaBar.destinationFor(item, autoPlay: true));
    }
  }

  Widget _buildLogoFallback(
    String title, {
    Alignment alignment = Alignment.centerLeft,
  }) => Align(
    alignment: alignment,
    child: MediaBarTitle(title: title, shadows: _textShadows),
  );

  Widget _buildLogoWithShadow(
    String? url,
    String title, {
    Alignment alignment = Alignment.centerLeft,
  }) {
    if (url == null) return _buildLogoFallback(title, alignment: alignment);
    Widget image() => OfflineAwareImage(
      imageUrl: url,
      fit: BoxFit.contain,
      alignment: alignment,
      fadeInDuration: Duration.zero,
      priority: ImageFetchPriority.high,
      errorWidget: (_, _, _) =>
          _buildLogoFallback(title, alignment: alignment),
    );
    if (_cinemaTree) return image();
    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 2,
          bottom: -2,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                AppColorScheme.scrim.withValues(alpha: 0.4),
                BlendMode.srcATop,
              ),
              child: image(),
            ),
          ),
        ),
        image(),
      ],
    );
  }
}

class _BackdropLayer extends StatelessWidget {
  final List<MediaBarSlideItem> items;
  final int currentIndex;

  /// When set, the backdrop slowly zooms (Ken Burns) over this duration
  final Duration? zoomDuration;
  final Alignment alignment;
  final Duration crossfade;
  final bool cinema;
  final bool cinemaPaused;
  final bool cinemaMotion;
  final int? decodeWidth;

  /// Wraps each slide's image, for an entrance of its own.
  final Widget Function(Widget image)? decorate;

  /// Shows each title's thumb or banner in place of its backdrop.
  final String? image;

  const _BackdropLayer({
    required this.items,
    required this.currentIndex,
    this.zoomDuration,
    this.alignment = Alignment.center,
    this.image,
    this.crossfade = const Duration(milliseconds: 600),
    this.cinema = false,
    this.cinemaPaused = false,
    this.cinemaMotion = false,
    this.decodeWidth,
    this.decorate,
  });

  @override
  Widget build(BuildContext context) {
    final url = (currentIndex >= 0 && currentIndex < items.length)
        ? items[currentIndex].artUrl(image: image)
        : null;
    return RepaintBoundary(
      child: FullscreenBackdropSwitcher(
        imageUrl: url,
        duration: crossfade,
        discardClearedImage: cinema,
        imageBuilder: (imageUrl) {
          Widget art([Animation<double>? zoom]) => OfflineAwareImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            alignment: alignment,
            memCacheWidth: decodeWidth ?? MediaBar.backdropDecodeWidth(context),
            priority: ImageFetchPriority.high,
            zoom: zoom,
            errorWidget: (_, _, _) =>
                ColoredBox(color: AppColorScheme.background),
          );
          final zoom = zoomDuration;
          final image = cinemaMotion
              ? CinemaHeroMotion(paused: cinemaPaused, builder: art)
              : zoom == null
              ? art()
              : _KenBurnsImage(duration: zoom, builder: art);
          return decorate?.call(image) ?? image;
        },
      ),
    );
  }
}

class _KenBurnsImage extends StatefulWidget {
  final Widget Function(Animation<double> zoom) builder;
  final Duration duration;

  const _KenBurnsImage({required this.builder, required this.duration});

  @override
  State<_KenBurnsImage> createState() => _KenBurnsImageState();
}

class _KenBurnsImageState extends State<_KenBurnsImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..forward();
    _scale = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(child: widget.builder(_scale));
  }
}

/// Where the Moonfin bar puts its pieces. The bar and its look both read it.
class _MoonfinGeometry {
  factory _MoonfinGeometry(
    BuildContext context,
    UserPreferences prefs,
    double height,
    double rowPeek,
  ) {
    final isMobile = PlatformDetection.useMobileUi;
    final navbar = prefs.get(UserPreferences.navbarPosition);
    final hasLeftSidebar = !isMobile && navbar == NavbarPosition.left;
    final chrome = mobileChromeInsets(context, prefs, height);
    // Tabline's tabs start at the left edge and Atlas is a solid bar, so the
    // logo moves below them instead of sharing the bar's row.
    final logoBelowBar =
        !isMobile &&
        navbar == NavbarPosition.top &&
        prefs.get(UserPreferences.topNavbarStyle) != TopNavbarStyle.classic;
    return _MoonfinGeometry._(
      chrome: chrome,
      toolbarInset: isMobile && navbar == NavbarPosition.top ? chrome.top : 0,
      logoLeftInset: 40.0 + (hasLeftSidebar ? 88.0 : 0.0),
      logoTop:
          MediaQuery.of(context).padding.top +
          (logoBelowBar ? TopToolbar.heightFor(context) + 6 : 56),
      // A peeking row lifts the info card level with the arrows, so it keeps
      // clear of them the way it does beside the sidebar.
      infoHorizontalInset: hasLeftSidebar || rowPeek > 0
          ? 72.0
          : (PlatformDetection.isTV ? 25.0 : 24.0),
    );
  }

  const _MoonfinGeometry._({
    required this.chrome,
    required this.toolbarInset,
    required this.logoLeftInset,
    required this.logoTop,
    required this.infoHorizontalInset,
  });

  final EdgeInsets chrome;
  final double toolbarInset;
  final double logoLeftInset;
  final double logoTop;
  final double infoHorizontalInset;
}

class _SlideInfo extends StatelessWidget {
  final MediaBarSlideItem item;
  final RatingsRow? ratings;
  final bool compact;
  final Color overlayColor;
  final double overlayOpacity;
  final double leftInset;
  final double rightInset;

  /// The new release label, on its own first line of the card.
  final bool showRelease;

  const _SlideInfo({
    required this.item,
    this.showRelease = false,
    required this.ratings,
    this.compact = false,
    required this.overlayColor,
    required this.overlayOpacity,
    this.leftInset = 1.0,
    this.rightInset = 8.0,
  });

  @override
  Widget build(BuildContext context) => _SlideInfoCard(
    compact: compact,
    overlayColor: overlayColor,
    overlayOpacity: overlayOpacity,
    leftInset: leftInset,
    rightInset: rightInset,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showRelease && !compact)
          if (item.newRelease case final release?) ...[
            MediaBarNewReleaseLine(release: release, showMessage: false),
            const SizedBox(height: 6),
          ],
        _MetadataRow(item: item),
        if (!compact && ratings != null) ...[
          const SizedBox(height: 6),
          ratings!,
        ],
        if (!compact) ...[
          const SizedBox(height: 8),
          _SlideOverview(item: item),
        ],
      ],
    ),
  );
}

/// Moonfin's plot, a set height so the card holds still between slides.
class _SlideOverview extends StatelessWidget {
  const _SlideOverview({required this.item});

  final MediaBarSlideItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = PlatformDetection.useMobileUi;
    final style = isMobile
        ? theme.textTheme.bodySmall
        : theme.textTheme.bodyMedium;
    final lines = isMobile ? 2 : 3;
    return SizedBox(
      height: (style?.fontSize ?? 14) * 1.4 * lines,
      child: BidiText(
        cleanOverview(item.overview),
        style: style?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: 0.9),
          shadows: _textShadows,
        ),
        maxLines: lines,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

/// Moonfin's info card around [child].
class _SlideInfoCard extends StatelessWidget {
  const _SlideInfoCard({
    required this.child,
    required this.compact,
    required this.overlayColor,
    required this.overlayOpacity,
    required this.leftInset,
    required this.rightInset,
  });

  final Widget child;
  final bool compact;
  final Color overlayColor;
  final double overlayOpacity;
  final double leftInset;
  final double rightInset;

  @override
  Widget build(BuildContext context) {
    final isMobile = PlatformDetection.useMobileUi;
    final cardAlpha = (kIsWeb ? 1.0 : 0.75) * overlayOpacity;
    final glass = AppColorScheme.isGlass;

    final infoCard = Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 6 : 12),
      decoration: (compact || glass)
          ? null
          : BoxDecoration(
              color: overlayColor.withValues(alpha: cardAlpha.clamp(0.0, 1.0)),
              borderRadius: AppRadius.circular(16),
              border: Border.fromBorderSide(
                ThemeRegistry.active.borders.cardBorder,
              ),
            ),
      child: child,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: leftInset,
        right: rightInset,
        bottom: isMobile ? 24 : 36,
      ),
      child: compact
          ? infoCard
          : glass
          ? GlassSurface(
              cornerRadius: 16,
              fallbackColor: Colors.transparent,
              child: infoCard,
            )
          : ClipRRect(
              borderRadius: AppRadius.circular(16),
              child: GlassSettings.blursBackdrop
                  ? BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: GlassSettings.capSigma(20),
                        sigmaY: GlassSettings.capSigma(20),
                      ),
                      child: infoCard,
                    )
                  : infoCard,
            ),
    );
  }
}

class _MetadataRow extends StatelessWidget {
  final MediaBarSlideItem item;

  final bool cinema;

  const _MetadataRow({required this.item, this.cinema = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final parts = <Widget>[];

    if (item.year != null) {
      parts.add(_infoText(theme, item.year.toString()));
    }

    if (item.officialRating != null) {
      parts.add(_ratingBadge(theme, item.officialRating!));
    }

    if (item.itemType != 'Series' && item.runtime != null) {
      final h = item.runtime!.inHours;
      final m = item.runtime!.inMinutes.remainder(60);
      parts.add(_infoText(theme, h > 0 ? '${h}h ${m}m' : '${m}m'));
    }

    if (item.genres.isNotEmpty) {
      parts.add(_infoText(theme, item.genres.join(' \u2022 ')));
    }

    if (parts.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      separated.add(parts[i]);
      if (i < parts.length - 1) {
        separated.add(
          Text(
            ' \u2022 ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColorScheme.onSurface.withValues(alpha: 0.5),
              shadows: _textShadows,
            ),
          ),
        );
      }
    }

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 2,
      runSpacing: 4,
      children: separated,
    );
  }

  Widget _infoText(ThemeData theme, String value) {
    return BidiText(
      value,
      style: theme.textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface.withValues(alpha: cinema ? 0.65 : 0.9),
        fontWeight: cinema ? FontWeight.w400 : FontWeight.w600,
        height: cinema ? 1.35 : null,
        shadows: _textShadows,
      ),
    );
  }

  Widget _ratingBadge(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: ThemeRegistry.active.borders.chipBorder.color,
          ),
        ),
        borderRadius: AppRadius.circular(3),
      ),
      child: BidiText(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface.withValues(alpha: cinema ? 0.65 : 0.9),
          shadows: _textShadows,
        ),
      ),
    );
  }
}

class _IndicatorDots extends StatelessWidget {
  final int count;
  final int current;
  final Color overlayColor;
  final double overlayOpacity;

  const _IndicatorDots({
    required this.count,
    required this.current,
    required this.overlayColor,
    required this.overlayOpacity,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: overlayColor.withValues(alpha: overlayOpacity * 0.6),
          borderRadius: AppRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(count, (i) {
            final isActive = i == current;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 10 : 8,
              height: isActive ? 10 : 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isActive
                    ? AppColorScheme.onSurface
                    : AppColorScheme.onSurface.withValues(alpha: 0.5),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Theater-style loading treatment shown when Play is pressed in the Bookshelf
/// MediaBar style.
class _TheaterLoadingOverlay extends StatelessWidget {
  const _TheaterLoadingOverlay();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ColoredBox(
      color: AppColorScheme.scrim.withValues(alpha: 0.86),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(
                  AppColorScheme.accent,
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              AppLocalizations.of(context).watchPartyStatusBuffering
                  .toUpperCase(),
              style: theme.textTheme.titleLarge?.copyWith(
                color: AppColorScheme.onSurface,
                fontWeight: FontWeight.w900,
                letterSpacing: 4.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
