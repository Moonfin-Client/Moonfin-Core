import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/models/trickplay_info.dart';
import '../../data/models/trickplay_preview_layout.dart';
import '../../data/utils/server_trickplay.dart';
import '../../data/utils/trickplay_headers.dart';
import '../../data/models/media_segment.dart';
import '../../data/services/media_segment_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../../playback/hdr_composition.dart';
import '../../playback/apple_player_ui.dart';
import '../../playback/media_kit_player_backend.dart';
import '../../playback/native_apple_player_backend.dart';
import '../../playback/prismatic_backend.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/auto_hdr_switcher.dart';
import '../../util/episode_labels.dart';
import '../../util/platform_detection.dart';
import '../../util/playback_time_label.dart';
import '../../syncplay/syncplay_manager.dart';
import '../navigation/app_router.dart';
import '../navigation/destinations.dart';
import '../screens/playback/hdr_overlay_capture.dart';
import 'adaptive/sf_symbol.dart';
import '../screensaver/screensaver_controller.dart';
import 'aether_video_view.dart';
import 'player_volume_control.dart';
import 'playback/native_player_picture.dart';
import 'playback/seek_icons.dart';
import 'playback/track_picker.dart';
import 'playback/trickplay.dart';
import 'playback/trickplay_tile_image.dart';
import 'syncplay/syncplay_player_button.dart';

/// Whether the video player has been shrunk into the bar along the bottom of
/// the app. Playback keeps running in [PlaybackManager] the whole time; this
/// tracks that the viewer left the full player without stopping it, and holds
/// what the player screen hands over while it is gone: the native HDR session
/// on Windows, the display's HDR mode, and the autoplay setting.
class VideoMiniPlayerController {
  VideoMiniPlayerController._() {
    if (!isSupported) return;
    PlayerRouteObserver.instance.isPlayerActive.addListener(_onPlayerRoute);
    GetIt.instance<PlaybackManager>().sessionEndedStream.listen((_) => clear());
    appRouter.routerDelegate.addListener(_onLocationChanged);
  }

  static final instance = VideoMiniPlayerController._();

  /// Desktop in its desktop layout only. macOS draws AetherEngine into
  /// whichever view attached last, and Windows shows mpv's texture or moves
  /// its native HDR window into the thumbnail. Phones and tablets have system
  /// PiP instead, and the bar isn't part of the TV layout's remote focus.
  static bool get isSupported =>
      PlatformDetection.isDesktop && PlatformDetection.useDesktopUi;

  /// App lifetime, so the display's HDR mode survives the player screen going
  /// away while the video keeps playing here. The player screen borrows it.
  final autoHdrSwitcher = AutoHdrSwitcher();

  /// The thumbnail's rect in logical pixels while the native HDR window shows
  /// through it. Everything Flutter paints under this rect has to stay
  /// transparent, or it covers the video sitting behind the window.
  final ValueNotifier<Rect?> hdrHole = ValueNotifier<Rect?>(null);

  bool _minimized = false;

  /// Between a minimize and either the player taking over again or the bar
  /// ending. While true this controller owns what the screen handed over.
  bool _holdsSession = false;

  bool get isMinimized => _minimized;

  /// Whether the bar shows: minimized, with no player route on screen.
  final ValueNotifier<bool> visible = ValueNotifier<bool>(false);

  /// mpv's backend, on Windows and Linux. macOS plays through AetherEngine.
  MediaKitPlayerBackend? get mediaKitBackend =>
      GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;

  /// The native Mac player's backend, which waits off screen while the video
  /// is down here.
  NativeApplePlayerBackend? get nativeAppleBackend =>
      GetIt.instance.isRegistered<NativeApplePlayerBackend>()
      ? GetIt.instance<NativeApplePlayerBackend>()
      : null;

  /// The backend whose native HDR window this controller may present, on
  /// Windows only.
  MediaKitPlayerBackend? get hdrBackend =>
      PlatformDetection.supportsNativeHdrWindow &&
          GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;

  /// Called by the player screen as it goes. [screen] is its HDR presenter
  /// identity: when the video sits behind a transparent Flutter window the
  /// session moves here instead of being torn down, so the HDR picture, and
  /// the display mode with it, carry on into the thumbnail.
  void minimize({Object? screen}) {
    _minimized = true;
    _holdsSession = true;
    holdApplePlayerChoice();
    final backend = hdrBackend;
    if (screen != null &&
        backend != null &&
        HdrComposition.videoBehindFlutter &&
        !backend.hdrOutput.hasFailed) {
      backend.transferNativeHdrPresenter(from: screen, to: this);
    }
    _sync();
  }

  void playerScreenOpened(Object screen) {
    _minimized = false;
    if (_holdsSession) {
      _holdsSession = false;
      hdrHole.value = null;
      hdrBackend?.transferNativeHdrPresenter(from: this, to: screen);
    }
    _sync();
  }

  void clear() {
    _minimized = false;
    _sync();
  }

  // A player that plays through the manager, the restored video or something
  // new started from a detail page, owns playback from then on. A trailer,
  // photo, book or game brings its own player, so the video pauses under it
  // and the bar comes back when it closes. In a SyncPlay group it keeps
  // playing, since a pause would pause everyone.
  void _onPlayerRoute() {
    final route = PlayerRouteObserver.instance.activePlayerRoute;
    if (_minimized && route != null) {
      final manager = GetIt.instance<PlaybackManager>();
      if (Destinations.playsThroughPlaybackManager(route)) {
        _minimized = false;
      } else if (manager.state.isPlaying && !manager.hasTransportInterceptor) {
        unawaited(manager.pause());
      }
    }
    _sync();
  }

  // Signing out or switching user lands on a route where the bar isn't shown,
  // so the old session's video would keep playing with nothing to stop it.
  void _onLocationChanged() {
    if (!_minimized) return;
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    if (!Destinations.isSignedOutRoute(path)) return;
    final manager = GetIt.instance<PlaybackManager>();
    clear();
    unawaited(manager.stop(userInitiated: !manager.hasTransportInterceptor));
  }

