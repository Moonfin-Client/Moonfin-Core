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

// A keyboard/dialog can cover an editor without ending its page's session.
final pageRouteLifecycleObserver = RouteObserver<PageRoute<dynamic>>();
