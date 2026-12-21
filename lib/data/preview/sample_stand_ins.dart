import '../models/calendar_entry.dart';
import '../repositories/calendar_repository.dart';
import '../repositories/seerr_repository.dart';
import '../services/seerr/seerr_api_models.dart';
import '../services/seerr/seerr_discover_sliders.dart';
import 'sample_catalog.dart';

/// The sample library's movies and series as Seerr discover results, with
/// their artwork as full URLs.
List<SeerrDiscoverItem> sampleDiscoverItems(
  SampleCatalog catalog, {
  bool movies = true,
  bool series = true,
}) => [
  for (final (index, entry) in catalog.entries.indexed)
    if ((movies && entry.type == 'Movie') ||
        (series && entry.type == 'Series'))
      SeerrDiscoverItem(
        // Seerr ids are TMDB numbers. These only need to be unique.
        id: 900000 + index,
        mediaType: entry.type == 'Movie' ? 'movie' : 'tv',
        title: entry.type == 'Movie' ? entry.row.name : null,
        name: entry.type == 'Series' ? entry.row.name : null,
        posterPath: entry.row.posterPath,
        backdropPath: entry.row.backdropPath,
        overview: entry.metadata['Overview'] as String?,
        releaseDate: entry.metadata['PremiereDate'] as String?,
        voteAverage: (entry.metadata['CommunityRating'] as num?)?.toDouble(),
      ),
];

/// Seerr Discover for the sample server: a signed-in admin whose rows are the
/// sample library. Nothing here reaches a network.
class SampleSeerrRepository extends SeerrRepository {
  SampleSeerrRepository(super.store, super.session, super.client, this._catalog);

  final SampleCatalog _catalog;

  SeerrDiscoverPage _page({bool movies = true, bool series = true}) {
    final results = sampleDiscoverItems(
      _catalog,
      movies: movies,
      series: series,
    );
    return SeerrDiscoverPage(
      results: results,
      totalPages: 1,
      totalResults: results.length,
    );
  }

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  bool get isAvailable => true;

  @override
  bool get serverReportsEnabled => true;

  @override
  Future<SeerrUser> getCurrentUser() async => const SeerrUser(
    id: 1,
    displayName: 'Sample Viewer',
    permissions: SeerrPermission.admin,
  );

  @override
  Future<List<SeerrDiscoverSlider>> getDiscoverSliders({
    bool force = false,
  }) async => const [];

  @override
  Future<SeerrDiscoverPage> getTrending({int limit = 20, int offset = 0}) async =>
      _page();

  @override
  Future<SeerrDiscoverPage> getTrendingMovies({
    int limit = 20,
    int offset = 0,
  }) async => _page(series: false);

  @override
  Future<SeerrDiscoverPage> getTrendingTv({
    int limit = 20,
    int offset = 0,
  }) async => _page(movies: false);

  @override
  Future<SeerrDiscoverPage> getUpcomingMovies({int page = 1}) async =>
      _page(series: false);

  @override
  Future<SeerrDiscoverPage> getUpcomingTv({int page = 1}) async =>
      _page(movies: false);

  @override
  Future<SeerrDiscoverPage> getWatchlist({int page = 1}) async =>
      const SeerrDiscoverPage();

  @override
  Future<List<SeerrMedia>> getRecentlyAdded({
    int limit = 20,
    int offset = 0,
  }) async =>
      const [];

  @override
  Future<SeerrRequestListResponse> getRequests({
    String? filter,
    String? sort,
    int? requestedBy,
    int limit = 50,
    int offset = 0,
  }) async => const SeerrRequestListResponse();

  @override
  Future<List<SeerrGenre>> getGenreSliderMovies() async => const [];

  @override
  Future<List<SeerrGenre>> getGenreSliderTv() async => const [];
}

/// The calendar for the sample server: the sample series' episodes airing
/// one a day through the coming week, and its movies coming out digitally.
class SampleCalendarRepository extends CalendarRepository {
  SampleCalendarRepository(super.client, this._catalog);

  final SampleCatalog _catalog;

  @override
  Future<CalendarResult> load({
    required DateTime start,
    required DateTime end,
    bool unmonitored = false,
    bool refresh = false,
  }) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day, 20);
    final entries = <CalendarEntry>[];
    var day = 0;
    for (final entry in _catalog.entries) {
      if (entry.type == 'Episode') {
        final series = _catalog.byId(entry.row.seriesId ?? '');
        entries.add(
          CalendarEntry(
            key: 'sample:${entry.id}',
            kind: CalendarEntryKind.episode,
            release: CalendarRelease.airing,
            date: today.add(Duration(days: day++ - 1)),
            hasTime: true,
            title: entry.row.seriesName ?? series?.row.name ?? '',
            episodeTitle: entry.row.name,
            seasonNumber: entry.row.parentIndexNumber,
            episodeNumber: entry.row.indexNumber,
            overview: entry.metadata['Overview'] as String?,
            posterUrl: series?.row.posterPath,
            backdropUrl: series?.row.backdropPath,
            stillUrl: entry.row.thumbPath ?? entry.row.posterPath,
            network: 'Moonfin',
            runtimeMinutes: 25,
            itemId: entry.row.seriesId,
          ),
        );
      } else if (entry.type == 'Movie' && day < 12) {
        entries.add(
          CalendarEntry(
            key: 'sample:${entry.id}',
            kind: CalendarEntryKind.movie,
            release: CalendarRelease.digital,
            date: DateTime(now.year, now.month, now.day + day++),
            hasTime: false,
            title: entry.row.name,
            overview: entry.metadata['Overview'] as String?,
            posterUrl: entry.row.posterPath,
            backdropUrl: entry.row.backdropPath,
            year: entry.metadata['ProductionYear'] as int?,
          ),
        );
      }
    }
    entries.sort((a, b) => a.date.compareTo(b.date));
    return CalendarResult([
      for (final entry in entries)
        if (!entry.day.isBefore(start) && entry.day.isBefore(end)) entry,
    ]);
  }

  @override
  Future<Map<String, CalendarSeriesProgress>> seriesProgress(
    Set<String> seriesIds,
  ) async => const {};

  @override
  Future<Set<String>> reminderKeys({bool refresh = false}) async => const {};

  @override
  Future<bool> setReminder(CalendarEntry entry, bool on) async => false;
}
