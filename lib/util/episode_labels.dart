import '../data/models/aggregated_item.dart';
import '../l10n/app_localizations.dart';

/// "S1:E3", or "S1:E3-4" for one file holding several episodes. Reads
/// "Episode 3" when the season is missing, and null without an episode.
/// Takes the numbers as they come, since Sonarr sends text.
String? seasonEpisodeText(
  AppLocalizations l10n, {
  required Object? season,
  required Object? episode,
  Object? last,
}) => AggregatedItem(
  id: '',
  serverId: '',
  rawData: {
    'ParentIndexNumber': season,
    'IndexNumber': episode,
    'IndexNumberEnd': last,
  },
).seasonEpisodeText(l10n);

/// The same label for an item that's still a plain map, as a queue entry or an
/// offline download is.
String? mapEpisodeText(AppLocalizations l10n, Map? item) => seasonEpisodeText(
  l10n,
  season: item?['ParentIndexNumber'],
  episode: item?['IndexNumber'],
  last: item?['IndexNumberEnd'],
);

/// Localized episode numbers that cover a multi-episode file, which shows its
/// whole range ("Episode 1-2") instead of only its first episode.
extension EpisodeLabels on AggregatedItem {
  /// "S1:E5", or "Episode 5" when the season is missing.
  String? seasonEpisodeText(AppLocalizations l10n) =>
      seasonEpisodeLabel(l10n) ?? episodeLabel(l10n);

  /// "Episode 5", or "Episode 5-6"; null without an episode number.
  String? episodeLabel(AppLocalizations l10n) {
    final first = indexNumber;
    if (first == null) return null;
    final last = indexNumberEnd;
    return last == null
        ? l10n.episodeNumber(first)
        : l10n.episodeRangeLabel(first, last);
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