  // The route observer fires while the navigator builds, and a listener
  // outside the navigator marked dirty then is never rebuilt, which left the
  // bar up under a reopened player. Settle the value after the frame instead.
  void _sync() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      visible.value =
          _minimized && !PlayerRouteObserver.instance.isPlayerActive.value;
      // Nobody took the session back (the video stopped, or another kind of
      // player opened), so hand back what the player screen would have.
      if (!_minimized && _holdsSession) _end();
    });
    SchedulerBinding.instance.ensureVisualUpdate();
  }

  void _end() {
    _holdsSession = false;
    dropApplePlayerChoice();
    if (nativeAppleBackend case final backend? when backend.isPlayerSuspended) {
      unawaited(backend.dismissPlayer());
    }
    hdrHole.value = null;
    final backend = hdrBackend;
    if (backend != null) unawaited(backend.releaseNativeHdrPresenter(this));
    unawaited(autoHdrSwitcher.restore());
    GetIt.instance<PlaybackManager>().autoAdvanceEnabled = true;
    TrackPicker.resetDelays();
  }
}

class VideoMiniPlayer extends StatelessWidget {
  const VideoMiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    if (!VideoMiniPlayerController.isSupported) return const SizedBox.shrink();
    return ValueListenableBuilder<bool>(
      valueListenable: VideoMiniPlayerController.instance.visible,
      builder: (context, visible, _) =>
          visible ? const _VideoMiniPlayerBar() : const SizedBox.shrink(),
    );
  }
}

class _VideoMiniPlayerBar extends StatefulWidget {
  const _VideoMiniPlayerBar();

  @override
  State<_VideoMiniPlayerBar> createState() => _VideoMiniPlayerBarState();
}

class _VideoMiniPlayerBarState extends State<_VideoMiniPlayerBar> {
  final _manager = GetIt.instance<PlaybackManager>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _subs = <StreamSubscription>[];
  final _barKey = GlobalKey();

  /// While a picker's dialog opened from here is on screen. Its barrier covers
  /// the navigator, not this bar, so the bar stops taking clicks itself
  /// instead of stacking a second dialog on every press.
  bool _pickerOpen = false;

  /// Between a press and the picker's first dialog, while its tracks load.
  bool _pickerLoading = false;

  final _screensaver = GetIt.instance<ScreensaverController>();

  static const _trickplayFrameWidth = 320;
  TrickplayInfo? _trickplay;
  String? _trickplayItemId;
  String? _trickplaySourceId;
  int _trickplayGeneration = 0;

  /// The player's own volume, 0-100, which desktop drives instead of the OS.
  double _volume = 100;
  double _volumeBeforeMute = 100;
  Timer? _persistVolumeTimer;

  MediaSegmentService? _segments;
  MediaSegment? _askSegment;
  Duration? _askSkipTo;

  String? _lastPagePath;
  DateTime _lastPageAt = DateTime.fromMillisecondsSinceEpoch(0);

  PlayerState get _state => _manager.state;
  QueueService get _queue => _manager.queueService;

  bool get _inSyncPlay => _manager.hasTransportInterceptor;

  @override
  void initState() {
    super.initState();
    _screensaver.setPlaybackActive(_state.isPlaying);
    _volume = _prefs
        .get(UserPreferences.playerVolume)
        .clamp(0.0, maxPlayerVolume)
        .toDouble();
    _subs.addAll([
      _state.playingStream.listen((playing) {
        _screensaver.setPlaybackActive(playing);
        _rebuild();
      }),
      _queue.queueChangedStream.listen((_) {
        _rebuild();
        unawaited(_loadTrickplay());
        unawaited(_loadSegments());
      }),
      _state.positionStream.listen(_checkSegments),
      // A new backend starts at its own default, so it gets the level back.
      _manager.backendChangedStream.listen(
        (backend) => unawaited(backend.setVolume(_volume)),
      ),
      // A session remote sets the level without coming through here.
      _manager.volumeStream.listen((level) {
        if ((level - _volume).abs() < 0.5) return;
        setState(() => _volume = level);
        _persistVolume();
      }),
    ]);
    unawaited(_loadTrickplay());
    unawaited(_loadSegments());
  }

  void _setVolume(double fraction) {
    final level = (fraction * 100).clamp(0.0, maxPlayerVolume).toDouble();
    setState(() => _volume = level);
    unawaited(_manager.backend?.setVolume(level));
    _manager.reportVolumeState(volume: level, isMuted: level <= 0);
    _persistVolume();
  }

  void _toggleMute() {
    if (_volume > 0) {
      _volumeBeforeMute = _volume;
      _setVolume(0);
    } else {
      _setVolume((_volumeBeforeMute > 0 ? _volumeBeforeMute : 100) / 100);
    }
  }

  void _persistVolume() {
    _persistVolumeTimer?.cancel();
    _persistVolumeTimer = Timer(const Duration(milliseconds: 400), () {
      unawaited(_prefs.set(UserPreferences.playerVolume, _volume));
    });
  }

  /// Intro and credits skipping keeps working while minimized: the same
  /// service the full player uses, with the "ask" case as a button in the bar
  /// instead of the overlay.
  Future<void> _loadSegments() async {
    final item = _queue.currentItem;
    _segments?.clear();
    if (_askSegment != null) setState(() => _askSegment = null);
    if (item is! AggregatedItem) return;
    final client = _clientFor(item);
    final service = MediaSegmentService(
      client,
      client.features,
      _prefs,
    );
    _segments = service;
    await service.loadSegments(item.id);
  }

  void _checkSegments(Duration position) {
    final service = _segments;
    if (service == null || !mounted) return;
    final result = service.checkPosition(position);
    var skipTo = result.skipTo;
    if (skipTo != null &&
        (PlatformDetection.isApple || PlatformDetection.isAppleTV)) {
      skipTo = skipLandingBeforeEnd(skipTo, _state.duration);
    }
    if (result.shouldSkip && skipTo != null) {
      unawaited(_manager.seekTo(skipTo));
      if (_askSegment != null) setState(() => _askSegment = null);
      return;
    }
    if (result.shouldAsk && result.segment != null) {
      if (_askSegment?.id != result.segment!.id) {
        setState(() {
          _askSegment = result.segment;
          _askSkipTo = skipTo;
        });
      }
    } else if (result.isNone && _askSegment != null) {
      setState(() => _askSegment = null);
    }
  }

