import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import 'unread_badge.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/input_mode_tracker.dart';
import '../../util/platform_detection.dart';
import 'focus/focus_theme.dart';
import 'focus/glass_press_scale.dart';
import 'nav_styles/nav_button_style.dart';

const _kExpandDuration = Duration(milliseconds: 150);
const _kSpacing = 10.0;

class ExpandableIconButton extends StatefulWidget {
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final String label;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final ValueChanged<bool>? onFocusChanged;
  final Color? baseColor;

  /// Unread count drawn as a small red circle on the icon. Zero draws nothing.
  final int badgeCount;

  /// When true, the label stays visible even when unfocused/unhovered instead
  /// of collapsing to an icon-only button. Drives the "always expand navbar
  /// labels" preference.
  final bool forceExpanded;

  /// Whether this button opens the page on screen. Only Tabline draws it.
  final bool selected;

  /// Drawn after the label, like the Atlas panel chevron.
  final Widget? trailing;

  /// Atlas draws the tab joined to the panel that hangs under it.
  final bool attachedBelow;

  const ExpandableIconButton({
    super.key,
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.onPressed,
    this.onLongPress,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChanged,
    this.baseColor,
    this.badgeCount = 0,
    this.forceExpanded = false,
    this.selected = false,
    this.trailing,
    this.attachedBelow = false,
  });

  @override
  State<ExpandableIconButton> createState() => _ExpandableIconButtonState();
}

