import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';
import '../../util/device_hinge.dart';
import '../../util/platform_detection.dart';
import '../navigation/route_lifecycle_observer.dart';
import 'bottom_nav/bottom_nav_cover.dart';
import 'bottom_nav/bottom_navbar.dart';
import 'overlay_sheet.dart';

const _kScrolledAwayThreshold = 20.0;

/// Sends a scrolled screen back to its start.
///
/// On TV the remote's Back key does it, through [InlineBackInterceptor], and
/// only once the screen has actually been scrolled. Everywhere else a floating
/// button fades in over the lower right corner.
///
/// Wrap the scrolling body, not the whole screen, so the button lands above
/// any bottom chrome the screen draws rather than on top of it.
///
/// A screen with one scroll view hands over its [scrollController] and lets
/// this drive it. A screen where the start means more than an offset, like the
/// home rows where focus also has to come back up, reports its own state
/// through [isAtStart] and does the returning itself in [onReturn].
class QuickReturnWrapper extends StatefulWidget {
  const QuickReturnWrapper({
    super.key,
    required this.child,
    this.scrollController,
    this.scrollDirection = Axis.vertical,
    this.topFocusNode,
    this.isAtStart,
    this.onReturn,
    this.hideNavbar = false,
    this.inVerticalBar = false,
    this.onToggleNavbar,
  }) : assert(
         scrollController != null || isAtStart != null,
         'Give it a controller to watch or a notifier telling it where it is.',
       );

  final Widget child;
  final ScrollController? scrollController;
  final Axis scrollDirection;
  final bool hideNavbar;

  /// Puts the button at the foot of the status bar column, when there is one.
  /// Only for a wrapper whose top left is the window's.
  final bool inVerticalBar;

  /// Focused after the scroll finishes, so a remote carries on from the first
  /// card rather than from wherever the old focus scrolled away to.
  final FocusNode? topFocusNode;

  /// Overrides the reading taken from [scrollController] for screens that
  /// count more than the offset.
  final ValueListenable<bool>? isAtStart;

  /// Runs after the scroll, for whatever returning to the start means beyond
  /// moving the offset.
  final VoidCallback? onReturn;

  /// Hides the screen's navbar once it leaves its start and shows it again
  /// when it is back. Never called on TV, where focus could still land on
  /// the hidden navbar.
  final ValueChanged<bool>? onToggleNavbar;

  @override
  State<QuickReturnWrapper> createState() => _QuickReturnWrapperState();
}

