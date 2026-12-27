import 'dart:js_interop';

import 'package:web/web.dart' as web;

/// The page's query, or null when nothing frames this page.
Map<String, String>? framedQuery() {
  if (web.window.parent.strictEquals(web.window).toDart) return null;
  final search = web.window.location.search;
  if (search.length < 2) return const {};
  return Uri.splitQueryString(search.substring(1));
}

String get pageOrigin => web.window.location.origin;

/// The app's own folder, which `<base href>` sets, so `preview/` resolves
/// beside the app on every host.
Uri get appBaseUri => Uri.parse(web.document.baseURI);

void subscribe(
  void Function(String origin, bool fromParent, Object? data) onMessage,
) {
  web.window.onMessage.listen((event) {
    final fromParent = event.source.strictEquals(web.window.parent).toDart;
    onMessage(event.origin, fromParent, event.data.dartify());
  });
}

void postToParent(Object? message) {
  web.window.parent?.postMessage(message.jsify(), pageOrigin.toJS);
}
