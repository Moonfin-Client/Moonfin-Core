import 'package:get_it/get_it.dart';

import '../preference/user_preferences.dart';
import 'playback_track_selection.dart';

/// The audio track playback would start on, so a detail screen can mark the
/// one that will play rather than whichever the container flags as default.
/// [serverAudioIndex] is the media source's DefaultAudioStreamIndex.
int? highlightedAudioIndex({
  required List<Map<String, dynamic>> audioStreams,
  String? seriesId,
  String? originalLanguage,
  Object? serverAudioIndex,
  int? selectedIndex,
  int? activePlaybackIndex,
}) {
  if (selectedIndex != null) return selectedIndex;
  if (activePlaybackIndex != null) return activePlaybackIndex;

  // No session picks here: Play is a fresh launch, which forgets them.
  return selectPlaybackAudioIndex(
    audioStreams: audioStreams,
    prefs: GetIt.instance<UserPreferences>(),
    seriesId: seriesId,
    originalLanguage: originalLanguage,
    serverAudioIndex: serverAudioIndex,
  );
}

/// The subtitle track playback would start on. Returns -1 when playback would
/// start with subtitles off, which a caller has to tell apart from no answer.
int? highlightedSubtitleIndex({
  required List<Map<String, dynamic>> subtitleStreams,
  required List<Map<String, dynamic>> audioStreams,
  String? seriesId,
  int? selectedIndex,
  int? activePlaybackIndex,
  int? activeAudioIndex,
}) {
  if (selectedIndex != null) return selectedIndex;
  if (activePlaybackIndex != null) return activePlaybackIndex;
  if (subtitleStreams.isEmpty) return -1;

  return selectPlaybackSubtitleIndex(
    subtitleStreams: subtitleStreams,
    audioStreams: audioStreams,
    prefs: GetIt.instance<UserPreferences>(),
    seriesId: seriesId,
    session: SessionTrackChoices(explicitAudioIndex: activeAudioIndex),
  );
}
