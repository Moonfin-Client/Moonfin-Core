import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../util/focus/input_mode_tracker.dart';
import '../unread_badge.dart';
import 'bottom_nav_metrics.dart';
import '../user_avatar_image.dart';

/// What a bar style needs to draw one cell, with no services behind it, so
/// the setup wizard can draw the real bars from sample data.
class BottomNavItemView {
  final String id;
  final String label;
  final int slot;
  final Widget Function(bool active, double size, Color color) icon;
  final int badge;

  const BottomNavItemView({
    required this.id,
    required this.label,
    required this.slot,
    required this.icon,
    this.badge = 0,
  });
}

/// One tab: icon over label, lit when [active] and visibly ringed when focused
/// via controller or keyboard.
class BottomNavTabCell extends StatefulWidget {
  final BottomNavItemView item;
  final bool active;
  final Color color;
  final TextStyle labelStyle;
  final bool showLabel;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;
  final ValueChanged<bool>? onFocusChange;
  final Color? focusColor;

  const BottomNavTabCell({
    super.key,
    required this.item,
    required this.active,
    required this.color,
    required this.labelStyle,
    this.showLabel = true,
    this.onTap,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChange,
    this.focusColor,
  });

  @override
  State<BottomNavTabCell> createState() => _BottomNavTabCellState();
}

class _BottomNavTabCellState extends State<BottomNavTabCell> {
  bool _focused = false;

  void _handleFocusChange(bool focused) {
    if (_focused != focused) {
      setState(() => _focused = focused);
    }
    widget.onFocusChange?.call(focused);
  }

  @override
  Widget build(BuildContext context) {
    final showFocus = InputModeTracker.showFocusVisuals(context, _focused);
    final ringColor = widget.focusColor ?? AppColorScheme.accent;
    final effectiveColor = showFocus
        ? Color.lerp(widget.color, Colors.white, 0.35)!
        : widget.color;
    final effectiveLabelStyle = showFocus
        ? widget.labelStyle.copyWith(
            color: effectiveColor,
            fontWeight: FontWeight.w700,
          )
        : widget.labelStyle;

    // Labels share a narrow cell, so a large text setting shrinks them to fit
    // rather than pushing the icon out of the bar.
    final textScaler = MediaQuery.textScalerOf(context).clamp(
      maxScaleFactor: 1.15,
    );
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        UnreadBadge(
          count: widget.item.badge,
          child: widget.item.icon(
            widget.active || showFocus,
            BottomNavMetrics.iconSize,
            effectiveColor,
          ),
        ),
        if (widget.showLabel) ...[
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              widget.item.label,
              maxLines: 1,
              textScaler: textScaler,
              style: effectiveLabelStyle,
            ),
          ),
        ],
      ],
    );

    final radius = AppRadius.circular(BottomNavMetrics.indicatorRadius);
    Widget cell = Focus(
      focusNode: widget.focusNode,
      canRequestFocus: widget.onTap != null,
      onFocusChange: _handleFocusChange,
      onKeyEvent: widget.onKeyEvent,
      child: InkResponse(
        canRequestFocus: false,
        onTap: widget.onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        borderRadius: radius,
        child: SizedBox.expand(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
            child: AnimatedScale(
              scale: showFocus ? 1.06 : 1.0,
              duration: AppMotion.fast,
              curve: AppMotion.enterCurve,
              child: AnimatedContainer(
                duration: AppMotion.fast,
                curve: AppMotion.enterCurve,
                decoration: BoxDecoration(
                  color: showFocus
                      ? ringColor.withValues(alpha: 0.22)
                      : Colors.transparent,
                  borderRadius: radius,
                  border: showFocus
                      ? Border.all(color: ringColor, width: 2)
                      : null,
                  boxShadow: showFocus
                      ? [
                          BoxShadow(
                            color: ringColor.withValues(alpha: 0.35),
                            blurRadius: 10,
                          ),
                        ]
                      : null,
                ),
                child: Center(child: content),
              ),
            ),
          ),
        ),
      ),
    );
    if (!widget.showLabel) {
      cell = Tooltip(
        message: widget.item.label,
        excludeFromSemantics: true,
        child: cell,
      );
    }

    return Semantics(
      button: true,
      selected: widget.active,
      label: widget.item.label,
      excludeSemantics: true,
      child: cell,
    );
  }
}

/// The signed in user's picture, falling back to their initial.
class BottomNavAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double size;
  final Color ring;
  final Color fallbackColor;

  const BottomNavAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.size,
    required this.ring,
    required this.fallbackColor,
  });

  @override
  Widget build(BuildContext context) {
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';
    final fallback = Container(
      color: fallbackColor.withValues(alpha: 0.18),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: TextStyle(
          color: fallbackColor,
          fontSize: size * 0.46,
          fontWeight: FontWeight.w700,
          height: 1,
          decoration: TextDecoration.none,
        ),
      ),
    );
    final url = imageUrl;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: AppColorScheme.isPixel ? BoxShape.rectangle : BoxShape.circle,
        border: Border.all(color: ring, width: 2),
      ),
      child: ClipOval(
        clipBehavior: AppColorScheme.isPixel ? Clip.none : Clip.antiAlias,
        child: UserAvatarImage(url: url, size: size, fallback: fallback),
      ),
    );
  }
}
