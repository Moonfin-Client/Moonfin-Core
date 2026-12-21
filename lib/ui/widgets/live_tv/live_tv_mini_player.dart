import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';

import '../../../playback/media_kit_player_backend.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../playback/prismatic_backend.dart';
import '../../screens/playback/hdr_overlay_capture.dart';
import '../aether_video_view.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../offline_aware_image.dart';

class LiveTvMiniPlayer extends StatefulWidget {
  final String? imageUrl;
  final String channelName;
  final String? channelNumber;
  final String? programTitle;
  final VoidCallback onActivate;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;
  final bool showLiveVideo;
  final ValueListenable<int?>? appleTvTextureId;

  /// When true the preview area is left fully transparent so a video surface
  /// rendered behind this widget shows through. Used by the in-player Live TV
  /// guide overlay, which draws the single player surface behind this focusable
  /// frame instead of duplicating it.
  final bool transparentPreview;

  const LiveTvMiniPlayer({
    super.key,
    this.imageUrl,
    required this.channelName,
    this.channelNumber,
    this.programTitle,
    required this.onActivate,
    this.focusNode,
    this.onKeyEvent,
    this.showLiveVideo = false,
    this.appleTvTextureId,
    this.transparentPreview = false,
  });

  @override
  State<LiveTvMiniPlayer> createState() => _LiveTvMiniPlayerState();
}

class _LiveTvMiniPlayerState extends State<LiveTvMiniPlayer> {
  final _manager = GetIt.instance<PlaybackManager>();
  // media_kit isn't registered on platforms that run a different backend, so
  // ask the container rather than listing them.
  final MediaKitPlayerBackend? _fallbackMediaKitBackend =
      GetIt.instance.isRegistered<MediaKitPlayerBackend>()
      ? GetIt.instance<MediaKitPlayerBackend>()
      : null;
  final _prefs = GetIt.instance<UserPreferences>();

  late FocusNode _effectiveFocusNode;
  bool _ownsFocusNode = false;
  bool _focused = false;
  StreamSubscription<PlayerBackend>? _backendSub;

  MediaKitPlayerBackend? get _activeMediaKitBackend {
    final backend = _manager.backend;
    return backend is MediaKitPlayerBackend ? backend : null;
  }

  Media3PlayerBackend? get _activeMedia3Backend {
    final backend = _manager.backend;
    return backend is Media3PlayerBackend ? backend : null;
  }

