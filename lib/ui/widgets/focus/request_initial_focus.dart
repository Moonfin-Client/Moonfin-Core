import 'dart:async';

import 'package:flutter/widgets.dart';

import '../bottom_nav/bottom_navbar.dart';
import '../left_sidebar.dart';
import '../top_toolbar.dart';
import 'can_claim_initial_focus.dart';

/// Wraps a screen subtree and grants focus to the first focusable descendant
/// after the first frame so dpad navigation works on a freshly pushed route.
/// Retries briefly if focusable widgets are not yet registered (e.g. while
/// the screen is loading async data).
///
/// If [targetNode] is provided, focus is granted to that specific node once it
/// attaches to the tree. This is useful when async-loaded content provides the
/// preferred initial focus target.
class RequestInitialFocus extends StatefulWidget {
  final Widget child;
  final FocusNode? targetNode;

  const RequestInitialFocus({super.key, required this.child, this.targetNode});

  /// Whether a screen in [route] is still waiting to hand focus to the node it
  /// named, which is already on screen but can't take focus yet, like Play
  /// while a details page's buttons settle. FocusRouteObserver leaves such a
  /// route alone rather than parking focus further down the page meanwhile.
  static bool waitsIn(Route<dynamic> route) =>
      _RequestInitialFocusState._live.any((state) => state._waitsIn(route));

  @override
  State<RequestInitialFocus> createState() => _RequestInitialFocusState();
}

class _RequestInitialFocusState extends State<RequestInitialFocus> {
  static final _live = <_RequestInitialFocusState>{};
  static const _maxAttemptsScope = 60;
  static const _maxAttemptsTarget = 60;
  static const _retryDelay = Duration(milliseconds: 50);
  Timer? _retryTimer;
  bool _settled = false;
  bool _frameCheckQueued = false;
  ModalRoute<dynamic>? _route;

  bool _waitsIn(Route<dynamic> route) =>
      !_settled &&
      identical(_route, route) &&
      widget.targetNode?.context?.mounted == true;

  @override
  void initState() {
    super.initState();
    _live.add(this);
    widget.targetNode?.addListener(_onTargetFocusChange);
    _scheduleFrameFocusCheck(0);
  }

  // Focus can reach the target another way between tries, and once it has,
  // an arrow pressed before the next try mustn't be pulled back.
  void _onTargetFocusChange() {
    if (widget.targetNode?.hasFocus ?? false) _settled = true;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
  }

  @override
  void didUpdateWidget(RequestInitialFocus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.targetNode, widget.targetNode)) {
      oldWidget.targetNode?.removeListener(_onTargetFocusChange);
      widget.targetNode?.addListener(_onTargetFocusChange);
    }
    if (!identical(oldWidget.targetNode, widget.targetNode) &&
        widget.targetNode != null) {
      // A target arriving late, usually once async content loads, is the
      // screen's preferred landing spot. By then the generic route focus
      // grab may have parked focus in the sidebar or toolbar, so the target
      // still wins over chrome, just never over focused content.
      final isCurrent = ModalRoute.of(context)?.isCurrent ?? true;
      final chromeHasFocus = LeftSidebar.isFocusedNotifier.value ||
          TopToolbar.isFocusedNotifier.value ||
          BottomNavbar.isFocusedNotifier.value;
      // The scope itself holding focus, as it does after a loading screen with
      // nothing focusable, counts as nothing focused yet.
      final scope = FocusScope.of(context);
      final contentHasFocus = scope.hasFocus && !scope.hasPrimaryFocus;
      if (isCurrent && (!contentHasFocus || chromeHasFocus)) {
        _retryTimer?.cancel();
        _settled = false;
        _scheduleFrameFocusCheck(0);
      }
    }
  }

  @override
  void dispose() {
    _live.remove(this);
    widget.targetNode?.removeListener(_onTargetFocusChange);
    _retryTimer?.cancel();
    super.dispose();
  }

  void _tryFocus(int attempt) {
    if (!mounted || _settled) return;
    // didUpdateWidget checks this too, but build re-arms the retry as well,
    // so a rebuild behind an open panel would otherwise walk off with focus.
    if (!canClaimInitialFocus(context)) return;
    final target = widget.targetNode;
    final scope = FocusScope.of(context);

    if (target != null) {
      final attached = target.context != null;
      final canReq = target.canRequestFocus;
      if (target.hasFocus) {
        _settled = true;
        return;
      }
      if (attached && canReq) {
        scope.requestFocus(target);
      }
      if (attempt + 1 >= _maxAttemptsTarget) {
        return;
      }
      _retryTimer = Timer(_retryDelay, () {
        _retryTimer = null;
        _tryFocus(attempt + 1);
      });
      return;
    }

    if (_scopeHasFocus(scope)) {
      _settled = true;
      return;
    }
    if (_requestFirstDescendantFocus(scope)) {
      _settled = true;
      return;
    }
    scope.requestFocus();
    if (_scopeHasFocus(scope)) {
      _settled = true;
      return;
    }
    if (attempt + 1 >= _maxAttemptsScope) {
      return;
    }
    _retryTimer = Timer(_retryDelay, () {
      _retryTimer = null;
      _tryFocus(attempt + 1);
    });
  }

  void _scheduleFrameFocusCheck(int attempt) {
    if (!mounted || _settled || _frameCheckQueued) return;
    _frameCheckQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _frameCheckQueued = false;
      _tryFocus(attempt);
    });
  }

  bool _requestFirstDescendantFocus(FocusScopeNode scope) {
    for (final node in scope.traversalDescendants) {
      if (identical(node, scope)) continue;
      if (node.context == null) continue;
      if (!node.canRequestFocus || node.skipTraversal) continue;
      // The request only lands in a microtask, so hasFocus can't confirm it
      // here. Asking the next node too would hand focus to the last one asked.
      scope.requestFocus(node);
      return true;
    }
    return false;
  }

  bool _scopeHasFocus(FocusScopeNode scope) {
    if (scope.focusedChild != null) return true;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null) return false;
    FocusNode? node = primary;
    while (node != null) {
      if (identical(node, scope)) return true;
      node = node.parent;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    if (!_settled && _retryTimer == null) {
      _scheduleFrameFocusCheck(0);
    }
    return widget.child;
  }
}
