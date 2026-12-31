import 'dart:ui' show Locale;

import '../../l10n/app_localizations.dart';

/// Resolve a shared row name only when the whole heading matches a catalog
/// entry. Private names, list IDs and the value in the editor stay untouched.
String localizeDiscoveryTitle(String title, AppLocalizations l10n) {
  final read = _titles[_key(title)];
  if (read == null) return title;
  final translated = read(l10n);
  // A locale can still be waiting for its Weblate translation. Preserve the
  // original spelling, including aliases like "Popular TV", in that case.
  return translated == read(_english) ? title : translated;
}

String _key(String title) => title.trim().replaceAll('’', "'").toLowerCase();

/// Two different headings can translate to the same words. Only qualify
/// those entries in a picker. Keep its original keys and order.
Map<String, String> distinctDiscoveryChoices(
  Map<String, String> titles,
  String Function(String id) qualifier,
) {
  final seen = <String>{};
  final duplicates = <String>{};
  for (final title in titles.values) {
    if (!seen.add(_key(title))) duplicates.add(_key(title));
  }
  if (duplicates.isEmpty) return titles;

  seen.removeAll(duplicates);
  final result = <String, String>{};
  for (final MapEntry(:key, :value) in titles.entries) {
    if (!duplicates.contains(_key(value))) {
      result[key] = value;
      continue;
    }
    final detail = qualifier(key);
    final base = detail.isEmpty || detail == value ? value : '$value ($detail)';
    var label = base;
    var index = 2;
    while (!seen.add(_key(label))) {
      label = '$base · ${index++}';
    }
    result[key] = label;
  }
  return result;
}

typedef _ReadTitle = String Function(AppLocalizations);
final _english = lookupAppLocalizations(const Locale('en'));

