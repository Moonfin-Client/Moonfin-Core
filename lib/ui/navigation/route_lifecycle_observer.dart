import 'package:flutter/widgets.dart';

final routeLifecycleObserver = RouteLifecycleObserver();

class RouteLifecycleObserver extends RouteObserver<ModalRoute<dynamic>> {
  /// The route the latest push put on top. Set before subscribers hear
  /// didPushNext, so they can tell a dialog from a page.
  Route<dynamic>? lastPushed;

  // The route each route was opened over, or that a pop uncovers.
  final _below = Expando<Route<dynamic>>('route below');

  /// The page under [route], past dialogs and routes already removed.
  PageRoute<dynamic>? pageBelow(Route<dynamic> route) {
    PageRoute<dynamic>? leaving;
    var below = _below[route];
    while (below != null) {
      if (below is PageRoute) {
        if (below.isActive) return below;
        // A go() to a page beside it removes the old page at once, but that
        // stays on screen under the new one until the new one is in.
        if (below.navigator != null) leaving ??= below;
      }
      below = _below[below];
    }
    return leaving;
  }

  /// How many routes [route] holds on to below it.
  @visibleForTesting
  int heldBelow(Route<dynamic> route) {
    var held = 0;
    for (var below = _below[route]; below != null; below = _below[below]) {
      held++;
    }
    return held;
  }

  // Puts [below] under [route], and leaves the routes already gone out of
  // the chain, so a run of go() calls doesn't keep every old page alive.
  void _link(Route<dynamic> route, Route<dynamic>? below) {
    _below[route] = below;
    for (Route<dynamic>? at = route; at != null; at = _below[at]) {
      var next = _below[at];
      while (next != null && next.navigator == null) {
        next = _below[next];
      }
      _below[at] = next;
    }
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    lastPushed = route;
    _link(route, previousRoute);
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // A go() that drops several pages pops only the top one, over the page
    // it lands on.
    _link(route, previousRoute);
    super.didPop(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (newRoute != null) {
      _link(newRoute, oldRoute == null ? null : _below[oldRoute]);
    }
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}

/// Tells [listener] when a screen opens or closes over the route this is on.
///
/// Whatever calls [ModalRoute.of] rebuilds each time that happens, so this
/// calls it in place of the [listener], and [child] is left as it was.
class RouteListener extends StatefulWidget {
  const RouteListener({
    super.key,
    required this.listener,
    this.onRoute,
    required this.child,
  });

  final RouteAware listener;

  /// Told which route this is on, and again if that changes.
  final ValueChanged<ModalRoute<dynamic>>? onRoute;

  final Widget child;

  /// The route [context] is on, found through the [RouteListener] around it
  /// so that [context] isn't tied to it. Null without one.
  static ModalRoute<dynamic>? routeOf(BuildContext context) =>
      context.findAncestorStateOfType<_RouteListenerState>()?._route;

  @override
  State<RouteListener> createState() => _RouteListenerState();
}

class _RouteListenerState extends State<RouteListener> {
  ModalRoute<dynamic>? _route;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _route) return;
    _route = route;
    routeLifecycleObserver
      ..unsubscribe(widget.listener)
      ..subscribe(widget.listener, route);
    widget.onRoute?.call(route);
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(widget.listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

// A keyboard/dialog can cover an editor without ending its page's session.
final pageRouteLifecycleObserver = RouteObserver<PageRoute<dynamic>>();
