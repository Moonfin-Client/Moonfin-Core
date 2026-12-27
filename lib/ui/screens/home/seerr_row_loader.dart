import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/services/seerr/seerr_discover_sliders.dart';
import '../../../data/utils/bounded_concurrency.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/seerr_genre_art.dart';
import '../../util/home_row_title_localizer.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/seerr/seerr_shortcuts.dart';
import 'external_row_sort.dart';

typedef _CardDetails = ({
  String? title,
  String? name,
  String? posterPath,
  String? backdropPath,
  String? overview,
  String? date,
  double? voteAverage,
  double? popularity,
});

/// Loads and pages Seerr's rows for Home and for Seerr Discover, so both show
/// the same cards. Each screen keeps its own, since the two show rows with the
/// same ids and page them separately.
class SeerrRowLoader {
  /// Seerr rows stop where Home's library rows do.
  static const maxItems = 100;

  static const _popularNetworks = [
    SeerrNetwork(id: 213, name: 'Netflix', logoPath: '/wwemzKWzjKYJFfCeiB57q3r4Bcm.png'),
    SeerrNetwork(id: 2739, name: 'Disney+', logoPath: '/gJ8VX6JSu3ciXHuC2dDGAo2lvwM.png'),
    SeerrNetwork(id: 1024, name: 'Prime Video', logoPath: '/ifhbNuuVnlwYy5oXA5VIb2YR8AZ.png'),
    SeerrNetwork(id: 2552, name: 'Apple TV+', logoPath: '/4KAy34EHvRM25Ih8wb82AuGU7zJ.png'),
    SeerrNetwork(id: 453, name: 'Hulu', logoPath: '/pqUTCleNUiTLAVlelGxUgWn1ELh.png'),
    SeerrNetwork(id: 49, name: 'HBO', logoPath: '/tuomPhY2UtuPTqqFnKMVHvSb724.png'),
    SeerrNetwork(id: 4353, name: 'Discovery+', logoPath: '/1D1bS3Dyw4ScYnFWTlBOvJXC3nb.png'),
    SeerrNetwork(id: 2, name: 'ABC', logoPath: '/ndAvF4JLsliGreX87jAc9GdjmJY.png'),
    SeerrNetwork(id: 19, name: 'FOX', logoPath: '/1DSpHrWyOORkL9N2QHX7Adt31mQ.png'),
    SeerrNetwork(id: 359, name: 'Cinemax', logoPath: '/6mSHSquNpfLgDdv6VnOOvC5Uz2h.png'),
    SeerrNetwork(id: 174, name: 'AMC', logoPath: '/pmvRmATOCaDykE6JrVoeYxlFHw3.png'),
    SeerrNetwork(id: 67, name: 'Showtime', logoPath: '/Allse9kbjiP6ExaQrnSpIhkurEi.png'),
    SeerrNetwork(id: 318, name: 'Starz', logoPath: '/8GJjw3HHsAJYwIWKIPBPfqMxlEa.png'),
    SeerrNetwork(id: 71, name: 'The CW', logoPath: '/ge9hzeaU7nMtQ4PjkFlc68dGAJ9.png'),
    SeerrNetwork(id: 6, name: 'NBC', logoPath: '/o3OedEP0f9mfZr33jz2BfXOUK5.png'),
    SeerrNetwork(id: 16, name: 'CBS', logoPath: '/nm8d7P7MJNiBLdgIzUK0gkuEA4r.png'),
    SeerrNetwork(id: 4330, name: 'Paramount+', logoPath: '/fi83B1oztoS47xxcemFdPMhIzK.png'),
    SeerrNetwork(id: 4, name: 'BBC One', logoPath: '/mVn7xESaTNmjBUyUtGNvDQd3CT1.png'),
    SeerrNetwork(id: 56, name: 'Cartoon Network', logoPath: '/c5OC6oVCg6QP4eqzW6XIq17CQjI.png'),
    SeerrNetwork(id: 80, name: 'Adult Swim', logoPath: '/9AKyspxVzywuaMuZ1Bvilu8sXly.png'),
    SeerrNetwork(id: 13, name: 'Nickelodeon', logoPath: '/ikZXxg6GnwpzqiZbRPhJGaZapqB.png'),
    SeerrNetwork(id: 3353, name: 'Peacock', logoPath: '/gIAcGTjKKr0KOHL5s4O36roJ8p7.png'),
  ];

