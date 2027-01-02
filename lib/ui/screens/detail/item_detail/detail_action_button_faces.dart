part of '../item_detail_screen.dart';

class PersonalRatingActionIcon extends StatelessWidget {
  final PersonalRatingStyle style;
  final int intervals;
  final double? rating;
  final bool? likes;
  final double size;
  final Color color;

  const PersonalRatingActionIcon({
    super.key,
    required this.style,
    required this.intervals,
    required this.rating,
    required this.likes,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      PersonalRatingStyle.thumbs => Icon(
        likes == null
            ? Icons.thumb_up_outlined
            : (likes! ? Icons.thumb_up : Icons.thumb_down),
        color: color,
        size: size * 0.85,
      ),
      PersonalRatingStyle.stars => _StarFillIcon(
        fill: ((rating ?? 0).clamp(0, 10) / 10).toDouble(),
        size: size * 0.82,
        color: color,
      ),
      PersonalRatingStyle.numeric => Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            rating == null
                ? '–'
                : formatPersonalRatingBadge(
                    rating!,
                    PersonalRatingStyle.numeric,
                    intervals,
                  ),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.58,
              height: 1,
            ),
          ),
          Text(
            ' / 10',
            style: TextStyle(
              color: color.withValues(alpha: 0.82),
              fontWeight: FontWeight.w700,
              fontSize: size * 0.28,
              height: 1,
            ),
          ),
        ],
      ),
    };
  }
}

class _StarFillIcon extends StatelessWidget {
  final double fill;
  final double size;
  final Color color;

  const _StarFillIcon({
    required this.fill,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // A linear fill is imperceptible at this button size: 1/5 looks empty and
    // 4/5 looks full because the missing portion falls into a star point.
    // Keep exact empty/full endpoints, but pull intermediate values toward the
    // middle so every saved rating remains visually distinguishable.
    final visualFill = fill == 0
        ? 0.0
        : fill == 1
        ? 1.0
        : 0.5 + (fill - 0.5) * 0.3;
    if (visualFill == 0) {
      return Icon(Icons.star_border, color: color, size: size);
    }
    if (visualFill == 1) {
      return Icon(Icons.star, color: color, size: size);
    }
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Icon(Icons.star_border, color: color, size: size),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                color,
                color,
                color.withValues(alpha: 0),
                color.withValues(alpha: 0),
              ],
              stops: [0, visualFill, visualFill, 1],
            ).createShader(bounds),
            child: Icon(Icons.star, color: Colors.white, size: size),
          ),
        ],
      ),
    );
  }
}

class _FrostedButtonFace extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final bool isPrimary;
  final bool isLabeled;
  final bool isActive;
  final Color? activeColor;
  final bool focused;

  /// A phone has no focus to show the label for, and less room.
  final bool compact;

  /// Play takes its own row, with the circles under it.
  final bool fill;

  const _FrostedButtonFace({
    required this.label,
    required this.icon,
    required this.iconBuilder,
    required this.isPrimary,
    required this.isLabeled,
    required this.isActive,
    required this.activeColor,
    required this.focused,
    required this.compact,
    required this.fill,
  });

  @override
  State<_FrostedButtonFace> createState() => _FrostedButtonFaceState();
}

class _FrostedButtonFaceState extends State<_FrostedButtonFace> {
  // The label is drawn in the overlay, since the glass under the toolbar
  // clips anything that reaches past it.
  final _tip = OverlayPortalController();
  final _link = LayerLink();

