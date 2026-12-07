import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_row_card_image.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:server_core/server_core.dart' show ImageApi;
import 'package:shared_preferences/shared_preferences.dart';

HomeRow _row(String id, [HomeRowType rowType = HomeRowType.pluginDynamic]) =>
    HomeRow(id: id, title: id, rowType: rowType);

/// A 200 px tall card at 1x, with series thumbnails off.
String? _resolveRowImageUrl(
  AggregatedItem item,
  ImageApi imageApi,
  ImageType imageType,
) => resolveRowImageUrl(item, imageApi, 200, imageType, false, 1);

/// Every built-in section, the way the sections screen fills the list in,
/// with the media bar first since it also matches recently released rows.
List<HomeSectionConfig> _everySection({bool radarrEnabled = true}) => [
  const HomeSectionConfig(type: HomeSectionType.mediaBar),
  for (final type in HomeSectionType.values)
    if (type != HomeSectionType.none && type != HomeSectionType.mediaBar)
      HomeSectionConfig(
        type: type,
        enabled: type != HomeSectionType.radarrCalendar || radarrEnabled,
      ),
];

/// Names the image kind and tag in the url so a test can tell which one a
/// card asked for.
class _TagEchoImageApi implements ImageApi {
  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'http://fake/$itemId/Primary?tag=${tag ?? ''}';

  @override
  String getThumbImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      'http://fake/$itemId/Thumb?tag=${tag ?? ''}';

  @override
  String getBannerImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      'http://fake/$itemId/Banner?tag=${tag ?? ''}';

