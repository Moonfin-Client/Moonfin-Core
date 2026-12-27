import 'package:flutter/widgets.dart';

final routeLifecycleObserver = RouteLifecycleObserver();

class RouteLifecycleObserver extends RouteObserver<ModalRoute<dynamic>> {
  /// The route the latest push put on top. Set before subscribers hear
  /// didPushNext, so they can tell a dialog from a page.
  Route<dynamic>? lastPushed;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    lastPushed = route;
    super.didPush(route, previousRoute);
  }
}

/// Tells [listener] when a screen opens or closes over the route this is on.
///
/// Whatever calls [ModalRoute.of] rebuilds each time that happens, so this
/// calls it in place of the [listener], and [child] is left as it was.
class RouteListener extends StatefulWidget {
  const RouteListener({super.key, required this.listener, required this.child});

  final RouteAware listener;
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