  static const _popularStudios = [
    SeerrStudio(id: 2, name: 'Disney', logoPath: '/wdrCwmRnLFJhEoH8GSfymY85KHT.png'),
    SeerrStudio(id: 127928, name: '20th Century Studios', logoPath: '/h0rjX5vjW5r8yEnUBStFarjcLT4.png'),
    SeerrStudio(id: 34, name: 'Sony Pictures', logoPath: '/GagSvqWlyPdkFHMfQ3pNq6ix9P.png'),
    SeerrStudio(id: 174, name: 'Warner Bros. Pictures', logoPath: '/ky0xOc5OrhzkZ1N6KyUxacfQsCk.png'),
    SeerrStudio(id: 33, name: 'Universal', logoPath: '/8lvHyhjr8oUKOOy2dKXoALWKdp0.png'),
    SeerrStudio(id: 4, name: 'Paramount', logoPath: '/fycMZt242LVjagMByZOLUGbCvv3.png'),
    SeerrStudio(id: 3, name: 'Pixar', logoPath: '/1TjvGVDMYsj6JBxOAkUHpPEwLf7.png'),
    SeerrStudio(id: 521, name: 'DreamWorks', logoPath: '/kP7t6RwGz2AvvTkvnI1uteEwHet.png'),
    SeerrStudio(id: 420, name: 'Marvel Studios', logoPath: '/hUzeosd33nzE5MCNsZxCGEKTXaQ.png'),
    SeerrStudio(id: 9993, name: 'DC', logoPath: '/2Tc1P3Ac8M479naPp1kYT3izLS5.png'),
    SeerrStudio(id: 41077, name: 'A24', logoPath: '/1ZXsGaFPgrgS6ZZGS37AqD5uU12.png'),
  ];

  SeerrRowLoader(this._prefs);

  final UserPreferences _prefs;

  static const _enrichConcurrency = 5;
  static const _rowIdPrefix = 'seerr_';

  /// Last page fetched per Seerr row. Seerr counts in pages where the rest of
  /// the home rows count in items, so this can't share Home's offsets.
  final Map<String, int> _rowPages = {};

  /// What the cards take from a title's details, by media type and TMDB id.
  /// The request, watchlist and recently added rows often show the same
  /// titles.
  // shortcut: kept for the session with no cap, add one if rows ever page
  // through thousands of titles.
  final Map<String, Future<_CardDetails>> _details = {};

  /// The live slider behind each Seerr slider row, kept for paging.
  final Map<String, SeerrDiscoverSlider> _sliderRows = {};

  static String rowIdFor(SeerrRowType type) =>
      '$_rowIdPrefix${type.serializedName}';

  /// Row ids are the prefix followed by the type's serialized name, so deriving
  /// the type keeps this in step as row types come and go.
  static SeerrRowType? _typeForId(String rowId) {
    if (!rowId.startsWith(_rowIdPrefix)) return null;
    final name = rowId.substring(_rowIdPrefix.length);
    for (final type in SeerrRowType.values) {
      if (type.serializedName == name) return type;
    }
    return null;
  }

  /// Whether [row] is a Seerr row, which pages through [loadMore].
  bool pages(HomeRow row) =>
      _typeForId(row.id) != null || _sliderRows.containsKey(row.id);

  List<AggregatedItem> _sorted(List<AggregatedItem> items) =>
      applyExternalRowSort(
        items,
        _prefs.get(UserPreferences.seerrRowsSortBy),
        _prefs.get(UserPreferences.seerrRowsSortOrder),
      );

  /// A row for a slider an admin set up on Seerr's discover page. One Seerr
  /// no longer has, or has switched off, is left out rather than shown empty.
  Future<List<HomeRow>> loadSliderRow(HomeSectionConfig cfg) async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      if (!repo.isAvailable) return const [];

      final slider = findSeerrSliderFor(cfg, await repo.getDiscoverSliders());
      if (slider == null || !slider.isSupported) return const [];

