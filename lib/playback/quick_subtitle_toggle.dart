import 'package:playback_core/playback_core.dart';

import '../l10n/app_localizations.dart';
import '../preference/user_preferences.dart';
import '../util/playback_track_selection.dart';

/// One press that puts the subtitles out and back. Turning them off remembers
/// the track and turning them on brings it back. With Quick Subtitle Toggle
/// on, the best track for the viewer's languages stands in when there's
/// nothing to bring back.
class QuickSubtitleToggle {
  QuickSubtitleToggle(this._manager, this._prefs);

  final PlaybackManager _manager;
  final UserPreferences _prefs;

  /// The track the last press turned off.
  int? indexBeforeOff;

  /// Makes the change through [run], which answers false when it's refused.
  /// Returns the track that came on, -1 when they went off, or null when
  /// nothing changed. [onNothingToPick] hears about a press that found no
  /// track to bring up.
  Future<int?> press({
    required List<Map<String, dynamic>> streams,
    required Future<bool> Function(String label, Future<void> Function() action)
    run,
    required void Function() onNothingToPick,
  }) async {
    final active = _manager.subtitleStreamIndex ?? -1;
    if (active >= 0) {
      indexBeforeOff = active;
      return await run('subtitles_off', _manager.disableSubtitles) ? -1 : null;
    }
    final target = _targetIn(streams);
    if (target == null || target < 0) {
      onNothingToPick();
      return null;
    }
    return await run(
          'subtitles_on_$target',
          () => _manager.changeSubtitleTrack(target),
        )
        ? target
        : null;
  }

  int? _targetIn(List<Map<String, dynamic>> streams) {
    final secondary = _manager.secondarySubtitleStreamIndex;
    final usable = streams
        .where(
          (s) =>
              s['Type'] == 'Subtitle' &&
              s['Index'] is int &&
              s['Index'] != secondary,
        )
        .toList();
    if (usable.any((s) => s['Index'] == indexBeforeOff)) return indexBeforeOff;
    return _prefs.get(UserPreferences.quickSubtitleToggle)
        ? selectRewindSubtitleIndex(subtitleStreams: usable, prefs: _prefs)
        : null;
  }
}

/// What to tell the viewer after a press, from what it returned.
String subtitleToggleMessage(
  AppLocalizations l10n,
  List<Map<String, dynamic>> streams,
  int shown,
) {
  if (shown == -1) return l10n.playerSubtitlesOff;
  final stream = streams.firstWhere((s) => s['Index'] == shown);
  final name = [stream['DisplayTitle'], stream['Title'], stream['Language']]
      .whereType<String>()
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .firstOrNull;
  return l10n.playerSubtitlesOn(name ?? l10n.subtitles);
}
