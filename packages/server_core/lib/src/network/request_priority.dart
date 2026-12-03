import 'dart:async';

final _backgroundKey = Object();

/// Runs [body] with every server request it starts marked as background
/// work, which waits behind requests from the screen in front for a slot.
Future<T> runAsBackgroundRequests<T>(Future<T> Function() body) =>
    runZoned(body, zoneValues: {_backgroundKey: true});

/// Whether the request starting now came from inside
/// [runAsBackgroundRequests].
bool get isBackgroundRequest => Zone.current[_backgroundKey] == true;
