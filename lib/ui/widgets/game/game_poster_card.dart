import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/game_library.dart';
import '../../../util/game_artwork_cache.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/platform_detection.dart';
import '../bounded_network_image.dart';
import '../media_card.dart';
import 'game_card_focus_frame.dart';
import 'retro_artwork_shape.dart';

/// A box-art card for one game, with a seeded color + controller-icon fallback
/// for the many games that have no art, and a title caption. Always focusable
/// (d-pad / gamepad navigation works on every platform, not just TV). Shared by
/// the library grid and the detail screen's related rail.
///
/// Built on the same self-contained focus pattern as [MediaCard]: the card owns
/// its own [MouseRegion] + [Focus] + scale animation and draws exactly one focus
/// border (via [GameCardFocusFrame]). It deliberately does not use
/// `FocusableWrapper`, so there is no second, wrapper-drawn border to collide
/// with the frame.
class GamePosterCard extends StatefulWidget {
  const GamePosterCard({
    super.key,
    this.imageUrl,
    required this.title,
    required this.fileName,
    required this.seed,
    required this.onTap,
    this.width = 108,
    this.imageHeight,
    this.artworkSlotHeight,
    this.autofocus = false,
    this.focusColor,
    this.cardFocusExpansion = true,
    this.suppressFocusGlow = false,
    this.onFocus,
    this.onFocusLost,
    this.onHoverStart,
    this.onHoverEnd,
    this.focusNode,
    this.onKeyEvent,
    this.stopRightTraversal = false,
    this.loadArtwork = true,
    this.onArtworkLoadFinished,
    this.autoScroll = true,
    this.cacheManager,
    this.artwork,
    this.onArtworkError,
    this.externalIsFocused,
    this.focusGrowsDown = false,
  });

  final String? imageUrl;
  final String title;
  final String fileName;
  final String seed;
  final VoidCallback onTap;
  final double width;

  /// Art height; null is the portrait card.
  final double? imageHeight;

  /// Bottom-aligns the art in a slot this tall, so mixed shapes share a baseline.
  final double? artworkSlotHeight;
  final bool autofocus;
  final Color? focusColor;
  final bool cardFocusExpansion;
  final bool suppressFocusGlow;
  final VoidCallback? onFocus;
  final VoidCallback? onFocusLost;
  final VoidCallback? onHoverStart;
  final VoidCallback? onHoverEnd;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;
  final bool stopRightTraversal;
  final bool loadArtwork;
  final VoidCallback? onArtworkLoadFinished;
  final bool autoScroll;
  final BaseCacheManager? cacheManager;

  /// A protocol-2, bytes-backed artwork widget supplied by the owning screen.
  /// When present it replaces the legacy cache-manager URL path entirely.
  final Widget? artwork;
  final ValueChanged<Object>? onArtworkError;

  /// Set by a row that owns focus itself, like Home's. The card then takes no
  /// focus of its own.
  final bool? externalIsFocused;

  /// Keeps a focused card's top edge still, as [MediaCard.focusGrowsDown]
  /// does.
  final bool focusGrowsDown;

  @override
  State<GamePosterCard> createState() => _GamePosterCardState();
}

class _GamePosterCardState extends State<GamePosterCard> {
  bool _hovered = false;
  bool _focused = false;