  /// What the right side needs besides the volume slider: its icon buttons,
  /// plus room for the skip label when it shows.
  double _rightSideWidth(double scale) {
    var buttons = 3; // audio, volume or mute, and open player
    if (_streamCount('Subtitle') > 0 || _canDownloadSubtitles) buttons++;
    if (GetIt.instance.isRegistered<SyncPlayManager>() &&
        GetIt.instance<SyncPlayManager>().state.enabled) {
      buttons++;
    }
    return buttons * 44 * scale + (_askSegment != null ? 160 : 0);
  }

  int _streamCount(String type) =>
      _manager.currentResolution?.mediaStreams
          .where((s) => s['Type'] == type)
          .length ??
      0;

  bool get _canDownloadSubtitles {
    final item = _queue.currentItem;
    return item is AggregatedItem &&
        TrackPicker.canDownloadRemoteSubtitles(item);
  }

  Future<void> _pickTrack({required bool audio}) async {
    if (_pickerOpen || _pickerLoading) return;
    // The bar sits outside the app's navigator, so the dialog opens on it.
    final navigatorContext =
        appRouter.routerDelegate.navigatorKey.currentContext;
    if (navigatorContext == null) return;
    _pickerLoading = true;
    try {
      await TrackPicker.show(
        navigatorContext,
        manager: _manager,
        audio: audio,
        clientFor: _clientFor,
        // A subtitle search and download run after the dialog closes, and the
        // bar has to stay usable through them.
        onDialogOpenChanged: (open) {
          _pickerLoading = false;
          if (mounted) setState(() => _pickerOpen = open);
        },
      );
    } finally {
      _pickerLoading = false;
    }
  }

  void _skipAskedSegment() {
    final target = _askSkipTo;
    setState(() => _askSegment = null);
    if (target != null) unawaited(_manager.seekTo(target));
  }

  MediaServerClient _clientFor(AggregatedItem item) =>
      GetIt.instance<MediaServerClientFactory>().getClientIfExists(
        item.serverId,
      ) ??
      GetIt.instance<MediaServerClient>();

  /// Same sources as the full player: the item's own trickplay manifest, or
  /// the server's thumbnail set when the item carries none.
  Future<void> _loadTrickplay() async {
    final generation = ++_trickplayGeneration;
    final item = _queue.currentItem;
    final sourceId = _manager.currentResolution?.mediaSourceId;
    if (item is! AggregatedItem ||
        _prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.disabled) {
      if (mounted) setState(() => _trickplay = null);
      return;
    }
    if (item.id == _trickplayItemId && sourceId == _trickplaySourceId) return;

    await mergeServerTrickplay(
      _clientFor(item),
      item.id,
      item.rawData,
      sourceId,
    );
    if (!mounted || generation != _trickplayGeneration) return;
    var info = TrickplayInfo.fromItemData(
      item.rawData,
      mediaSourceId: sourceId,
    );
    if (info == null) {
      try {
        final set = await _clientFor(item).trickplayApi?.getThumbnailSet(
          item.id,
          width: _trickplayFrameWidth,
          mediaSourceId: sourceId,
        );
        if (set != null && set.isValid) {
          info = TrickplayInfo.fromThumbnailSet(
            set,
            width: _trickplayFrameWidth,
          );
        }
      } catch (_) {}
    }
    if (!mounted || generation != _trickplayGeneration) return;
    setState(() {
      _trickplay = info?.isValid == true ? info : null;
      _trickplayItemId = item.id;
      _trickplaySourceId = sourceId;
    });
  }

  TrickplayTile? _trickplayTileAt(Duration position) {
    final info = _trickplay;
    final item = _queue.currentItem;
    if (info == null || item is! AggregatedItem) return null;
    final duration = _state.duration;
    final at = duration > Duration.zero && position >= duration
        ? duration - const Duration(milliseconds: 1)
        : position;
    final resolution = info.resolveTile(at);
    final client = _clientFor(item);
    final String? url;
    if (!info.usesIndividualFrames) {
      url = client.imageApi.getTrickplayTileImageUrl(
        item.id,
        width: info.width,
        index: resolution.imageIndex,
        mediaSourceId: _trickplaySourceId,
      );
    } else if (resolution.imageIndex < 0 ||
        resolution.imageIndex >= info.frames.length) {
      return null;
    } else {
      final frame = info.frames[resolution.imageIndex];
      url = client.trickplayApi?.getFrameImageUrl(
        item.id,
        width: info.width,
        positionTicks: resolution.positionTicks ?? frame.positionTicks,
        imageTag: resolution.imageTag ?? frame.imageTag,
        mediaSourceId: _trickplaySourceId,
      );
    }
    if (url == null) return null;
    return TrickplayTile(
      url: url,
      headers: trickplayImageHeaders(client),
      resolution: resolution,
    );
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    for (final sub in _subs) {
      sub.cancel();
    }
    if (_persistVolumeTimer?.isActive ?? false) {
      _persistVolumeTimer!.cancel();
      unawaited(_prefs.set(UserPreferences.playerVolume, _volume));
    }
    // A reopened player has already claimed the display, so only let go
    // when the bar closes on its own.
    if (!PlayerRouteObserver.instance.isPlayerActive.value) {
      _screensaver.setPlaybackActive(false);
    }
    super.dispose();
  }

  void _openPlayer() => unawaited(appRouter.push(Destinations.videoPlayer));

  /// Stops this client only. In a SyncPlay group a user stop would end
  /// playback for everyone, while leaving the full player only stops here, so
  /// the bar does the same.
  Future<void> _stop() async {
    VideoMiniPlayerController.instance.clear();
    await _manager.stop(userInitiated: !_inSyncPlay);
  }

