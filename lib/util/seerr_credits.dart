import '../data/models/aggregated_item.dart';
import '../data/repositories/seerr_repository.dart';
import '../data/services/seerr/seerr_api_models.dart';
import '../preference/user_preferences.dart';

/// A person's combined credits from Seerr, split the way the detail screens
/// show them.
typedef SeerrPersonCredits = ({
  List<SeerrDiscoverItem> cast,
  List<SeerrDiscoverItem> crew,
});

/// Jobs that say nothing about what a person did on a title.
const _excludedJobs = {'thanks', 'special thanks'};

/// Fetches [personId]'s combined credits, keeping only entries with artwork
/// and dropping blocklisted titles and courtesy crew jobs. A library title
/// without a poster stays, since Silo's credits are library titles. Every
/// detail style shows the same list, so they all come through here.
Future<SeerrPersonCredits> loadSeerrPersonCredits(
  SeerrRepository repo,
  int personId,
) async {
  final credits = await repo.getPersonCombinedCredits(personId);
  int byTitle(SeerrDiscoverItem a, SeerrDiscoverItem b) =>
      a.displayTitle.compareTo(b.displayTitle);
  bool shows(SeerrDiscoverItem i) =>
      (i.posterPath != null || i.mediaInfo?.jellyfinMediaId != null) &&
      !i.isBlacklisted;
  return (
    cast: credits.cast.where(shows).toList()..sort(byTitle),
    crew:
        credits.crew
            .where(
              (i) => shows(i) && !_excludedJobs.contains(i.job?.toLowerCase()),
            )
            .toList()
          ..sort(byTitle),
  );
}

/// Collapses repeats of the same title into one entry, joining the roles or
/// jobs that earned it a place. Seerr lists a title once per credit, so a
/// person who wrote and directed the same film appears twice without this.
List<SeerrDiscoverItem> groupSeerrCredits(
  List<SeerrDiscoverItem> list, {
  required bool isCrew,
}) {
  final grouped = <String, List<SeerrDiscoverItem>>{};
  for (final item in list) {
    final key = '${item.mediaType ?? ''}:${item.id}';
    grouped.putIfAbsent(key, () => []).add(item);
  }

  return [
    for (final entries in grouped.values)
      if (entries.length == 1)
        entries.first
      else
        _merged(entries, isCrew: isCrew),
  ];
}

SeerrDiscoverItem _merged(
  List<SeerrDiscoverItem> entries, {
  required bool isCrew,
}) {
  final first = entries.first;
  final parts = <String>{};
  for (final entry in entries) {
    final part = isCrew ? (entry.job ?? entry.department) : entry.character;
    if (part != null && part.isNotEmpty) parts.add(part);
  }
  final combined = parts.join(', ');
  return SeerrDiscoverItem(
    id: first.id,
    mediaType: first.mediaType,
    title: first.title,
    name: first.name,
    originalTitle: first.originalTitle,
    originalName: first.originalName,
    posterPath: first.posterPath,
    backdropPath: first.backdropPath,
    overview: first.overview,
    releaseDate: first.releaseDate,
    firstAirDate: first.firstAirDate,
    originalLanguage: first.originalLanguage,
    genreIds: first.genreIds,
    voteAverage: first.voteAverage,
    voteCount: first.voteCount,
    popularity: first.popularity,
    adult: first.adult,
    mediaInfo: first.mediaInfo,
    character: isCrew
        ? first.character
        : (combined.isNotEmpty ? combined : null),
    job: isCrew ? (combined.isNotEmpty ? combined : null) : first.job,
    department: first.department,
  );
}

/// Orders a person's credits by the person page sort preference. Entries with
/// no date at all sink to the bottom whichever way the dates run.
List<SeerrDiscoverItem> sortSeerrCredits(
  List<SeerrDiscoverItem> items,
  String sortOption,
) {
  final sorted = List<SeerrDiscoverItem>.from(items);

  int byTitle(SeerrDiscoverItem a, SeerrDiscoverItem b) =>
      a.displayTitle.toLowerCase().compareTo(b.displayTitle.toLowerCase());

  if (sortOption == 'alphabetical') {
    return sorted..sort(byTitle);
  }

  final ascending = sortOption == 'releaseDateAsc';

  sorted.sort((a, b) {
    final rawA = a.releaseDate ?? a.firstAirDate;
    final rawB = b.releaseDate ?? b.firstAirDate;

    if (rawA == null && rawB == null) return byTitle(a, b);
    if (rawA == null) return 1;
    if (rawB == null) return -1;

    final dateA = DateTime.tryParse(rawA);
    final dateB = DateTime.tryParse(rawB);

    if (dateA == null && dateB == null) return rawA.compareTo(rawB);
    if (dateA == null) return 1;
    if (dateB == null) return -1;

    final comparison = dateA.compareTo(dateB);
    if (comparison != 0) {
      return ascending ? comparison : -comparison;
    }

    final titleComparison = byTitle(a, b);
    return ascending ? titleComparison : -titleComparison;
  });

  return sorted;
}

/// [list] in the viewer's person page order, with repeats of a title folded
/// into one when they asked for that.
List<SeerrDiscoverItem> arrangeSeerrCredits(
  List<SeerrDiscoverItem> list,
  UserPreferences prefs, {
  required bool isCrew,
}) => sortSeerrCredits(
  prefs.get(UserPreferences.personPageGroupItems)
      ? groupSeerrCredits(list, isCrew: isCrew)
      : list,
  prefs.get(UserPreferences.personPageSortOption),
);

/// Orders a person's Jellyfin filmography items by the person page sort preference.
/// Items with no date at all sink to the bottom whichever way the dates run.
List<AggregatedItem> sortJellyfinFilmography(
  List<AggregatedItem> items,
  String sortOption,
) {
  final sorted = List<AggregatedItem>.from(items);
  if (sortOption == 'alphabetical') {
    return sorted..sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
  }

  final ascending = sortOption == 'releaseDateAsc';
  sorted.sort((a, b) {
    final dateA =
        a.premiereDate ??
        (a.productionYear != null ? DateTime(a.productionYear!) : null);
    final dateB =
        b.premiereDate ??
        (b.productionYear != null ? DateTime(b.productionYear!) : null);

    if (dateA == null && dateB == null) {
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }
    if (dateA == null) return 1;
    if (dateB == null) return -1;

    final comparison = dateA.compareTo(dateB);
    if (comparison != 0) {
      return ascending ? comparison : -comparison;
    }

    final nameComparison = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return ascending ? nameComparison : -nameComparison;
  });

  return sorted;
}