  /// The highlight belongs to the input actually in use. A pointer resting on a
  /// card would otherwise keep it highlighted for as long as it sits there,
  /// leaving a second, stationary border while the d-pad moves focus elsewhere.
  ///
  /// Keyed on whether a pointer is *live* rather than on [InputModeTracker.of],
  /// because that stays pinned to keyboard on TV -- which would mean a mouse
  /// on a TV box could never highlight anything.
  bool _activeIn(bool pointerLive) => pointerLive ? _hovered : _focused;

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    // Screen-supplied handling (TV back-to-alpha, right-edge stop) wins first,
    // matching how FocusableWrapper honored its `onKeyEvent` override ahead of
    // its own defaults.
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) return override;

    // Fold the right-edge traversal stop into this single key path instead of a
    // separate `Shortcuts`/`DoNothingAndStopPropagationIntent` wrapper.
    if (widget.stopRightTraversal &&
        event.isActionable &&
        event.logicalKey.isRightKey) {
      return KeyEventResult.handled;
    }

    if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
      widget.onTap();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _handleFocusChange(bool hasFocus) {
    setState(() => _focused = hasFocus);
    if (hasFocus) {
      widget.onFocus?.call();
      if (widget.autoScroll) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollIntoView());
      }
    } else if (!_hovered) {
      widget.onFocusLost?.call();
    }
  }

  void _scrollIntoView() {
    if (!mounted) return;
    Scrollable.ensureVisible(
      context,
      alignment: 0.5,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pointerLive = InputModeTracker.pointerIsLive(context);
    final external = widget.externalIsFocused;
    final active = external == null || pointerLive
        ? _activeIn(pointerLive)
        : external;
    final scale = widget.cardFocusExpansion && active
        ? MediaCard.focusScale
        : 1.0;

    final card = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      child: RepaintBoundary(child: _buildCard(context, active, scale)),
    );
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _hovered = true);
        widget.onHoverStart?.call();
      },
      onExit: (_) {
        setState(() => _hovered = false);
        if (!_focused) widget.onHoverEnd?.call();
      },
      child: external != null
          ? card
          : Focus(
              focusNode: widget.focusNode,
              autofocus: widget.autofocus,
              onKeyEvent: _handleKeyEvent,
              onFocusChange: _handleFocusChange,
              child: card,
            ),
    );
  }

  Widget _buildCard(BuildContext context, bool active, double scale) {
    final url = widget.imageUrl;
    final borders = ThemeRegistry.active.borders;
    final baseTextStyle =
        Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);
    final titleStyle = baseTextStyle.copyWith(
      color: AppColorScheme.accentTitles
          ? AppColorScheme.accent
          : baseTextStyle.color,
      fontWeight: FontWeight.bold,
      fontSize: (baseTextStyle.fontSize ?? 12) + 1,
      shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
    );

    const duration = Duration(milliseconds: 150);
    final curve = PlatformDetection.isAppleTV
        ? Curves.easeOutCubic
        : Curves.linear;
    final artHeight =
        widget.imageHeight ??
        widget.width * RetroArtworkShape.portraitHeightRatio;
    Widget art = AnimatedScale(
      scale: scale,
      duration: duration,
      curve: curve,
      alignment: Alignment.bottomCenter,
      child: GameCardFocusFrame(
        active: active,
        focusColor: widget.focusColor,
        suppressFocusGlow: widget.suppressFocusGlow,
        child: SizedBox(
          width: widget.width,
          height: artHeight,
          child: ClipRRect(
            borderRadius: borders.cardRadius,
            child:
                !widget.loadArtwork || (url == null && widget.artwork == null)
                ? _Fallback(seed: widget.seed, iconSize: widget.width * 0.3)
                : Stack(
                    fit: StackFit.expand,
                    children: [
                      // Keep the seeded game fallback visible while artwork
                      // fetches and decodes for newly built rows.
                      _Fallback(
                        seed: widget.seed,
                        iconSize: widget.width * 0.3,
                      ),
                      if (widget.artwork != null)
                        widget.artwork!
                      else
                        BoundedNetworkImage(
                          imageUrl: url!,
                          cacheManager:
                              widget.cacheManager ?? gameArtworkCacheManager,
                          fit: BoxFit.cover,
                          maxWidth: 1024,
                          onLoadFinished: widget.onArtworkLoadFinished,
                          // The fallback underneath remains visible on error.
                          errorBuilder: (_, _, error) {
                            widget.onArtworkError?.call(error);
                            return const SizedBox.shrink();
                          },
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
    if (widget.artworkSlotHeight case final slot?) {
      art = SizedBox(
        height: slot,
        child: Align(alignment: Alignment.bottomCenter, child: art),
      );
    }

    final card = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // The single focus border + glow lives here and nowhere else.
        art,
        const SizedBox(height: 6),
        SizedBox(
          width: widget.width,
          child: Text(
            gameDisplayTitle(widget.title, widget.fileName),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: titleStyle,
          ),
        ),
      ],
    );
    if (!widget.focusGrowsDown) return card;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: artHeight * (scale - 1)),
      duration: duration,
      curve: curve,
      builder: (context, dy, child) =>
          Transform.translate(offset: Offset(0, dy), child: child),
      child: card,
    );
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.seed, required this.iconSize});

  final String seed;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: gameFallbackColor(seed),
      child: Center(
        child: Icon(
          Icons.videogame_asset,
          size: iconSize,
          color: AppColorScheme.onSurface.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}
