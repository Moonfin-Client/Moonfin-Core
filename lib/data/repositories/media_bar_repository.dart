import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../preference/home_section_config.dart';
import '../../preference/media_bar_style.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../ui/widgets/mediabar/media_bar_layout.dart';
import '../../util/artwork_request_size.dart';
import '../../util/device_performance.dart';
import '../../util/tmdb_thumb.dart';
import '../models/calendar_entry.dart';
import '../models/media_bar_slide_item.dart';
import '../models/media_bar_state.dart';
import '../services/custom_external_lists_service.dart';
import '../services/library_scope_service.dart';
import '../services/plugin_sync_service.dart';
import '../utils/blocked_ratings.dart';
import '../utils/bounded_concurrency.dart';
import '../utils/latest_media_row_normalizer.dart';
import 'tmdb_repository.dart';

class MediaBarRepository {

  final MediaServerClient _client;
  final UserPreferences _prefs;
  final _random = math.Random();

  static const _baseFields =
      'Type,Genres,OfficialRating,CommunityRating,CriticRating,'
      'RunTimeTicks,ProductionYear,ImageTags,BackdropImageTags,'
      'Overview,ProviderIds,PremiereDate,DateCreated,DateLastMediaAdded,'
      'Taglines,ChildCount,OriginalTitle';

  static const _imageTypes = 'Backdrop,Logo,Banner,Thumb';

  // A series reached through its episodes or seasons carries their newest
  // dates under these keys, so the sort order uses them over its own.
  static const _effectivePremiereDateKey = '_moonfinEffectivePremiereDate';
  static const _effectiveDateCreatedKey = '_moonfinEffectiveDateCreated';

  /// The server only says how much of a series was watched when asked for
  /// its episode count, which costs a count per series, so only when needed.
  String get _fields {
    final fields = _followedFirst
        ? '$_baseFields,RecursiveItemCount'
        : _baseFields;
    return ThemeRegistry.cinemaPresentation ? '$fields,UserData' : fields;
  }

  bool get _followedFirst => _prefs.get(UserPreferences.mediaBarFollowedFirst);

  MediaBarRepository(this._client, this._prefs);