  /// Resumes the way the full player does, stepping back by the configured
  /// unpause rewind first, except in a SyncPlay group.
  Future<void> _togglePlayPause() async {
    if (_state.isPlaying) {
      await _manager.pause();
      return;
    }
    // In a group the seek is debounced and could land after the unpause, and
    // the group's unpause carries the position anyway.
    final rewindMs = _inSyncPlay
        ? 0
        : _prefs.get(UserPreferences.unpauseRewindDuration);
    if (rewindMs > 0) {
      final rewind = Duration(milliseconds: rewindMs);
      final current = _state.position;
      try {
        await _manager.seekTo(
          current > rewind ? current - rewind : Duration.zero,
        );
      } catch (_) {}
    }
    await _manager.resume();
  }

  void _seekRelative(int ms) {
    final target = _state.position + Duration(milliseconds: ms);
    final duration = _state.duration;
    final upper = duration > Duration.zero ? duration : target;
    final clamped = target < Duration.zero
        ? Duration.zero
        : (target > upper ? upper : target);
    unawaited(_manager.seekTo(clamped));
  }

  _ItemInfo _describe(Object? item) {
    String? name;
    String? series;
    String? number;
    String? itemPage;
    String? seriesPage;
    if (item is AggregatedItem) {
      name = item.name;
      series = item.seriesName;
      number = item.seasonEpisodeText(currentAppLocalizations());
      itemPage = Destinations.item(item.id, serverId: item.serverId);
      if (item.seriesId case final seriesId?) {
        seriesPage = Destinations.item(seriesId, serverId: item.serverId);
      }
    } else {
      final meta = item is Map ? item : _manager.currentOfflineMetadata;
      name = meta?['Name'] as String?;
      series = meta?['SeriesName'] as String?;
      number = mapEpisodeText(currentAppLocalizations(), meta);
      if (name == null && item is String) name = item.split('/').last;
    }
    name ??= '';
    if (series == null || series.isEmpty) {
      return (
        title: name,
        subtitle: null,
        titlePage: itemPage,
        subtitlePage: null,
      );
    }
    final subtitle = [?number, if (name.isNotEmpty) name].join(' - ');
    return (
      title: series,
      subtitle: subtitle.isEmpty ? null : subtitle,
      titlePage: seriesPage,
      subtitlePage: itemPage,
    );
  }

  /// Opens a detail page over whatever is on screen; the bar stays. A page
  /// already on top is not pushed again, so repeat clicks open it once.
  void _openPage(String route) {
    final path = Uri.parse(route).path;
    // Pushed pages leave the router's uri on the tab below them; only the
    // last match names what is on screen.
    final config = appRouter.routerDelegate.currentConfiguration;
    if (config.isNotEmpty && config.last.matchedLocation == path) return;
    final now = DateTime.now();
    if (_lastPagePath == path &&
        now.difference(_lastPageAt) < const Duration(seconds: 1)) {
      return;
    }
    _lastPagePath = path;
    _lastPageAt = now;
    unawaited(appRouter.push(route));
  }

