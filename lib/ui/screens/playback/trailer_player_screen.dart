import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/sponsorblock_service.dart';
import '../../../data/services/youtube_stream_resolver.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/mpv_client_certificate.dart';
import '../../../playback/mpv_player_registry.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/device_hinge.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_ui.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/web_youtube_trailer.dart';

class TrailerPlayerScreen extends StatefulWidget {
  final String? videoId;
  final String? trailerUrl;

  const TrailerPlayerScreen({super.key, this.videoId, this.trailerUrl});

  @override
  State<TrailerPlayerScreen> createState() => _TrailerPlayerScreenState();
}

class _TrailerPlayerScreenState extends State<TrailerPlayerScreen>
    with ImmersiveSystemUi, HingeAware {
  static const _openTimeout = Duration(seconds: 12);
  static const _seekStep = Duration(seconds: 10);
  // A seek stops this far short of the end, which would close the trailer.
  static const _endMargin = Duration(seconds: 1);

  Player? _player;
  VideoController? _controller;
  AppleTvPreviewPlayer? _appleTvPlayer;
  StreamSubscription<void>? _appleTvCompletedSub;
  StreamSubscription<Duration>? _sponsorBlockPositionSub;
  final _sponsorBlockService = SponsorBlockService();
  final _sponsorBlockSession = SponsorBlockSkipSession();
  bool _loading = true;
  String? _error;
  final _videoKey = GlobalKey<VideoState>();
  String? _webVideoId;
  bool _useEmbeddedYouTube = false;
  bool _embedFallbackTriggered = false;
  bool _sponsorBlockSeekInFlight = false;
  int _sponsorBlockToken = 0;
  final _screensaverController = GetIt.instance<ScreensaverController>();
  final _embeddedController = WebYouTubeTrailerController();
  final _videoFocus = FocusNode(debugLabel: 'trailer video');
  final _backFocus = FocusNode(debugLabel: 'trailer back');
  final _youTubeFocus = FocusNode(debugLabel: 'trailer YouTube');
  bool _paused = false;
  bool _openingYouTube = false;
  bool _closed = false;
  Duration? _seekHint;
  Timer? _seekHintTimer;
  final _showCaptions = GetIt.instance<UserPreferences>().get(
    UserPreferences.mediaBarTrailerCaptions,
  );

  bool get _supportsEmbeddedYouTubePlatform {
    return PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isMacOS;
  }

  @override
  void initState() {
    super.initState();
    // Keep the screen awake and the screensaver disarmed while a trailer plays,
    // matching the other full-screen players.
    _screensaverController.setPlaybackActive(true);
    // A phone held upright gave the trailer a thin band across the middle, so
    // it turns sideways and drops the bars, like the video player.
    if (PlatformDetection.isMobile) {
      setImmersive(true);
      _applyOrientationLock();
    }
    // Background music would otherwise keep playing under the trailer.
    final manager = GetIt.instance<PlaybackManager>();
    final current = manager.queueService.currentItem;
    if (current is AggregatedItem && current.isAudioLike) {
      unawaited(manager.stop(userInitiated: false));
    }
    final resolvedVideoId = _resolvedVideoId();

    if (kIsWeb) {
      if (resolvedVideoId == null || resolvedVideoId.isEmpty) {
        _error = AppLocalizations.of(context).unableToLoadTrailerStream;
      } else {
        _webVideoId = resolvedVideoId;
      }
      _loading = false;
      return;
    }

    if (_supportsEmbeddedYouTubePlatform &&
        resolvedVideoId != null &&
        resolvedVideoId.isNotEmpty) {
      _useEmbeddedYouTube = true;
      _webVideoId = resolvedVideoId;
      _loading = true;
      return;
    }

    _startStreamPlaybackPath();
  }

  /// A folding phone held half open may stand upright too, with the trailer
  /// on its upper half, as in the video player.
  void _applyOrientationLock() {
    unawaited(
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        if (DeviceHinge.status.value == HingeStatus.partiallyOpen)
          DeviceOrientation.portraitUp,
      ]),
    );
  }

  @override
  void didChangeHinge() {
    if (PlatformDetection.isMobile) _applyOrientationLock();
  }

  String? _resolvedVideoId() {
    final videoId = widget.videoId;
    if (videoId != null && videoId.isNotEmpty) {
      return videoId;
    }
    final trailerUrl = widget.trailerUrl;
    if (trailerUrl == null || trailerUrl.isEmpty) {
      return null;
    }
    return YouTubeStreamResolver.extractVideoId(trailerUrl);
  }

  void _startStreamPlaybackPath() {
    if (PlatformDetection.useApplePreviewPlayer) {
      unawaited(_openTrailerAppleTv());
      return;
    }
    _player ??= MpvPlayerRegistry.instance.create(
      configuration: const PlayerConfiguration(libass: false),
    );
    _controller ??= VideoController(
      _player!,
      configuration: VideoControllerConfiguration(
        hwdec: PlatformDetection.isLinux ? 'auto-safe' : null,
      ),
    );
    unawaited(_openTrailer());
  }

  void _onEmbeddedPlaybackStarted() {
    if (!mounted || !_loading) {
      return;
    }
    setState(() => _loading = false);
  }

  /// mpv's open returns before anything has loaded, so a link it can't play
  /// only shows by mpv going idle. The video goes too, since its controls would
  /// keep their buffering spinner over the error.
  Future<void> _showErrorOnceIdle(Player player) async {
    final platform = player.platform;
    if (platform is! NativePlayer) return;
    final dynamic native = platform;
    await native.observeProperty('idle-active', (String idle) async {
      if (idle != 'yes' || !mounted) return;
      // Leaving the screen stops mpv too.
      if (ModalRoute.of(context)?.isActive != true) return;
      await _videoKey.currentState?.exitFullscreen();
      if (!mounted) return;
      setState(() {
        _controller = null;
        _error = AppLocalizations.of(context).playbackFailedForTrailer;
      });
    });
  }

  void _fallBackToStreamPlayback() {
    if (!mounted ||
        _closed ||
        _embedFallbackTriggered ||
        !_useEmbeddedYouTube) {
      return;
    }
    _embedFallbackTriggered = true;
    setState(() {
      _useEmbeddedYouTube = false;
      _error = null;
      _loading = true;
    });
    _startStreamPlaybackPath();
  }

  @override
  void dispose() {
    _screensaverController.setPlaybackActive(false);
    if (PlatformDetection.isMobile) {
      unawaited(SystemChrome.setPreferredOrientations(const []));
    }
    _sponsorBlockPositionSub?.cancel();
    _appleTvCompletedSub?.cancel();
    _seekHintTimer?.cancel();
    _videoFocus.dispose();
    _backFocus.dispose();
    _youTubeFocus.dispose();
    unawaited(_appleTvPlayer?.dispose());
    final player = _player;
    if (player != null) {
      unawaited(player.stop());
      unawaited(MpvPlayerRegistry.instance.dispose(player));
    }
    super.dispose();
  }

  Future<
    ({
      String? streamUrl,
      String? sponsorBlockVideoId,
      bool useYouTubeHeaders,
      String? audioLanguage,
    })
  >
  _resolveStreamUrl() async {
    final videoId = _resolvedVideoId();
    if (videoId == null) {
      return (
        streamUrl: widget.trailerUrl,
        sponsorBlockVideoId: null,
        useYouTubeHeaders: false,
        audioLanguage: null,
      );
    }
    final stream = await YouTubeStreamResolver.resolve(videoId);
    // Only mpv on a computer can play the page itself, and only with yt-dlp
    // installed.
    final playsYouTubePages =
        PlatformDetection.isLinux || PlatformDetection.isWindows;
    return (
      streamUrl:
          stream?.url ??
          (playsYouTubePages
              ? 'https://www.youtube.com/watch?v=$videoId'
              : null),
      sponsorBlockVideoId: videoId,
      useYouTubeHeaders: stream != null,
      audioLanguage: stream?.audioLanguage,
    );
  }

  Future<void> _openTrailerAppleTv() async {
    final resolved = await _resolveStreamUrl();
    if (!mounted) return;
    final streamUrl = resolved.streamUrl;
    if (streamUrl == null || streamUrl.isEmpty) {
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.unableToLoadTrailerStream;
      });
      return;
    }

    try {
      final player = AppleTvPreviewPlayer();
      _appleTvPlayer = player;
      _appleTvCompletedSub = player.completedStream.listen((_) {
        if (mounted) Navigator.of(context).maybePop();
      });
      await player
          .open(
            streamUrl,
            headers: resolved.useYouTubeHeaders
                ? YouTubeStreamResolver.youtubeHeaders
                : null,
            volume: 100,
            audioLanguage: resolved.audioLanguage,
          )
          .timeout(_openTimeout);
      if (!mounted) {
        await player.dispose();
        return;
      }
      await player.resume();
      if (!mounted) {
        await player.dispose();
        return;
      }
      setState(() => _loading = false);
    } on TimeoutException {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.trailerTimedOut;
      });
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.playbackFailedForTrailer;
      });
    }
  }

  Future<void> _openTrailer() async {
    final resolved = await _resolveStreamUrl();
    final streamUrl = resolved.streamUrl;
    final sponsorBlockVideoId = resolved.sponsorBlockVideoId;
    final useYouTubeHeaders = resolved.useYouTubeHeaders;

    if (!mounted) return;

    if (streamUrl == null || streamUrl.isEmpty) {
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.unableToLoadTrailerStream;
      });
      return;
    }

    try {
      await YouTubeStreamResolver.preferAudioLanguage(
        _player!,
        resolved.audioLanguage,
      );
      // A single variant has none of the master's caption tracks, so captions
      // keep the full master.
      final media = _showCaptions
          ? Media(
              streamUrl,
              httpHeaders: useYouTubeHeaders
                  ? YouTubeStreamResolver.youtubeHeaders
                  : null,
            )
          : await YouTubeStreamResolver.previewMedia(
              _player!,
              streamUrl,
              youTube: useYouTubeHeaders,
              audioLanguage: resolved.audioLanguage,
            );
      if (!mounted) return;
      await YouTubeStreamResolver.showCaptions(
        _player!,
        _showCaptions,
        language: GetIt.instance<UserPreferences>().get(
          UserPreferences.defaultSubtitleLanguage,
        ),
      );
      await applyMpvClientCertificate(_player!, streamUrl);
      await _player!.open(media).timeout(_openTimeout);
      if (!mounted) return;
      unawaited(_showErrorOnceIdle(_player!));
      setState(() {
        _loading = false;
      });

      if (sponsorBlockVideoId != null && sponsorBlockVideoId.isNotEmpty) {
        _startSponsorBlockTracking(sponsorBlockVideoId);
      } else {
        _clearSponsorBlockTracking();
      }
    } on TimeoutException {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.trailerTimedOut;
      });
    } catch (_) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _loading = false;
        _error = l10n.playbackFailedForTrailer;
      });
    }
  }

  void _clearSponsorBlockTracking() {
    _sponsorBlockToken++;
    _sponsorBlockPositionSub?.cancel();
    _sponsorBlockPositionSub = null;
    _sponsorBlockSeekInFlight = false;
    _sponsorBlockSession.clear();
  }

  void _startSponsorBlockTracking(String videoId) {
    final player = _player;
    if (player == null) {
      _clearSponsorBlockTracking();
      return;
    }

    _clearSponsorBlockTracking();
    final token = ++_sponsorBlockToken;
    _sponsorBlockPositionSub = player.stream.position.listen((position) {
      _handleSponsorBlockPosition(position);
    });

    unawaited(() async {
      final segments = await _sponsorBlockService.fetchSegments(
        videoId,
        categories: sponsorBlockDefaultCategories,
      );
      if (!mounted || token != _sponsorBlockToken) {
        return;
      }
      _sponsorBlockSession.setSegments(segments);
    }());
  }

  void _handleSponsorBlockPosition(Duration position) {
    final player = _player;
    if (player == null || _sponsorBlockSeekInFlight) {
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
        await player.seek(skipTo);
      } catch (_) {
      } finally {
        _sponsorBlockSeekInFlight = false;
      }
    }());
  }

  /// Stops the trailer and leaves, once: the page stays mounted while it
  /// slides away, and a second pop then would take the page below with it.
  void _close() {
    if (_closed) return;
    _closed = true;
    // The app may be in the background by now, behind YouTube, where the page
    // isn't disposed of until the viewer comes back.
    _embeddedController.stop();
    _player?.stop();
    unawaited(_appleTvPlayer?.stop());
    if (mounted) Navigator.of(context).pop();
  }

  /// The trailer's YouTube id, for the button that hands it to YouTube. Null
  /// for one that isn't on YouTube.
  String? get _youTubeVideoId {
    final id = _resolvedVideoId();
    return id == null || id.isEmpty ? null : id;
  }

  /// Hands the trailer to the YouTube app, or the browser where there's none,
  /// and leaves the page so it doesn't play on behind.
  Future<void> _openOnYouTube(String videoId) async {
    if (_openingYouTube) return;
    _openingYouTube = true;
    final opened = await openYouTubeLink(
      Uri.https('www.youtube.com', '/watch', {'v': videoId}),
    ).catchError((_) => false);
    _openingYouTube = false;
    if (opened && mounted) _close();
  }

  bool get _showsEmbeddedPlayer =>
      (kIsWeb || _useEmbeddedYouTube) && _webVideoId != null;

  /// Whether Apple's preview player shows the trailer. It can pause, but has no
  /// way to seek.
  bool get _showsApplePlayer =>
      !kIsWeb &&
      !_showsEmbeddedPlayer &&
      PlatformDetection.useApplePreviewPlayer;

  /// Whether the page answers the remote and the keyboard itself. The
  /// embedded player has no controls they can reach, and neither has the
  /// stream player on a TV, whose controls are for a finger. A computer's
  /// stream player brings its own keys.
  bool get _handlesKeys =>
      _showsEmbeddedPlayer ||
      _showsApplePlayer ||
      (_player != null && PlatformDetection.isTV);

  void _togglePause() {
    // Nothing plays yet, so there is nothing to pause.
    if (_loading) return;
    if (_showsEmbeddedPlayer) {
      _embeddedController.togglePause();
      return;
    }
    if (_showsApplePlayer) {
      final player = _appleTvPlayer;
      if (player == null || _error != null) return;
      setState(() => _paused = !_paused);
      unawaited(_paused ? player.pause() : player.resume());
      return;
    }
    final player = _player;
    if (player == null) return;
    unawaited(() async {
      await player.playOrPause();
      if (mounted) setState(() => _paused = !player.state.playing);
    }());
  }

  void _seekBy(Duration offset) {
    if (_loading || _showsApplePlayer) return;
    if (_showsEmbeddedPlayer) {
      _embeddedController.seekBy(offset);
    } else {
      final player = _player;
      if (player == null) return;
      final duration = player.state.duration;
      var target = player.state.position + offset;
      if (duration > Duration.zero && target > duration - _endMargin) {
        target = duration - _endMargin;
      }
      unawaited(player.seek(target < Duration.zero ? Duration.zero : target));
    }
    _seekHintTimer?.cancel();
    setState(() => _seekHint = offset);
    _seekHintTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _seekHint = null);
    });
  }

  KeyEventResult _onVideoKey(FocusNode node, KeyEvent event) {
    if (!_handlesKeys || !event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (isActivateKey(event) ||
        (event is KeyDownEvent &&
            (key == LogicalKeyboardKey.mediaPlayPause ||
                (key == LogicalKeyboardKey.mediaPlay && _paused) ||
                (key == LogicalKeyboardKey.mediaPause && !_paused)))) {
      _togglePause();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.mediaRewind) {
      _seekBy(-_seekStep);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.mediaFastForward) {
      _seekBy(_seekStep);
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent && key == LogicalKeyboardKey.arrowUp) {
      (_youTubeVideoId != null ? _youTubeFocus : _backFocus).requestFocus();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  /// Down from the top bar goes back to the video, where the keys play,
  /// pause and seek it.
  KeyEventResult _onBarKey(FocusNode node, KeyEvent event) {
    if (!_handlesKeys ||
        event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.arrowDown) {
      return KeyEventResult.ignored;
    }
    _videoFocus.requestFocus();
    return KeyEventResult.handled;
  }

  /// In a browser the player's frame takes the clicks meant for a button drawn
  /// over it.
  Widget _overPlayer(Widget button) =>
      kIsWeb ? PointerInterceptor(child: button) : button;

  @override
  Widget build(BuildContext context) {
    final foldY = DeviceHinge.laptopFoldY(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            // Half open, the lower half of a folding phone lies flat.
            bottom: foldY == null ? 0 : foldY + DeviceHinge.creaseGap / 2,
            child: Focus(
              focusNode: _videoFocus,
              // A remote starts on the video, so OK pauses it rather than
              // leaving for YouTube.
              autofocus: true,
              canRequestFocus: _handlesKeys,
              onKeyEvent: _onVideoKey,
              child: ColoredBox(
                color: Colors.black,
                child: _showsEmbeddedPlayer
                    ? Center(
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: WebYouTubeTrailer(
                            videoId: _webVideoId!,
                            muted: false,
                            // A finger has no other way to pause or seek it.
                            showControls: PlatformDetection.isMobile,
                            showCaptions: _showCaptions,
                            loop: false,
                            onPlaybackStarted: _onEmbeddedPlaybackStarted,
                            onOpenedOutside: _close,
                            controller: _embeddedController,
                            onPausedChanged: (paused) {
                              if (mounted) setState(() => _paused = paused);
                            },
                            onEmbeddedUnavailable: _useEmbeddedYouTube
                                ? _fallBackToStreamPlayback
                                : null,
                            onAutoplayFailed: _useEmbeddedYouTube
                                ? _fallBackToStreamPlayback
                                : null,
                            autoplayTimeout: const Duration(seconds: 7),
                          ),
                        ),
                      )
                    : PlatformDetection.useApplePreviewPlayer
                    ? (_appleTvPlayer?.textureId != null
                          ? FittedBox(
                              fit: BoxFit.contain,
                              clipBehavior: Clip.hardEdge,
                              child: SizedBox(
                                width: 1920,
                                height: 1080,
                                child: Texture(
                                  textureId: _appleTvPlayer!.textureId!,
                                ),
                              ),
                            )
                          : const SizedBox.shrink())
                    : (_controller != null
                          ? Video(
                              key: _videoKey,
                              controller: _controller!,
                              wakelock: false,
                              controls: AdaptiveVideoControls,
                              fit: BoxFit.contain,
                              pauseUponEnteringBackgroundMode: false,
                              fill: Colors.black,
                            )
                          : const SizedBox.shrink()),
              ),
            ),
          ),
          if (_seekHint case final hint?)
            _PlayerHint(
              icon: hint.isNegative ? Icons.replay_10 : Icons.forward_10,
            )
          // A phone shows YouTube's own controls instead.
          else if (_paused && !PlatformDetection.isMobile)
            const _PlayerHint(icon: Icons.pause),
          if (_loading) const Center(child: CircularProgressIndicator()),
          if (_error != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          // Each button sits in its own corner. A bar across the top, even an
          // empty one, made the Android TV WebView draw the whole playing
          // trailer shrunk into the bar's box.
          SafeArea(
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: _onBarKey,
              child: Stack(
                children: [
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: _overPlayer(
                        IconButton(
                          focusNode: _backFocus,
                          icon: const AdaptiveIcon(
                            Icons.arrow_back,
                            color: Colors.white,
                          ),
                          onPressed: _close,
                        ),
                      ),
                    ),
                  ),
                  if (_youTubeVideoId case final videoId?)
                    Align(
                      alignment: AlignmentDirectional.topEnd,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _overPlayer(
                          _WatchOnYouTubeButton(
                            focusNode: _youTubeFocus,
                            onPressed: () => _openOnYouTube(videoId),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Opens the trailer in YouTube. It sits in the page's own bar, so a remote,
/// a mouse and a finger all reach it the same way, where YouTube's logo inside
/// the video only answered a finger, and opened YouTube's site in the player.
class _WatchOnYouTubeButton extends StatelessWidget {
  final FocusNode focusNode;
  final VoidCallback onPressed;

  const _WatchOnYouTubeButton({
    required this.focusNode,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onPressed,
      borderRadius: 22,
      disableScale: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/social/youtube.svg',
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                Color(0xFFFF0000),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'YouTube',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What a remote or a keyboard just did to the trailer, in the middle of it.
class _PlayerHint extends StatelessWidget {
  final IconData icon;

  const _PlayerHint({required this.icon});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.55),
            shape: BoxShape.circle,
          ),
          child: AdaptiveIcon(icon, size: 48, color: Colors.white),
        ),
      ),
    );
  }
}