  @override
  noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

AggregatedItem _studio(
  Map<String, String> imageTags, {
  String type = 'Studio',
}) => AggregatedItem(
  id: 'studio1',
  serverId: 'srv',
  rawData: {'Id': 'studio1', 'Type': type, 'ImageTags': imageTags},
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('which section a Home row comes from', () {
    // The ids and row types HomeViewModel and RowDataSource give each row.
    final rows = <HomeRow, HomeSectionType>{
      _row('resume', HomeRowType.resume): HomeSectionType.resume,
      _row('resumeAudio', HomeRowType.resumeAudio): HomeSectionType.resumeAudio,
      _row('nextUp', HomeRowType.nextUp): HomeSectionType.nextUp,
      _row('latestMedia', HomeRowType.latestMedia): HomeSectionType.latestMedia,
      _row('latest_lib1', HomeRowType.latestMedia): HomeSectionType.latestMedia,
      _row('latest_srv_lib1', HomeRowType.latestMedia):
          HomeSectionType.latestMedia,
      _row('recentlyReleased', HomeRowType.recentlyReleased):
          HomeSectionType.recentlyReleased,
      _row('recently_released_lib1', HomeRowType.recentlyReleased):
          HomeSectionType.recentlyReleased,
      _row('playlists', HomeRowType.playlists): HomeSectionType.playlists,
      _row('audioArtists', HomeRowType.audioArtists):
          HomeSectionType.audioArtists,
      _row('audioAlbums', HomeRowType.audioAlbums): HomeSectionType.audioAlbums,
      _row('audioPlaylists', HomeRowType.audioPlaylists):
          HomeSectionType.audioPlaylists,
      _row('favorites_movies', HomeRowType.favorites):
          HomeSectionType.favoriteMovies,
      _row('favorites_series', HomeRowType.favorites):
          HomeSectionType.favoriteSeries,
      _row('favorites_episodes', HomeRowType.favorites):
          HomeSectionType.favoriteEpisodes,
      _row('favorites_people', HomeRowType.favorites):
          HomeSectionType.favoritePeople,
      _row('favorites_artists', HomeRowType.favorites):
          HomeSectionType.favoriteArtists,
      _row('favorites_musicvideos', HomeRowType.favorites):
          HomeSectionType.favoriteMusicVideos,
      _row('favorites_albums', HomeRowType.favorites):
          HomeSectionType.favoriteAlbums,
      _row('favorites_songs', HomeRowType.favorites):
          HomeSectionType.favoriteSongs,
      _row('collections', HomeRowType.collections): HomeSectionType.collections,
      _row('genres', HomeRowType.genres): HomeSectionType.genres,
      _row('studios', HomeRowType.studios): HomeSectionType.studios,
      _row('libraryTiles', HomeRowType.libraryTiles):
          HomeSectionType.libraryTilesSmall,
      _row('libraryTilesSmall', HomeRowType.libraryTilesSmall):
          HomeSectionType.libraryButtons,
      _row('liveTv', HomeRowType.liveTv): HomeSectionType.liveTv,
      _row('liveTvOnNow', HomeRowType.liveTvOnNow): HomeSectionType.liveTv,
      _row('onNow', HomeRowType.liveTvOnNow): HomeSectionType.onNow,
      _row('liveTvFavorites', HomeRowType.liveTvFavorites):
          HomeSectionType.liveTv,
      _row('activeRecordings', HomeRowType.activeRecordings):
          HomeSectionType.activeRecordings,
      _row('seerr_shortcuts'): HomeSectionType.seerrShortcuts,
      _row('seerr_recent_requests'): HomeSectionType.seerrRecentRequests,
      _row('seerr_watchlist'): HomeSectionType.seerrWatchlist,
      _row('seerr_recently_added'): HomeSectionType.seerrRecentlyAdded,
      _row('seerr_popular_movies'): HomeSectionType.seerrPopularMovies,
      _row('seerr_upcoming_movies'): HomeSectionType.seerrUpcomingMovies,
      _row('seerr_popular_series'): HomeSectionType.seerrPopularSeries,
      _row('seerr_upcoming_series'): HomeSectionType.seerrUpcomingSeries,
      _row('seerr_trending'): HomeSectionType.seerrTrending,
      _row('seerr_movie_genres'): HomeSectionType.seerrMovieGenres,
      _row('seerr_studios'): HomeSectionType.seerrStudios,
      _row('seerr_series_genres'): HomeSectionType.seerrSeriesGenres,
      _row('seerr_networks'): HomeSectionType.seerrNetworks,
      _row('imdb_top_250_movies'): HomeSectionType.imdbTop250Movies,
      _row('imdb_top_250_tv_shows'): HomeSectionType.imdbTop250TvShows,
      _row('imdb_most_popular_movies'): HomeSectionType.imdbMostPopularMovies,
      _row('imdb_most_popular_tv_shows'):
          HomeSectionType.imdbMostPopularTvShows,
      _row('imdb_lowest_rated_movies'): HomeSectionType.imdbLowestRatedMovies,
      _row('tmdb_popular_movies'): HomeSectionType.tmdbPopularMovies,
      _row('tmdb_top_rated_movies'): HomeSectionType.tmdbTopRatedMovies,
      _row('tmdb_now_playing_movies'): HomeSectionType.tmdbNowPlayingMovies,
      _row('tmdb_upcoming_movies'): HomeSectionType.tmdbUpcomingMovies,
      _row('tmdb_popular_tv'): HomeSectionType.tmdbPopularTv,
      _row('tmdb_top_rated_tv'): HomeSectionType.tmdbTopRatedTv,
      _row('tmdb_airing_today_tv'): HomeSectionType.tmdbAiringTodayTv,
      _row('tmdb_on_the_air_tv'): HomeSectionType.tmdbOnTheAirTv,
      _row('tmdb_trending_movie_daily'): HomeSectionType.tmdbTrendingMovieDaily,
      _row('tmdb_trending_movie_weekly'):
          HomeSectionType.tmdbTrendingMovieWeekly,
      _row('tmdb_trending_tv_daily'): HomeSectionType.tmdbTrendingTvDaily,
      _row('tmdb_trending_tv_weekly'): HomeSectionType.tmdbTrendingTvWeekly,
      _row('tmdb_trending_all_weekly'): HomeSectionType.tmdbTrendingAllWeekly,
      _row('radarr_calendar'): HomeSectionType.radarrCalendar,
      _row('sonarr_calendar'): HomeSectionType.sonarrCalendar,
      _row('merged_calendar'): HomeSectionType.radarrCalendar,
      _row('seasonal'): HomeSectionType.seasonal,
      _row('leaving_soon'): HomeSectionType.leavingSoon,
      _row('sinceYouWatched1', HomeRowType.latestMedia):
          HomeSectionType.sinceYouWatched1,
      _row('sinceYouWatched2', HomeRowType.latestMedia):
          HomeSectionType.sinceYouWatched2,
      _row('sinceYouWatched3', HomeRowType.latestMedia):
          HomeSectionType.sinceYouWatched3,
      _row('sinceYouWatched4', HomeRowType.latestMedia):
          HomeSectionType.sinceYouWatched4,
      _row('sinceYouWatched5', HomeRowType.latestMedia):
          HomeSectionType.sinceYouWatched5,
      _row('rewatch', HomeRowType.latestMedia): HomeSectionType.rewatch,
    };

    for (final MapEntry(key: row, value: type) in rows.entries) {
      test('${row.id} belongs to ${type.serializedName}', () {
        final config = HomeViewModel.sectionConfigForRow(row, _everySection());
        expect(config?.type, type);
      });
    }

    test('the merged calendar falls to Sonarr when Radarr is off', () {
      final config = HomeViewModel.sectionConfigForRow(
        _row('merged_calendar'),
        _everySection(radarrEnabled: false),
      );
      expect(config?.type, HomeSectionType.sonarrCalendar);
    });

    test('plugin rows belong to the plugin section with their id', () {
      final plugin = HomeSectionConfig.pluginDynamic(
        serverId: 'srv',
        pluginSection: 'section',
        pluginAdditionalData: 'data',
      );
      final config = HomeViewModel.sectionConfigForRow(
        _row(plugin.stableId, HomeRowType.collections),
        [..._everySection(), plugin],
      );
      expect(config?.stableId, plugin.stableId);
    });

    test('a row no section claims has none', () {
      expect(
        HomeViewModel.sectionConfigForRow(
          _row('imdb_top_250_movies'),
          HomeSectionConfig.defaults(),
        ),
        isNull,
      );
    });
  });

  group('Classic per-row image type', () {
    Future<UserPreferences> createPreferences() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      await prefs.setHomeSectionsConfig([
        ...HomeSectionConfig.defaults(),
        const HomeSectionConfig(type: HomeSectionType.imdbTop250Movies),
        const HomeSectionConfig(type: HomeSectionType.tmdbPopularMovies),
      ]);
      return prefs;
    }

    ImageType imageType(HomeRow row, UserPreferences prefs) =>
        homeRowImageTypeForRow(row, prefs);

    test('reaches the rows keyed apart from their section id', () async {
      final prefs = await createPreferences();
      final rows = <HomeSectionType, HomeRow>{
        HomeSectionType.seasonal: _row('seasonal'),
        HomeSectionType.leavingSoon: _row('leaving_soon'),
        HomeSectionType.seerrTrending: _row('seerr_trending'),
        HomeSectionType.imdbTop250Movies: _row('imdb_top_250_movies'),
        HomeSectionType.tmdbPopularMovies: _row('tmdb_popular_movies'),
        HomeSectionType.radarrCalendar: _row('radarr_calendar'),
        HomeSectionType.liveTv: _row('liveTvOnNow', HomeRowType.liveTvOnNow),
        HomeSectionType.onNow: _row('onNow', HomeRowType.liveTvOnNow),
      };

      for (final row in rows.values) {
        expect(imageType(row, prefs), ImageType.poster, reason: row.id);
      }

      for (final MapEntry(key: type, value: row) in rows.entries) {
        await _setImageType(prefs, type, ImageType.thumb);
        expect(imageType(row, prefs), ImageType.thumb, reason: row.id);
        await _setImageType(prefs, type, ImageType.banner);
        expect(imageType(row, prefs), ImageType.banner, reason: row.id);
      }
    });

    for (final style in HomeRowsStyle.values) {
      test('On Now follows shared artwork behavior in ${style.name} home style', () async {
        final prefs = await createPreferences();
        await prefs.set(UserPreferences.homeRowsStyle, style);
        final standalone = _row('onNow', HomeRowType.liveTvOnNow);
        final bundled = _row('liveTvOnNow', HomeRowType.liveTvOnNow);
        final resume = _row('resume', HomeRowType.resume);
        await _setImageType(prefs, HomeSectionType.liveTv, ImageType.banner);

        for (final selected in ImageType.values) {
          await _setImageType(prefs, HomeSectionType.onNow, selected);
          expect(
            isHomeRowModern(standalone, prefs),
            isHomeRowModern(resume, prefs),
          );
          expect(imageType(standalone, prefs), selected);
          expect(
            isHomeRowModern(bundled, prefs),
            isHomeRowModern(resume, prefs),
          );
          expect(imageType(bundled, prefs), ImageType.banner);
        }

        await prefs.setHomeRows(
          prefs.homeRowsSettings.withAll(imageType: ImageType.thumb),
        );
        expect(imageType(standalone, prefs), ImageType.thumb);
        expect(imageType(bundled, prefs), ImageType.thumb);
      });
    }

    test('Since You Watched and Rewatch follow their own rows, not Latest Media',
        () async {
      final prefs = await createPreferences();
      await _setImageType(prefs, HomeSectionType.latestMedia, ImageType.banner);
      await _setImageType(prefs, HomeSectionType.sinceYouWatched2, ImageType.thumb);

      expect(
        imageType(_row('sinceYouWatched2', HomeRowType.latestMedia), prefs),
        ImageType.thumb,
      );
      expect(
        imageType(_row('rewatch', HomeRowType.latestMedia), prefs),
        ImageType.poster,
      );
      expect(
        imageType(_row('latest_lib1', HomeRowType.latestMedia), prefs),
        ImageType.banner,
      );
    });

    test('Seerr filter rows keep their tile art whatever their row says',
        () async {
      final prefs = await createPreferences();
      const filterRows = {
        'seerr_shortcuts': HomeSectionType.seerrShortcuts,
        'seerr_movie_genres': HomeSectionType.seerrMovieGenres,
        'seerr_series_genres': HomeSectionType.seerrSeriesGenres,
        'seerr_studios': HomeSectionType.seerrStudios,
        'seerr_networks': HomeSectionType.seerrNetworks,
      };

      for (final MapEntry(key: id, value: type) in filterRows.entries) {
        await _setImageType(prefs, type, ImageType.poster);
        expect(imageType(_row(id), prefs), ImageType.thumb, reason: id);
      }
    });

    test('All rows image type wins over the rows that follow it', () async {
      final prefs = await createPreferences();
      await _setImageType(prefs, HomeSectionType.seasonal, ImageType.thumb);
      await prefs.setHomeRows(
        prefs.homeRowsSettings.withAll(imageType: ImageType.banner),
      );

      expect(imageType(_row('seasonal'), prefs), ImageType.banner);
    });
  });