  @override
  void initState() {
    super.initState();
    _tip.show();
  }

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 180);
    final focused = widget.focused;
    final compact = widget.compact;
    final size = compact ? 46.0 : 60.0;

    if (widget.isPrimary || widget.isLabeled) {
      // Filled in the accent until it has focus. The circles beside it have
      // no fill of their own to match, so Play keeps one on the glass.
      final ink = focused
          ? AppColorScheme.onButtonFocused
          : widget.isPrimary
          ? AppColorScheme.onAccent
          : AppColorScheme.onButtonNormal;
      return AnimatedScale(
        scale: focused ? 1.06 : 1,
        duration: duration,
        child: AnimatedContainer(
          duration: duration,
          height: compact ? 48 : size,
          width: widget.fill ? double.infinity : null,
          constraints: BoxConstraints(minWidth: compact ? 140 : 200),
          margin: widget.isPrimary || widget.fill
              ? null
              : const EdgeInsets.symmetric(horizontal: 4),
          padding: EdgeInsets.symmetric(horizontal: compact ? 20 : 28),
          decoration: BoxDecoration(
            color: focused
                ? AppColorScheme.buttonFocused
                : widget.isPrimary
                ? AppColorScheme.accent
                : AppColorScheme.buttonFocused.withValues(alpha: 0.14),
            borderRadius: AppRadius.circular(size / 2),
            boxShadow: [
              if (focused)
                BoxShadow(
                  color: AppColorScheme.buttonFocused.withValues(alpha: 0.3),
                  spreadRadius: 4,
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AdaptiveIcon(
                widget.icon ?? Icons.play_arrow,
                color: ink,
                size: 22,
              ),
              const SizedBox(width: 8),
              // Capped rather than flexible, so the toolbar can measure it.
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: compact ? 17 : 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final Color color;
    if (widget.isActive && widget.icon == Icons.favorite) {
      color = const Color(0xFFFF375F);
    } else if (widget.isActive) {
      color = widget.activeColor ?? AppColorScheme.accent;
    } else {
      color = AppColorScheme.onButtonNormal;
    }
    final face = AnimatedScale(
      scale: focused ? 1.12 : 1,
      duration: duration,
      child: AnimatedContainer(
        duration: duration,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColorScheme.buttonFocused.withValues(
            alpha: focused ? 0.32 : 0,
          ),
        ),
        child: Center(
          child: widget.iconBuilder != null
              ? widget.iconBuilder!(30, color)
              : AdaptiveIcon(
                  widget.icon!,
                  color: color,
                  size: compact ? 22 : 25,
                ),
        ),
      ),
    );
    if (compact) return face;

    return OverlayPortal(
      controller: _tip,
      overlayChildBuilder: (context) => Align(
        alignment: Alignment.topLeft,
        child: CompositedTransformFollower(
          link: _link,
          showWhenUnlinked: false,
          targetAnchor: Alignment.topCenter,
          followerAnchor: Alignment.bottomCenter,
          offset: const Offset(0, -16),
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: focused ? 1 : 0,
              duration: duration,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColorScheme.surface.withValues(alpha: 0.95),
                  borderRadius: AppRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x59000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  widget.label,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      child: CompositedTransformTarget(link: _link, child: face),
    );
  }
}

/// Width of a phone action tile: its circle plus the label underneath.
const double _kMobileActionTileWidth = 66;

/// The label under a phone action tile. One slightly too long shrinks to stay
/// on one line, and a longer one, as many translations are, takes a second.
class _MobileTileLabel extends StatelessWidget {
  final String label;
  final TextStyle? style;

  const _MobileTileLabel(this.label, {required this.style});

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: _wrapWidth(context)),
      child: Text(label, style: style, textAlign: TextAlign.center),
    ),
  );

  /// The least width that holds [label] in two lines, so it shrinks as little
  /// as possible, or no limit when one line reads well enough. The text engine
  /// picks the break, as not every language puts spaces between words.
  double _wrapWidth(BuildContext context) {
    var textStyle = DefaultTextStyle.of(context).style.merge(style);
    if (MediaQuery.boldTextOf(context)) {
      textStyle = textStyle.copyWith(fontWeight: FontWeight.bold);
    }
    final painter = TextPainter(
      text: TextSpan(text: label, style: textStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      locale: Localizations.maybeLocaleOf(context),
      maxLines: 2,
    )..layout();
    final oneLine = painter.width;
    var width = double.infinity;
    if (oneLine > _kMobileActionTileWidth * 1.25) {
      // Any narrower than the longest word would split it.
      width = [
        _kMobileActionTileWidth,
        painter.minIntrinsicWidth.ceilToDouble(),
        oneLine / 2,
      ].reduce(math.max);
      painter.layout(maxWidth: width);
      while (painter.didExceedMaxLines && width < oneLine) {
        width += 4;
        painter.layout(maxWidth: width);
      }
    }
    painter.dispose();
    return width;
  }
}

class _DetailActionButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool isActive;
  final Color? activeColor;
  final Color? neonAccentColor;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool suppressAutoScrollToTop;

  /// In the "modern" detail style this button is rendered as the high-contrast
  /// primary Play pill. Secondary buttons render as circular icon buttons.
  final bool isPrimary;

  /// Shows its label next to the icon at all times, for an action an icon
  /// alone wouldn't explain. Only the "modern" detail styles need it, since
  /// the classic one labels every button.
  final bool isLabeled;

  const _DetailActionButton({
    required this.label,
    this.icon,
    this.iconBuilder,
    required this.onPressed,
    this.onLongPress,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.isActive = false,
    this.activeColor,
    this.neonAccentColor,
    this.focusNode,
    this.autofocus = false,
    this.suppressAutoScrollToTop = false,
    this.isPrimary = false,
    this.isLabeled = false,
  });

  @override
  State<_DetailActionButton> createState() => _DetailActionButtonState();
}

class _DetailActionButtonState extends State<_DetailActionButton>
    with FocusStateMixin {
  Timer? _longPressTimer;
  bool _longPressFired = false;
  bool _selectDownSeen = false;

  @override
  void dispose() {
    _longPressTimer?.cancel();
    super.dispose();
  }

  /// Modern detail style. Phones show every button as a circle with its label
  /// underneath, except portrait Play, which spans the width as a pill. Larger
  /// screens show circles that grow their label while focused, and show it in
  /// a tooltip while hovered.
  Widget _buildModernChild(
    BuildContext context, {
    required bool isMobile,
    required bool showHighlight,
    required bool focusShown,
    required Color focusColor,
    required Color iconColor,
    required Color labelColor,
  }) {
    final host = context.findAncestorWidgetOfExactType<DetailActionButtons>();
    if (host?.marqueeStyle ?? false) {
      return MarqueeButtonFace(
        label: widget.label,
        icon: widget.icon,
        iconBuilder: widget.iconBuilder,
        isPrimary: widget.isPrimary,
        isActive: widget.isActive,
        activeColor: widget.activeColor,
        focused: showHighlight,
        stub: host!.marqueeStub,
      );
    }
    if (host?.frosted ?? false) {
      return _FrostedButtonFace(
        label: widget.label,
        icon: widget.icon,
        iconBuilder: widget.iconBuilder,
        isPrimary: widget.isPrimary,
        isLabeled: widget.isLabeled,
        isActive: widget.isActive,
        activeColor: widget.activeColor,
        focused: showHighlight,
        compact: isMobile,
        fill: host!.fullWidthPrimary,
      );
    }
    final labelUnder = host?.labelsUnderCircles ?? false;
    // With the circles' labels under them, Play keeps its own in the pill.
    final labeledPill =
        widget.isLabeled || (widget.isPrimary && labelUnder);
    // Only focus grows a circle. A hovered one that no longer fit its line
    // would wrap to the next, out from under the pointer, then shrink and wrap
    // back.
    final isExpanded = labeledPill || (focusShown && !labelUnder);
    final scale = _modernButtonScale(context);

    // Portrait spans the primary Play full width, with the circular secondary
    // actions wrapping beneath. Landscape keeps it content-width, inline with
    // them.
    final fullWidth =
        (widget.isPrimary || widget.isLabeled) &&
        (host?.fullWidthPrimary ?? false);
    final double height = isMobile
        ? (fullWidth ? 50.0 : 48.0)
        : (widget.isPrimary ? 54.0 : 52.0) * scale;

    // Only a compact layout, which has no focus to show, keeps Play filled
    // with the accent. Everywhere else it looks like the buttons beside it
    // until it has focus, or a white accent would read as focused next to the
    // one that is.
    final accentPrimary = widget.isPrimary && isMobile;

    if (fullWidth) {
      final fg = showHighlight
          ? AppColorScheme.onButtonFocused
          : (accentPrimary ? AppColorScheme.onAccent : labelColor);
      final heartColor = (widget.icon == Icons.favorite && widget.isActive)
          ? const Color(0xFFE50914)
          : fg;
      Widget pill({required bool fills}) => Container(
        height: height,
        width: fills ? double.infinity : null,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: showHighlight
              ? AppColorScheme.buttonFocused
              : (accentPrimary
                    ? AppColorScheme.accent
                    : Colors.white.withValues(alpha: 0.06)),
          borderRadius: AppRadius.circular(height / 2),
          border: Border.all(
            color: showHighlight
                ? focusColor
                : (accentPrimary
                      ? Colors.transparent
                      : AppColorScheme.onSurface.withValues(alpha: 0.35)),
            width: showHighlight || accentPrimary ? 3 : 1.5,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AdaptiveIcon(
                widget.icon ?? Icons.play_arrow,
                color: heartColor,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                widget.label,
                maxLines: 1,
                softWrap: false,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
      );
      // The scrolling row has no width to fill.
      return LayoutBuilder(
        builder: (_, constraints) => pill(fills: constraints.hasBoundedWidth),
      );
    }

    final containerColor = showHighlight
        ? AppColorScheme.buttonFocused
        : (accentPrimary
              ? AppColorScheme.accent
              : (widget.isActive
                    ? (widget.activeColor ?? AppColorScheme.accent).withValues(
                        alpha: 0.18,
                      )
                    : Colors.white.withValues(alpha: 0.06)));

    final borderColor = showHighlight
        ? focusColor
        : (accentPrimary
              ? Colors.transparent
              : AppColorScheme.onSurface.withValues(alpha: 0.35));

    final iconWidget = widget.isPrimary
        ? AdaptiveIcon(
            widget.icon ?? Icons.play_arrow,
            color: (widget.icon == Icons.favorite && widget.isActive)
                ? const Color(0xFFE50914)
                : (accentPrimary && !showHighlight
                      ? AppColorScheme.onAccent
                      : iconColor),
            size: 24 * scale,
          )
        : (widget.iconBuilder != null
              ? widget.iconBuilder!(36 * scale, iconColor)
              : AdaptiveIcon(
                  widget.icon!,
                  color: (widget.icon == Icons.favorite && widget.isActive)
                      ? const Color(0xFFE50914)
                      : iconColor,
                  size: 24 * scale,
                ));

    if (isMobile) {
      // Vertical tile: circular icon with its label always shown underneath.
      return SizedBox(
        width: _kMobileActionTileWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: height,
              height: height,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: containerColor,
                border: Border.all(
                  color: borderColor,
                  width: showHighlight ? 2.5 : 1.5,
                ),
              ),
              child: Center(child: iconWidget),
            ),
            const SizedBox(height: 6),
            _MobileTileLabel(
              widget.label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: labelColor,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
          ],
        ),
      );
    }

    final double minWidth = height;
    // Play gets the room for a label like "Resume from 1h 12m" without
    // scrolling it, since it holds focus while the page is read.
    final double maxWidth = isExpanded
        ? (widget.isPrimary || widget.isLabeled ? 280.0 : 200.0) * scale
        : height;
    final double maxLabelWidth =
        (maxWidth -
                (isExpanded ? 22.0 * scale : 0.0) -
                (showHighlight ? 5.0 : 3.0) -
                (height - 4) -
                6.0 * scale)
            .clamp(0.0, maxWidth);

    final circle = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      height: height,
      constraints: BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
      padding: EdgeInsets.only(
        left: isExpanded ? 6 * scale : 0,
        right: isExpanded ? 16 * scale : 0,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.circular(height / 2),
        color: containerColor,
        border: Border.all(
          color: borderColor,
          width: showHighlight ? 2.5 : 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.circular(height / 2),
        clipBehavior: Clip.hardEdge,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: height - 4, // keep icon centered when collapsed
                child: Center(child: iconWidget),
              ),
              if (isExpanded && widget.label.isNotEmpty) ...[
                SizedBox(width: 6 * scale),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxLabelWidth),
                  child: MarqueeText(
                    text: widget.label,
                    maxPasses: 1,
                    style:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          height: 1.1,
                        ) ??
                        TextStyle(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          height: 1.1,
                        ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    // The tooltip stays while focused, since taking it away would rebuild the
    // circle and skip its grow animation.
    if (!labelUnder) {
      return widget.label.isEmpty
          ? circle
          : Tooltip(
              message: widget.label,
              triggerMode: TooltipTriggerMode.manual,
              child: circle,
            );
    }

    // The label's space is kept even with nothing in it, so the row doesn't
    // shift as focus moves along it. A long label stays centered under its
    // circle.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        circle,
        SizedBox(height: 6 * scale),
        SizedBox(
          width: height,
          height: 16 * scale,
          child: OverflowBox(
            maxWidth: 160 * scale,
            child: Text(
              showHighlight && !labeledPill ? widget.label : '',
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColorScheme.onBackground,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  bool _tryFocusSidebar() {
    if (GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) !=
        NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  /// Brings the page back to its top. A theme's layout can put the buttons
  /// below the first screen, and there the page scrolls only far enough to
  /// show this one.
  void _scrollToTopOnFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ScrollableState? verticalScrollable;
      context.visitAncestorElements((element) {
        if (element is StatefulElement && element.state is ScrollableState) {
          final state = element.state as ScrollableState;
          if (state.position.axis == Axis.vertical) {
            verticalScrollable = state;
            return false;
          }
        }
        return true;
      });
      if (verticalScrollable == null) return;
      final position = verticalScrollable!.position;
      final button = context.findRenderObject();
      final page = verticalScrollable!.context.findRenderObject();
      if (button is! RenderBox || page is! RenderBox) return;
      final top =
          button.localToGlobal(Offset.zero, ancestor: page).dy +
          position.pixels;
      final bottom = top + button.size.height;
      const clearance = 32.0;
      var target = position.minScrollExtent;
      if (bottom > position.viewportDimension) {
        final lowest = bottom + clearance - position.viewportDimension;
        final highest = top - clearance;
        target = position.pixels < lowest
            ? math.min(lowest, position.maxScrollExtent)
            : math.min(position.pixels, highest);
      }
      if (position.pixels == target) return;
      position.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  bool _moveHorizontalFocus({required bool forward}) {
    final current = widget.focusNode ?? Focus.of(context);
    final moved = forward
        ? FocusScope.of(context).nextFocus()
        : FocusScope.of(context).previousFocus();
    if (!moved) {
      if (!forward) {
        _tryFocusSidebar();
      }
      return true;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final primary = FocusManager.instance.primaryFocus;
      final inActionButtons =
          primary?.context
                  ?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
              null ||
          primary?.context?.findAncestorWidgetOfExactType<_AlbumActions>() !=
              null;
      if (!inActionButtons) {
        if (forward) {
          current.requestFocus();
        } else {
          _tryFocusSidebar();
        }
      }
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final accentTitles = AppColorScheme.accentTitles;
    final outlinePanels = AppColorScheme.outlinePanels;
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );
    final nodeHasFocus = widget.focusNode?.hasFocus ?? false;
    // Focus only shows while the keys are driving, or the Play button that
    // takes focus on arrival would stay lit beside whatever the mouse hovers.
    final focusShown = InputModeTracker.showFocusVisuals(
      context,
      focused || nodeHasFocus,
    );
    final showHighlight = hovered || focusShown;
    final modern =
        context
            .findAncestorWidgetOfExactType<DetailActionButtons>()
            ?.modernStyle ??
        false;

    final activeColor = widget.isActive ? widget.activeColor : null;
    final neonAccent = widget.neonAccentColor ?? AppColorScheme.onSurface;
    final iconColor = showHighlight
        ? AppColorScheme.onButtonFocused
        : (widget.isActive
              ? (widget.activeColor ??
                    (accentTitles ? neonAccent : AppColorScheme.onButtonNormal))
              : (accentTitles ? neonAccent : AppColorScheme.onButtonNormal));
    final showLabelInside = modern && !isMobile;
    final labelColor = (showHighlight && showLabelInside)
        ? AppColorScheme.onButtonFocused
        : (accentTitles ? neonAccent : AppColorScheme.onButtonNormal);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: (focused) {
          setFocused(focused);
          if (focused) {
            if (!widget.suppressAutoScrollToTop) {
              _scrollToTopOnFocus();
            }
            widget.onFocused?.call();
          }
        },
        onKeyEvent: (_, event) {
          // Marquee's strip while a new pick loads: nothing to press yet.
          if (MarqueeHold.of(context) &&
              (event.logicalKey.isSelectKey ||
                  event.logicalKey.isContextMenuKey ||
                  isActivateKey(event))) {
            return KeyEventResult.handled;
          }
          final isNavigationEvent =
              event is KeyDownEvent || event is KeyRepeatEvent;
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowRight) {
            if (widget.onArrowRight != null) {
              widget.onArrowRight!();
              return KeyEventResult.handled;
            }
            return _moveHorizontalFocus(forward: true)
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            if (widget.onArrowLeft != null) {
              widget.onArrowLeft!();
              return KeyEventResult.handled;
            }
            return _moveHorizontalFocus(forward: false)
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onArrowUp != null) {
            widget.onArrowUp!();
            return KeyEventResult.handled;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowDown &&
              widget.onArrowDown != null) {
            widget.onArrowDown!();
            return KeyEventResult.handled;
          }
          if (widget.onLongPress != null) {
            if (event.logicalKey.isContextMenuKey) {
              if (event is KeyDownEvent) {
                widget.onLongPress!();
              }
              return KeyEventResult.handled;
            }
            if (event.logicalKey.isSelectKey) {
              if (event is KeyDownEvent) {
                _selectDownSeen = true;
                _longPressFired = false;
                _longPressTimer?.cancel();
                _longPressTimer = Timer(const Duration(milliseconds: 500), () {
                  _longPressFired = true;
                  widget.onLongPress?.call();
                });
                return KeyEventResult.handled;
              }
              if (event is KeyRepeatEvent) {
                return _selectDownSeen
                    ? KeyEventResult.handled
                    : KeyEventResult.ignored;
              }
              if (event is KeyUpEvent) {
                if (!_selectDownSeen) return KeyEventResult.ignored;
                _selectDownSeen = false;
                _longPressTimer?.cancel();
                _longPressTimer = null;
                if (!_longPressFired) {
                  widget.onPressed();
                }
                _longPressFired = false;
                return KeyEventResult.handled;
              }
            }
          }
          if (isActivateKey(event)) {
            widget.onPressed();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onPressed,
          onLongPress: widget.onLongPress,
          onSecondaryTap: widget.onLongPress,
          child: modern
              ? _buildModernChild(
                  context,
                  isMobile: isMobile,
                  showHighlight: showHighlight,
                  focusShown: focusShown,
                  focusColor: focusColor,
                  iconColor: iconColor,
                  labelColor: labelColor,
                )
              : SizedBox(
                  width: isMobile ? 80 : 108 * desktopScale,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: isMobile ? 44 : 58 * desktopScale,
                        height: isMobile ? 44 : 58 * desktopScale,
                        decoration: BoxDecoration(
                          color: showHighlight
                              ? (outlinePanels
                                    ? Colors.transparent
                                    : AppColorScheme.buttonFocused)
                              : activeColor != null
                              ? activeColor.withValues(
                                  alpha: outlinePanels ? 0.12 : 0.15,
                                )
                              : (outlinePanels
                                    ? Colors.transparent
                                    : Colors.white.withValues(alpha: 0.08)),
                          border: showHighlight
                              ? Border.fromBorderSide(
                                  ThemeRegistry.active.borders.focusBorder
                                      .copyWith(
                                        color: focusColor,
                                      ),
                                )
                              : null,
                          borderRadius: AppRadius.circular(
                            isMobile ? 14 : 15 * desktopScale,
                          ),
                        ),
                        child: widget.iconBuilder != null
                            ? widget.iconBuilder!(
                                isMobile ? 22 : 27 * desktopScale,
                                iconColor,
                              )
                            : AdaptiveIcon(
                                widget.icon!,
                                color: iconColor,
                                size: isMobile ? 22 : 27 * desktopScale,
                              ),
                      ),
                      SizedBox(height: isMobile ? 6 : 8 * desktopScale),
                      Text(
                        widget.label,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: labelColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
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

class _SpotlightOverflowTile extends StatefulWidget {
  final _DetailActionButton action;
  final bool autofocus;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _SpotlightOverflowTile({
    required this.action,
    this.autofocus = false,
    required this.onTap,
    this.onLongPress,
  });

  @override
  State<_SpotlightOverflowTile> createState() => _SpotlightOverflowTileState();
}

class _SpotlightOverflowTileState extends State<_SpotlightOverflowTile> {
  final _focusNode = FocusNode();
  bool _isFocused = false;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted) {
        final hasFocus = _focusNode.hasFocus;
        setState(() => _isFocused = hasFocus);
        if (hasFocus) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Scrollable.ensureVisible(
                context,
                alignment: 0.5,
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
              );
            }
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    final isTv = PlatformDetection.isTV;
    final showHighlight = _isFocused || _isHovered;

    final focusBg = AppColorScheme.buttonFocused;
    final focusedFg = readableOnFocusFill(focusBg);

    final textColor = showHighlight
        ? (isTv ? focusedFg : Colors.white)
        : Colors.white;

    final iconColor = showHighlight
        ? (isTv ? focusedFg : AppColorScheme.accent)
        : (action.isActive
            ? (action.activeColor ?? AppColorScheme.accent)
            : Colors.white.withValues(alpha: 0.85));

    // The plain icon first. The builders draw for the button row, where the
    // rating one pairs a thumb up and down and the star one part fills, and
    // both come out a smudge at 22. The label carries the rating anyway.
    final Widget? leadingWidget;
    if (action.icon != null) {
      leadingWidget = AdaptiveIcon(action.icon!, color: iconColor, size: 22);
    } else if (action.iconBuilder != null) {
      leadingWidget = action.iconBuilder!(22, iconColor);
    } else {
      leadingWidget = null;
    }

    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return Focus(
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: showHighlight
                    ? (isTv
                        ? focusBg
                        : AppColorScheme.accent.withValues(alpha: 0.16))
                    : Colors.transparent,
                borderRadius: AppRadius.circular(10),
                border: Border.all(
                  color: showHighlight
                      ? (isTv
                          ? focusColor
                          : AppColorScheme.accent.withValues(alpha: 0.6))
                      : Colors.white.withValues(alpha: 0.15),
                  width: showHighlight ? 1.5 : 1.0,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  if (leadingWidget != null) ...[
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Center(child: leadingWidget),
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Text(
                      action.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: action.isActive ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
