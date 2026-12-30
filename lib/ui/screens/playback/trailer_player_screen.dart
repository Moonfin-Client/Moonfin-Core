import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:playback_core/playback_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/sponsorblock_service.dart';
import '../../../data/services/youtube_stream_resolver.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/mpv_client_certificate.dart';
import '../../../playback/mpv_player_registry.dart';
import '../../../playback/prismatic_backend.dart';
import '../../../playback/prismatic_preview_player.dart';
import '../../../playback/texture_preview_player.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/trailer_controls.dart';
import '../../widgets/web_youtube_trailer.dart';

class TrailerPlayerScreen extends StatefulWidget {
  final String? videoId;
  final String? trailerUrl;

  const TrailerPlayerScreen({super.key, this.videoId, this.trailerUrl});

  @override
  State<TrailerPlayerScreen> createState() => _TrailerPlayerScreenState();
}

class _TrailerPlayerScreenState extends State<TrailerPlayerScreen> {
  static const _openTimeout = Duration(seconds: 12);

  Player? _player;
  VideoController? _controller;
  TexturePreviewPlayer? _texturePlayer;
  StreamSubscription<void>? _textureCompletedSub;
  final _sponsorBlock = SponsorBlockSkipper();
  bool _loading = true;
  String? _error;
  final _videoKey = GlobalKey<VideoState>();
  String? _webVideoId;
  bool _useEmbeddedYouTube = false;
  bool _embedFallbackTriggered = false;
  final _screensaverController = GetIt.instance<ScreensaverController>();
  final _prefs = GetIt.instance<UserPreferences>();
  late final _showCaptions = _prefs.get(
    UserPreferences.mediaBarTrailerCaptions,
  );

  bool get _supportsEmbeddedYouTubePlatform {
    return (PlatformDetection.isAndroid || PlatformDetection.isApple) &&
        !PrismaticBackend.pickedIn(_prefs);
  }

  @override
  void initState() {
    super.initState();
    // Keep the screen awake and the screensaver disarmed while a trailer plays,
    // matching the other full-screen players.
    _screensaverController.setPlaybackActive(true);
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
    if (usesTexturePreviewPlayer(_prefs)) {
      unawaited(_openTextureTrailer());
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
    if (!mounted || _embedFallbackTriggered || !_useEmbeddedYouTube) {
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
    _sponsorBlock.stop();
    _textureCompletedSub?.cancel();
    unawaited(_texturePlayer?.dispose());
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

  Future<void> _openTextureTrailer() async {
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
      final player = createTexturePreviewPlayer(_prefs);
      _texturePlayer = player;
      _textureCompletedSub = player.completedStream.listen((_) {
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
      if (_showCaptions && player is PrismaticPreviewPlayer) {
        unawaited(_loadCaptions(player, streamUrl));
      }
      unawaited(
        _sponsorBlock.start(
          resolved.sponsorBlockVideoId,
          player.positionStream,
          player.seek,
        ),
      );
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

  Future<void> _loadCaptions(PrismaticPreviewPlayer player, String url) async {
    final captions = await YouTubeStreamResolver.captionsAddress(
      url,
      language: _prefs.get(UserPreferences.defaultSubtitleLanguage),
    );
    if (!mounted || captions == null) return;
    player.showSubtitles(captions, YouTubeStreamResolver.youtubeHeaders);
  }

  Future<void> _openTrailer() async {
    final resolved = await _resolveStreamUrl();
    final streamUrl = resolved.streamUrl;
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
        language: _prefs.get(UserPreferences.defaultSubtitleLanguage),
      );
      await applyMpvClientCertificate(_player!, streamUrl);
      await _player!.open(media).timeout(_openTimeout);
      if (!mounted) return;
      unawaited(_showErrorOnceIdle(_player!));
      setState(() {
        _loading = false;
      });

      unawaited(
        _sponsorBlock.start(
          resolved.sponsorBlockVideoId,
          _player!.stream.position,
          _player!.seek,
        ),
      );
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: Colors.black,
              child: ((kIsWeb || _useEmbeddedYouTube) && _webVideoId != null)
                  ? Center(
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: WebYouTubeTrailer(
                          videoId: _webVideoId!,
                          muted: false,
                          showCaptions: _showCaptions,
                          loop: false,
                          onPlaybackStarted: _onEmbeddedPlaybackStarted,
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
                        : _texturePlayer?.buildView(fit: BoxFit.contain)),
            ),
          ),
          if (_texturePlayer case final PrismaticPreviewPlayer player
              when !_loading && _error == null && !PlatformDetection.isTV)
            Positioned.fill(child: TrailerControls(player: player)),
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
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: IconButton(
                  icon: const AdaptiveIcon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    _player?.stop();
                    unawaited(_texturePlayer?.stop());
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