  @override
  void initState() {
    super.initState();
    _effectiveFocusNode = widget.focusNode ?? FocusNode();
    _ownsFocusNode = widget.focusNode == null;
    _effectiveFocusNode.addListener(_onFocusChanged);
    _backendSub = _manager.backendChangedStream.listen((_) {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void didUpdateWidget(covariant LiveTvMiniPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode == widget.focusNode) return;

    _effectiveFocusNode.removeListener(_onFocusChanged);
    if (_ownsFocusNode) {
      _effectiveFocusNode.dispose();
    }

    _effectiveFocusNode = widget.focusNode ?? FocusNode();
    _ownsFocusNode = widget.focusNode == null;
    _effectiveFocusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _backendSub?.cancel();
    _effectiveFocusNode.removeListener(_onFocusChanged);
    if (_ownsFocusNode) {
      _effectiveFocusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChanged() {
    if (!mounted) return;
    final hasFocus = _effectiveFocusNode.hasFocus;
    if (_focused != hasFocus) {
      setState(() => _focused = hasFocus);
    }
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) {
      return override;
    }

    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      if (event.logicalKey == LogicalKeyboardKey.select ||
          event.logicalKey == LogicalKeyboardKey.enter) {
        widget.onActivate();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final focusColor = ThemeRegistry.active.borders.focusBorder.color;
    final subtitle = widget.programTitle?.trim().isNotEmpty == true
        ? widget.programTitle!.trim()
        : widget.channelNumber == null || widget.channelNumber!.isEmpty
            ? widget.channelName
            : '${widget.channelNumber}  ${widget.channelName}';
    final texture = widget.appleTvTextureId;
    final clear =
        widget.transparentPreview ||
        (texture != null && texture.value == null && _engineUnder != null);

    return Focus(
      focusNode: _effectiveFocusNode,
      onKeyEvent: _handleKeyEvent,
      child: InkWell(
        onTap: widget.onActivate,
        borderRadius: AppRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          decoration: BoxDecoration(
            color: clear
                ? Colors.transparent
                : Colors.white.withValues(alpha: _focused ? 0.18 : 0.10),
            borderRadius: AppRadius.circular(12),
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.focusBorder.copyWith(
                color: _focused
                    ? focusColor
                    : ThemeRegistry.active.borders.cardBorder.color,
                width: _focused ? 2 : 1,
              ),
            ),
          ),
          child: ClipRRect(
            borderRadius: AppRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _buildPreviewSurface(),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black87],
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 8,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.channelName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: AppTypography.fontSizeMd,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: AppTypography.fontSizeSm,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.open_in_full_rounded,
                        size: 18,
                        color: Colors.white70,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreviewSurface() {
    if (widget.transparentPreview) {
      return const SizedBox.expand();
    }
    if (widget.showLiveVideo) {
      final liveSurface = _buildLiveVideoSurface();
      if (liveSurface != null) {
        return liveSurface;
      }
    }

    return _buildImageFallback();
  }

  Widget? _buildLiveVideoSurface() {
    // The native Apple player hands its picture over as a texture on iOS as
    // well, since its engine isn't the one the Aether view shows.
    final listenable = widget.appleTvTextureId;
    if (listenable != null) {
      return ValueListenableBuilder<int?>(
        valueListenable: listenable,
        builder: (context, textureId, _) {
          if (textureId == null) {
            return _buildEngineUnder(listenable) ?? _buildImageFallback();
          }
          return FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: 1280,
              height: 720,
              child: Texture(textureId: textureId),
            ),
          );
        },
      );
    }
    if (PlatformDetection.isAppleTV) return null;

    if (PlatformDetection.isIOS || PlatformDetection.isMacOS) {
      return const AetherVideoView();
    }

    // Live TV never plays on the engine, so Media3 takes it even while the
    // engine is current.
    if (_activeMedia3Backend != null ||
        (_activeMediaKitBackend == null && Media3PlayerBackend.plays(_prefs))) {
      return null;
    }

    final mediaKitBackend = _activeMediaKitBackend ?? _fallbackMediaKitBackend;
    if (mediaKitBackend == null) {
      return null;
    }
    if (PlatformDetection.useNativeVideoSurface) {
      return NativeVideoView(
        player: mediaKitBackend.player,
        fill: Colors.black,
        videoOutput: 'gpu',
        hardwareDecodingEnabled: _prefs.get(UserPreferences.hardwareDecoding),
      );
    }

    final controller = mediaKitBackend.videoController;
    if (controller == null) {
      return null;
    }

    return Video(
      controller: controller,
      wakelock: false,
      controls: NoVideoControls,
      fit: BoxFit.cover,
      fill: Colors.black,
      pauseUponEnteringBackgroundMode: false,
    );
  }

  /// The Prismatic Engine while it draws under the Flutter view, which leaves
  /// the native player no frames to hand this box.
  PrismaticBackend? get _engineUnder {
    final engine = _manager.backend;
    return engine is PrismaticBackend && engine.underlay.value ? engine : null;
  }

  /// Puts that engine under this box, in [owner]'s name so the guide can tell,
  /// and lets it go once the guide closes.
  Widget? _buildEngineUnder(Object owner) {
    final engine = _engineUnder;
    if (engine == null) return null;
    final pixelRatio = View.of(context).devicePixelRatio;
    final route = ModalRoute.of(context);
    return HdrVideoGeometry(
      followsPosition: true,
      // The player takes the picture back as the guide closes, while this box
      // can still move for a few frames.
      onGeometry: (rect) {
        if (route?.isActive ?? true) {
          engine.placeUnder(rect, by: owner, pixelRatio: pixelRatio);
        }
      },
      onDetached: () => engine.placeUnder(null, by: owner),
    );
  }

  Widget _buildImageFallback() {
    if (widget.imageUrl == null) {
      return Container(
        color: Colors.black,
        alignment: Alignment.center,
        child: const Icon(Icons.tv, color: Colors.white70, size: 28),
      );
    }

    return OfflineAwareImage(
      imageUrl: widget.imageUrl!,
      fit: BoxFit.cover,
      errorWidget: (_, _, _) => Container(
        color: Colors.black,
        alignment: Alignment.center,
        child: const Icon(Icons.tv, color: Colors.white70, size: 28),
      ),
    );
  }
}
