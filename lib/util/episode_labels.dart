import '../data/models/aggregated_item.dart';
import '../l10n/app_localizations.dart';

/// Localized episode numbers that cover a multi-episode file, which shows its
/// whole range ("Episode 1-2") instead of only its first episode. The plain
/// "S2:E5" / "S2:E5-6" code is [AggregatedItem.seasonEpisodeCode].
extension EpisodeLabels on AggregatedItem {
  /// "Episode 5", or "Episode 5-6"; null without an episode number.
  String? episodeLabel(AppLocalizations l10n) {
    final first = indexNumber;
    if (first == null) return null;
    final last = indexNumberEnd;
    return last == null
        ? l10n.episodeNumber(first)
        : l10n.episodeRangeLabel(first, last);
  }

  /// "S2 E5", or "S2 E5-6"; null without both numbers.
  String? seasonEpisodeLabel(AppLocalizations l10n) {
    final season = parentIndexNumber;
    final first = indexNumber;
    if (season == null || first == null) return null;
    final last = indexNumberEnd;
    return last == null
        ? l10n.seasonEpisodeLabel(season, first)
        : l10n.seasonEpisodeRangeLabel(season, first, last);
  }

  /// "E5", or "E5-6"; null without an episode number.
  String? shortEpisodeLabel(AppLocalizations l10n) {
    final first = indexNumber;
    if (first == null) return null;
    final last = indexNumberEnd;
    return last == null
        ? l10n.marqueeEpisodeNumber(first)
        : l10n.marqueeEpisodeRange(first, last);
  }
}