  @override
  Widget build(BuildContext context) {
    final item = _queue.currentItem;
    if (item == null || (item is AggregatedItem && item.isAudioLike)) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final info = _describe(item);
    final bottomPad = MediaQuery.of(context).viewPadding.bottom;

    // The bar is outside the navigator, so a picker's barrier doesn't cover
    // it. While one is open, a click anywhere on the bar, its own button
    // included, closes it the way the barrier would.
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _pickerOpen ? _dismissPicker : null,
      child: AbsorbPointer(
        absorbing: _pickerOpen,
        // While the native HDR window shows through the thumbnail, the bar's
        // own fill must not paint over it.
        child: _HoleClipPath(
          key: _barKey,
          clipper: _HoleClipper(
            hole: VideoMiniPlayerController.instance.hdrHole,
            originKey: _barKey,
          ),
          child: GlassSurface(
            cornerRadius: 0,
            fallbackColor: AppColorScheme.surface,
            padding: EdgeInsets.only(bottom: bottomPad),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 720;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _MiniProgressBar(
                      state: _state,
                      onSeek: (position) =>
                          unawaited(_manager.seekTo(position)),
                      tileAt: _trickplayTileAt,
                    ),
                    wide
                        ? _buildWide(l10n, info)
                        : _buildCompact(l10n, info),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _dismissPicker() {
    final navigator = appRouter.routerDelegate.navigatorKey.currentState;
    if (navigator != null) unawaited(navigator.maybePop());
  }

  Widget _buildWide(AppLocalizations l10n, _ItemInfo info) {
    final back = _prefs.get(UserPreferences.skipBackLength);
    final forward = _prefs.get(UserPreferences.skipForwardLength);
    final scale = _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
    return SizedBox(
      height: 96,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  _VideoThumbnail(height: 80, onTap: _openPlayer),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _TitleBlock(
                      info: info,
                      onOpenPage: _openPage,
                      state: _state,
                      showTime: true,
                    ),
                  ),
                ],
              ),
            ),
            _TransportButton(
              icon: Icons.skip_previous_rounded,
              tooltip: l10n.playerTooltipPrevious,
              size: 24 * scale,
              extent: 44 * scale,
              onPressed: _manager.previous,
            ),
            _TransportButton(
              icon: seekBackIcon(back),
              tooltip: l10n.playerTooltipSeekBack,
              size: 28 * scale,
              extent: 48 * scale,
              onPressed: () => _seekRelative(-back),
            ),
            _TransportButton(
              icon: _state.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
              tooltip: _state.isPlaying ? l10n.pause : l10n.play,
              size: 38 * scale,
              extent: 56 * scale,
              onPressed: _togglePlayPause,
            ),
            _TransportButton(
              icon: seekForwardIcon(forward),
              tooltip: l10n.playerTooltipSeekForward,
              size: 28 * scale,
              extent: 48 * scale,
              onPressed: () => _seekRelative(forward),
            ),
            _TransportButton(
              icon: Icons.skip_next_rounded,
              tooltip: l10n.next,
              size: 24 * scale,
              extent: 44 * scale,
              onPressed: _manager.next,
            ),
            _TransportButton(
              icon: Icons.stop_rounded,
              tooltip: l10n.stop,
              size: 24 * scale,
              extent: 44 * scale,
              onPressed: _stop,
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (_askSegment case final segment?)
                      Flexible(
                        child: _SkipSegmentButton(
                          label: l10n.skipSegment(segment.type.displayName),
                          onPressed: _skipAskedSegment,
                        ),
                      ),
                    if (_streamCount('Subtitle') > 0 || _canDownloadSubtitles)
                      _TransportButton(
                        icon: _streamCount('Subtitle') == 0
                            ? Icons.download_rounded
                            : Icons.subtitles_outlined,
                        tooltip: l10n.subtitles,
                        size: 22 * scale,
                        extent: 44 * scale,
                        onPressed: () => unawaited(_pickTrack(audio: false)),
                      ),
                    _TransportButton(
                      icon: Icons.audiotrack_outlined,
                      tooltip: l10n.audio,
                      size: 22 * scale,
                      extent: 44 * scale,
                      onPressed: () => unawaited(_pickTrack(audio: true)),
                    ),
                    if (GetIt.instance.isRegistered<SyncPlayManager>())
                      SyncPlayPlayerButton(
                        size: 22 * scale,
                        extent: 44 * scale,
                        sheetContext: () => appRouter
                            .routerDelegate
                            .navigatorKey
                            .currentContext,
                        onSheetOpenChanged: (open) {
                          if (mounted) setState(() => _pickerOpen = open);
                        },
                      ),
                    if (constraints.maxWidth >= _rightSideWidth(scale) + 168)
                      PlayerVolumeControl(
                        volume: _volume / 100,
                        max: maxPlayerVolume / 100,
                        onChanged: _setVolume,
                        onToggleMute: _toggleMute,
                      )
                    else
                      _TransportButton(
                        icon: volumeIconFor(_volume / 100),
                        tooltip: _volume > 0 ? l10n.mute : l10n.unmute,
                        size: 22 * scale,
                        extent: 44 * scale,
                        onPressed: _toggleMute,
                      ),
                    _TransportButton(
                      icon: Icons.open_in_full_rounded,
                      tooltip: l10n.miniPlayerOpenPlayer,
                      size: 22 * scale,
                      extent: 44 * scale,
                      onPressed: _openPlayer,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompact(AppLocalizations l10n, _ItemInfo info) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            _VideoThumbnail(height: 52, onTap: _openPlayer),
            const SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _openPlayer,
                child: _TitleBlock(
                  info: info,
                  onOpenPage: _openPage,
                  state: _state,
                  showTime: false,
                ),
              ),
            ),
            _TransportButton(
              icon: _state.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
              tooltip: _state.isPlaying ? l10n.pause : l10n.play,
              onPressed: _togglePlayPause,
            ),
            if (_askSegment case final segment?)
              _SkipSegmentButton(
                label: l10n.skipSegment(segment.type.displayName),
                onPressed: _skipAskedSegment,
              ),
            _TransportButton(
              icon: Icons.close_rounded,
              tooltip: l10n.stop,
              onPressed: _stop,
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoThumbnail extends StatelessWidget {
  final double height;
  final VoidCallback onTap;

  const _VideoThumbnail({required this.height, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: ClipRRect(
          borderRadius: AppRadius.circular(_thumbnailRadius),
          child: SizedBox(
            height: height,
            width: height * 16 / 9,
            child: switch (GetIt.instance<PlaybackManager>().backend) {
              final PrismaticBackend backend => _PrismaticVideoSurface(backend),
              _ when PlatformDetection.isMacOS => const ColoredBox(
                color: Colors.black,
                child: _AetherVideoSurface(),
              ),
              _ => const _MpvVideoSurface(),
            },
          ),
        ),
      ),
    );
  }
}

/// AetherEngine's picture on macOS, from whichever of the two players is
/// playing.
class _AetherVideoSurface extends StatefulWidget {
  const _AetherVideoSurface();

  @override
  State<_AetherVideoSurface> createState() => _AetherVideoSurfaceState();
}

class _AetherVideoSurfaceState extends State<_AetherVideoSurface> {
  final _backend =
      NativeApplePlayerBackend.of(GetIt.instance<PlaybackManager>().backend) !=
          null
      ? VideoMiniPlayerController.instance.nativeAppleBackend
      : null;
  late final Future<int?>? _texture = _backend?.suspendPlayer();

  @override
  Widget build(BuildContext context) {
    // The engine draws into whichever view attached last, so this takes the
    // video over from the Flutter player and hands it back on restore.
    if (_backend == null) return const AetherVideoView();
    return FutureBuilder<int?>(
      future: _texture,
      builder: (context, snapshot) {
        final texture = snapshot.data;
        if (texture == null) return const SizedBox.shrink();
        return NativePlayerPicture(texture);
      },
    );
  }
}

const _thumbnailRadius = 6.0;

/// mpv's picture on Windows and Linux, in whichever of its two outputs it is
/// on. Linux only has the texture.
///
/// SDR plays into media_kit's texture, shared with the full player, so this
/// is the same `Video` the Live TV preview uses. HDR on an HDR display plays
/// into mpv's own window behind the transparent Flutter window: the session
/// came here from the player screen, so the window moves to this rect and the
/// thumbnail paints nothing, leaving a hole the picture shows through, still
/// in HDR. Either can change while minimized, when the next item is HDR or not
/// or the window crosses onto another monitor.
class _MpvVideoSurface extends StatelessWidget {
  const _MpvVideoSurface();

  @override
  Widget build(BuildContext context) {
    final controller = VideoMiniPlayerController.instance;
    final backend = controller.hdrBackend;
    if (backend == null) {
      final textureBackend = controller.mediaKitBackend;
      return textureBackend == null
          ? const ColoredBox(color: Colors.black)
          : _texture(textureBackend);
    }
    final hdr = backend.hdrOutput;
    return ListenableBuilder(
      listenable: Listenable.merge([hdr.status, backend.nativeRendererCycling]),
      builder: (context, _) {
        final native = hdr.isEngaged && identical(hdr.presenter, controller);
        if (!native) return _texture(backend);
        // A renderer cycle shows nothing in the window for a moment, and the
        // desktop would show through the hole.
        if (backend.nativeRendererCycling.value) {
          return const ColoredBox(color: Colors.black);
        }
        return _HdrHole(
          onGeometry: (rect) {
            // The bar outlives a restore by a frame or two, and a claim then
            // would take the window back from the player screen.
            if (!identical(hdr.presenter, controller)) return;
            unawaited(hdr.window.claim(controller, rect));
          },
          onDetached: () => unawaited(hdr.window.release(controller)),
        );
      },
    );
  }

  Widget _texture(MediaKitPlayerBackend backend) {
    final videoController = backend.videoController;
    if (videoController == null) {
      return const ColoredBox(color: Colors.black);
    }
    return Video(
      controller: videoController,
      wakelock: false,
      controls: NoVideoControls,
      fill: Colors.black,
      // The full player paused on backgrounding; a thumbnail must not.
      pauseUponEnteringBackgroundMode: false,
      subtitleViewConfiguration: const SubtitleViewConfiguration(
        visible: false,
      ),
    );
  }
}

/// The Prismatic engine's picture, from its texture, or through a hole in the
/// thumbnail while the engine draws on a surface of its own under the view.
class _PrismaticVideoSurface extends StatelessWidget {
  final PrismaticBackend backend;

  const _PrismaticVideoSurface(this.backend);

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: backend.underlay,
      builder: (context, under, _) {
        if (!under) {
          return ColoredBox(
            color: Colors.black,
            child: backend.buildView(fit: BoxFit.contain),
          );
        }
        backend.underFit = BoxFit.contain;
        final controller = VideoMiniPlayerController.instance;
        final pixelRatio = View.of(context).devicePixelRatio;
        return _HdrHole(
          onGeometry: (rect) => backend.placeUnder(
            rect,
            by: controller,
            pixelRatio: pixelRatio,
          ),
          onDetached: () => backend.placeUnder(null, by: controller),
        );
      },
    );
  }
}

/// Paints nothing, and tells the window under the view where to sit and the
/// rest of the app where to stay transparent.
class _HdrHole extends StatefulWidget {
  final void Function(Rect rect) onGeometry;
  final VoidCallback onDetached;