class _QuickReturnWrapperState extends State<QuickReturnWrapper>
    with RouteAware, WidgetsBindingObserver {
  bool _isScrolledAway = false;
  bool _interceptorRegistered = false;
  bool _routeIsOnTop = true;
  ModalRoute<dynamic>? _observedRoute;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.scrollController?.addListener(_updateScrollState);
    widget.isAtStart?.addListener(_updateScrollState);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollState());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) routeLifecycleObserver.unsubscribe(this);
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
    final isCurrent = route.isCurrent;
    if (isCurrent != _routeIsOnTop) {
      _routeIsOnTop = isCurrent;
      _syncInterceptor();
    }
  }

  @override
  void didUpdateWidget(QuickReturnWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController?.removeListener(_updateScrollState);
      widget.scrollController?.addListener(_updateScrollState);
      _updateScrollState();
    }
    if (oldWidget.isAtStart != widget.isAtStart) {
      oldWidget.isAtStart?.removeListener(_updateScrollState);
      widget.isAtStart?.addListener(_updateScrollState);
      _updateScrollState();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _unregisterInterceptor();
    if (_observedRoute != null) routeLifecycleObserver.unsubscribe(this);
    widget.scrollController?.removeListener(_updateScrollState);
    widget.isAtStart?.removeListener(_updateScrollState);
    super.dispose();
  }

  // The handler sits on a stack the whole app reads, so a screen that is no
  // longer on top has to give it up. Otherwise Back on whatever was pushed
  // over this screen scrolls this one instead of going anywhere.
  @override
  void didPushNext() {
    _routeIsOnTop = false;
    _syncInterceptor();
  }

  @override
  void didPopNext() {
    _routeIsOnTop = true;
    _syncInterceptor();
  }

  void _syncInterceptor() {
    final wanted = PlatformDetection.isTV && _isScrolledAway && _routeIsOnTop;
    if (wanted && !_interceptorRegistered) {
      InlineBackInterceptor.push(
        _returnFromBack,
        wouldHandle: () => !(widget.topFocusNode?.hasFocus ?? false),
      );
      _interceptorRegistered = true;
    } else if (!wanted) {
      _unregisterInterceptor();
    }
  }

  void _unregisterInterceptor() {
    if (!_interceptorRegistered) return;
    InlineBackInterceptor.remove(_returnFromBack);
    _interceptorRegistered = false;
  }

  @override
  void handleStatusBarTap() {
    if (mounted && _routeIsOnTop && _isScrolledAway) _returnToStart();
  }

  /// Focus on [topFocusNode] already means the screen is back at its start, so
  /// Back leaves from there even if the offset hasn't settled under the
  /// threshold.
  bool _returnFromBack() {
    if (widget.topFocusNode?.hasFocus ?? false) return false;
    _returnToStart();
    return true;
  }

  void _updateScrollState() {
    if (!mounted) return;
    final notifier = widget.isAtStart;
    final isAway = notifier != null
        ? !notifier.value
        : _offset > _kScrolledAwayThreshold;
    if (isAway != _isScrolledAway) {
      setState(() => _isScrolledAway = isAway);
      if (!PlatformDetection.isTV) widget.onToggleNavbar?.call(!isAway);
    }
    _syncInterceptor();
  }

  /// Zero unless exactly one scroll view is attached. Two share the controller
  /// for a frame while a grid is swapped out, and reading the offset then
  /// throws rather than returning either one.
  double get _offset {
    final controller = widget.scrollController;
    if (controller == null || controller.positions.length != 1) return 0;
    final position = controller.position;
    return position.hasPixels ? position.pixels : 0;
  }

  void _returnToStart() {
    final controller = widget.scrollController;
    if (controller != null && controller.hasClients) {
      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    widget.topFocusNode?.requestFocus();
    widget.onReturn?.call();
  }

  @override
  Widget build(BuildContext context) {
    if (PlatformDetection.isTV) return widget.child;

    // Only screens that really show the bottom navbar have the scope, and its
    // height already counts the system inset.
    final barInset =
        widget.hideNavbar ? null : BottomNavInsetScope.maybeOf(context);
    final cover = widget.inVerticalBar && !widget.hideNavbar
        ? BottomNavCoverScope.maybeOf(context)
        : null;

    final Widget button = AnimatedOpacity(
      opacity: _isScrolledAway ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutCubic,
      child: AnimatedScale(
        scale: _isScrolledAway ? 1.0 : 0.8,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: IgnorePointer(
          ignoring: !_isScrolledAway,
          child: ExcludeFocus(
            excluding: !_isScrolledAway,
            child: _QuickReturnButton(
              onPressed: _returnToStart,
              scrollDirection: widget.scrollDirection,
            ),
          ),
        ),
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        ListenableBuilder(
          listenable: Listenable.merge([?cover]),
          builder: (context, _) {
            final slot = widget.inVerticalBar
                ? DeviceHinge.verticalBarSlot(context)
                : null;
            if (slot == null) {
              return Positioned(
                right: 24,
                bottom: barInset != null ? barInset + 12 : 24,
                child: SafeArea(bottom: barInset == null, child: button),
              );
            }
            // Rise above any bottom navbar pane that reaches under the column.
            final size = MediaQuery.sizeOf(context);
            final left = slot.center.dx - _QuickReturnButton.size / 2;
            var foot = math.min(
              slot.bottom,
              size.height - MediaQuery.viewPaddingOf(context).bottom,
            );
            for (final rect in cover?.rects ?? const <Rect>[]) {
              if (rect.left < left + _QuickReturnButton.size &&
                  rect.right > left) {
                foot = math.min(foot, rect.top);
              }
            }
            return Positioned(
              left: left,
              top: 0,
              bottom: 12,
              child: Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  height: foot - 12,
                  child: Align(alignment: Alignment.bottomLeft, child: button),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _QuickReturnButton extends StatefulWidget {
  const _QuickReturnButton({
    required this.onPressed,
    required this.scrollDirection,
  });

  static const size = 48.0;

  final VoidCallback onPressed;
  final Axis scrollDirection;

  @override
  State<_QuickReturnButton> createState() => _QuickReturnButtonState();
}

class _QuickReturnButtonState extends State<_QuickReturnButton> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = AppColorScheme.accent;
    final isHorizontal = widget.scrollDirection == Axis.horizontal;
    final isActive = _hovered || _focused;

    return Tooltip(
      message: isHorizontal ? l10n.scrollLeft : l10n.scrollToTop,
      child: Semantics(
        button: true,
        label: isHorizontal ? l10n.scrollLeft : l10n.scrollToTop,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          cursor: SystemMouseCursors.click,
          // The button floats over whatever the screen draws, which isn't
          // always Material, so it brings its own for InkResponse to ink on.
          child: Material(
            type: MaterialType.transparency,
            child: InkResponse(
              onTap: widget.onPressed,
              onFocusChange: (focused) => setState(() => _focused = focused),
              radius: 24,
              customBorder: const CircleBorder(),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOutCubic,
                width: _QuickReturnButton.size,
                height: _QuickReturnButton.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive ? accent : Colors.transparent,
                  border: Border.all(color: accent, width: 2.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: isActive ? 0.4 : 0.25,
                      ),
                      blurRadius: isActive ? 12 : 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  isHorizontal
                      ? Icons.arrow_back_rounded
                      : Icons.arrow_upward_rounded,
                  color: isActive ? AppColorScheme.onAccent : accent,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
