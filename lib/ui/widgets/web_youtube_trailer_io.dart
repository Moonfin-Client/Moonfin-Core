import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import '../../util/platform_detection.dart';
import 'web_youtube_trailer_controller.dart';
import 'web_youtube_trailer_link.dart';

bool _isNoCookieHost(String host) =>
    host == 'youtube-nocookie.com' || host.endsWith('.youtube-nocookie.com');

bool _isYouTubeHost(String host) =>
    host == 'youtu.be' ||
    host == 'youtube.com' ||
    host.endsWith('.youtube.com') ||
    _isNoCookieHost(host);

/// Where a tap in the embedded player is taking the viewer away from it, such
/// as the YouTube logo or the video's title, or null for a load the player
/// needs. [pageOrigin] is what the player page was loaded under.
@visibleForTesting
Uri? youTubeLinkLeavingPlayer(
  String url, {
  required bool isMainFrame,
  required String pageOrigin,
}) {
  final uri = Uri.tryParse(url);
  if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
    return null;
  }
  final host = uri.host.toLowerCase();
  final Uri link;
  if (isMainFrame) {
    final isPlayerPage =
        host == Uri.parse(pageOrigin).host &&
        (uri.path.isEmpty || uri.path == '/');
    if (isPlayerPage) return null;
    link = uri;
  } else {
    // A link meant for a new window can arrive as a frame load. Only one
    // that points at a video or a channel is a tap, not the embed itself.
    final leaves =
        host == 'youtu.be' ||
        (_isYouTubeHost(host) &&
            ['/watch', '/shorts/', '/channel/', '/@'].any(uri.path.startsWith));
    if (!leaves) return null;
    link = uri;
  }
  // The YouTube app only claims youtube.com links, not the no-cookie host the
  // embed runs on.
  return _isNoCookieHost(host)
      ? link.replace(host: 'www.youtube.com')
      : link;
}

enum _EmbeddedPlayerMode {
  manualIframe,
  unsupported,
}

class WebYouTubeTrailer extends StatefulWidget {
  final String videoId;
  final bool muted;
  final bool showControls;
  final bool showCaptions;
  final bool loop;
  final bool ignorePointer;

  /// Dormant mode for a kept-alive player: playback stops and the autoplay
  /// watchdog disarms, but the WebView stays booted for a fast next swap.
  /// The widget must first mount unsuspended.
  final bool suspended;
  final VoidCallback? onPlaybackStarted;
  final VoidCallback? onCompleted;
  final VoidCallback? onAutoplayFailed;
  final VoidCallback? onEmbeddedUnavailable;

  /// Runs once a tap in the player was handed over to YouTube, so the page
  /// can stop the trailer instead of playing it on behind the app.
  final VoidCallback? onOpenedOutside;

  /// Lets the page pause and seek the trailer, for a remote or a keyboard.
  final WebYouTubeTrailerController? controller;

  /// Runs when the trailer pauses (true) or plays again (false).
  final ValueChanged<bool>? onPausedChanged;
  final Duration autoplayTimeout;

  const WebYouTubeTrailer({
    super.key,
    required this.videoId,
    this.muted = true,
    this.showControls = false,
    this.showCaptions = false,
    this.loop = true,
    this.ignorePointer = false,
    this.suspended = false,
    this.onPlaybackStarted,
    this.onCompleted,
    this.onAutoplayFailed,
    this.onEmbeddedUnavailable,
    this.onOpenedOutside,
    this.controller,
    this.onPausedChanged,
    this.autoplayTimeout = const Duration(seconds: 3),
  });

  @override
  State<WebYouTubeTrailer> createState() => _WebYouTubeTrailerState();
}

class _WebYouTubeTrailerState extends State<WebYouTubeTrailer> {
  static const _jsChannelName = 'MoonfinYt';
  static const _bridgeName = '__moonfinYtBridge';
  static const _origin = 'https://www.youtube-nocookie.com';
  static const _playerElementId = 'moonfin-player';
  static const _stageElementId = 'moonfin-stage';
  // YouTube picks the quality from the player's pixel size, so a 1080p stage
  // gets 1080p trailers.
  static const _stageWidth = 1920;
  static const _stageHeight = 1080;
  // Amazon WebView's hardware video overlay follows the element's layout box
  // but not CSS transforms, so on Android TV the stage is sized to cover the
  // box instead of being scaled. The WebView's density still gives YouTube a
  // 1080p-sized player on a 1080p TV. Phones keep the scaled stage, since
  // their smaller box would get a lower quality.
  static bool get _layoutSizedStage =>
      PlatformDetection.isAndroid && !PlatformDetection.isMobile;
  static const _startupChromeMaskDuration = Duration(milliseconds: 700);