  const _HdrHole({required this.onGeometry, required this.onDetached});

  @override
  State<_HdrHole> createState() => _HdrHoleState();
}

class _HdrHoleState extends State<_HdrHole> {
  Rect? _published;

  void _publish() {
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final rect = box.localToGlobal(Offset.zero) & box.size;
    if (rect == _published) return;
    _published = rect;
    VideoMiniPlayerController.instance.hdrHole.value = rect;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_follow);
  }

  // A window resize moves the thumbnail without changing its size, so
  // nothing here relayouts; measure after every frame instead. Rides frames
  // that happen anyway, so it never schedules one of its own.
  void _follow(Duration _) {
    if (!mounted) return;
    _publish();
    WidgetsBinding.instance.addPostFrameCallback(_follow);
  }

  @override
  void dispose() {
    final hole = VideoMiniPlayerController.instance.hdrHole;
    if (hole.value == _published) hole.value = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HdrVideoGeometry(
      onGeometry: widget.onGeometry,
      onDetached: widget.onDetached,
      followsPosition: true,
    );
  }
}

/// Clips [hole] out of whatever it wraps. The hole is in global logical
/// pixels and is mapped into the clipped widget's own space through
/// [originKey], or used as is when there is no key (a widget at the origin).
/// While anyone but the mini player holds [windowOwner], or has the Prismatic
/// engine's surface on screen, the video shows through the whole screen and
/// everything is clipped away.
class _HoleClipper extends CustomClipper<Path> {
  final ValueListenable<Rect?> hole;
  final GlobalKey? originKey;
  final ValueListenable<Object?>? windowOwner;

  /// Who has the Prismatic engine's video under the view on screen.
  final ValueListenable<Object?>? underShownBy;

  _HoleClipper({
    required this.hole,
    this.originKey,
    this.windowOwner,
    this.underShownBy,
  }) : super(reclip: Listenable.merge([hole, windowOwner, underShownBy]));

  @override
  Path getClip(Size size) {
    // The engine takes the runner's window in its own name, so whoever shows
    // its surface counts first.
    final owner = underShownBy?.value ?? windowOwner?.value;
    if (owner != null &&
        !identical(owner, VideoMiniPlayerController.instance)) {
      return Path();
    }
    final path = Path()..addRect(Offset.zero & size);
    var rect = hole.value;
    if (rect == null) return path;
    final box = originKey?.currentContext?.findRenderObject() as RenderBox?;
    if (box != null && box.hasSize) {
      rect = rect.shift(-box.localToGlobal(Offset.zero));
    }
    return path
      ..fillType = PathFillType.evenOdd
      ..addRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(_thumbnailRadius)),
      );
  }

  @override
  bool shouldReclip(_HoleClipper oldClipper) =>
      oldClipper.hole != hole ||
      oldClipper.originKey != originKey ||
      oldClipper.windowOwner != windowOwner ||
      oldClipper.underShownBy != underShownBy;
}

/// A [ClipPath] that clips painting only. A plain one also drops hits outside
/// its path, and the hole sits exactly over the thumbnail, so the tap that
/// reopens the player would never arrive.
class _HoleClipPath extends ClipPath {
  const _HoleClipPath({super.key, super.clipper, super.child});

  @override
  RenderClipPath createRenderObject(BuildContext context) =>
      _RenderHoleClipPath(clipper: clipper, clipBehavior: clipBehavior);
}

class _RenderHoleClipPath extends RenderClipPath {
  _RenderHoleClipPath({super.clipper, super.clipBehavior});

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!size.contains(position)) return false;
    if (hitTestChildren(result, position: position) || hitTestSelf(position)) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return false;
  }
}

/// Clips the app's backdrop so it can't cover the video: just the thumbnail's
/// hole while the mini player has the native window, and all of it while the
/// full player does.
class VideoMiniPlayerHoleClip extends StatelessWidget {
  final Widget child;