// Index the English source strings once. Store getters, never a viewer's
// translations, so the same cached row can render in another language.
final _titles = <String, _ReadTitle>{
  for (final read in <_ReadTitle>[
    (l) => l.discover,
    (l) => l.movies,
    (l) => l.series,
    (l) => l.tvShows,
    (l) => l.genres,
    (l) => l.news,
    (l) => l.kids,
    (l) => l.music,
    (l) => l.discoveryRowFamily,
    (l) => l.discoveryRowWatchlist,
    (l) => l.yourWatchlist,
    (l) => l.trending,
    (l) => l.movieGenres,
    (l) => l.seriesGenres,
    (l) => l.popularMovies,
    (l) => l.popularSeries,
    (l) => l.upcomingMovies,
    (l) => l.upcomingSeries,
    (l) => l.networks,
    (l) => l.studios,
    (l) => l.recentRequests,
    (l) => l.recentlyAdded,
    (l) => l.recentlyReleased,
    (l) => l.collections,
    (l) => l.favoriteMoviesRow,
    (l) => l.favoriteSeriesRow,
    (l) => l.continueWatching,
    (l) => l.nextUp,
    (l) => l.rewatchRowTitle,
    (l) => l.mergedCalendarRow,
    (l) => l.mediaBarNewReleasesSection,
    (l) => l.marqueeComingSoon,
    (l) => l.siloSectionBecauseYouWatched,
    (l) => l.siloSectionForYou,
    (l) => l.siloSectionHiddenGems,
    (l) => l.siloSectionHighlyRatedInLibrary,
    (l) => l.siloSectionRandomPicks,
    (l) => l.siloSectionRecentlyAddedMovies,
    (l) => l.siloSectionRecentlyAddedTv,
    (l) => l.siloSectionRecentlyReleasedMovies,
    (l) => l.siloSectionRecommendedForYou,
    (l) => l.siloSectionReturningShows,
    (l) => l.siloSectionTopPicksToday,
    (l) => l.siloSectionTopRated,
    (l) => l.siloSectionTopRatedMovies,
    (l) => l.siloSectionTopRatedTv,
    (l) => l.siloSectionTrendingThisWeek,
    (l) => l.tvSeries,
    (l) => l.bookDiscoverFeatured,
    (l) => l.discoveryRowUpcoming,

    // External charts.
    (l) => l.discoveryRowAiringTodayTv,
    (l) => l.discoveryRowHighlyRatedNewMovies,
    (l) => l.discoveryRowHighlyRatedNewSeries,
    (l) => l.discoveryRowKoreanDramas,
    (l) => l.discoveryRowMostAnticipatedMovies,
    (l) => l.discoveryRowMostAnticipatedShows,
    (l) => l.discoveryRowMostWatchedMoviesThisWeek,
    (l) => l.discoveryRowMostWatchedMoviesThisYear,
    (l) => l.discoveryRowMostWatchedShowsThisWeek,
    (l) => l.discoveryRowMostWatchedShowsThisYear,
    (l) => l.discoveryRowNewDigitalReleases,
    (l) => l.discoveryRowNowPlayingMovies,
    (l) => l.discoveryRowOnTheAirTv,
    (l) => l.discoveryRowPopularAnime,
    (l) => l.discoveryRowStreamingChartMovies,
    (l) => l.discoveryRowStreamingChartShows,
    (l) => l.discoveryRowTopStreamingMoviesToday,
    (l) => l.discoveryRowTopStreamingShowsToday,
    (l) => l.discoveryRowTrendingAllDaily,
    (l) => l.discoveryRowTrendingAllWeekly,
    (l) => l.discoveryRowTrendingMoviesDaily,
    (l) => l.discoveryRowTrendingMoviesWeekly,
    (l) => l.discoveryRowTrendingTvDaily,
    (l) => l.discoveryRowTrendingTvWeekly,

    // Genres and common themes for custom lists and Seerr sliders.
    (l) => l.discoveryRowAction,
    (l) => l.discoveryRowActionAndAdventure,
    (l) => l.discoveryRowActionMovies,
    (l) => l.discoveryRowAdventure,
    (l) => l.discoveryRowAnimation,
    (l) => l.discoveryRowAnime,
    (l) => l.discoveryRowBasedonTrueStories,
    (l) => l.discoveryRowBookAdaptations,
    (l) => l.discoveryRowBritishSeries,
    (l) => l.discoveryRowComedies,
    (l) => l.discoveryRowComedy,
    (l) => l.discoveryRowComedyMovies,
    (l) => l.discoveryRowConcertFilms,
    (l) => l.discoveryRowCookingShows,
    (l) => l.discoveryRowCrime,
    (l) => l.discoveryRowCrimeSeries,
    (l) => l.discoveryRowDarkComedies,
    (l) => l.discoveryRowDocumentaries,
    (l) => l.discoveryRowDocumentary,
    (l) => l.discoveryRowDocuseries,
    (l) => l.discoveryRowDrama,
    (l) => l.discoveryRowDramas,
    (l) => l.discoveryRowDystopianWorlds,
    (l) => l.discoveryRowFamilyMovies,
    (l) => l.discoveryRowFantasy,
    (l) => l.discoveryRowFantasyMovies,
    (l) => l.discoveryRowGameShows,
    (l) => l.discoveryRowHeistMovies,
    (l) => l.discoveryRowHistory,
    (l) => l.discoveryRowHomeRenovation,
    (l) => l.discoveryRowHorror,
    (l) => l.discoveryRowHorrorMovies,
    (l) => l.discoveryRowKidsShows,
    (l) => l.discoveryRowKoreanSeries,
    (l) => l.discoveryRowLateNight,
    (l) => l.discoveryRowLegalDramas,
    (l) => l.discoveryRowLimitedSeries,
    (l) => l.discoveryRowMartialArts,
    (l) => l.discoveryRowMedicalDramas,
    (l) => l.discoveryRowMusicDocumentaries,
    (l) => l.discoveryRowMystery,
    (l) => l.discoveryRowNatureAndWildlife,
    (l) => l.discoveryRowNewsAndCurrentAffairs,
    (l) => l.discoveryRowNordicNoir,
    (l) => l.discoveryRowPsychologicalThrillers,
    (l) => l.discoveryRowReality,
    (l) => l.discoveryRowRealityTv,
    (l) => l.discoveryRowRomance,
    (l) => l.discoveryRowSciFiAndFantasy,
    (l) => l.discoveryRowSciFiAndFantasySeries,
    (l) => l.discoveryRowSciFiMovies,
    (l) => l.discoveryRowScienceDocumentaries,
    (l) => l.discoveryRowScienceFiction,
    (l) => l.discoveryRowSoap,
    (l) => l.discoveryRowSoaps,
    (l) => l.discoveryRowSpaceAdventures,
    (l) => l.discoveryRowSportsDocumentaries,
    (l) => l.discoveryRowSpyMovies,
    (l) => l.discoveryRowStandUpSpecials,
    (l) => l.discoveryRowSupernaturalHorror,
    (l) => l.discoveryRowSurvivalStories,
    (l) => l.discoveryRowTalk,
    (l) => l.discoveryRowTalkShows,
    (l) => l.discoveryRowThriller,
    (l) => l.discoveryRowThrillers,
    (l) => l.discoveryRowTimeTravel,
    (l) => l.discoveryRowTravelShows,
    (l) => l.discoveryRowTrueCrime,
    (l) => l.discoveryRowTvMovie,
    (l) => l.discoveryRowWar,
    (l) => l.discoveryRowWarAndPolitics,
    (l) => l.discoveryRowWarMovies,
    (l) => l.discoveryRowWestern,
    (l) => l.discoveryRowWesterns,

    // Limit templates to known services. A name such as "Alex's Movies"
    // is a custom label, even though it ends in a familiar word.
    for (final provider in const [
      'Netflix',
      'Prime Video',
      'Disney+',
      'HBO Max',
      'Apple TV',
      'Apple TV+',
      'Paramount+',
      'Hulu',
      'Peacock',
    ]) ...[
      (l) => l.discoveryRowPopularOn(provider),
      (l) => l.discoveryRowProviderMovies(provider),
      (l) => l.discoveryRowProviderSeries(provider),
    ],
  ])
    _key(read(_english)): read,

  // Different catalogs use Shows, TV and Series for the same row.
  'most anticipated series': (l) => l.discoveryRowMostAnticipatedShows,
  'most watched series this week': (l) =>
      l.discoveryRowMostWatchedShowsThisWeek,
  'most watched series this year': (l) =>
      l.discoveryRowMostWatchedShowsThisYear,
  'popular tv': (l) => l.popularSeries,
  'popular shows': (l) => l.popularSeries,
  'returning series': (l) => l.siloSectionReturningShows,
  'upcoming tv': (l) => l.upcomingSeries,
  'upcoming shows': (l) => l.upcomingSeries,
  'top rated series': (l) => l.siloSectionTopRatedTv,
  'recently added series': (l) => l.siloSectionRecentlyAddedTv,
  'recently requested': (l) => l.recentRequests,
};
