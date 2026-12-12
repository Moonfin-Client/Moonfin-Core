/// Logging for the native stream.
///
/// The lines are a session trace for the person watching it: full wire and
/// lifecycle detail in dev builds, quiet in release, and no native-side
/// plumbing to carry them. A release build that needs the trace for a device
/// test opts in at compile time (`--dart-define=MOONFIN_STREAM_LOG=true`).
library;

import 'package:flutter/foundation.dart';

/// Whether a release build was asked for the session trace.
const bool _traceInRelease = bool.fromEnvironment('MOONFIN_STREAM_LOG');

/// One native-stream log line. Quiet in release builds unless compiled in.
void diag(String message) {
  if (kDebugMode || _traceInRelease) debugPrint('[NativeStream] $message');
}