  const VideoMiniPlayerHoleClip({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!PlatformDetection.videoUnderView) return child;
    final controller = VideoMiniPlayerController.instance;
    return _HoleClipPath(
      clipper: _HoleClipper(
        hole: controller.hdrHole,
        windowOwner: controller.hdrBackend?.hdrOutput.window.claimedBy,
        underShownBy: GetIt.instance.isRegistered<PrismaticBackend>()
            ? GetIt.instance<PrismaticBackend>().underShownBy
            : null,
      ),
      child: child,
    );
  }
}

class _SkipSegmentButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _SkipSegmentButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          Icons.skip_next_rounded,
          size: 18,
          color: AppColorScheme.accent,
        ),
        label: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: AppColorScheme.onSurface),
        ),
      ),
    );
  }
}

/// What the bar shows for the playing item, and the detail page each line
/// opens: the movie's own page, or for an episode the series page from the
/// series name and the episode page from the episode line. Offline items have
/// no page to open.
typedef _ItemInfo = ({
  String title,
  String? subtitle,
  String? titlePage,
  String? subtitlePage,
});

class _PageLink extends StatefulWidget {
  final String text;
  final String? page;
  final ValueChanged<String> onOpenPage;
  final TextStyle style;

  const _PageLink({
    required this.text,
    required this.page,
    required this.onOpenPage,
    required this.style,
  });

  @override
  State<_PageLink> createState() => _PageLinkState();
}

class _PageLinkState extends State<_PageLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      widget.text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: _hovered
          ? widget.style.copyWith(decoration: TextDecoration.underline)
          : widget.style,
    );
    final page = widget.page;
    if (page == null) return text;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onOpenPage(page),
        child: text,
      ),
    );
  }
}

class _TitleBlock extends StatelessWidget {
  final _ItemInfo info;
  final ValueChanged<String> onOpenPage;
  final PlayerState state;
  final bool showTime;

  const _TitleBlock({
    required this.info,
    required this.onOpenPage,
    required this.state,
    required this.showTime,
  });

