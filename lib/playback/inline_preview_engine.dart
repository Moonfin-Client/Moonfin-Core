import 'dart:async';

// Inline previews (media bar trailers and home row previews) always use the
// media_kit / mpv path. Media3 as an embedded preview surface has device
// specific playback problems, and mpv plays the same trailers reliably.
bool usesMedia3ForInlinePreview() => false;

/// Where a card's clip starts: the resume point, or three minutes in. Anything
/// shorter than 15 minutes that hasn't been started plays from the top.
Duration previewClipStart({
  required Duration? resume,
  required Duration? runtime,
  bool ignoreResume = false,
}) {
  if (!ignoreResume && resume != null && resume > Duration.zero) return resume;
  if (runtime != null &&
      runtime > Duration.zero &&
      runtime < const Duration(minutes: 15)) {
    return Duration.zero;
  }
  return const Duration(minutes: 3);
}

/// Whether [positions] moves past [start] before [timeout]. The subscription
/// always ends with the wait, which a timeout on firstWhere doesn't do.
Future<bool> previewAdvancedPast(
  Stream<Duration> positions,
  Duration start, {
  required Duration timeout,
}) async {
  final advanced = Completer<bool>();
  void finish(bool value) {
    if (!advanced.isCompleted) advanced.complete(value);
  }

  final subscription = positions.listen(
    (position) {
      if (position > start) finish(true);
    },
    onError: (Object _) => finish(false),
    onDone: () => finish(false),
  );
  final timer = Timer(timeout, () => finish(false));
  try {
    return await advanced.future;
  } finally {
    timer.cancel();
    unawaited(subscription.cancel());
  }
}