  WebViewController? _controller;
  Timer? _autoplayTimer;
  Timer? _startupChromeMaskTimer;

  bool _playbackStarted = false;
  bool _autoplayFailureReported = false;
  bool _embeddedUnavailableReported = false;
  bool _startupChromeMaskVisible = false;
  bool _openingLink = false;

  _EmbeddedPlayerMode get _playerMode {
    // Any platform with a system WebView renders through our own HTML; those
    // without one (e.g. tvOS) report unsupported so the caller falls back.
    if (WebViewPlatform.instance == null) {
      return _EmbeddedPlayerMode.unsupported;
    }
    return _EmbeddedPlayerMode.manualIframe;
  }

  @override
  void initState() {
    super.initState();
    _bindController(widget.controller);
    _initializePlayer();
  }

  void _bindController(WebYouTubeTrailerController? controller) {
    if (controller == null) return;
    bindWebYouTubeTrailerController(
      controller,
      owner: this,
      togglePause: () => _runBridge('togglePause()'),
      seekBy: (offset) => _runBridge('seekBy(${offset.inMilliseconds / 1000})'),
      stop: () => _runBridge('stop()'),
    );
  }

  void _unbindController(WebYouTubeTrailerController? controller) {
    if (controller == null) return;
    unbindWebYouTubeTrailerController(controller, owner: this);
  }

  void _runBridge(String call) {
    final controller = _controller;
    if (controller == null) return;
    unawaited(
      controller
          .runJavaScript('window.$_bridgeName?.$call;')
          .catchError((_) {}),
    );
  }

  @override
  void didUpdateWidget(covariant WebYouTubeTrailer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _unbindController(oldWidget.controller);
      _bindController(widget.controller);
    }

    if (_playerMode == _EmbeddedPlayerMode.unsupported) {
      _reportEmbeddedUnavailable();
      return;
    }

    // Suspension transitions take priority over other prop changes.
    if (!oldWidget.suspended && widget.suspended) {
      _resetPlaybackTracking();
      final controller = _controller;
      if (controller != null) {
        unawaited(
          controller
              .runJavaScript('window.$_bridgeName?.stop();')
              .catchError((_) {}),
        );
      }
      return;
    }
    if (oldWidget.suspended && !widget.suspended) {
      _resetPlaybackTracking();
      final controller = _controller;
      if (controller == null) {
        unawaited(_initializeController());
        return;
      }
      // Always reload here; the player was stopped, and consecutive items
      // can share a video id.
      unawaited(_loadVideoById(controller, widget.videoId));
      if (oldWidget.muted != widget.muted) {
        unawaited(_setMuted(controller, widget.muted));
      }
      return;
    }
    if (widget.suspended) {
      return;
    }

    final videoChanged = oldWidget.videoId != widget.videoId;
    final mutedChanged = oldWidget.muted != widget.muted;
    final controlsChanged = oldWidget.showControls != widget.showControls;
    final captionsChanged = oldWidget.showCaptions != widget.showCaptions;
    final loopChanged = oldWidget.loop != widget.loop;

    if (!videoChanged &&
        !mutedChanged &&
        !controlsChanged &&
        !captionsChanged &&
        !loopChanged) {
      return;
    }

    _resetPlaybackTracking();

    final controller = _controller;
    if (controller == null) {
      unawaited(_initializeController());
      return;
    }

    if (controlsChanged || captionsChanged || loopChanged) {
      unawaited(_loadHtml(controller));
      return;
    }

    if (videoChanged) {
      unawaited(_loadVideoById(controller, widget.videoId));
    }