  Future<MediaBarState> loadItems() async {
    if (!GetIt.instance.isRegistered<MediaBarRepository>() ||
        GetIt.instance<MediaBarRepository>() != this) {
      return const MediaBarDisabled();
    }

    final mediaBarMode = _prefs.effectiveMediaBarMode;
    if (!UserPreferences.isMediaBarModeEnabled(mediaBarMode)) {
      return const MediaBarDisabled();
    }

    final contentType = _prefs.get(UserPreferences.mediaBarContentType);
    final sortOrder = UserPreferences.normalizeMediaBarSortOrder(
      _prefs.get(UserPreferences.mediaBarSortOrder),
    );

    final maxItems =
        int.tryParse(_prefs.get(UserPreferences.mediaBarItemCount)) ?? 10;
    // The pickers in settings are open to everyone and the filtering below is
    // plain item queries, so a plugin is not needed to honour the choice.
    final libraryIds = _splitCsv(UserPreferences.mediaBarLibraryIds);
    final collectionIds = _splitCsv(UserPreferences.mediaBarCollectionIds);
    final excludedGenres = _splitCsv(
      UserPreferences.mediaBarExcludedGenres,
    ).toSet();

    final fetchLimit = maxItems + 2;

    final includeTypes = switch (contentType) {
      'movies' => const ['Movie'],
      'tvshows' => const ['Series'],
      _ => const ['Movie', 'Series'],
    };

    final preferredCollectionTypes = switch (contentType) {
      'movies' => const ['movies'],
      'tvshows' => const ['tvshows'],
      _ => const ['tvshows', 'movies'],
    };

    final externalPool = await _fetchExternalPool(
      _splitCsv(UserPreferences.mediaBarExternalLists),
      includeTypes,
    );
    // Lists picked on their own fill the bar alone. When they come back empty
    // the bar falls back to the libraries the same way it does with no picks.
    if (externalPool.isNotEmpty &&
        libraryIds.isEmpty &&
        collectionIds.isEmpty) {
      final slides = await _finishSlides(
        const [],
        externalPool,
        maxItems,
        excludedGenres,
        sortOrder,
      );
      if (slides.isNotEmpty) return MediaBarReady(slides);
    }

    final allParentIds = <String>{};
    final allParentItemTypes = <String, List<String>>{};

    try {
      final viewsResponse = await _client.userViewsApi.getUserViews().timeout(
        const Duration(seconds: 4),
      );
      final views = (viewsResponse['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();

      final validLibraryIds = <String>{};
      for (final view in views) {
        final viewId = view['Id']?.toString();
        if (viewId == null ||
            !supportsMediaBarLibrary(view, preferredCollectionTypes)) {
          continue;
        }

        validLibraryIds.add(viewId);

        // A mixed library is left off this map so it keeps the full type list
        final type = _normalizeCollectionType(view['CollectionType']);
        if (type == 'movies') {
          allParentItemTypes[viewId] = const ['Movie'];
        } else if (type == 'tvshows') {
          allParentItemTypes[viewId] = const ['Series'];
        }
      }

      // Filter libraryIds to only include valid movies/tvshows library IDs
      final filteredLibraryIds = libraryIds
          .where((id) => validLibraryIds.contains(id))
          .toList();

      allParentIds.addAll(filteredLibraryIds);
      allParentIds.addAll(collectionIds);

      if (allParentIds.isEmpty) {
        allParentIds.addAll(validLibraryIds);
      }
    } catch (_) {
      // The views lookup failed, so fall back to what the user picked. Those
      // saved ids can name a library access has since been revoked for, so
      // drop what the policy no longer allows before trusting them.
      allParentIds.addAll(
        await GetIt.instance<LibraryScopeService>().retainPermitted(libraryIds),
      );
      allParentIds.addAll(collectionIds);
    }

    try {
      if (allParentIds.isEmpty) {
        return const MediaBarDisabled();
      }

      final seenIds = <String>{};
      final usable = _usableFor(excludedGenres);
      final newMovieDays = _isNewReleaseSource
          ? _prefs.get(UserPreferences.mediaBarNewMovieDays)
          : null;
      final now = DateTime.now();
      final dated = _isDatedSource;
      var usableCount = 0;
      // A random source still waiting for a slot is skipped once the pool
      // holds twice the item count to choose from. The order is shuffled so
      // the skipped ones change from one load to the next. A dated source
      // reads every library, since any of them can hold the newest titles.
      final enough = maxItems * 2;
      final parents = allParentIds.toList();
      if (!dated) parents.shuffle(_random);
      final batches = await mapBounded(
        parents,
        _sourceConcurrency,
        (parentId) async {
          if (!dated && usableCount >= enough) return null;
          final kept = <Map<String, dynamic>>[];
          try {
            final batch = await _fetchItems(
              allParentItemTypes[parentId] ?? includeTypes,
              fetchLimit,
              parentId: parentId,
            );
            for (final item in batch) {
              final id = item['Id']?.toString();
              if (id != null && !seenIds.add(id)) continue;
              // A server can send movies outside the window (Silo ignores the
              // date floor), so they're dropped before they count, or they'd
              // stop the search before a later source's new ones come in.
              if (newMovieDays != null &&
                  item['Type'] == 'Movie' &&
                  mediaBarNewMovieOf(item, days: newMovieDays, now: now) ==
                      null) {
                continue;
              }
              if (!usable(item)) continue;
              kept.add(item);
              usableCount++;
            }
          } catch (_) {
            // Keep fetching remaining libraries if one fails
          }
          return kept;
        },
      );
      // Each library comes back newest first, so a dated source takes one
      // title from each in turn.
      final allItems = dated
          ? [
              for (var i = 0; batches.any((b) => i < (b?.length ?? 0)); i++)
                for (final batch in batches)
                  if (batch != null && i < batch.length) batch[i],
            ]
          : [for (final batch in batches) ...?batch];
      if (!GetIt.instance.isRegistered<MediaBarRepository>() ||
          GetIt.instance<MediaBarRepository>() != this) {
        return const MediaBarDisabled();
      }

      var selected = _selectItemsWithBackdrops(
        allItems,
        maxItems,
        excludedGenres,
      );

      if (selected.isEmpty && allParentIds.isNotEmpty) {
        // Asking again for new releases would find nothing again, so a quiet
        // window shows random titles from the first library that has some.
        final newReleases = _isNewReleaseSource;
        final retryParents = newReleases ? allParentIds : [allParentIds.first];
        for (final parentId in retryParents) {
          selected = _selectItemsWithBackdrops(
            await _fetchItems(
              allParentItemTypes[parentId] ?? includeTypes,
              fetchLimit,
              parentId: parentId,
              random: newReleases,
            ),
            maxItems,
            excludedGenres,
          );
          if (selected.isNotEmpty) break;
        }
      }

      if (selected.isEmpty) {
        final firstLibraryItems =
            await _fetchItemsFromFirstSeriesOrMoviesLibrary(
              includeTypes,
              fetchLimit,
              contentType: contentType,
            );
        selected = _selectItemsWithBackdrops(
          firstLibraryItems,
          maxItems,
          excludedGenres,
        );
      }

      final items = await _finishSlides(
        selected,
        externalPool,
        maxItems,
        excludedGenres,
        sortOrder,
      );
      if (items.isEmpty) {
        return const MediaBarError('No items with backdrop images found');
      }
      return MediaBarReady(items);
    } catch (e) {
      final firstLibraryItems = await _fetchItemsFromFirstSeriesOrMoviesLibrary(
        includeTypes,
        fetchLimit,
        contentType: contentType,
      );
      final items = await _finishSlides(
        _selectItemsWithBackdrops(firstLibraryItems, maxItems, excludedGenres),
        externalPool,
        maxItems,
        excludedGenres,
        sortOrder,
      );
      if (items.isNotEmpty) return MediaBarReady(items);
      return MediaBarError(e);
    }
  }

  /// The slides for the [selected] library titles, with their New Movie
  /// labels, the outside titles mixed in and [sortOrder] applied.
  Future<List<MediaBarSlideItem>> _finishSlides(
    List<Map<String, dynamic>> selected,
    List<ImdbExternalListItem> externalPool,
    int maxItems,
    Set<String> excludedGenres,
    String sortOrder,
  ) async {
    final movieLabels =
        _prefs.get(UserPreferences.mediaBarNewReleaseBanner) &&
        _newReleaseKinds.contains(UserPreferences.mediaBarNewMovie);
    final labels = movieLabels
        ? _newMovies(selected)
        : const <String, MediaBarNewReleaseInfo>{};

    final followed = _followedIds(selected);
    return _applySortOrderToSlides(
      await _mixInExternal(
        [
          for (final item in selected)
            _toSlideItem(item).withNewRelease(labels[item['Id']?.toString()]),
        ],
        externalPool,
        maxItems,
        excludedGenres,
        followed: followed,
      ),
      sortOrder,
      followed: followed,
    );
  }

  List<Map<String, dynamic>> _selectItemsWithBackdrops(
    List<Map<String, dynamic>> source,
    int maxItems,
    Set<String> excludedGenres,
  ) {
    final withBackdrops = source.where(_usableFor(excludedGenres)).toList();
    if (!_isDatedSource) {
      withBackdrops.shuffle();
      if (ThemeRegistry.cinemaPresentation) {
        final now = DateTime.now();
        withBackdrops.sort((a, b) => cinemaHeroWeight(b, now: now)
            .compareTo(cinemaHeroWeight(a, now: now)));
      }
    }
    return mediaBarOrder(
      withBackdrops,
      isFollowed: mediaBarIsFollowedSeries,
      followedFirst: _followedFirst,
      maxItems: maxItems,
    );
  }

  /// Every source but Random keeps the server's newest first order.
  bool get _isDatedSource =>
      _prefs.get(UserPreferences.mediaBarSourceType) !=
      UserPreferences.mediaBarSourceRandom;

  static Set<String> _followedIds(List<Map<String, dynamic>> items) => {
    for (final item in items)
      if (mediaBarIsFollowedSeries(item)) '${item['Id']}',
  };

  List<MediaBarSlideItem> _applySortOrderToSlides(
    List<MediaBarSlideItem> slides,
    String sortOrder, {
    Set<String> followed = const {},
  }) {
    if (sortOrder == UserPreferences.mediaBarSortDefault || slides.length < 2) {
      return slides;
    }
    final ordered = slides.toList();
    if (sortOrder == UserPreferences.mediaBarSortRandom) {
      ordered.shuffle(_random);
    } else {
      _sortByDate(ordered, sortOrder);
    }
    // The order applies within the followed series and within the rest, so
    // Followed Series First still holds.
    return mediaBarOrder(
      ordered,
      isFollowed: (slide) => followed.contains(slide.itemId),
      followedFirst: _followedFirst,
      maxItems: ordered.length,
    );
  }

  static void _sortByDate(List<MediaBarSlideItem> slides, String sortOrder) {
    final descending =
        sortOrder == UserPreferences.mediaBarSortDateAddedDesc ||
        sortOrder == UserPreferences.mediaBarSortReleaseDateDesc;
    final byDateAdded =
        sortOrder == UserPreferences.mediaBarSortDateAddedDesc ||
        sortOrder == UserPreferences.mediaBarSortDateAddedAsc;

    slides.sort((a, b) {
      final primary = _compareNullableDates(
        byDateAdded ? a.dateAdded : a.releaseDate,
        byDateAdded ? b.dateAdded : b.releaseDate,
        descending: descending,
      );
      if (primary != 0) return primary;
      final secondary = _compareNullableDates(
        byDateAdded ? a.releaseDate : a.dateAdded,
        byDateAdded ? b.releaseDate : b.dateAdded,
        descending: descending,
      );
      if (secondary != 0) return secondary;
      return a.title.toLowerCase().compareTo(b.title.toLowerCase());
    });
  }

  static int _compareNullableDates(
    DateTime? a,
    DateTime? b, {
    required bool descending,
  }) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return descending ? b.compareTo(a) : a.compareTo(b);
  }

  static DateTime? _dateAddedOf(Map<String, dynamic> item) {
    final effective = parseServerDate(item[_effectiveDateCreatedKey]);
    final lastMediaAdded = parseServerDate(item['DateLastMediaAdded']);
    if (effective == null || lastMediaAdded == null) {
      return effective ??
          lastMediaAdded ??
          parseServerDate(item['DateCreated']);
    }
    return effective.isAfter(lastMediaAdded) ? effective : lastMediaAdded;
  }

  static DateTime? _releaseDateOf(Map<String, dynamic> item) {
    final year = (item['ProductionYear'] as num?)?.toInt() ?? 0;
    return parseServerDate(item[_effectivePremiereDateKey]) ??
        parseServerDate(item['PremiereDate']) ??
        (year > 0 ? DateTime.utc(year) : null);
  }

  /// The check an item has to pass to go on the bar. Once the viewer blocks any
  /// rating, an unrated title stays off the bar too, as an outside one does.
  bool Function(Map<String, dynamic>) _usableFor(Set<String> excludedGenres) {
    final filter = activeParentalFilter;
    final tree = activeMediaBarLayout(_prefs);
    // A look draws its bar's art, so it takes the same titles that bar does.
    final thumbs = tree != null && tree.look == null;
    return (item) =>
        _hasArt(item, thumbs: thumbs) &&
        !_isBoxSet(item) &&
        !_hasExcludedGenre(item, excludedGenres) &&
        !filter.isBlockedOrUnrated(item['OfficialRating']?.toString());
  }

  List<String> _splitCsv(Preference<String> pref) =>
      _prefs.get(pref).split(',').where((s) => s.isNotEmpty).toList();

  Future<List<Map<String, dynamic>>> _fetchItemsFromFirstSeriesOrMoviesLibrary(
    List<String>? itemTypes,
    int limit, {
    required String contentType,
  }) async {
    try {
      final viewsResponse = await _client.userViewsApi.getUserViews().timeout(
        const Duration(seconds: 4),
      );
      final views = (viewsResponse['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      if (views.isEmpty) {
        return const <Map<String, dynamic>>[];
      }

      final preferredCollectionTypes = switch (contentType) {
        'movies' => const ['movies'],
        'tvshows' => const ['tvshows'],
        _ => const ['tvshows', 'movies'],
      };

      String? libraryId;

      for (final preferredType in preferredCollectionTypes) {
        for (final view in views) {
          final collectionType = _normalizeCollectionType(
            view['CollectionType'],
          );
          if (collectionType != preferredType) {
            continue;
          }
          final id = view['Id']?.toString();
          if (id != null && id.isNotEmpty) {
            libraryId = id;
            break;
          }
        }
        if (libraryId != null) {
          break;
        }
      }

      if (libraryId == null) {
        for (final view in views) {
          if (!supportsMediaBarLibrary(view, const ['movies', 'tvshows'])) {
            continue;
          }
          final id = view['Id']?.toString();
          if (id != null && id.isNotEmpty) {
            libraryId = id;
            break;
          }
        }
      }

      if (libraryId == null) {
        return const <Map<String, dynamic>>[];
      }

      return await _fetchItems(
        itemTypes,
        limit,
        parentId: libraryId,
        random: _isNewReleaseSource,
      );
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  String _normalizeCollectionType(Object? value) {
    return value?.toString().trim().toLowerCase() ?? '';
  }

  /// How many titles each source hands the selector. The random source asks
  /// the server for this many in a random order, and the dated ones read this
  /// many of the newest.
  static const _poolSize = 40;

  /// How many libraries and collections are read at once.
  static const _sourceConcurrency = 6;

  /// [random] skips the chosen source and reads a random window.
  Future<List<Map<String, dynamic>>> _fetchItems(
    List<String>? itemTypes,
    int limit, {
    String? parentId,
    bool random = false,
  }) async {
    if (!GetIt.instance.isRegistered<MediaBarRepository>() ||
        GetIt.instance<MediaBarRepository>() != this) {
      return const <Map<String, dynamic>>[];
    }
    final sourceType = random
        ? UserPreferences.mediaBarSourceRandom
        : _prefs.get(UserPreferences.mediaBarSourceType);
    if (sourceType == UserPreferences.mediaBarSourceNewReleases) {
      return _fetchNewReleases(itemTypes, limit, parentId: parentId);
    }
    if (sourceType == UserPreferences.mediaBarSourceRecentlyAdded ||
        sourceType == UserPreferences.mediaBarSourceRecentlyReleased) {
      return _fetchDatedItems(sourceType, itemTypes, limit, parentId: parentId);
    }
    try {
      final response = await _client.itemsApi
          .getItems(
            includeItemTypes: itemTypes,
            sortBy: 'Random',
            sortOrder: 'Ascending',
            // A library the user has grouped with others holds those libraries
            // rather than the titles, so only a recursive walk reaches anything.
            // The type filter keeps the walk to movies and series either way.
            recursive: true,
            // With grouping into collections on, Jellyfin would hand back the
            // collection in place of its titles, and the bar skips those.
            collapseBoxSetItems: false,
            parentId: parentId,
            limit: _poolSize,
            fields: _fields,
            enableTotalRecordCount: false,
            enableImageTypes: _imageTypes,
          )
          .timeout(const Duration(seconds: 15));

      final rawItems = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>()
          .toList();
      // A server that ignores Random hands back its own order, so the pool is
      // shuffled again before the selector takes its slides.
      rawItems.shuffle(_random);
      return rawItems;
    } on TimeoutException {
      return _fetchItemsFromFallbackSource(
        itemTypes,
        limit,
        parentId: parentId,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      if (statusCode == 401 || statusCode == 403) {
        return const <Map<String, dynamic>>[];
      }
      if (statusCode != 400 && statusCode < 500) {
        rethrow;
      }

      return _fetchItemsFromFallbackSource(
        itemTypes,
        limit,
        parentId: parentId,
      );
    }
  }

  /// Recently released the way the home row reads it in Episode or Season
  /// mode: series by their latest episode or season rather than their first
  /// air date. Movies, when the type allows them, come as before.
  Future<List<Map<String, dynamic>>> _fetchRecentlyReleasedByChild(
    String childType,
    List<String>? itemTypes,
    int limit, {
    String? parentId,
    bool? hideWatched,
  }) async {
    Future<List<Map<String, dynamic>>> released(
      List<String> types,
      int limit,
    ) async {
      final response = await _client.itemsApi
          .getRecentlyReleasedItems(
            includeItemTypes: types,
            parentId: parentId,
            recursive: true,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            hideWatched: hideWatched,
          )
          .timeout(const Duration(seconds: 15));
      return (response['Items'] as List? ?? []).cast<Map<String, dynamic>>();
    }

    Future<List<Map<String, dynamic>>> latestSeries() async {
      // Several episodes or seasons share a series, so more are read to end up
      // with as many series as the other sources give.
      const firstLimit = _poolSize * 4;
      final children = await released([childType], firstLimit);
      // A collection lists its shows but not their seasons or episodes, so it
      // keeps its series.
      if (children.isEmpty) return released(const ['Series'], _poolSize);
      var sourceChildren = children;
      var seriesIds = _seriesIdsOf(sourceChildren);
      // One show can fill the whole first read, so a short answer is read
      // again at the home row's ceiling. A failed retry keeps the first one.
      if (seriesIds.length < limit && children.length >= firstLimit) {
        try {
          sourceChildren = await released([childType], 500);
          seriesIds = _seriesIdsOf(sourceChildren);
        } catch (_) {}
      }
      return _fetchSeries(seriesIds, children: sourceChildren);
    }

    final batches = await Future.wait([
      latestSeries(),
      if (itemTypes == null || itemTypes.contains('Movie'))
        released(const ['Movie'], _poolSize),
    ]);
    final items = batches.expand((batch) => batch);
    return (hideWatched ?? false)
        ? items.where((item) => !isRawItemWatchedForRecentRow(item)).toList()
        : items.toList();
  }

  /// The newest titles a dated source offers, ordered and cut off the same way
  /// the matching home row does, so the two surfaces agree on what recent
  /// means.
  Future<List<Map<String, dynamic>>> _fetchDatedItems(
    String sourceType,
    List<String>? itemTypes,
    int limit, {
    String? parentId,
  }) async {
    try {
      final hideWatched = _prefs.containsPreference(
            UserPreferences.hideWatchedInRecentRows,
          )
          ? _prefs.get(UserPreferences.hideWatchedInRecentRows)
          : null;
      final tv = itemTypes == null || itemTypes.contains('Series');
      if (sourceType == UserPreferences.mediaBarSourceRecentlyReleased && tv) {
        final childType = recentlyReleasedItemTypesFor(
          'tvshows',
          seriesType: () =>
              _prefs.get(UserPreferences.recentlyReleasedSeriesType),
        )!.single;
        if (childType != 'Series') {
          return await _fetchRecentlyReleasedByChild(
            childType,
            itemTypes,
            limit,
            parentId: parentId,
            hideWatched: hideWatched,
          );
        }
      }
      final response =
          sourceType == UserPreferences.mediaBarSourceRecentlyReleased
          ? await _client.itemsApi
                .getRecentlyReleasedItems(
                  includeItemTypes: itemTypes,
                  parentId: parentId,
                  recursive: true,
                  limit: _poolSize,
                  fields: _fields,
                  enableImageTypes: _imageTypes,
                  hideWatched: hideWatched,
                )
                .timeout(const Duration(seconds: 15))
          : await _client.itemsApi
                .getLatestItems(
                  // Jellyfin answers a Series filter here with nothing, so TV
                  // is read the way the home row reads it.
                  includeItemTypes: tv ? null : itemTypes,
                  parentId: parentId,
                  limit: _poolSize,
                  fields: _fields,
                  enableImageTypes: _imageTypes,
                )
                .timeout(const Duration(seconds: 15));

      var rawItems = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      if (tv && sourceType == UserPreferences.mediaBarSourceRecentlyAdded) {
        rawItems = await _withSeries(rawItems, itemTypes);
      }
      if (!(hideWatched ?? false)) return rawItems;
      return rawItems
          .where((item) => !isRawItemWatchedForRecentRow(item))
          .toList();
    } catch (error) {
      final statusCode = error is DioException
          ? (error.response?.statusCode ?? 0)
          : 0;
      if (statusCode == 401 || statusCode == 403) {
        return const <Map<String, dynamic>>[];
      }
      return _fetchItemsFromFallbackSource(itemTypes, limit, parentId: parentId);
    }
  }

  bool get _isNewReleaseSource =>
      _prefs.get(UserPreferences.mediaBarSourceType) ==
      UserPreferences.mediaBarSourceNewReleases;

  static const _seriesKinds = {
    UserPreferences.mediaBarNewSeries,
    UserPreferences.mediaBarNewSeason,
    UserPreferences.mediaBarNewEpisodes,
  };

  Set<String> get _newReleaseKinds => mediaBarNewReleaseKindsOf(
    _prefs.get(UserPreferences.mediaBarNewReleaseKinds),
  );

  /// New series and new movies, as the content type allows. The movies are
  /// only the newest here: [_newMovies] applies the window once the pool is
  /// in.
  Future<List<Map<String, dynamic>>> _fetchNewReleases(
    List<String>? itemTypes,
    int limit, {
    String? parentId,
  }) async {
    final batches = await Future.wait([
      _fetchNewReleaseSeries(itemTypes, limit, parentId: parentId),
      if (itemTypes == null || itemTypes.contains('Movie'))
        _fetchNewReleaseMovies(parentId: parentId),
    ]);
    return batches.expand((batch) => batch).toList();
  }

  /// Series with episodes that aired within the window, newest first. A series'
  /// own date is its first season's, so the episodes are asked for and brought
  /// back to their series.
  Future<List<Map<String, dynamic>>> _fetchNewReleaseSeries(
    List<String>? itemTypes,
    int limit, {
    String? parentId,
  }) async {
    // A movie library, or movies only. Nothing here, so a movie library doesn't
    // add random movies next to the new series. If every library is empty, the
    // bar falls back to random titles.
    if (itemTypes != null && !itemTypes.contains('Series')) return const [];
    try {
      final episodes = await _recentEpisodes(parentId: parentId, limit: 300);
      return await _fetchSeries(_seriesIdsOf(episodes), children: episodes);
    } catch (error) {
      // A server that fails falls back to random titles, so the bar doesn't
      // vanish as if nothing aired.
      final statusCode = error is DioException
          ? (error.response?.statusCode ?? 0)
          : 0;
      if (statusCode == 401 || statusCode == 403) {
        return const <Map<String, dynamic>>[];
      }
      return _fetchItems(itemTypes, limit, parentId: parentId, random: true);
    }
  }

  /// The series [children] belong to, in their order, up to [_poolSize]. Silo
  /// lists no seasons and answers a season request with the series themselves.
  static List<String> _seriesIdsOf(List<Map<String, dynamic>> children) {
    final ids = <String>[];
    for (final child in children) {
      final id = (child['Type'] == 'Series' ? child['Id'] : child['SeriesId'])
          ?.toString();
      if (id == null || ids.contains(id)) continue;
      ids.add(id);
      if (ids.length >= _poolSize) break;
    }
    return ids;
  }

  /// The newest of [fields] among [children], by series.
  static Map<String, DateTime> _latestChildDates(
    List<Map<String, dynamic>> children,
    List<String> fields,
  ) {
    final latest = <String, DateTime>{};
    for (final child in children) {
      final id = (child['Type'] == 'Series' ? child['Id'] : child['SeriesId'])
          ?.toString();
      if (id == null) continue;
      for (final field in fields) {
        final date = parseServerDate(child[field]);
        final existing = latest[id];
        if (date != null && (existing == null || date.isAfter(existing))) {
          latest[id] = date;
        }
      }
    }
    return latest;
  }

  /// The series in [ids] order, since a server can answer an id lookup in its
  /// own order and the bar keeps the newest first.
  Future<List<Map<String, dynamic>>> _fetchSeries(
    List<String> ids, {
    List<Map<String, dynamic>> children = const [],
  }) async {
    if (ids.isEmpty) return const [];
    final response = await _client.itemsApi
        .getItems(
          ids: ids,
          fields: _fields,
          enableTotalRecordCount: false,
          enableImageTypes: _imageTypes,
        )
        .timeout(const Duration(seconds: 15));
    final aired = _latestChildDates(children, const ['PremiereDate']);
    final added = _latestChildDates(children, const [
      'DateLastMediaAdded',
      'DateCreated',
    ]);
    final items = [
      for (final item in (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>())
        {
          ...item,
          _effectivePremiereDateKey: ?aired[item['Id']]?.toIso8601String(),
          _effectiveDateCreatedKey: ?added[item['Id']]?.toIso8601String(),
        },
    ];
    final rank = {for (var i = 0; i < ids.length; i++) ids[i]: i};
    int rankOf(Map<String, dynamic> item) =>
        rank[item['Id']?.toString()] ?? ids.length;
    return items..sort((a, b) => rankOf(a).compareTo(rankOf(b)));
  }

  /// [items] with each episode or season swapped for its series and anything
  /// outside [itemTypes] left out, in the server's order.
  Future<List<Map<String, dynamic>>> _withSeries(
    List<Map<String, dynamic>> items,
    List<String>? itemTypes,
  ) async {
    final series = {
      for (final item in await _fetchSeries(
        _seriesIdsOf(items),
        children: items,
      ))
        item['Id']: item,
    };
    final out = <Map<String, dynamic>>{};
    for (final item in items) {
      final entry = switch (item['Type']) {
        'Series' => series[item['Id']],
        'Season' || 'Episode' => series[item['SeriesId']],
        _ => item,
      };
      if (entry != null && (itemTypes?.contains(entry['Type']) ?? true)) {
        out.add(entry);
      }
    }
    return out.toList();
  }

  /// The newest movies released within the window, newest first.
  Future<List<Map<String, dynamic>>> _fetchNewReleaseMovies({
    String? parentId,
  }) async {
    final days = _prefs.get(UserPreferences.mediaBarNewMovieDays);
    // Seeded from the server's own choice (Silo's home.hide_watched_items
    // included) when the user configuration loads.
    final hideWatched = _prefs.get(UserPreferences.hideWatchedInRecentRows);
    try {
      // shortcut: getItems has no upper date bound, so a movie dated in the
      // future can take a pool slot before it's dropped. The recently
      // released call caps at today but skips collections on Silo. Add a max
      // date to getItems on every backend if this ever matters.
      final response = await _client.itemsApi
          .getItems(
            parentId: parentId,
            includeItemTypes: const ['Movie'],
            recursive: true,
            collapseBoxSetItems: false,
            sortBy: 'PremiereDate',
            sortOrder: 'Descending',
            minPremiereDate: DateTime.now().subtract(Duration(days: days)),
            filters: hideWatched ? const ['IsUnplayed'] : null,
            limit: _poolSize,
            fields: _fields,
            enableTotalRecordCount: false,
            enableImageTypes: _imageTypes,
          )
          .timeout(const Duration(seconds: 15));
      return (response['Items'] as List? ?? []).cast<Map<String, dynamic>>();
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  /// The new movies among [items], by id. With the tagline off, it's dropped
  /// here so the label stays on its own.
  Map<String, MediaBarNewReleaseInfo> _newMovies(
    Iterable<Map<String, dynamic>> items,
  ) {
    final now = DateTime.now();
    final days = _prefs.get(UserPreferences.mediaBarNewMovieDays);
    final tagline = _prefs.get(UserPreferences.mediaBarNewMovieDetail);
    return {
      for (final item in items)
        if (item['Id']?.toString() case final id?)
          if (mediaBarNewMovieOf(item, days: days, now: now)
              case final release?)
            id: tagline
                ? release
                : const MediaBarNewReleaseInfo(
                    kind: MediaBarNewRelease.newMovie,
                  ),
    };
  }

  /// Episodes under [parentId] that aired within the window, newest first.
  /// The server may ignore the date floor or list episodes it only knows from
  /// metadata, so [mediaBarNewReleaseOf] checks every one again. With Hide
  /// Watched on, watched ones are left out, so a caught-up series neither
  /// shows nor gets a label.
  Future<List<Map<String, dynamic>>> _recentEpisodes({
    String? parentId,
    required int limit,
  }) async {
    final days = _prefs.get(UserPreferences.mediaBarNewReleaseDays);
    final response = await _client.itemsApi
        .getItems(
          parentId: parentId,
          includeItemTypes: const ['Episode'],
          recursive: true,
          sortBy: 'PremiereDate',
          sortOrder: 'Descending',
          minPremiereDate: DateTime.now().subtract(Duration(days: days)),
          filters: _prefs.get(UserPreferences.hideWatchedInRecentRows)
              ? const ['IsUnplayed']
              : null,
          limit: limit,
          fields: 'DateCreated',
          enableTotalRecordCount: false,
        )
        .timeout(const Duration(seconds: 15));
    final now = DateTime.now();
    return (response['Items'] as List? ?? [])
        .cast<Map<String, dynamic>>()
        .where((episode) => isRecentlyAiredEpisode(episode, now: now, days: days))
        .toList();
  }

  /// Every episode of a season, aired or not, to tell a season released at once
  /// from one whose last few episodes came out together.
  Future<List<Map<String, dynamic>>> _seasonEpisodes(String seasonId) async {
    final response = await _client.itemsApi
        .getItems(
          parentId: seasonId,
          includeItemTypes: const ['Episode'],
          recursive: true,
          limit: 200,
          enableTotalRecordCount: false,
        )
        .timeout(const Duration(seconds: 15));
    return (response['Items'] as List? ?? []).cast<Map<String, dynamic>>();
  }

  /// What aired lately for each series slide on the server, by item id. Asked
  /// for once the bar shows, so a slow server only holds back the labels.
  Future<Map<String, MediaBarNewReleaseInfo>> loadNewReleases(
    List<MediaBarSlideItem> slides,
  ) async {
    final kinds = _newReleaseKinds;
    // With no series label wanted, the series aren't asked about at all.
    if (!_prefs.get(UserPreferences.mediaBarNewReleaseBanner) ||
        !kinds.any(_seriesKinds.contains)) {
      return const {};
    }
    final days = _prefs.get(UserPreferences.mediaBarNewReleaseDays);
    final now = DateTime.now();
    final releases = <String, MediaBarNewReleaseInfo>{};
    await mapBounded(
      slides
          .where((slide) => !slide.isExternal && slide.itemType == 'Series')
          .toList(),
      _sourceConcurrency,
      (series) async {
        try {
          final recent = await _recentEpisodes(
            parentId: series.itemId,
            limit: 100,
          );
          // Only a season with several recent episodes on one day can have
          // come out at once, so only then is the whole season fetched.
          final seasonId = mediaBarSeasonToCheck(recent, now: now, days: days);
          final release = mediaBarNewReleaseOf(
            recent,
            latestSeason: seasonId == null
                ? null
                : await _seasonEpisodes(seasonId),
            now: now,
            days: days,
          );
          if (release != null &&
              kinds.contains(mediaBarNewReleaseKindName(release.kind))) {
            releases[series.itemId] = release;
          }
        } catch (_) {
          // A series that can't be asked about just goes without a label.
        }
        return null;
      },
    );
    await _markUnstarted(releases);
    return releases;
  }

  /// Marks the multi-season shows with new episodes that the user hasn't
  /// started, so their label counts seasons. Only those shows are asked about,
  /// since RecursiveItemCount costs a count per series.
  Future<void> _markUnstarted(
    Map<String, MediaBarNewReleaseInfo> releases,
  ) async {
    final ids = [
      for (final MapEntry(:key, :value) in releases.entries)
        if (value.kind == MediaBarNewRelease.newEpisodes && value.season > 1)
          key,
    ];
    if (ids.isEmpty) return;
    try {
      final response = await _client.itemsApi
          .getItems(
            ids: ids,
            // UserData makes Emby send LastPlayedDate.
            fields: 'RecursiveItemCount,UserData',
            enableTotalRecordCount: false,
          )
          .timeout(const Duration(seconds: 15));
      for (final series
          in (response['Items'] as List? ?? []).cast<Map<String, dynamic>>()) {
        final id = series['Id']?.toString();
        final release = releases[id];
        // Without both counts a started series would read as unstarted.
        if (id == null ||
            release == null ||
            ((series['RecursiveItemCount'] as num?) ?? 0) <= 0 ||
            (series['UserData'] as Map?)?['UnplayedItemCount'] == null ||
            CalendarSeriesProgress.fromItem(series).started) {
          continue;
        }
        releases[id] = MediaBarNewReleaseInfo(
          kind: release.kind,
          season: release.season,
          episode: release.episode,
          firstEpisode: release.firstEpisode,
          episodeCount: release.episodeCount,
          unstarted: true,
        );
      }
    } catch (_) {
      // Without watch counts, the episode label stays.
    }
  }

  Future<List<Map<String, dynamic>>> _fetchItemsFromFallbackSource(
    List<String>? itemTypes,
    int limit, {
    String? parentId,
  }) async {
    final reducedLimit = limit > 24 ? 24 : limit;

    try {
      final latestResponse = await _client.itemsApi
          .getLatestItems(
            includeItemTypes: itemTypes,
            parentId: parentId,
            limit: reducedLimit,
            fields: _fields,
          )
          .timeout(const Duration(seconds: 15));
      final rawItems = latestResponse['Items'] as List? ?? [];
      return rawItems.cast<Map<String, dynamic>>();
    } catch (_) {}

    try {
      final fallbackResponse = await _client.itemsApi
          .getItems(
            includeItemTypes: itemTypes,
            sortBy: 'SortName',
            sortOrder: 'Ascending',
            recursive: true,
            collapseBoxSetItems: false,
            parentId: parentId,
            limit: reducedLimit,
            fields: _fields,
            enableTotalRecordCount: false,
            enableImageTypes: _imageTypes,
          )
          .timeout(const Duration(seconds: 15));
      final rawItems = fallbackResponse['Items'] as List? ?? [];
      return rawItems.cast<Map<String, dynamic>>();
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  /// The titles of the picked outside lists that can go on the bar, shuffled
  /// and without repeats. Empty without Moonbase.
  Future<List<ImdbExternalListItem>> _fetchExternalPool(
    List<String> listIds,
    List<String> itemTypes,
  ) async {
    if (listIds.isEmpty) return const [];
    final sync = GetIt.instance<PluginSyncService>();
    if (!sync.pluginAvailable) return const [];
    final lists = mediaBarExternalLists(
      _prefs.homeSectionsConfig,
      tmdbAvailable: sync.tmdbAvailable,
    );
    final service = GetIt.instance<CustomExternalListsService>();
    final fetched = await Future.wait([
      for (final id in listIds)
        if (lists[id] case final config?)
          () async {
            try {
              final cached = await service.loadCustomRowFromCache(
                config,
                maxAge: CustomExternalListsService.cacheMaxAge,
              );
              return cached.isNotEmpty
                  ? cached
                  : await service.fetchCustomRow(config);
            } catch (_) {
              return const <ImdbExternalListItem>[];
            }
          }(),
    ]);

    final filter = activeParentalFilter;
    final seen = <String>{};
    final pool = <ImdbExternalListItem>[];
    for (final item in fetched.expand((items) => items)) {
      final key = _externalId(item);
      if (key.isEmpty || !seen.add(key)) continue;
      if (!itemTypes.contains(item.type)) continue;
      // A missing rating on an outside title means nobody looked it up, so
      // it stays out once the viewer blocks anything, as on Home.
      if (filter.isBlockedOrUnrated(item.officialRating)) continue;
      if ((item.backdropUrl ?? '').isEmpty && !sync.tmdbDetailsAvailable) {
        continue;
      }
      pool.add(item);
    }
    return pool..shuffle(_random);
  }

  /// [library] with titles from [external] mixed in, [maxItems] in all, the
  /// [followed] library series first. A dated source keeps its newest first
  /// order with a list title in every other slot, so the lists take at most
  /// half the bar unless the library runs short. Any other source is shuffled
  /// together. Only the outside titles that make the cut are looked up on
  /// TMDB.
  Future<List<MediaBarSlideItem>> _mixInExternal(
    List<MediaBarSlideItem> library,
    List<ImdbExternalListItem> external,
    int maxItems,
    Set<String> excludedGenres, {
    Set<String> followed = const {},
  }) async {
    if (external.isEmpty) return library;
    final picks = external.take(maxItems).toList();
    final chosen = mediaBarOrder(
      _isDatedSource
          ? <Object>[
              for (final (i, slide) in library.indexed) ...[
                slide,
                if (i < picks.length) picks[i],
              ],
              ...picks.skip(library.length),
            ]
          : (<Object>[...library, ...picks]..shuffle(_random)),
      isFollowed: (pick) =>
          pick is MediaBarSlideItem && followed.contains(pick.itemId),
      followedFirst: _followedFirst,
      maxItems: maxItems,
    );
    final slides = <String, MediaBarSlideItem>{};
    await mapBounded(
      chosen.whereType<ImdbExternalListItem>().toList(),
      _sourceConcurrency,
      (item) async {
        final slide = await _toExternalSlide(item);
        if (slide == null || slide.genres.any(excludedGenres.contains)) {
          return null;
        }
        slides[slide.itemId] = slide;
        return null;
      },
    );
    return [
      for (final pick in chosen)
        if (pick is MediaBarSlideItem)
          pick
        else
          ?slides[_externalId(pick as ImdbExternalListItem)],
    ];
  }

  static String _externalId(ImdbExternalListItem item) =>
      item.tmdbId.isNotEmpty ? item.tmdbId : item.imdbId;

  /// The slide for an outside title, filled in from TMDB through Moonbase
  /// where it can be. Null when there is still no backdrop to show.
  Future<MediaBarSlideItem?> _toExternalSlide(ImdbExternalListItem item) async {
    final mediaType = item.type == 'Series' ? 'tv' : 'movie';
    final tmdbId = item.tmdbId.isNotEmpty ? item.tmdbId : null;
    final imdbId = item.imdbId.isNotEmpty ? item.imdbId : null;
    final details = GetIt.instance<PluginSyncService>().tmdbDetailsAvailable
        ? await GetIt.instance<TmdbRepository>().titleDetails(
            type: mediaType,
            tmdbId: tmdbId,
            imdbId: imdbId,
          )
        : null;

    final backdropUrl =
        _tmdbImage(details?['backdropPath'] as String?, 1280) ??
        _tmdbImage(item.backdropUrl, 1280);
    if (backdropUrl == null) return null;
    final runTimeTicks = (details?['runTimeTicks'] as num?)?.toInt();
    final trailerUrl = details?['trailerUrl'] as String?;

    return MediaBarSlideItem(
      itemId: _externalId(item),
      serverId: MediaBarSlideItem.externalServerId,
      title: item.title,
      overview: details?['overview'] as String?,
      backdropUrl: backdropUrl,
      bannerUrl: seerrThumbUrl(type: mediaType, tmdbId: tmdbId, imdbId: imdbId),
      logoUrl: _tmdbImage(details?['logoPath'] as String?, 500),
      posterUrl: _tmdbImage(item.posterUrl, 500),
      officialRating: item.officialRating,
      year: item.year,
      genres:
          (details?['genres'] as List?)?.cast<String>().take(3).toList() ??
          const [],
      runtime: runTimeTicks != null
          ? Duration(microseconds: runTimeTicks ~/ 10)
          : null,
      communityRating:
          (details?['rating'] as num?)?.toDouble() ?? item.rating,
      tmdbId: tmdbId,
      imdbId: imdbId,
      itemType: item.type == 'Series' ? 'Series' : 'Movie',
      remoteTrailers: [
        if (trailerUrl != null) {'Url': trailerUrl},
      ],
      releaseDate: item.year != null && item.year! > 0
          ? DateTime.utc(item.year!)
          : null,
    );
  }

  /// Outside lists hold either a TMDB image path or a full URL.
  static String? _tmdbImage(String? path, int width) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return 'https://image.tmdb.org/t/p/w$width$path';
  }

  /// A theme's bar falls back to the thumb, so with [thumbs] a title with
  /// only a thumb can go on it.
  bool _hasArt(Map<String, dynamic> item, {required bool thumbs}) {
    final tags = item['BackdropImageTags'] as List?;
    if (tags != null && tags.isNotEmpty) return true;
    return thumbs && (item['ImageTags'] as Map?)?['Thumb'] != null;
  }

  bool _isBoxSet(Map<String, dynamic> item) {
    return item['Type'] == 'BoxSet';
  }

  bool _hasExcludedGenre(Map<String, dynamic> item, Set<String> excluded) {
    if (excluded.isEmpty) return false;
    final genres = (item['Genres'] as List?)?.cast<String>() ?? [];
    return genres.any((g) => excluded.contains(g));
  }

  /// Items for the setup wizard previews, free of the bar's own rules.
  ///
  /// The bar refuses to run without a movies or series library, and again
  /// without backdrop artwork, and both refusals hold for the whole session
  /// no matter how often it is asked. The previews only need something real
  /// to draw, so this takes the newest items across everything the user can
  /// see and keeps whatever comes back, posters and all.
  Future<List<MediaBarSlideItem>> fetchPreviewItems({int limit = 10}) async {
    try {
      final response = await _client.itemsApi
          .getItems(
            includeItemTypes: const ['Movie', 'Series'],
            sortBy: 'DateCreated',
            sortOrder: 'Descending',
            recursive: true,
            limit: limit,
            fields: _fields,
          )
          .timeout(const Duration(seconds: 15));
      final items = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      return items.map(_toSlideItem).toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  // Aya follows the screen everywhere, the other layouts only on a desktop.
  // They keep several slides warm, and at this size those would outgrow a TV's
  // image cache. Gallery paints its backdrops at 1280 either way.
  int get _backdropWidth {
    final style = drawnMediaBarStyle(_prefs);
    final followsWindow =
        style == MediaBarStyle.aya ||
        (isBackdropDesktop && style != MediaBarStyle.gallery);
    if (!followsWindow ||
        _prefs.resolveDevicePerformanceTier() ==
            DevicePerformanceTier.reduced) {
      return 1280;
    }
    final view = WidgetsBinding.instance.platformDispatcher.implicitView;
    return screenBackdropRequestWidth(view?.physicalSize.width ?? 0);
  }

  MediaBarSlideItem _toSlideItem(Map<String, dynamic> data) {
    final itemId = data['Id']?.toString() ?? '';
    final serverId = data['ServerId']?.toString() ?? '';
    final providerIds = data['ProviderIds'] as Map<String, dynamic>?;

    final backdropTags = data['BackdropImageTags'] as List?;
    final backdropUrl = (backdropTags != null && backdropTags.isNotEmpty)
        ? _client.imageApi.getBackdropImageUrl(
            itemId,
            tag: backdropTags[0] as String,
            maxWidth: _backdropWidth,
          )
        : null;

    final thumbTag = (data['ImageTags'] as Map?)?['Thumb'] as String?;
    final thumbUrl = thumbTag != null
        ? _client.imageApi.getThumbImageUrl(
            itemId,
            tag: thumbTag,
            maxWidth: _backdropWidth,
          )
        : null;

    final bannerTag = (data['ImageTags'] as Map?)?['Banner'] as String?;
    final bannerUrl = bannerTag != null
        ? _client.imageApi.getBannerImageUrl(
            itemId,
            tag: bannerTag,
            maxWidth: 1280,
          )
        : null;

    final logoTag = (data['ImageTags'] as Map?)?['Logo'] as String?;
    final logoUrl = logoTag != null
        ? _client.imageApi.getLogoImageUrl(itemId, tag: logoTag, maxWidth: 600)
        : null;

    final primaryTag = (data['ImageTags'] as Map?)?['Primary'] as String?;
    final posterUrl = _client.imageApi.getPrimaryImageUrl(
      itemId,
      tag: primaryTag,
      maxWidth: 600,
    );

    final runTimeTicks = data['RunTimeTicks'] as int?;
    final userData = data['UserData'] as Map?;
    final positionTicks = userData?['PlaybackPositionTicks'];

    return MediaBarSlideItem(
      itemId: itemId,
      serverId: serverId,
      title: data['Name'] as String? ?? '',
      originalTitle: data['OriginalTitle'] as String?,
      overview: data['Overview'] as String?,
      backdropUrl: backdropUrl,
      thumbUrl: thumbUrl,
      bannerUrl: bannerUrl,
      logoUrl: logoUrl,
      posterUrl: posterUrl,
      officialRating: data['OfficialRating'] as String?,
      year: data['ProductionYear'] as int?,
      genres:
          (data['Genres'] as List?)?.cast<String>().take(3).toList() ??
          const [],
      runtime: runTimeTicks != null
          ? Duration(microseconds: runTimeTicks ~/ 10)
          : null,
      communityRating: (data['CommunityRating'] as num?)?.toDouble(),
      criticRating: (data['CriticRating'] as num?)?.toInt(),
      tmdbId: (providerIds?['Tmdb'] ?? providerIds?['tmdb'])?.toString(),
      imdbId: (providerIds?['Imdb'] ?? providerIds?['imdb'])?.toString(),
      itemType: data['Type'] as String? ?? 'Movie',
      remoteTrailers:
          (data['RemoteTrailers'] as List?)?.cast<Map<String, dynamic>>() ??
          const [],
      childCount: (data['ChildCount'] as num?)?.toInt(),
      isFavorite: (data['UserData'] as Map?)?['IsFavorite'] == true,
      playbackPosition: userData?['Played'] != true && positionTicks is num
          ? Duration(microseconds: positionTicks.toInt() ~/ 10)
          : null,
      dateAdded: _dateAddedOf(data),
      releaseDate: _releaseDateOf(data),
    );
  }
}

/// Preference within the existing eligible artwork pool; no additional
/// requests or bypass of library, genre or parental restrictions.
@visibleForTesting
int cinemaHeroWeight(Map<String, dynamic> item, {required DateTime now}) {
  final user = item['UserData'] as Map?;
  final position = user?['PlaybackPositionTicks'];
  final runtime = item['RunTimeTicks'];
  if (user?['Played'] != true &&
      position is num && position > 0 &&
      (runtime is! num || position < runtime)) {
    return 3;
  }
  if (mediaBarIsFollowedSeries(item)) return 2;
  final added = DateTime.tryParse(item['DateCreated']?.toString() ?? '');
  if (added != null && !added.isAfter(now) &&
      now.difference(added) <= const Duration(days: 30)) {
    return 1;
  }
  return 0;
}

/// The fewest episodes a season released at once has. A two episode premiere is
/// still a season aired week by week.
const _seasonDropEpisodes = 3;

/// Streaming services often release an episode a few days before the TV air
/// date that metadata providers record as its PremiereDate.
const _earlyReleaseGraceDays = 7;

/// An episode that is really on the server and aired within the last [days],
/// or is already there up to [_earlyReleaseGraceDays] days before its
/// PremiereDate.
@visibleForTesting
bool isRecentlyAiredEpisode(
  Map<String, dynamic> episode, {
  required DateTime now,
  required int days,
}) {
  // A Virtual episode is one the server only knows from metadata.
  if (episode['LocationType'] == 'Virtual') return false;
  final aired = DateTime.tryParse(episode['PremiereDate'] as String? ?? '');
  if (aired == null) return false;
  return !aired.isAfter(now.add(const Duration(days: _earlyReleaseGraceDays))) &&
      !aired.isBefore(now.subtract(Duration(days: days)));
}

int _seasonOf(Map<String, dynamic> episode) =>
    (episode['ParentIndexNumber'] as num?)?.toInt() ?? 0;

int _episodeOf(Map<String, dynamic> episode) =>
    (episode['IndexNumber'] as num?)?.toInt() ?? 0;

/// The UTC day an episode aired. Only called on episodes that passed
/// [isRecentlyAiredEpisode], so the date is there. Servers stamp episodes
/// out the same day with arbitrary times, so those go by their number.
DateTime _airedOn(Map<String, dynamic> episode) {
  final aired = DateTime.parse(episode['PremiereDate'] as String).toUtc();
  return DateTime.utc(aired.year, aired.month, aired.day);
}

/// The air day of an episode in UTC, or null when it has no air date.
String? _airDay(Map<String, dynamic> episode) {
  final aired = DateTime.tryParse(episode['PremiereDate'] as String? ?? '');
  if (aired == null) return null;
  final day = aired.toUtc();
  return '${day.year}-${day.month}-${day.day}';
}

/// The latest season's id when several of its recent episodes share an air
/// day, which is the only case worth fetching the whole season for.
@visibleForTesting
String? mediaBarSeasonToCheck(
  List<Map<String, dynamic>> recentEpisodes, {
  required DateTime now,
  required int days,
}) {
  final aired = [
    for (final episode in recentEpisodes)
      if (isRecentlyAiredEpisode(episode, now: now, days: days)) episode,
  ];
  if (aired.isEmpty) return null;

  final latestSeason = aired.map(_seasonOf).reduce(math.max);
  final perDay = <String, int>{};
  for (final episode in aired.where((e) => _seasonOf(e) == latestSeason)) {
    final day = _airDay(episode)!;
    perDay[day] = (perDay[day] ?? 0) + 1;
  }
  if (!perDay.values.any((count) => count >= _seasonDropEpisodes)) return null;
  return aired
      .firstWhere((e) => _seasonOf(e) == latestSeason)['SeasonId']
      ?.toString();
}

/// What aired lately for one series. [recentEpisodes] are the ones aired within
/// the window. [latestSeason] holds every episode of the latest season, when
/// [mediaBarSeasonToCheck] asked for it. A season whose episodes on the server
/// all came out on one day was released at once, the way a streaming service
/// drops one. Anything else is new episodes, a split season's second part
/// included.
@visibleForTesting
MediaBarNewReleaseInfo? mediaBarNewReleaseOf(
  List<Map<String, dynamic>> recentEpisodes, {
  List<Map<String, dynamic>>? latestSeason,
  required DateTime now,
  required int days,
}) {
  final aired = [
    for (final episode in recentEpisodes)
      if (isRecentlyAiredEpisode(episode, now: now, days: days)) episode,
  ];
  if (aired.isEmpty) return null;

  if (latestSeason != null) {
    final present = [
      for (final episode in latestSeason)
        if (episode['LocationType'] != 'Virtual') episode,
    ];
    final airDays = present.map(_airDay).toSet();
    if (present.length >= _seasonDropEpisodes &&
        airDays.length == 1 &&
        airDays.single != null) {
      final season = _seasonOf(present.first);
      return MediaBarNewReleaseInfo(
        kind: season <= 1
            ? MediaBarNewRelease.newSeries
            : MediaBarNewRelease.newSeason,
        season: season,
      );
    }
  }

  final season = aired.map(_seasonOf).reduce(math.max);
  final inSeason = [
    for (final episode in aired)
      if (_seasonOf(episode) == season) episode,
  ]..sort((a, b) {
      final byDay = _airedOn(a).compareTo(_airedOn(b));
      return byDay != 0 ? byDay : _episodeOf(a).compareTo(_episodeOf(b));
    });
  final latest = inSeason.last;
  final latestEpisode = (latest['IndexNumber'] as num?)?.toInt();
  final numbers = {
    for (final episode in inSeason)
      if (_episodeOf(episode) > 0) _episodeOf(episode),
  };
  int? firstEpisode;
  if (numbers.length > 1) {
    final minEp = numbers.reduce(math.min);
    final maxEp = numbers.reduce(math.max);
    if (latestEpisode == maxEp && maxEp - minEp + 1 == numbers.length) {
      firstEpisode = minEp;
    }
  }

  return MediaBarNewReleaseInfo(
    kind: MediaBarNewRelease.newEpisodes,
    season: season,
    episode: latestEpisode,
    firstEpisode: firstEpisode,
    episodeCount: inSeason.length,
  );
}

/// The label kinds picked in settings, from their stored comma list.
Set<String> mediaBarNewReleaseKindsOf(String stored) =>
    stored.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toSet();

/// The settings name of [kind], as stored in the kinds list.
String mediaBarNewReleaseKindName(MediaBarNewRelease kind) => switch (kind) {
  MediaBarNewRelease.newSeries => UserPreferences.mediaBarNewSeries,
  MediaBarNewRelease.newSeason => UserPreferences.mediaBarNewSeason,
  MediaBarNewRelease.newEpisodes => UserPreferences.mediaBarNewEpisodes,
  MediaBarNewRelease.newMovie => UserPreferences.mediaBarNewMovie,
};

/// Why [item] is a new movie, or null when it isn't one: it came out within
/// the last [days].
@visibleForTesting
MediaBarNewReleaseInfo? mediaBarNewMovieOf(
  Map<String, dynamic> item, {
  required int days,
  required DateTime now,
}) {
  if (item['Type'] != 'Movie') return null;
  final released = DateTime.tryParse(item['PremiereDate'] as String? ?? '');
  if (released == null ||
      released.isAfter(now) ||
      released.isBefore(now.subtract(Duration(days: days)))) {
    return null;
  }
  // Jellyfin only keeps taglines in its metadata language, so there's never
  // an English one standing in for a missing French one.
  final tagline = (item['Taglines'] as List?)
      ?.whereType<String>()
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .firstOrNull;
  return MediaBarNewReleaseInfo(
    kind: MediaBarNewRelease.newMovie,
    tagline: tagline,
  );
}

/// [items] in the bar's order, [maxItems] at most: the followed series first
/// when [followedFirst]. The rest keeps its order.
@visibleForTesting
List<T> mediaBarOrder<T>(
  List<T> items, {
  required bool Function(T) isFollowed,
  required bool followedFirst,
  required int maxItems,
}) => (followedFirst
        ? [
            ...items.where(isFollowed),
            ...items.where((item) => !isFollowed(item)),
          ]
        : items)
    .take(maxItems)
    .toList();

/// A series the user has started or marked as a favorite, as the calendar's
/// My shows reads it.
@visibleForTesting
bool mediaBarIsFollowedSeries(Map<String, dynamic> item) =>
    item['Type'] == 'Series' && CalendarSeriesProgress.fromItem(item).followed;

// A mixed library names no collection type, so the bar takes it for either
// kind. Folders and recordings name none either, but a query on one of those
// reaches every library, so they go out by name.
bool supportsMediaBarLibrary(
  Map<String, dynamic> view,
  List<String> preferredTypes,
) {
  final name = (view['Name']?.toString() ?? '').trim().toLowerCase();
  if (name == 'folders' || name == 'recordings') return false;

  final type = (view['CollectionType']?.toString() ?? '').trim().toLowerCase();
  if (type.isEmpty || type == 'mixed' || type == 'unknown') return true;

  return preferredTypes.contains(type);
}

/// The outside lists the bar can draw from, by the id each one's home row has,
/// in the order the picker shows them: the IMDb charts, the TMDB charts when
/// the server has a TMDB key, then the user's custom rows.
Map<String, HomeSectionConfig> mediaBarExternalLists(
  List<HomeSectionConfig> sections, {
  required bool tmdbAvailable,
}) {
  // Built the way Home builds these rows, so both read the same cached list.
  HomeSectionConfig chart(HomeSectionType type, String source, String path) =>
      HomeSectionConfig.pluginDynamic(
        serverId: MediaBarSlideItem.externalServerId,
        pluginSection: type.serializedName,
        pluginDisplayText: type.serializedName,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode({'source': source, 'type': path}),
      );
  return {
    for (final type in imdbChartSections)
      type.serializedName: chart(type, 'imdb', type.serializedName),
    if (tmdbAvailable)
      for (final entry in tmdbChartPaths.entries)
        entry.key.serializedName: chart(entry.key, 'tmdb_chart', entry.value),
    for (final section in sections)
      if (section.isPluginDynamic &&
          section.pluginSource == HomeSectionPluginSource.custom &&
          (section.pluginSection ?? '').isNotEmpty)
        section.pluginSection!: section,
  };
}
