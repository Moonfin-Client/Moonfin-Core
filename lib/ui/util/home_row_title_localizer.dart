import '../../data/models/home_row.dart';
import '../../l10n/app_localizations.dart';
import '../../preference/home_section_config.dart';
import '../../preference/preference_constants.dart';
import '../../preference/seerr_preferences.dart';
import '../../util/server_section_title.dart';
import 'discovery_row_titles.dart';

// Keep personal playlists, collections and the server's own sections out
// of the English discovery catalog, even if a name happens to match.
const _discoverySources = {
  HomeSectionPluginSource.custom,
  HomeSectionPluginSource.seerr,
  HomeSectionPluginSource.genres,
};

/// The row picker shows the same title as Home. Editing and syncing still
/// use the original pluginDisplayText.
String localizePluginRowTitle(
  HomeSectionConfig config,
  AppLocalizations l10n, {
  required String fallback,
}) {
  final title = config.pluginDisplayText;
  if (title == null || title.isEmpty) return fallback;
  return _discoverySources.contains(config.pluginSource)
      ? localizeDiscoveryTitle(title, l10n)
      : title;
}

/// Use the saved name to distinguish sliders and custom lists in settings.
/// The same label can then be passed on to the delete confirmation.
Map<String, String> pluginRowChoices(
  Iterable<HomeSectionConfig> rows,
  AppLocalizations l10n, {
  required String fallback,
}) {
  final byId = {for (final row in rows) row.stableId: row};
  return distinctDiscoveryChoices(
    byId.map((id, row) => MapEntry(
      id,
      localizePluginRowTitle(row, l10n, fallback: fallback),
    )),
    (id) => byId[id]!.pluginDisplayText ?? '',
  );
}

/// The Seerr page builds its rows from the type alone, so it localizes the
/// title here rather than carrying one around.
String localizeSeerrRowTitle(SeerrRowType type, AppLocalizations l10n) =>
    switch (type) {
      SeerrRowType.shortcuts => seerrBrand(l10n.seerrShortcutsRow),
      SeerrRowType.recentRequests => l10n.recentRequests,
      SeerrRowType.recentlyAdded => l10n.recentlyAdded,
      SeerrRowType.yourWatchlist => l10n.yourWatchlist,
      SeerrRowType.trending => l10n.trending,
      SeerrRowType.popularMovies => l10n.popularMovies,
      SeerrRowType.movieGenres => l10n.movieGenres,
      SeerrRowType.upcomingMovies => l10n.upcomingMovies,
      SeerrRowType.studios => l10n.studios,
      SeerrRowType.popularSeries => l10n.popularSeries,
      SeerrRowType.seriesGenres => l10n.seriesGenres,
      SeerrRowType.upcomingSeries => l10n.upcomingSeries,
      SeerrRowType.networks => l10n.networks,
    };

/// The seasonal row is titled after the holiday Moonbase picked, which it names
/// by id.
String seasonalHolidayTitle(String holiday, AppLocalizations l10n) =>
    switch (holiday) {
      'newYear' => l10n.holidayNewYear,
      'valentines' => l10n.holidayValentines,
      'easter' => l10n.holidayEaster,
      'pride' => l10n.holidayPride,
      'halloween' => l10n.holidayHalloween,
      'thanksgiving' => l10n.holidayThanksgiving,
      'christmas' => l10n.holidayChristmas,
      'lunarNewYear' => l10n.holidayLunarNewYear,
      'diwali' => l10n.holidayDiwali,
      _ => l10n.seasonalRow,
    };