  group('Studio card artwork', () {
    final api = _TagEchoImageApi();

    test('a poster row falls back to the Thumb Jellyfin gives studios', () {
      expect(
        _resolveRowImageUrl(
          _studio({'Thumb': 't1'}),
          api,
          ImageType.poster,
        ),
        'http://fake/studio1/Thumb?tag=t1',
      );
    });

    test('a network gets the same fallback', () {
      expect(
        _resolveRowImageUrl(
          _studio({'Thumb': 't1'}, type: 'Network'),
          api,
          ImageType.poster,
        ),
        'http://fake/studio1/Thumb?tag=t1',
      );
    });

    test('a studio with no artwork still asks for nothing', () {
      expect(
        _resolveRowImageUrl(_studio({}), api, ImageType.poster),
        isNull,
      );
    });

    test('a Primary still wins over the Thumb', () {
      expect(
        _resolveRowImageUrl(
          _studio({'Primary': 'p1', 'Thumb': 't1'}),
          api,
          ImageType.poster,
        ),
        'http://fake/studio1/Primary?tag=p1',
      );
    });

    test('a banner row keeps the Banner ahead of the Thumb', () {
      expect(
        _resolveRowImageUrl(
          _studio({'Banner': 'b1', 'Thumb': 't1'}),
          api,
          ImageType.banner,
        ),
        'http://fake/studio1/Banner?tag=b1',
      );
    });

    test('a banner row asks for a Primary as wide as the banner card', () {
      final widths = _PrimaryWidthImageApi();
      _resolveRowImageUrl(
        _studio({'Primary': 'p1'}),
        widths,
        ImageType.poster,
      );
      _resolveRowImageUrl(
        _studio({'Primary': 'p1'}),
        widths,
        ImageType.banner,
      );
      expect(widths.maxWidths[0], greaterThanOrEqualTo(200 * 16 / 9));
      expect(
        widths.maxWidths[1],
        greaterThanOrEqualTo(200 * kBannerAspectRatio),
      );
    });
  });
}

/// Records the width each Primary request asks for.
class _PrimaryWidthImageApi extends _TagEchoImageApi {
  final maxWidths = <int?>[];

  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) {
    maxWidths.add(maxWidth);
    return super.getPrimaryImageUrl(itemId, tag: tag);
  }
}

/// Picks [imageType] for [section]'s row, keeping its other choices.
Future<void> _setImageType(
  UserPreferences prefs,
  HomeSectionType section,
  ImageType imageType,
) {
  final config = HomeSectionConfig(type: section);
  final row = prefs.homeRowsSettings.entryFor(config);
  return prefs.setHomeRows(
    prefs.homeRowsSettings.withRow(
      config,
      HomeRowEntry(type: row.type, details: row.details, imageType: imageType),
    ),
  );
}
