/// The theme preview exists only on the web.
Map<String, String>? framedQuery() => null;

String get pageOrigin => '';

Uri get appBaseUri => Uri();

void subscribe(
  void Function(String origin, bool fromParent, Object? data) onMessage,
) {}

void postToParent(Object? message) {}
