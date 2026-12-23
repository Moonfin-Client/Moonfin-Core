import 'dart:async';

import '../util/language_matching.dart';

// Inline previews (media bar trailers and home row previews) always use the
// media_kit / mpv path. Media3 as an embedded preview surface has device
// specific playback problems, and mpv plays the same trailers reliably.
bool usesMedia3ForInlinePreview() => false;

/// Whether a card's clip shows the viewer's selected subtitle: only when its
/// audio is in none of [knownLanguages]. Audio with no language stays without.
bool previewShowsSubtitles({
  required String? audioLanguage,
  required Iterable<String> knownLanguages,
}) {
  final audio = normalizeLanguage(audioLanguage);
  if (const {'', 'und', 'zxx', 'mul', 'mis'}.contains(audio)) return false;
  final known = knownLanguages.map(normalizeLanguage).where((l) => l != '');
  return known.isNotEmpty &&
      !known.any((l) => languageMatchesPreferred(audio, l, toIso3Language(l)));
}

/// Where a card's clip starts: the resume point, or three minutes in. Anything
/// shorter than 15 minutes that hasn't been started plays from the top. A
/// resume point past [runtime] is in a later file of a split movie, so it
/// doesn't count.
Duration previewClipStart({
  required Duration? resume,
  required Duration? runtime,
}) {
  if (resume != null &&
      resume > Duration.zero &&
      (runtime == null || runtime <= Duration.zero || resume < runtime)) {
    return resume;
  }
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