  @override
  Widget build(BuildContext context) {
    final secondary = AppColorScheme.onSurface.withValues(alpha: 0.65);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PageLink(
          text: info.title,
          page: info.titlePage,
          onOpenPage: onOpenPage,
          style: TextStyle(
            color: AppColorScheme.onSurface,
            fontSize: AppTypography.fontSizeMd,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (info.subtitle case final subtitle?) ...[
          const SizedBox(height: 2),
          _PageLink(
            text: subtitle,
            page: info.subtitlePage,
            onOpenPage: onOpenPage,
            style: TextStyle(
              color: secondary,
              fontSize: AppTypography.fontSizeSm,
            ),
          ),
        ],
        if (showTime) ...[
          const SizedBox(height: 2),
          StreamBuilder<Duration>(
            stream: state.positionStream,
            builder: (context, _) => Text(
              '${formatPlaybackDuration(state.position)} / '
              '${formatPlaybackDuration(state.duration)}',
              style: TextStyle(
                color: secondary,
                fontSize: AppTypography.fontSizeSm,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _TransportButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;
  final double extent;

  const _TransportButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 26,
    this.extent = 44,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: extent,
      height: extent,
      child: IconButton(
        onPressed: onPressed,
        tooltip: tooltip,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        icon: AdaptiveIcon(icon, color: AppColorScheme.onSurface, size: size),
      ),
    );
  }
}

/// Seek bar across the top of the bar. Hovering shows where a click lands:
/// the track thickens, a marker sits under the pointer, and a preview above
/// it shows that moment's trickplay frame and time.
class _MiniProgressBar extends StatefulWidget {
  final PlayerState state;
  final ValueChanged<Duration> onSeek;
  final TrickplayTile? Function(Duration position) tileAt;

  const _MiniProgressBar({
    required this.state,
    required this.onSeek,
    required this.tileAt,
  });

  @override
  State<_MiniProgressBar> createState() => _MiniProgressBarState();
}

class _MiniProgressBarState extends State<_MiniProgressBar> {
  static const _hitHeight = 18.0;

  final _link = LayerLink();
  final _preview = OverlayPortalController();
  double? _hoverFraction;
  double? _dragFraction;
  double _width = 0;

  double? get _pointerFraction => _dragFraction ?? _hoverFraction;

  double _fractionAt(Offset local) =>
      _width <= 0 ? 0 : (local.dx / _width).clamp(0.0, 1.0);

  Duration _positionAt(double fraction) => widget.state.duration * fraction;

  void _setHover(double? fraction) {
    setState(() => _hoverFraction = fraction);
    _syncPreview();
  }

  void _syncPreview() {
    final show =
        _pointerFraction != null && widget.state.duration > Duration.zero;
    if (show) {
      _preview.show();
    } else {
      _preview.hide();
    }
  }

  void _commit(double fraction) {
    if (widget.state.duration <= Duration.zero) return;
    widget.onSeek(_positionAt(fraction));
  }

  @override
  Widget build(BuildContext context) {
    final active = _pointerFraction != null;
    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _preview,
        overlayChildBuilder: _buildPreview,
        child: LayoutBuilder(
          builder: (context, constraints) {
            _width = constraints.maxWidth;
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              onHover: (e) => _setHover(_fractionAt(e.localPosition)),
              onExit: (_) => _setHover(null),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (d) => _commit(_fractionAt(d.localPosition)),
                onHorizontalDragStart: (d) {
                  setState(() => _dragFraction = _fractionAt(d.localPosition));
                  _syncPreview();
                },
                onHorizontalDragUpdate: (d) {
                  setState(() => _dragFraction = _fractionAt(d.localPosition));
                  _syncPreview();
                },
                onHorizontalDragEnd: (_) {
                  final fraction = _dragFraction;
                  setState(() => _dragFraction = null);
                  _syncPreview();
                  if (fraction != null) _commit(fraction);
                },
                child: SizedBox(
                  width: double.infinity,
                  height: _hitHeight,
                  child: StreamBuilder<Duration>(
                    stream: widget.state.positionStream,
                    builder: (context, _) => CustomPaint(
                      painter: _SeekBarPainter(
                        played: _playedFraction(),
                        pointer: _pointerFraction,
                        dragging: _dragFraction != null,
                        expanded: active,
                        track: AppColorScheme.rangeTrack,
                        progress: AppColorScheme.rangeProgress,
                        thumb: AppColorScheme.rangeThumb,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  double _playedFraction() {
    final duration = widget.state.duration.inMilliseconds;
    if (duration <= 0) return 0;
    return (widget.state.position.inMilliseconds / duration).clamp(0.0, 1.0);
  }

  /// Laid out by the same plan as the full player's hover preview, so the
  /// trickplay size, position, follow and strip settings all carry over.
  Widget _buildPreview(BuildContext context) {
    final fraction = _pointerFraction;
    if (fraction == null) return const SizedBox.shrink();
    final position = _positionAt(fraction);
    final duration = widget.state.duration;
    final tile = widget.tileAt(position);
    final timeLabel = formatPlaybackDuration(position);

    if (tile == null) {
      final left = (fraction * _width - 32).clamp(
        0.0,
        _width > 64 ? _width - 64 : 0.0,
      );
      return _follow(
        offset: Offset(left, -(30 + AppSpacing.spaceSm)),
        child: Container(
          width: 64,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.8),
            borderRadius: AppRadius.circular(4),
          ),
          child: Text(
            timeLabel,
            style: const TextStyle(
              color: Colors.white,
              fontSize: AppTypography.fontSizeSm,
            ),
          ),
        ),
      );
    }

    final prefs = GetIt.instance<UserPreferences>();
    final isStrip =
        prefs.get(UserPreferences.trickPlayMode) == TrickplayMode.strip;
    const spacing = AppSpacing.spaceXs;
    final plan = TrickplayPreviewLayout.plan(
      trackWidth: _width,
      scalePercent: prefs.get(UserPreferences.trickPlayPreviewScalePercent),
      aspect: tile.thumbHeight / tile.thumbWidth,
      // The full player budgets the screen between its top and bottom
      // overlays; here everything above the bar is free.
      maxHeightBudget:
          MediaQuery.sizeOf(context).height -
          _barHeightBudget -
          TrickplayPreviewLayout.verticalTravelTopMargin,
      positionMs: position.inMilliseconds.toDouble(),
      durationMs: duration.inMilliseconds.clamp(1, 1 << 62).toDouble(),
      followScrub: prefs.get(UserPreferences.trickPlayFollowScrubPosition),
      verticalPositionPercent: prefs.get(
        UserPreferences.trickPlayVerticalPositionPercent,
      ),
      isStrip: isStrip,
      spacing: spacing,
      overflowMargin: AppSpacing.spaceLg,
      seekPosition: position,
      totalDuration: duration,
      stepMs: prefs.get(UserPreferences.skipForwardLength).clamp(1, 1 << 31),
    );

    Widget image(TrickplayTile t) => TrickplayTileImage(
      sheet: trickplaySheetProvider(
        t.url,
        t.headers,
        sheetWidth: (t.thumbWidth * t.tileWidth).round(),
        sheetHeight: (t.thumbHeight * t.tileHeight).round(),
      ),
      sourceRect: t.sourceRect,
      thumbWidth: t.thumbWidth,
      thumbHeight: t.thumbHeight,
      tileWidth: t.tileWidth,
      tileHeight: t.tileHeight,
    );

    return _follow(
      offset: Offset(
        plan.leftOffset,
        -(plan.tileHeight + AppSpacing.spaceSm + plan.verticalTravel),
      ),
      child: Trickplay(
        leftCount: plan.leftCount,
        rightCount: plan.rightCount,
        timeLabel: timeLabel,
        tileWidth: plan.tileWidth,
        tileHeight: plan.tileHeight,
        slotSpacing: spacing,
        content: (slotIndex) {
          if (slotIndex == 0) return image(tile);
          final target = plan.slotsByIndex[slotIndex]?.targetPosition;
          final slotTile = target == null ? null : widget.tileAt(target);
          return slotTile == null ? null : image(slotTile);
        },
      ),
    );
  }

  static const _barHeightBudget = 140.0;

  Widget _follow({required Offset offset, required Widget child}) {
    return Positioned(
      left: 0,
      top: 0,
      child: CompositedTransformFollower(
        link: _link,
        showWhenUnlinked: false,
        offset: offset,
        child: IgnorePointer(child: child),
      ),
    );
  }
}

class _SeekBarPainter extends CustomPainter {
  final double played;
  final double? pointer;
  final bool dragging;
  final bool expanded;
  final Color track;
  final Color progress;
  final Color thumb;

  const _SeekBarPainter({
    required this.played,
    required this.pointer,
    required this.dragging,
    required this.expanded,
    required this.track,
    required this.progress,
    required this.thumb,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final barHeight = expanded ? 6.0 : 4.0;
    final top = (size.height - barHeight) / 2;
    final radius = Radius.circular(barHeight / 2);
    RRect bar(double from, double to) => RRect.fromLTRBR(
      size.width * from,
      top,
      size.width * to,
      top + barHeight,
      radius,
    );

    canvas.drawRRect(bar(0, 1), Paint()..color = track);
    final shown = dragging ? pointer! : played;
    canvas.drawRRect(bar(0, shown), Paint()..color = progress);

    final hover = pointer;
    if (hover != null && !dragging) {
      final from = hover < played ? hover : played;
      final to = hover < played ? played : hover;
      canvas.drawRRect(
        bar(from, to),
        Paint()..color = progress.withValues(alpha: 0.35),
      );
      final x = size.width * hover;
      canvas.drawRect(
        Rect.fromLTWH(x - 1, top - 3, 2, barHeight + 6),
        Paint()..color = Colors.white,
      );
    }

    if (expanded) {
      canvas.drawCircle(
        Offset(size.width * shown, size.height / 2),
        7,
        Paint()..color = thumb,
      );
    }
  }

  @override
  bool shouldRepaint(_SeekBarPainter old) =>
      old.played != played ||
      old.pointer != pointer ||
      old.dragging != dragging ||
      old.expanded != expanded ||
      old.track != track ||
      old.progress != progress ||
      old.thumb != thumb;
}