    if (mutedChanged) {
      unawaited(_setMuted(controller, widget.muted));
    }
  }

  @override
  void dispose() {
    _unbindController(widget.controller);
    _autoplayTimer?.cancel();
    _startupChromeMaskTimer?.cancel();

    final controller = _controller;
    if (controller != null) {
      _controller = null;
      // Otherwise the WebView keeps playing after the widget is gone.
      unawaited(controller.loadRequest(Uri.parse('about:blank')));
    }

    super.dispose();
  }

  void _initializePlayer() {
    switch (_playerMode) {
      case _EmbeddedPlayerMode.manualIframe:
        unawaited(_initializeController());
        return;

      case _EmbeddedPlayerMode.unsupported:
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) {
            return;
          }
          _reportEmbeddedUnavailable();
        });
        return;
    }
  }

  void _resetPlaybackTracking() {
    _playbackStarted = false;
    _autoplayFailureReported = false;
    _embeddedUnavailableReported = false;
    _startupChromeMaskVisible = false;
    _autoplayTimer?.cancel();
    _startupChromeMaskTimer?.cancel();
  }

  Future<void> _initializeController() async {
    try {
      // iOS/macOS need inline playback with no user-gesture gate for muted
      // autoplay; otherwise the WebView blocks it and the caller falls back.
      final PlatformWebViewControllerCreationParams params =
          WebViewPlatform.instance is WebKitWebViewPlatform
              ? WebKitWebViewControllerCreationParams(
                  allowsInlineMediaPlayback: true,
                  mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
                )
              : const PlatformWebViewControllerCreationParams();

      final controller = WebViewController.fromPlatformCreationParams(params);

      controller
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..addJavaScriptChannel(
          _jsChannelName,
          onMessageReceived: _onJavaScriptMessage,
        )
        // Tapping the YouTube logo or the title used to open YouTube's site
        // inside this player, with no way back to the video.
        ..setNavigationDelegate(
          NavigationDelegate(onNavigationRequest: _onNavigationRequest),
        );

      // Android blocks autoplay until a user gesture unless disabled here.
      final platform = controller.platform;
      if (platform is AndroidWebViewController) {
        await platform.setMediaPlaybackRequiresUserGesture(false);
      }

      // macOS can't clear the WebView background, so it shows white until the
      // page paints. The black mask covers it there until playback starts.
      try {
        await controller.setBackgroundColor(const Color(0x00000000));
      } on UnimplementedError {
        _startupChromeMaskVisible = !widget.ignorePointer;
      }
      // Left while the WebView was starting: loading the trailer now would play
      // it with no page around it.
      if (!mounted) return;
      _controller = controller;

      await _loadHtml(controller);

      if (!mounted) {
        return;
      }
      setState(() {});
    } catch (_) {
      if (!mounted) return;
      _reportEmbeddedUnavailable();
    }
  }

  NavigationDecision _onNavigationRequest(NavigationRequest request) {
    final link = youTubeLinkLeavingPlayer(
      request.url,
      isMainFrame: request.isMainFrame,
      pageOrigin: _origin,
    );
    if (link == null) return NavigationDecision.navigate;
    // Only YouTube is worth leaving for. Any other site stays closed, as it
    // would take the player's place with no way back.
    if (_openingLink || !_isYouTubeHost(link.host)) {
      return NavigationDecision.prevent;
    }
    _openingLink = true;
    unawaited(() async {
      final opened = await openYouTubeLink(link).catchError((_) => false);
      _openingLink = false;
      if (opened && mounted) widget.onOpenedOutside?.call();
    }());
    return NavigationDecision.prevent;
  }

  Future<void> _loadHtml(WebViewController controller) async {
    await controller.loadHtmlString(_playerHtml, baseUrl: _origin);
    if (mounted) _restartAutoplayTimer();
  }

  Future<void> _loadVideoById(
    WebViewController controller,
    String videoId,
  ) async {
    try {
      final encodedVideoId = jsonEncode(videoId);
      await controller.runJavaScript(
        'window.$_bridgeName?.loadVideoById($encodedVideoId);',
      );
      _restartAutoplayTimer();
    } catch (_) {
      await _loadHtml(controller);
    }
  }

  Future<void> _setMuted(WebViewController controller, bool muted) async {
    final encodedMuted = muted ? 'true' : 'false';
    try {
      await controller.runJavaScript(
        'window.$_bridgeName?.setMuted($encodedMuted);',
      );
    } catch (_) {
      await _loadHtml(controller);
    }
  }

  void _onJavaScriptMessage(JavaScriptMessage message) {
    final payload = _decodeMessage(message.message);
    if (payload == null) {
      return;
    }

    final eventName = payload['event']?.toString();
    final data = payload['data'];

    // Events posted by the previous video can arrive after a swap; drop
    // state and error messages that carry a different video id.
    final eventVideoId = payload['videoId']?.toString();
    final isStaleEvent = eventVideoId != null &&
        eventVideoId.isNotEmpty &&
        eventVideoId != widget.videoId;

    switch (eventName) {
      case 'Ready':
        _restartAutoplayTimer();
        return;

      case 'StateChange' when isStaleEvent:
      case 'PlayerError' when isStaleEvent:
        return;

      case 'StateChange':
        final state = _parseInt(data);
        // 1 == YT.PlayerState.PLAYING, 0 == YT.PlayerState.ENDED,
        // 2 == YT.PlayerState.PAUSED
        if (state == 1 || state == 2) {
          widget.onPausedChanged?.call(state == 2);
        }
        if (state == 1) {
          _reportPlaybackStarted();
        } else if (state == 0 && !widget.loop) {
          // When looping is off the JS does not self-reload, so an ended
          // trailer means it is time to advance to the next slide.
          widget.onCompleted?.call();
        }
        return;

      case 'PlayerError':
        _handleYouTubeError(_parseInt(data));
        return;

      case 'AutoplayBlocked':
        _reportAutoplayFailed();
        return;

      default:
        return;
    }
  }

  Map<String, dynamic>? _decodeMessage(String rawMessage) {
    try {
      final decoded = jsonDecode(rawMessage);
      if (decoded is! Map) {
        return null;
      }

      return decoded.map<String, dynamic>((key, value) {
        return MapEntry(key.toString(), value);
      });
    } catch (_) {
      return null;
    }
  }

  int _parseInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    return int.tryParse(value?.toString() ?? '') ?? -1;
  }

  void _handleYouTubeError(int errorCode) {
    switch (errorCode) {
      case 100:
      case 101:
      case 105:
      case 150:
      case 152:
        _reportEmbeddedUnavailable();
        return;

      case 2:
      case 5:
      default:
        _reportAutoplayFailed();
        return;
    }
  }

  void _restartAutoplayTimer() {
    _autoplayTimer?.cancel();
    // A dormant player firing a bogus autoplay failure would globally
    // disable embedded YouTube.
    if (widget.suspended) {
      return;
    }
    if (widget.onAutoplayFailed == null ||
        widget.autoplayTimeout <= Duration.zero) {
      return;
    }

    _autoplayTimer = Timer(widget.autoplayTimeout, () {
      if (_playbackStarted || _autoplayFailureReported) {
        return;
      }
      _reportAutoplayFailed();
    });
  }

  void _reportPlaybackStarted() {
    if (_playbackStarted) {
      return;
    }

    _playbackStarted = true;
    _autoplayTimer?.cancel();
    _showStartupChromeMask();
    widget.onPlaybackStarted?.call();
  }

  void _showStartupChromeMask() {
    if (_playerMode != _EmbeddedPlayerMode.manualIframe || widget.ignorePointer) {
      return;
    }

    _startupChromeMaskTimer?.cancel();
    if (!_startupChromeMaskVisible && mounted) {
      setState(() {
        _startupChromeMaskVisible = true;
      });
    } else {
      _startupChromeMaskVisible = true;
    }

    _startupChromeMaskTimer = Timer(_startupChromeMaskDuration, () {
      if (!mounted) {
        return;
      }

      setState(() {
        _startupChromeMaskVisible = false;
      });
    });
  }

  void _reportAutoplayFailed() {
    if (_playbackStarted ||
        _autoplayFailureReported ||
        _embeddedUnavailableReported) {
      return;
    }

    _autoplayFailureReported = true;
    _autoplayTimer?.cancel();
    widget.onAutoplayFailed?.call();
  }

  void _reportEmbeddedUnavailable() {
    if (_embeddedUnavailableReported) {
      return;
    }

    _embeddedUnavailableReported = true;
    _autoplayTimer?.cancel();
    // This can be decided while the widget is still being built, and the
    // listener rebuilds its parent, so hand it back after the frame rather
    // than during one.
    final report = widget.onEmbeddedUnavailable;
    if (report == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => report());
  }

  String get _playerHtml {
    final pointerEvents = widget.ignorePointer ? 'none' : 'auto';
    final playerVars = <String, dynamic>{
      'cc_load_policy': widget.showCaptions ? 1 : 0,
      'controls': widget.showControls ? 1 : 0,
      'disablekb': 1,
      'enablejsapi': 1,
      'fs': 0,
      'iv_load_policy': 3,
      'loop': widget.loop ? 1 : 0,
      'modestbranding': 1,
      'mute': widget.muted ? 1 : 0,
      'origin': _origin,
      'widget_referrer': _origin,
      'playsinline': 1,
      'rel': 0,
      if (widget.loop) 'playlist': widget.videoId,
    };

    final channelName = jsonEncode(_jsChannelName);
    final bridgeName = jsonEncode(_bridgeName);
    final playerElementId = jsonEncode(_playerElementId);
    final stageElementId = jsonEncode(_stageElementId);
    final host = jsonEncode(_origin);
    final initialVideoId = jsonEncode(widget.videoId);
    final pointerEventsJson = jsonEncode(pointerEvents);
    final playerVarsJson = jsonEncode(playerVars);
    final stageWidth = _stageWidth;
    final stageHeight = _stageHeight;
    final layoutSizedStage = _layoutSizedStage;

    return '''
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta
      name="viewport"
      content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no"
    />
    <style>
      html,
      body {
        margin: 0;
        width: 100%;
        height: 100%;
        overflow: hidden;
        background: #000000;
      }
      #$_stageElementId {
        position: absolute;
        top: 0;
        left: 0;
        width: ${stageWidth}px;
        height: ${stageHeight}px;
        transform-origin: top left;
      }
      #$_playerElementId {
        width: 100%;
        height: 100%;
      }
    </style>
    <title>Moonfin YouTube Player</title>
  </head>
  <body>
    <script>
(() => {
  const channelName = $channelName;
  const bridgeName = $bridgeName;
  const playerElementId = $playerElementId;
  const stageElementId = $stageElementId;
  const host = $host;
  const pointerEvents = $pointerEventsJson;
  const playerVars = $playerVarsJson;
  const stageWidth = $stageWidth;
  const stageHeight = $stageHeight;
  const layoutSizedStage = $layoutSizedStage;

  let player = null;
  let currentVideoId = $initialVideoId;

  const postMessage = (event, data) => {
    // videoId is captured at post time so Dart can drop stale events posted
    // before a loadVideoById swap.
    const payload = JSON.stringify({
      event: event,
      data: data,
      videoId: currentVideoId
    });

    const channel = window[channelName];
    if (channel && typeof channel.postMessage === 'function') {
      channel.postMessage(payload);
      return;
    }

    const handler = window.webkit &&
        window.webkit.messageHandlers &&
        window.webkit.messageHandlers[channelName];
    if (handler && typeof handler.postMessage === 'function') {
      handler.postMessage(payload);
    }
  };

  const captionsOn = playerVars.cc_load_policy === 1;

  const applyMute = () => {
    if (!player) {
      return;
    }

    if (playerVars.mute === 1) {
      player.mute();
    } else {
      player.unMute();
    }
  };

  // cc_load_policy only decides whether captions are forced on. It cannot turn
  // them off when the viewer's YouTube default is on, so unload the caption
  // module directly when captions are disabled.
  const applyCaptions = () => {
    if (!player) {
      return;
    }
    try {
      if (captionsOn) {
        player.loadModule('captions');
        player.loadModule('cc');
      } else {
        player.unloadModule('captions');
        player.unloadModule('cc');
      }
    } catch (_) {}
  };

  const loadCurrentVideo = () => {
    if (!player || !currentVideoId) {
      return;
    }

    player.loadVideoById({ videoId: currentVideoId });
    applyMute();
    applyCaptions();
  };

  // Cover the box with the fixed-size stage (16:9), centered.
  const applyScale = () => {
    const stage = document.getElementById(stageElementId);
    if (!stage) {
      return;
    }
    const scale = Math.max(
      window.innerWidth / stageWidth,
      window.innerHeight / stageHeight
    );
    const tx = (window.innerWidth - stageWidth * scale) / 2;
    const ty = (window.innerHeight - stageHeight * scale) / 2;
    if (layoutSizedStage) {
      stage.style.width = (stageWidth * scale) + 'px';
      stage.style.height = (stageHeight * scale) + 'px';
      stage.style.left = tx + 'px';
      stage.style.top = ty + 'px';
      return;
    }
    stage.style.transform =
        'translate(' + tx + 'px, ' + ty + 'px) scale(' + scale + ')';
  };

  window[bridgeName] = {
    loadVideoById: function(videoId) {
      if (!videoId) {
        return;
      }

      currentVideoId = videoId;
      if (player) {
        loadCurrentVideo();
      }
    },
    setMuted: function(muted) {
      playerVars.mute = muted ? 1 : 0;
      applyMute();
    },
    stop: function() {
      if (!player) {
        // Ready hasn't fired yet, so drop the video or Ready would start it.
        currentVideoId = null;
        return;
      }
      // Mute first so audio dies immediately even if stopVideo lags.
      try { player.mute(); } catch (_) {}
      try { player.stopVideo(); } catch (_) {}
    },
    togglePause: function() {
      if (!player) {
        return;
      }
      try {
        // A playing trailer reports 3 while it buffers.
        const state = player.getPlayerState();
        if (state === 1 || state === 3) {
          player.pauseVideo();
        } else {
          player.playVideo();
        }
      } catch (_) {}
    },
    seekBy: function(seconds) {
      if (!player) {
        return;
      }
      try {
        const duration = player.getDuration() || 0;
        let target = (player.getCurrentTime() || 0) + seconds;
        // Short of the very end, which would end the trailer.
        if (duration > 0) {
          target = Math.min(target, duration - 1);
        }
        player.seekTo(Math.max(0, target), true);
      } catch (_) {}
    }
  };

  document.documentElement.style.pointerEvents = pointerEvents;
  document.body.style.pointerEvents = pointerEvents;
  document.body.style.margin = '0';
  document.body.style.width = '100%';
  document.body.style.height = '100%';

  const stageRoot = document.createElement('div');
  stageRoot.id = stageElementId;
  const playerRoot = document.createElement('div');
  playerRoot.id = playerElementId;
  stageRoot.appendChild(playerRoot);
  document.body.appendChild(stageRoot);
  applyScale();

  const scriptTag = document.createElement('script');
  scriptTag.src = 'https://www.youtube.com/iframe_api';
  document.head.appendChild(scriptTag);

  const previousOnReady = window.onYouTubeIframeAPIReady;
  window.onYouTubeIframeAPIReady = () => {
    if (typeof previousOnReady === 'function') {
      try {
        previousOnReady();
      } catch (_) {}
    }

    player = new YT.Player(playerElementId, {
      host: host,
      width: stageWidth,
      height: stageHeight,
      playerVars: playerVars,
      events: {
        // The video only loads here. Passing it to the constructor too would
        // load it twice.
        onReady: function() {
          postMessage('Ready', null);
          loadCurrentVideo();
        },
        onApiChange: function() {
          // The captions module reports itself here once it loads, which is the
          // only reliable moment to unload it before captions render.
          applyCaptions();
        },
        onStateChange: function(event) {
          postMessage('StateChange', event.data);

          if (event.data === 1) {
            applyCaptions();
          }
          if (event.data === 0 && playerVars.loop === 1) {
            loadCurrentVideo();
          }
        },
        onError: function(event) {
          postMessage('PlayerError', event.data);
        },
        onAutoplayBlocked: function() {
          postMessage('AutoplayBlocked', null);
        }
      }
    });
  };

  window.addEventListener('resize', applyScale);
})();
    </script>
  </body>
</html>
''';
  }

  @override
  Widget build(BuildContext context) {
    switch (_playerMode) {
      case _EmbeddedPlayerMode.manualIframe:
        final controller = _controller;
        if (controller == null) {
          return const SizedBox.shrink();
        }

        // The chrome mask only ever shows when the player is interactive, so
        // skip the wrapping Stack for the muted background preview.
        // Sized in the view's own points: a WebView that plays on a hardware
        // video overlay (Amazon WebView on Fire TV) draws the video at the
        // native view's size, so under TvUiScale it came out zoomed.
        final view = UnscaledPlatformView(
          child: WebViewWidget(controller: controller),
        );
        return IgnorePointer(
          ignoring: widget.ignorePointer,
          child:
              widget.ignorePointer ? view : _buildWithStartupChromeMask(view),
        );

      case _EmbeddedPlayerMode.unsupported:
        return const SizedBox.shrink();
    }
  }

  Widget _buildWithStartupChromeMask(Widget child) {
    return Stack(
      fit: StackFit.expand,
      children: [
        child,
        IgnorePointer(
          child: AnimatedOpacity(
            opacity: _startupChromeMaskVisible ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: const ColoredBox(color: Color(0xFF000000)),
          ),
        ),
      ],
    );
  }
}