      final page = await repo.getSliderPage(slider);
      final items = _sorted(
        _aggregatedItems(
          page.results,
          null,
          GetIt.instance<SeerrPreferences>().blockNsfw,
        ),
      );
      _rowPages[cfg.stableId] = 1;
      _sliderRows[cfg.stableId] = slider;
      return [
        _row(
          cfg.stableId,
          slider.title,
          items,
          totalCount: page.totalPages > 1 ? items.length + 1 : items.length,
        ),
      ];
    } catch (e) {
      debugPrint('[SeerrHomeRow] Failed to load Seerr slider row: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> loadRow(SeerrRowType type, String title) async {
    final rowId = rowIdFor(type);
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final seerrPrefs = GetIt.instance<SeerrPreferences>();
      await repo.ensureInitialized();
      if (!repo.isAvailable) {
        return [];
      }

      final blockNsfw = seerrPrefs.blockNsfw;
      final limit = seerrPrefs.fetchLimit.limit;

      List<SeerrDiscoverItem> rawItems = [];
      var hasMorePages = false;

      if (type == SeerrRowType.movieGenres ||
          type == SeerrRowType.seriesGenres) {
        final isMovie = type == SeerrRowType.movieGenres;
        final genres = isMovie
            ? await repo.getGenreSliderMovies()
            : await repo.getGenreSliderTv();
        final items = [
          for (final g in genres)
            _filterItem(
              id: g.id.toString(),
              name: g.name,
              imagePath: seerrGenreBackdropUrl(g.id, g.backdrops) ?? '',
              type: 'Genre',
              mediaType: isMovie ? 'movie' : 'tv',
              filterType: 'genre',
            ),
        ];
        return [_row(rowId, title, _sorted(items))];
      } else if (type == SeerrRowType.networks) {
        final items = [
          for (final n in _popularNetworks)
            _filterItem(
              id: n.id.toString(),
              name: n.name,
              imagePath: seerrImageUrl(seerrTintedLogoBase, n.logoPath!),
              type: 'Network',
              mediaType: 'tv',
              filterType: 'network',
            ),
        ];
        return [_row(rowId, title, _sorted(items))];
      } else if (type == SeerrRowType.studios) {
        final items = [
          for (final s in _popularStudios)
            _filterItem(
              id: s.id.toString(),
              name: s.name,
              imagePath: seerrImageUrl(seerrTintedLogoBase, s.logoPath!),
              type: 'Studio',
              mediaType: 'movie',
              filterType: 'studio',
            ),
        ];
        return [_row(rowId, title, _sorted(items))];
      } else if (type == SeerrRowType.recentRequests) {
        final user = await repo.getCurrentUser();
        final response = await repo.getRequests(
          requestedBy: user.canViewAllRequests ? null : user.id,
          limit: limit,
        );
        rawItems = await _enrichItems(
          repo,
          _itemsFromRequests(response.results),
        );
        hasMorePages = (response.pageInfo?.pages ?? 1) > 1;
      } else if (type == SeerrRowType.recentlyAdded) {
        if (!await _canViewRecentlyAdded(repo)) return [];
        final media = await repo.getRecentlyAdded(limit: limit);
        rawItems = await _enrichItems(repo, media.map(_itemFromMedia).toList());
        // The repository hands back only the media, so a full page is the
        // sign there may be more.
        hasMorePages = media.length >= limit;
      } else {
        final page = await _loadPage(repo, type, page: 1, limit: limit);
        if (page != null) {
          rawItems = type == SeerrRowType.yourWatchlist
              ? await _enrichItems(repo, page.results)
              : page.results;
          hasMorePages = page.totalPages > 1;
        }
      }

      final items = _sorted(_aggregatedItems(rawItems, type, blockNsfw));
      _rowPages[rowId] = 1;

      // Paging keys off `hasMore`, so a row with further pages has to claim a
      // total above what it holds. The real total is no help because the
      // filtering above drops items the count still includes.
      return [
        _row(
          rowId,
          title,
          items,
          totalCount: hasMorePages ? items.length + 1 : items.length,
        ),
      ];
    } catch (e) {
      debugPrint('[SeerrHomeRow] Failed to load Seerr row $type: $e');
      return [];
    }
  }

  /// Seerr leaves its "View Recently Added" permission to its own web app,
  /// which hides the section. Moonfin is that app here, so it hides the row
  /// for users without it. Owners and admins pass through hasPermission.
  Future<bool> _canViewRecentlyAdded(SeerrRepository repo) async {
    try {
      final user = await repo.getCurrentUser();
      return user.hasPermission(SeerrPermission.recentView);
    } catch (e) {
      debugPrint('[SeerrHomeRow] Recently Added permission check failed: $e');
      return true;
    }
  }

  /// [row] with Seerr's next page added, or null when nothing was fetched.
  /// The caller owns the in-flight guard and the `hasMore` check.
  Future<HomeRow?> loadMore(HomeRow row) async {
    final type = _typeForId(row.id);
    if (type != null) return _loadMoreRow(row, type);
    final slider = _sliderRows[row.id];
    if (slider != null) return _loadMoreSliderRow(row, slider);
    return null;
  }

  Future<HomeRow?> _loadMoreSliderRow(
    HomeRow row,
    SeerrDiscoverSlider slider,
  ) async {
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    await repo.ensureInitialized();
    if (!repo.isAvailable) return null;

    final nextPage = (_rowPages[row.id] ?? 1) + 1;
    final page = await repo.getSliderPage(slider, page: nextPage);
    _rowPages[row.id] = nextPage;
    return _appendItems(
      row,
      page.results,
      null,
      exhausted: nextPage >= page.totalPages,
    );
  }

  Future<HomeRow?> _loadMoreRow(HomeRow row, SeerrRowType type) async {
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    final seerrPrefs = GetIt.instance<SeerrPreferences>();
    await repo.ensureInitialized();
    if (!repo.isAvailable) return null;

    final limit = seerrPrefs.fetchLimit.limit;
    final nextPage = (_rowPages[row.id] ?? 1) + 1;

    // Assume this is the last page until a response says otherwise, so a row
    // without a paged endpoint stops asking rather than retrying forever.
    var rawItems = const <SeerrDiscoverItem>[];
    var exhausted = true;

    if (type == SeerrRowType.recentRequests) {
      final user = await repo.getCurrentUser();
      final response = await repo.getRequests(
        requestedBy: user.canViewAllRequests ? null : user.id,
        limit: limit,
        offset: (nextPage - 1) * limit,
      );
      rawItems = await _enrichItems(repo, _itemsFromRequests(response.results));
      exhausted = nextPage >= (response.pageInfo?.pages ?? nextPage);
    } else if (type == SeerrRowType.recentlyAdded) {
      final media = await repo.getRecentlyAdded(
        limit: limit,
        offset: (nextPage - 1) * limit,
      );
      rawItems = await _enrichItems(repo, media.map(_itemFromMedia).toList());
      exhausted = media.length < limit;
    } else {
      final page = await _loadPage(repo, type, page: nextPage, limit: limit);
      if (page != null) {
        rawItems = type == SeerrRowType.yourWatchlist
            ? await _enrichItems(repo, page.results)
            : page.results;
        exhausted = nextPage >= page.totalPages;
      }
    }

    // Advance even when the page contributed nothing. Availability filtering can
    // empty a whole page, and holding the pointer back would refetch that same
    // page on every scroll instead of moving on.
    _rowPages[row.id] = nextPage;
    return _appendItems(row, rawItems, type, exhausted: exhausted);
  }

  /// [row] with a fetched page added, skipping what it already shows.
  HomeRow _appendItems(
    HomeRow row,
    List<SeerrDiscoverItem> rawItems,
    SeerrRowType? type, {
    required bool exhausted,
  }) {
    String keyOf(AggregatedItem item) =>
        '${item.rawData['SeerrMediaType'] ?? ''}:${item.id}:'
        '${item.rawData['SeerrRequestId'] ?? ''}';
    final existingKeys = row.items.map(keyOf).toSet();
    final newItems =
        _aggregatedItems(
              rawItems,
              type,
              GetIt.instance<SeerrPreferences>().blockNsfw,
            )
            .where((item) => !existingKeys.contains(keyOf(item)))
            .toList();

    // Only the new page is sorted. Sorting the whole row would move cards the
    // viewer has already scrolled past.
    final items = [
      ...row.items,
      ..._sorted(newItems),
    ].take(maxItems).toList();

    return row.copyWith(
      items: items,
      totalCount: exhausted || items.length >= maxItems
          ? items.length
          : items.length + 1,
    );
  }

  Future<List<SeerrDiscoverItem>> _enrichItems(
    SeerrRepository repo,
    List<SeerrDiscoverItem> items,
  ) async => (await mapBounded(
    items,
    _enrichConcurrency,
    (item) => _enrichItem(repo, item),
  )).whereType<SeerrDiscoverItem>().toList();

  SeerrDiscoverItem _itemFromMedia(SeerrMedia m) => SeerrDiscoverItem(
    id: m.tmdbId ?? m.id,
    title: m.title,
    name: m.name,
    overview: m.overview,
    releaseDate: m.releaseDate,
    firstAirDate: m.firstAirDate,
    mediaType: m.mediaType,
    posterPath: m.posterPath,
    backdropPath: m.backdropPath,
    mediaInfo: SeerrMediaInfo(id: m.id, tmdbId: m.tmdbId, status: m.status),
  );

  List<SeerrDiscoverItem> _itemsFromRequests(List<SeerrRequest> requests) {
    return requests.where((r) => r.media != null).map((r) {
      final media = r.media!;
      return SeerrDiscoverItem(
        id: media.tmdbId ?? media.id,
        requestId: r.id,
        title: media.title ?? media.name,
        name: media.name ?? media.title,
        overview: media.overview,
        releaseDate: media.releaseDate,
        firstAirDate: media.firstAirDate,
        mediaType: r.type,
        posterPath: media.posterPath,
        backdropPath: media.backdropPath,
        mediaInfo: SeerrMediaInfo(
          id: media.id,
          tmdbId: media.tmdbId,
          status: media.status,
        ),
      );
    }).toList();
  }

  /// A null [type] is a discover slider row, which hides what is available
  /// like the other discovery rows.
  List<AggregatedItem> _aggregatedItems(
    List<SeerrDiscoverItem> rawItems,
    SeerrRowType? type,
    bool blockNsfw,
  ) {
    // The request, watchlist and recently added rows are meant to show media the
    // user already has, so only the discovery rows hide what is available.
    final hidesAvailable =
        type != SeerrRowType.recentlyAdded &&
        type != SeerrRowType.recentRequests &&
        type != SeerrRowType.yourWatchlist;

    return rawItems
        .where((item) {
          if (hidesAvailable && (item.isAvailable || item.isBlacklisted)) {
            return false;
          }
          if (blockNsfw && item.isNsfw) return false;
          return true;
        })
        .map(
          (item) => AggregatedItem(
            id: item.id.toString(),
            serverId: 'seerr',
            rawData: {
              'Name': item.displayTitle,
              'Type': item.mediaType == 'tv' ? 'Series' : 'Movie',
              'Overview': item.overview ?? '',
              'PosterPath': item.posterPath ?? '',
              'BackdropPath': item.backdropPath ?? '',
              'ProductionYear': _extractYear(
                item.releaseDate ?? item.firstAirDate,
              ),
              'SeerrMediaType': item.mediaType,
              'SeerrStatus': item.mediaInfo?.status,
              // A title nobody has voted on comes back as 0, not as no rating.
              if ((item.voteAverage ?? 0) > 0)
                'CommunityRating': item.voteAverage,
              'Popularity': item.popularity,
              'SeerrRequestId': ?item.requestId,
            },
          ),
        )
        .toList();
  }

  HomeRow _row(
    String rowId,
    String title,
    List<AggregatedItem> items, {
    int totalCount = 0,
  }) {
    return HomeRow(
      id: rowId,
      title: title,
      rowType: HomeRowType.pluginDynamic,
      items: items,
      totalCount: totalCount,
    );
  }

  /// Jump tiles with no fetch behind them, so the row renders complete on the
  /// first frame while the artwork catches up. Seerr Discover leaves out the
  /// tile that would open itself.
  HomeRow shortcutsRow(
    AppLocalizations l10n, {
    List<SeerrShortcut> shortcuts = SeerrShortcut.values,
    Map<SeerrShortcut, String> backdrops = const {},
  }) => _row(
    rowIdFor(SeerrRowType.shortcuts),
    seerrBrand(l10n.seerrShortcutsRow),
    [
      for (final shortcut in shortcuts)
        AggregatedItem(
          id: 'seerr_shortcut_${shortcut.name}',
          serverId: 'seerr',
          rawData: {
            'Name': shortcut.label(l10n),
            'Type': 'Folder',
            'Overview': '',
            'SeerrShortcut': shortcut.name,
            'BackdropPath': backdrops[shortcut] ?? '',
          },
        ),
    ],
  );

  /// The row for [type] under its usual title, as Home and Discover show it.
  Future<List<HomeRow>> load(
    SeerrRowType type,
    AppLocalizations l10n, {
    List<SeerrShortcut> shortcuts = SeerrShortcut.values,
  }) async => type == SeerrRowType.shortcuts
      ? [await loadShortcutsRow(l10n, shortcuts: shortcuts)]
      : loadRow(type, localizeSeerrRowTitle(type, l10n));

  /// One trending read dresses every tile. Artwork is the only thing it adds,
  /// so a failure still leaves a usable row.
  Future<HomeRow> loadShortcutsRow(
    AppLocalizations l10n, {
    List<SeerrShortcut> shortcuts = SeerrShortcut.values,
  }) async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      if (!repo.isAvailable) return shortcutsRow(l10n, shortcuts: shortcuts);

      final page = await repo.getTrending(
        limit: GetIt.instance<SeerrPreferences>().fetchLimit.limit,
      );
      final items = page.results.toList()..shuffle();
      List<String> pathsFor(String mediaType) => [
        for (final item in items)
          if (item.mediaType == mediaType &&
              (item.backdropPath?.isNotEmpty ?? false))
            item.backdropPath!,
      ];

      return shortcutsRow(
        l10n,
        shortcuts: shortcuts,
        backdrops: pickShortcutBackdrops(
          shortcuts: shortcuts,
          movieBackdrops: pathsFor('movie'),
          tvBackdrops: pathsFor('tv'),
        ),
      );
    } catch (_) {
      return shortcutsRow(l10n, shortcuts: shortcuts);
    }
  }

  AggregatedItem _filterItem({
    required String id,
    required String name,
    required String imagePath,
    required String type,
    required String mediaType,
    required String filterType,
  }) {
    return AggregatedItem(
      id: id,
      serverId: 'seerr',
      rawData: {
        'Name': name,
        'Type': type,
        'Overview': '',
        'PosterPath': imagePath,
        'BackdropPath': imagePath,
        'MediaType': mediaType,
        'FilterType': filterType,
        'FilterName': name,
      },
    );
  }

  Future<SeerrDiscoverPage?> _loadPage(
    SeerrRepository repo,
    SeerrRowType type, {
    required int page,
    required int limit,
  }) async {
    final offset = (page - 1) * limit;
    switch (type) {
      case SeerrRowType.yourWatchlist:
        return repo.getWatchlist(page: page);
      case SeerrRowType.trending:
        return repo.getTrending(limit: limit, offset: offset);
      case SeerrRowType.popularMovies:
        return repo.getTrendingMovies(limit: limit, offset: offset);
      case SeerrRowType.popularSeries:
        return repo.getTrendingTv(limit: limit, offset: offset);
      case SeerrRowType.upcomingMovies:
        return repo.getUpcomingMovies(page: page);
      case SeerrRowType.upcomingSeries:
        return repo.getUpcomingTv(page: page);
      default:
        return null;
    }
  }

  // Watchlist entries added without a title come back with an empty one.
  static String? _nonEmpty(String? s) => s?.isNotEmpty == true ? s : null;

  Future<SeerrDiscoverItem> _enrichItem(
    SeerrRepository repo,
    SeerrDiscoverItem item,
  ) async {
    if (item.backdropPath != null &&
        item.voteAverage != null &&
        (item.releaseDate != null || item.firstAirDate != null)) {
      return item;
    }
    final tmdbId = item.mediaInfo?.tmdbId ?? item.id;
    if (tmdbId <= 0) return item;
    final tv = item.mediaType == 'tv';
    final key = '${item.mediaType}:$tmdbId';
    try {
      final details = await (_details[key] ??= tv
          ? repo.getTvDetails(tmdbId).then(
              (d) => (
                title: d.title,
                name: d.name,
                posterPath: d.posterPath,
                backdropPath: d.backdropPath,
                overview: d.overview,
                date: d.firstAirDate,
                voteAverage: d.voteAverage,
                popularity: d.popularity,
              ),
            )
          : repo.getMovieDetails(tmdbId).then(
              (d) => (
                title: d.title,
                name: null,
                posterPath: d.posterPath,
                backdropPath: d.backdropPath,
                overview: d.overview,
                date: d.releaseDate,
                voteAverage: d.voteAverage,
                popularity: d.popularity,
              ),
            ));
      return SeerrDiscoverItem(
        id: item.id,
        mediaType: item.mediaType,
        title: _nonEmpty(item.title) ?? details.title,
        name: tv ? _nonEmpty(item.name) ?? details.name : item.name,
        originalTitle: item.originalTitle,
        originalName: item.originalName,
        posterPath: details.posterPath ?? item.posterPath,
        backdropPath: details.backdropPath ?? item.backdropPath,
        overview: details.overview ?? item.overview,
        releaseDate: item.releaseDate ?? details.date,
        firstAirDate: item.firstAirDate ?? details.date,
        originalLanguage: item.originalLanguage,
        genreIds: item.genreIds,
        voteAverage: details.voteAverage ?? item.voteAverage,
        voteCount: item.voteCount,
        popularity: details.popularity ?? item.popularity,
        adult: item.adult,
        mediaInfo: item.mediaInfo,
        character: item.character,
        job: item.job,
        department: item.department,
        requestId: item.requestId,
      );
    } catch (_) {
      _details.remove(key);
      return item;
    }
  }

  static int? _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    return int.tryParse(dateString.split('-').first);
  }
}