String localizeHomeRowTitle({
  required HomeRow row,
  required AppLocalizations l10n,
  bool mergeContinueWatchingAndNextUp = false,
}) {
  // Translated as it's shown, so a language picked after the row loaded applies.
  final serverSection = row.serverSection;
  if (serverSection != null) {
    return localizeServerSectionTitle(serverSection, l10n);
  }
  switch (row.id) {
    case 'resume':
      return mergeContinueWatchingAndNextUp
          ? l10n.continueWatchingAndNextUp
          : l10n.continueWatching;
    case 'resumeAudio':
      return l10n.continueListening;
    case 'nextUp':
      return l10n.nextUp;
    case 'latestMedia':
      return l10n.latestMedia;
    case 'playlists':
      return l10n.playlists;
    case 'audioPlaylists':
      return l10n.audioPlaylists;
    case 'audioArtists':
      return l10n.artists;
    case 'audioAlbums':
      return l10n.albums;
    case 'favorites_movies':
      return l10n.favoriteMoviesRow;
    case 'favorites_series':
      return l10n.favoriteSeriesRow;
    case 'favorites_episodes':
      return l10n.favoriteEpisodesRow;
    case 'favorites_people':
      return l10n.favoritePeopleRow;
    case 'favorites_artists':
      return l10n.favoriteArtistsRow;
    case 'favorites_musicvideos':
      return l10n.favoriteMusicVideosRow;
    case 'favorites_albums':
      return l10n.favoriteAlbumsRow;
    case 'favorites_songs':
      return l10n.favoriteSongsRow;
    case 'collections':
      return l10n.collections;
    case 'genres':
      return l10n.genres;
    case 'libraryTiles':
    case 'libraryTilesSmall':
      return l10n.myMedia;
    case 'liveTv':
      return l10n.liveTv;
    case 'onNow':
    case 'liveTvOnNow':
      return l10n.onNow;
    case 'liveTvFavorites':
      return l10n.favoriteChannels;
    case 'activeRecordings':
      return l10n.activeRecordings;
    case 'radarr_calendar':
      return l10n.radarrCalendarRow;
    case 'sonarr_calendar':
      return l10n.sonarrCalendarRow;
    case 'merged_calendar':
      return l10n.mergedCalendarRow;
    case 'seerr_recent_requests':
      return l10n.recentRequests;
    case 'seerr_watchlist':
      return l10n.yourWatchlist;
    case 'seerr_recently_added':
      return l10n.recentlyAdded;
    case 'seerr_popular_movies':
      return l10n.popularMovies;
    case 'seerr_upcoming_movies':
      return l10n.upcomingMovies;
    case 'seerr_popular_series':
      return l10n.popularSeries;
    case 'seerr_upcoming_series':
      return l10n.upcomingSeries;
    case 'seerr_shortcuts':
      return seerrBrand(l10n.seerrShortcutsRow);
    case 'seerr_trending':
      return l10n.trending;
    case 'seerr_movie_genres':
      return l10n.movieGenres;
    case 'seerr_studios':
      return l10n.studios;
    case 'seerr_series_genres':
      return l10n.seriesGenres;
    case 'seerr_networks':
      return l10n.networks;
    case 'rewatch':
      return l10n.rewatchRowTitle;
    case 'mdblist_watching_now':
      return l10n.mdblistWatchingNow;
  }

  if (row.id.startsWith('resume_')) return l10n.continueWatching;
  if (row.id.startsWith('nextUp_')) return l10n.nextUp;
  if (row.id.startsWith('lastPlayed_')) return l10n.lastPlayed;
  if (row.id.startsWith('albumartist_')) return l10n.albumArtists;
  if (row.id.startsWith('musicartist_')) return l10n.artists;
  if (row.id.startsWith('musicalbum_')) return l10n.albums;
  if (row.id.startsWith('latestBooks_')) return l10n.latestBooks;
  if (row.id.startsWith('latestAudiobooks_')) return l10n.latestAudiobooks;
  if (row.id.startsWith('latestComics_')) return l10n.latestComics;

  if (row.id.startsWith('latest_')) {
    return _localizeLatestRowTitle(row.title, l10n);
  }

  if (row.id.startsWith('sinceYouWatched')) {
    return _localizeSinceYouWatchedTitle(row.title, l10n);
  }

  if (row.id.startsWith('imdb_')) {
    return row.title.replaceAll('IMDb ', '').replaceAll('IMDb', '').trim();
  }
  // Both the slider in Discover and its pinned copy on Home use the
  // originating plugin's stable ID, including when loaded from disk.
  if (row.id.startsWith('tmdb_') ||
      row.id.startsWith('mdblist_') ||
      row.id.startsWith('justwatch_') ||
      _discoverySources.any(
        (source) => row.id.startsWith('pluginDynamic:${source.serializedName}:'),
      )) {
    return localizeDiscoveryTitle(row.title, l10n);
  }
  return row.title;
}

/// The data layer has no localizations, so it titles the row in English with the
/// watched item in quotes, and the item is read back out here.
String _localizeSinceYouWatchedTitle(String title, AppLocalizations l10n) {
  const itemPrefix = 'Since you watched "';
  if (title.startsWith(itemPrefix) && title.endsWith('"')) {
    return l10n.sinceYouWatchedItemRowTitle(
      title.substring(itemPrefix.length, title.length - 1),
    );
  }
  return l10n.sinceYouWatchedRowTitle;
}

String _localizeLatestRowTitle(String title, AppLocalizations l10n) {
  const latestPrefix = 'Latest ';
  if (!title.startsWith(latestPrefix)) return title;
  final libraryName = title.substring(latestPrefix.length);
  return l10n.latestLibraryName(libraryName);
}
