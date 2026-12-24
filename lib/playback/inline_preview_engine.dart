import 'dart:async';

import '../util/language_matching.dart';

// Inline previews (media bar trailers and home row previews) always use the
// media_kit / mpv path. Media3 as an embedded preview surface has device
// specific playback problems, and mpv plays the same trailers reliably.
bool usesMedia3ForInlinePreview() => false;

/// Whether a card's clip shows the viewer's selected subtitle: unless its
/// audio is known to be in one of [knownLanguages].
bool previewShowsSubtitles({
  required String? audioLanguage,
  required Iterable<String> knownLanguages,
}) => !knownLanguages
    .map(normalizeLanguage)
    .any(
      (known) =>
          languageMatchesPreferred(audioLanguage, known, toIso3Language(known)),
    );

/// The language of the audio a preview plays: the track at [selectedIndex], or
/// without one the only track or the default.
String? previewAudioLanguage(
  Iterable<Map<String, dynamic>> streams,
  Object? selectedIndex,
) {
  final audio = streams.where((s) => s['Type'] == 'Audio').toList();
  final track =
      audio
          .where((s) => selectedIndex != null && s['Index'] == selectedIndex)
          .firstOrNull ??
      (audio.length == 1
          ? audio.first
          : audio.where((s) => s['IsDefault'] == true).firstOrNull);
  return track?['Language'] as String?;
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