class _ExpandableIconButtonState extends State<ExpandableIconButton> {
  final _prefs = GetIt.instance<UserPreferences>();
  late final FocusNode _focusNode;
  bool _isFocused = false;
  bool _isHovered = false;
  Timer? _longPressTimer;
  bool _longPressTriggered = false;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _longPressTimer?.cancel();
    _focusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (!mounted) return;
    final hasFocus = _focusNode.hasFocus;
    if (hasFocus == _isFocused) return;
    setState(() => _isFocused = hasFocus);
    if (hasFocus) _ensureVisible();
    widget.onFocusChanged?.call(hasFocus);
  }

  // Keep the focused item on screen inside a horizontally-scrolling navbar.
  // Runs after the frame so the expand animation's new width is measured first.
  // A no-op when there is no enclosing Scrollable.
  void _ensureVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_focusNode.hasFocus) return;
      // Scrolling a box into view needs it laid out first, and focus can land
      // here a frame before that happens.
      final renderObject = context.findRenderObject();
      if (renderObject is! RenderBox ||
          !renderObject.attached ||
          !renderObject.hasSize) {
        return;
      }
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    final delegated = widget.onKeyEvent?.call(node, event);
    if (delegated != null && delegated != KeyEventResult.ignored) {
      return delegated;
    }

    if (widget.onLongPress != null &&
        event is KeyDownEvent &&
        event.logicalKey.isContextMenuKey) {
      widget.onLongPress!();
      return KeyEventResult.handled;
    }

    if (widget.onLongPress != null && event.logicalKey.isSelectKey) {
      if (event is KeyDownEvent) {
        _longPressTriggered = false;
        _longPressTimer?.cancel();
        _longPressTimer = Timer(const Duration(milliseconds: 450), () {
          if (!mounted || !_focusNode.hasFocus) return;
          _longPressTriggered = true;
          widget.onLongPress?.call();
        });
        return KeyEventResult.handled;
      }

      if (event is KeyUpEvent) {
        _longPressTimer?.cancel();
        _longPressTimer = null;
        final triggered = _longPressTriggered;
        _longPressTriggered = false;
        if (!triggered) {
          widget.onPressed();
        }
        return KeyEventResult.handled;
      }
    }

    if (event is KeyDownEvent && event.logicalKey.isSelectKey) {
      widget.onPressed();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final navStyle = NavButtonStyle.of(context);
    final tabline = navStyle == TopNavbarStyle.tabline;
    final atlas = navStyle == TopNavbarStyle.atlas;
    final isMobile = PlatformDetection.useMobileUi;
    final isTV = PlatformDetection.isTV;
    final desktopScale = _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
    final btnSize = (isMobile ? 40.0 : (isTV ? 44.0 : 56.0)) * desktopScale;
    final iconSize = (isMobile ? 22.0 : (isTV ? 24.0 : 30.0)) * desktopScale;
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);

    // Gate focus visuals to keyboard/D-pad input
    final focusVisible = InputModeTracker.showFocusVisuals(context, _isFocused);
    final hoverActive = _isHovered && !isTV;
    final leanbackFocused = focusVisible && !isMobile;
    final isExpanded =
        atlas || widget.forceExpanded || focusVisible || hoverActive;
    final effectiveBorderRadius = !isMobile ? 36.0 : (btnSize / 2);
    final baseColor = widget.baseColor ?? AppColorScheme.onSurface.withValues(alpha: 0.6);
    final useBaseForFocus = widget.baseColor != null;

    final bgColor = leanbackFocused
        ? AppColorScheme.onSurface
        : (focusVisible || hoverActive)
        ? focusColor.withValues(alpha: 0.18)
        : Colors.transparent;

    final fgColor = leanbackFocused
      ? AppColors.black
      : (focusVisible || hoverActive)
      ? (useBaseForFocus ? baseColor : focusColor)
      : baseColor;

    final hoverEnabled = !isTV;
    final button = MouseRegion(
      cursor: hoverEnabled ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: hoverEnabled ? (_) => setState(() => _isHovered = true) : null,
      onExit: hoverEnabled ? (_) => setState(() => _isHovered = false) : null,
      child: Focus(
        focusNode: _focusNode,
        onKeyEvent: _onKeyEvent,
        child: GestureDetector(
          behavior: tabline ? HitTestBehavior.opaque : null,
          onTap: widget.onPressed,
          onLongPress: widget.onLongPress,
          child: tabline
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 4 : 10),
                  child: TablineTabLabel(
                    label: widget.label,
                    focused: focusVisible,
                    selected: widget.selected,
                    hovered: hoverActive,
                    badgeCount: widget.badgeCount,
                    fontSize: tablineFontSize(isMobile: isMobile, isTV: isTV),
                  ),
                )
              : GlassPressScale(
            child: AnimatedContainer(
              duration: _kExpandDuration,
              curve: Curves.easeOut,
              // A growing label can push a button at the end of a crowded
              // navbar off screen, so it scrolls into view again once grown.
              onEnd: () {
                if (_focusNode.hasFocus) _ensureVisible();
              },
              height: isMobile ? btnSize : null,
              constraints: BoxConstraints(
                minWidth: btnSize,
                maxWidth: isExpanded ? 200 : btnSize,
              ),
              decoration: atlas
                  ? BoxDecoration(
                      color: widget.attachedBelow && !leanbackFocused
                          ? kAtlasPanelColor
                          : bgColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                    )
                  : FocusTheme.focusDecoration(
                      isFocused: focusVisible && isMobile,
                      radius: effectiveBorderRadius,
                      color: focusColor,
                      backgroundColor: bgColor,
                    ),
              padding: EdgeInsets.symmetric(
                horizontal: atlas
                    ? (isMobile ? 12 : 16)
                    : isExpanded
                    ? (isMobile ? 18 : 24)
                    : 0,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UnreadBadge(
                    count: widget.badgeCount,
                    child:
                        widget.iconBuilder?.call(iconSize, fgColor) ??
                        Icon(widget.icon, size: iconSize, color: fgColor),
                  ),
                  if (isExpanded) ...[
                    const SizedBox(width: _kSpacing),
                    Flexible(
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          color: fgColor,
                          fontSize: isMobile ? 14 : (isTV ? 14 : 16),
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    if (widget.trailing case final trailing?) ...[
                      const SizedBox(width: 6),
                      IconTheme.merge(
                        data: IconThemeData(color: fgColor),
                        child: trailing,
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      // The text on an open button already names it.
      label: tabline || isExpanded ? null : widget.label,
      child: button,
    );
  }
}
