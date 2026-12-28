import 'package:collection/collection.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../../l10n/app_localizations.dart';

typedef _KnownSeasons = ({
  AggregatedItem? page,
  List<AggregatedItem> seasons,
  List<AggregatedItem> episodes,
  List<AggregatedItem> seriesEpisodes,
  Map<String, int> numbers,
  Map<int, String> names,
});

final _known = Expando<_KnownSeasons>();

/// Which season an episode is listed under. The server leaves the number off
/// an episode it couldn't place, so picking episodes by their own number alone
/// would lose those.
extension EpisodeSeasons on ItemDetailViewModel {
  /// [episode]'s season number, else that of the season it is filed in. From
  /// [ItemDetailViewModel.unknownSeason] up, that season has no number, and
  /// [ItemDetailViewModel.noSeason] is for an episode filed in none.
  int seasonOf(AggregatedItem episode) {
    final number = episode.parentIndexNumber;
    if (number != null) return number;
    var id = episode.seasonId ?? '';
    // A season's own page lists only its own episodes.
    if (id.isEmpty && item?.type == 'Season') id = item!.id;
    return _knownSeasons.numbers[id] ?? ItemDetailViewModel.noSeason;
  }

  /// The seasons [episodes] are listed under, in order, the unknown one last.
  List<int> seasonsOf(Iterable<AggregatedItem> episodes) =>
      episodes.map(seasonOf).toSet().toList()..sort();

  /// By season as [seasonOf] has it, then as [compareInSeason].
  int compareInSeasons(AggregatedItem a, AggregatedItem b) {
    final season = seasonOf(a).compareTo(seasonOf(b));
    return season != 0 ? season : compareInSeason(a, b);
  }

  /// Two episodes of the same season, by number, then name. Those with no
  /// number go where the server, and so playback, has them: first, but last
  /// in Specials.
  int compareInSeason(AggregatedItem a, AggregatedItem b) {
    final missing = seasonOf(a) == 0 ? ItemDetailViewModel.unknownSeason : 0;
    final number = (a.indexNumber ?? missing).compareTo(
      b.indexNumber ?? missing,
    );
    return number != 0
        ? number
        : a.name.toLowerCase().compareTo(b.name.toLowerCase());
  }

  /// The show's own item for season [number], when its seasons are loaded.
  AggregatedItem? seasonItem(int number) => seasons.firstWhereOrNull(
    (s) => ItemDetailViewModel.seasonNumberIn(seasons, s) == number,
  );

  /// A season with no number goes by the server's name for it.
  String seasonLabel(AppLocalizations l10n, int number) {
    if (number == 0) return l10n.specials;
    if (number < ItemDetailViewModel.unknownSeason) {
      return l10n.seasonNumber(number);
    }
    return _knownSeasons.names[number] ?? l10n.other;
  }

  // Kept until a list is replaced, since a long show asks for every episode.
  _KnownSeasons get _knownSeasons {
    final known = _known[this];
    if (known != null &&
        identical(known.page, item) &&
        identical(known.seasons, seasons) &&
        identical(known.episodes, episodes) &&
        identical(known.seriesEpisodes, seriesEpisodes)) {
      return known;
    }
    final page = item;
    final numbers = <String, int>{};
    final names = <int, String>{};
    void name(int number, String? name) {
      final trimmed = name?.trim() ?? '';
      if (trimmed.isNotEmpty) names.putIfAbsent(number, () => trimmed);
    }

    for (final season in [...seasons, if (page?.type == 'Season') page!]) {
      if (season.id.isEmpty || numbers.containsKey(season.id)) continue;
      final number = ItemDetailViewModel.seasonNumberIn(seasons, season);
      numbers[season.id] = number;
      name(number, season.name);
    }

    // An episode's page has no seasons, so its neighbours tell. A special can
    // be filed with the season it aired in, so its 0 only counts when nothing
    // else does.
    final neighbours = [
      if (page?.type == 'Episode') page!,
      ...seriesEpisodes,
      ...episodes,
    ];
    final told = <String, int>{};
    for (final episode in neighbours) {
      final id = episode.seasonId ?? '';
      final number = episode.parentIndexNumber;
      if (id.isEmpty || number == null || numbers.containsKey(id)) continue;
      if ((told[id] ?? 0) == 0) told[id] = number;
    }
    numbers.addAll(told);

    // What's left has no number at all. Only its name keeps it apart.
    var next = ItemDetailViewModel.unknownSeason;
    for (final number in numbers.values) {
      if (number >= next) next = number + 1;
    }
    for (final episode in neighbours) {
      final id = episode.seasonId ?? '';
      final label = episode.rawData['SeasonName']?.toString();
      if (id.isEmpty || numbers.containsKey(id)) continue;
      if (label == null || label.trim().isEmpty) continue;
      numbers[id] = next;
      name(next++, label);
    }
    return _known[this] = (
      page: page,
      seasons: seasons,
      episodes: episodes,
      seriesEpisodes: seriesEpisodes,
      numbers: numbers,
      names: names,
    );
  }
}
