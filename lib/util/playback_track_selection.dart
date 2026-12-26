import '../data/models/series_track_preference.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import 'audio_track_logic.dart';
import 'language_matching.dart';
import 'subtitle_track_logic.dart';

/// What the viewer already picked during this playback session, as the
/// playback manager keeps it, so the track choice for the next item can follow.
class SessionTrackChoices {
  const SessionTrackChoices({
    this.explicitAudioIndex,
    this.audioLanguage,
    this.audioIndex,
    this.audioTitle,
    this.subtitleLanguage,
    this.subtitleEnabled,
  });

  /// The audio track already settled for the item about to play, if one is.
  final int? explicitAudioIndex;
  final String? audioLanguage;
  final int? audioIndex;
  final String? audioTitle;
  final String? subtitleLanguage;
  final bool? subtitleEnabled;
}

/// The server's pick of audio track, when the viewer leaves the audio language
/// to it ("Auto (Server Default)"), or null when they chose a language.
int? autoServerAudioIndex(UserPreferences prefs, Object? serverAudioIndex) {
  final language =
      (prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? 'auto')
          .trim()
          .toLowerCase();
  if (language.isNotEmpty && language != 'auto') return null;
  return serverAudioIndex is int ? serverAudioIndex : null;
}

/// The audio track playback starts on when nothing was picked for this item:
/// the series' remembered track first, then the viewer's language settings.
/// [serverAudioIndex] is the media source's DefaultAudioStreamIndex, the track
/// the server would start on.
int? selectPlaybackAudioIndex({
  required List<Map<String, dynamic>> audioStreams,
  required UserPreferences prefs,
  String? seriesId,
  String? originalLanguage,
  Object? serverAudioIndex,
  SessionTrackChoices session = const SessionTrackChoices(),
}) {
  final explicitIndex = session.explicitAudioIndex;
  if (explicitIndex != null &&
      audioStreams.any((s) => s['Index'] == explicitIndex)) {
    return explicitIndex;
  }

  if (seriesId != null && seriesId.isNotEmpty) {
    final seriesAudioPref = prefs.getSeriesAudioPreference(seriesId);
    if (seriesAudioPref.isNotEmpty) {
      final matchedIndex = matchSeriesTrackIndex(
        streams: audioStreams,
        pref: seriesAudioPref,
      );
      if (matchedIndex != null) return matchedIndex;
    }
  }

  return computeEffectiveAudioIndex(
    audioStreams: audioStreams,
    preferredAudioLanguage:
        session.audioLanguage ??
        (prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? 'auto'),
    fallbackAudioLanguage:
        prefs.get(UserPreferences.fallbackAudioLanguage) as String? ?? '',
    preferDefaultAudioTrack:
        prefs.get(UserPreferences.preferDefaultAudioTrack) as bool? ?? false,
    preferAudioDescription:
        prefs.get(UserPreferences.preferAudioDescription) as bool? ?? false,
    originalLanguage: originalLanguage,
    lastExplicitAudioIndex: session.audioIndex,
    lastExplicitAudioTitle: session.audioTitle,
    serverAudioIndex: autoServerAudioIndex(prefs, serverAudioIndex),
  );
}

/// The subtitle track playback starts on when nothing was picked for this
/// item, or -1 for none. Which audio plays is worked out the same way
/// [selectPlaybackAudioIndex] does, so "only for foreign audio" sees the
/// series' remembered audio rather than the global audio language.
int? selectPlaybackSubtitleIndex({
  required List<Map<String, dynamic>> subtitleStreams,
  required List<Map<String, dynamic>> audioStreams,
  required UserPreferences prefs,
  String? seriesId,
  String? originalLanguage,
  SessionTrackChoices session = const SessionTrackChoices(),
}) {
  final seriesSubPref = seriesId != null && seriesId.isNotEmpty
      ? prefs.getSeriesSubtitlePreference(seriesId)
      : SeriesTrackPreference.empty;
  if (seriesSubPref.isNone) return -1;
  if (seriesSubPref.isNotEmpty) {
    final matchedIndex = matchSeriesTrackIndex(
      streams: subtitleStreams,
      pref: seriesSubPref,
    );
    if (matchedIndex != null) return matchedIndex;
  }

  final effectiveAudioIndex = selectPlaybackAudioIndex(
    audioStreams: audioStreams,
    prefs: prefs,
    seriesId: seriesId,
    originalLanguage: originalLanguage,
    session: session,
  );

  final activeAudioStream = audioStreams.firstWhere(
    (s) => s['Index'] == effectiveAudioIndex,
    orElse: () => const <String, dynamic>{},
  );
  final activeAudioLanguage = activeAudioStream.isNotEmpty
      ? activeAudioStream['Language'] as String?
      : null;

  var subtitleMode = session.subtitleEnabled == false
      ? SubtitleMode.none
      : prefs.get(UserPreferences.subtitleMode);

  var preferredLanguage = session.subtitleLanguage;
  // No track in this episode carries the remembered one, so fall back to its
  // language and make sure subtitles are on to show it. A remembered track
  // with no language tag has nothing to fall back to.
  if (preferredLanguage == null && seriesSubPref.language.isNotEmpty) {
    preferredLanguage = seriesSubPref.language;
    if (subtitleMode == SubtitleMode.none) {
      subtitleMode = SubtitleMode.always;
    }
  }

  preferredLanguage ??=
      (prefs.get(UserPreferences.defaultSubtitleLanguage) as String? ?? '');

  return _rankSubtitles(
    subtitleStreams: subtitleStreams,
    prefs: prefs,
    subtitleMode: subtitleMode,
    preferredLanguage: preferredLanguage,
    activeAudioLanguage: activeAudioLanguage,
  );
}

/// The track a short rewind brings up while subtitles are off: the best full
/// track for the viewer's subtitle languages, whatever the subtitle mode says.
int? selectRewindSubtitleIndex({
  required List<Map<String, dynamic>> subtitleStreams,
  required UserPreferences prefs,
}) {
  final full = subtitleStreams
      .where((s) => !isForcedSubtitleStream(s))
      .toList();
  if (full.isEmpty) return null;
  return _rankSubtitles(
    subtitleStreams: full,
    prefs: prefs,
    subtitleMode: SubtitleMode.always,
    preferredLanguage:
        prefs.get(UserPreferences.defaultSubtitleLanguage) as String? ?? '',
    activeAudioLanguage: null,
  );
}

/// The words the Kids Mode switch turns on, or null when none are in a
/// language this home reads. The spoken language comes first when the profile
/// or the app uses it, then the subtitle language, its fallback and the app's
/// language. Signs-only tracks never count.
int? selectKidsSubtitleIndex({
  required List<Map<String, dynamic>> subtitleStreams,
  required String? spokenLanguage,
  required String appLanguage,
  required UserPreferences prefs,
}) {
  final full = subtitleStreams
      .where((s) => s['Index'] is int && !isForcedSubtitleStream(s))
      .toList();
  final subtitle =
      prefs.get(UserPreferences.defaultSubtitleLanguage) as String? ?? '';
  final fallback =
      prefs.get(UserPreferences.fallbackSubtitleLanguage) as String? ?? '';
  final audio =
      prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? '';
  final spoken = spokenLanguage ?? '';
  final homeSpeaksIt = [
    subtitle,
    fallback,
    audio,
    appLanguage,
  ].any((language) => matchLang(spoken, language));
  for (final language in [
    if (homeSpeaksIt) spoken,
    subtitle,
    fallback,
    appLanguage,
  ]) {
    final matching = full
        .where((s) => matchLang(s['Language'] as String?, language))
        .toList();
    if (matching.isEmpty) continue;
    final pick = _rankSubtitles(
      subtitleStreams: matching,
      prefs: prefs,
      subtitleMode: SubtitleMode.always,
      preferredLanguage: language,
      activeAudioLanguage: null,
    );
    if (pick != null && pick >= 0) return pick;
  }
  return null;
}

/// One audio track per language for the Kids Mode language button, in the
/// order the file lists them, leaving out commentary and described audio.
/// Empty unless there are at least two languages to choose from.
List<({int index, String language})> kidsAudioLanguageChoices(
  List<Map<String, dynamic>> audioStreams,
) {
  final seen = <String>{};
  final choices = <({int index, String language})>[];
  for (final stream in audioStreams) {
    final index = stream['Index'];
    final language = stream['Language'];
    if (index is! int || language is! String) continue;
    if (isCommentaryAudioStream(stream) ||
        isAudioDescriptionAudioStream(stream)) {
      continue;
    }
    final key = toIso3Language(normalizeLanguage(language));
    if (key.isEmpty || key == 'und' || !seen.add(key)) continue;
    choices.add((index: index, language: language));
  }
  return choices.length < 2 ? const [] : choices;
}

int? _rankSubtitles({
  required List<Map<String, dynamic>> subtitleStreams,
  required UserPreferences prefs,
  required SubtitleMode subtitleMode,
  required String preferredLanguage,
  required String? activeAudioLanguage,
}) {
  return computeEffectiveSubtitleIndex(
    subtitleStreams: subtitleStreams,
    selectedSubtitleIndex: null,
    activePlaybackSubtitleIndex: null,
    subtitleMode: subtitleMode,
    preferredLanguage: preferredLanguage,
    fallbackLanguage:
        prefs.get(UserPreferences.fallbackSubtitleLanguage) as String? ?? '',
    preferSdh: prefs.get(UserPreferences.preferSdhSubtitles) as bool? ?? false,
    preferTextSubtitles:
        prefs.get(UserPreferences.preferTextSubtitles) as bool? ?? false,
    preferExternalSubtitles:
        prefs.get(UserPreferences.preferExternalSubtitles) as bool? ?? false,
    pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay) as bool? ?? false,
    assDirectPlay: prefs.get(UserPreferences.assDirectPlay) as bool? ?? false,
    preferredAudioLanguage:
        prefs.get(UserPreferences.defaultAudioLanguage) as String? ?? 'auto',
    activeAudioLanguage: activeAudioLanguage,
  );
}
