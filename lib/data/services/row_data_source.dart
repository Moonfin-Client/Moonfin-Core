import 'dart:async';
import 'dart:convert';

import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';
import 'package:dio/dio.dart';
import 'package:collection/collection.dart';

import '../../preference/home_section_config.dart';
import '../../preference/user_preferences.dart';
import '../../preference/preference_constants.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../models/aggregated_item.dart';
import '../models/calendar_entry.dart';
import '../models/home_row.dart';
import '../utils/bounded_concurrency.dart';
import '../utils/latest_media_row_normalizer.dart';
import '../../util/network_errors.dart';
import '../../util/parental_filter.dart';
import '../../util/server_section_title.dart';
import '../utils/aggregated_item_sort.dart';
import '../utils/blocked_ratings.dart';
import '../utils/genre_browse_utils.dart';
import '../utils/next_up_cutoff.dart';
import '../utils/next_up_enrichment.dart';
import '../utils/playlist_utils.dart';
import '../utils/studio_row_page.dart';
import 'package:flutter/foundation.dart';
import '../repositories/seerr_repository.dart';
import '../repositories/user_views_repository.dart';
import 'library_scope_service.dart';
import '../../preference/seerr_preferences.dart';
import '../viewmodels/live_tv_guide_view_model.dart';
import 'custom_external_lists_service.dart';
import 'plugin_sync_service.dart';

/// What a home row's See All card opens: the library a Latest row comes from,
/// or a pinned collection. Null for any other row, merged ones included.
({String id, bool isCollection})? homeRowSeeAllTarget(HomeRow row) {
  if (row.id.startsWith('latest_')) {
    return (id: row.id.substring('latest_'.length), isCollection: false);
  }
  final parsed = RowDataSource._parseStableId(row.id);
  if (parsed?.source != HomeSectionPluginSource.collections) return null;
  final collectionId = parsed!.additionalData.trim();
  return collectionId.isEmpty ? null : (id: collectionId, isCollection: true);
}

/// A page of a Recently Added or Recently Released row: what the server sent,
/// and what's left once watched items and collapsed episodes drop out.
typedef _RecentPage = ({
  Map<String, dynamic> response,
  List<AggregatedItem> raw,
  List<AggregatedItem> items,
  int fetchLimit,
});

/// Whether the server may still hold more than a recent row's page brought back.
typedef _MoreOnServer = ({
  int? reported,
  bool serverMayHaveMore,
  bool mayHaveMore,
});

/// Whether [item] is under way. A series has no position of its own, so any
/// episode watched counts.
bool isTitleStarted(AggregatedItem item) =>
    (item.playbackPositionTicks ?? 0) > 0 ||
    (item.type == 'Series' &&
        CalendarSeriesProgress.fromItem(item.rawData).started);

class RowDataSource {
  final MediaServerClient _client;

  static const _defaultLimit = 15;
  static const _maxItems = 100;
  static const _defaultSortBy = 'SortName';
  static const _defaultSortOrder = 'Ascending';
  static const _studioPageSize = 200;
  static const _genreArtworkConcurrency = 6;

  static const _fields =
      'DateCreated,DateLastMediaAdded,Type,UserData,Overview,Genres,'
      'CommunityRating,CriticRating,'
      'OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,Status,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag,PrimaryImageTag,PrimaryImageAspectRatio,'
      'Path';
  static const _fallbackFields =
      'DateCreated,Type,UserData,OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag';
  static const _minimalFields =
      'Type,UserData,RunTimeTicks,ProductionYear,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,SeriesId';

  /// An album or track card names its artist under the title. An artist card
  /// has the name as its title, so those rows read neither of these.
  static const _musicFields = '$_fields,Artists,AlbumArtist';
  static const _musicFallbackFields = '$_fallbackFields,Artists,AlbumArtist';

  /// Changes whenever a row's field list changes, so the home cache retires
  /// rows written in the old shape rather than hydrating from them. Reading
  /// the lists themselves beats a number someone has to remember to bump.
  static final String fieldShapeToken = _computeFieldShapeToken();

  static String _computeFieldShapeToken() {
    final shape = [
      _fields,
      _fallbackFields,
      _minimalFields,
      _musicFields,
      _musicFallbackFields,
    ].join('|');
    // FNV-1a, since Dart's String.hashCode makes no promise of being the same
    // on another platform or VM, and a token that drifted would throw the
    // cache away on every launch.
    var hash = 0x811c9dc5;
    for (final unit in shape.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
    }
    return hash.toRadixString(16);
  }

  /// Picks the field list off what the query asks for, so a music row added
  /// later can't quietly lose its artist line.
  static bool _wantsMusicFields({
    List<String>? includeItemTypes,
    String? mediaTypes,
  }) =>
      mediaTypes == 'Audio' ||
      (includeItemTypes?.any((t) => t == 'Audio' || t == 'MusicAlbum') ??
          false);

  // Cache for local recommendations to make them practically instantaneous
  static const int _recommendationCacheMaxEntries = 64;
  static final Map<String, List<Map<String, dynamic>>> _recommendationCache = {};
  static final Map<String, List<AggregatedItem>> _scoredRecommendationsCache = {};

  static const int _fillerCandidateCeiling = 30;

  static void clearRecommendationCache() {
    _recommendationCache.clear();
    _scoredRecommendationsCache.clear();
  }

  static void _cacheRecommendations(String key, List<Map<String, dynamic>> items) {
    _recommendationCache.remove(key);
    _recommendationCache[key] = items;
    while (_recommendationCache.length > _recommendationCacheMaxEntries) {
      _recommendationCache.remove(_recommendationCache.keys.first);
    }
  }

  // Cap image tags to one per type (server returns all by default)
  static const _imageTypes = 'Primary,Backdrop,Thumb,Banner,Logo';
  static const _imageTypeLimit = 1;

  // ParentIds that returned 401/403 (no library access) this session. They are
  // skipped on later requests so a restricted user does not repeatedly hit the
  // server with 401s, which can trip reverse-proxy Fail2Ban jails (#635).
  final Set<String> _accessDeniedParentIds = <String>{};

  RowDataSource(this._client);

  ImageApi get imageApi => _client.imageApi;
  AppLocalizations get _l10n => currentAppLocalizations();

  bool _isAccessDenied(String? parentId) =>
      parentId != null && _accessDeniedParentIds.contains(parentId);

  void _recordIfAccessDenied(int statusCode, String? parentId) {
    if ((statusCode == 401 || statusCode == 403) && parentId != null) {
      _accessDeniedParentIds.add(parentId);
    }
  }

  /// A rejected request is worth one more try without the optional fields,
  /// since a server that has no name for one of them turns the whole call down
  /// rather than ignoring it.
  static bool _shouldRetryWithoutFields(DioException e) =>
      e.response?.statusCode == 400 || worthLighterRetry(e);

  Future<bool> hasLiveTvChannels() async {
    final response = await _client.liveTvApi.getChannels(
      limit: 1,
      enableTotalRecordCount: true,
    );
    final total = response['TotalRecordCount'] as int? ?? 0;
    return total > 0;
  }

  /// Ordered the same way as the guide, so a channel sits where the user
  /// expects to find it.
  Future<HomeRow> loadFavoritesChannels(String serverId) async {
    final response = await _client.liveTvApi.getChannels(
      fields: 'ImageTags,UserData',
      addCurrentProgram: false,
    );
    final pairs = <(GuideChannel, AggregatedItem)>[];
    for (final item in _parseItems(response, serverId)) {
      if (!item.isFavorite) continue;
      pairs.add((GuideChannel.fromRawItem(item.rawData), item));
    }
    if (GetIt.instance.isRegistered<UserPreferences>()) {
      final prefs = GetIt.instance<UserPreferences>();
      final sortBy = prefs.get(UserPreferences.liveTvChannelSortBy);
      final channelCompare = LiveTvGuideViewModel.comparatorFor(sortBy);
      pairs.sort((a, b) => channelCompare(a.$1, b.$1));
    }
    final items = [for (final pair in pairs) pair.$2];
    return HomeRow(
      id: 'liveTvFavorites',
      title: _l10n.favoriteChannels,
      items: items,
      rowType: HomeRowType.liveTvFavorites,
      totalCount: items.length,
    );
  }

  Future<HomeRow> loadOnNow(String serverId) async {
    final response = await _client.liveTvApi.getRecommendedPrograms(
      limit: _defaultLimit,
      isAiring: true,
    );
    return _buildRow(
      id: 'liveTvOnNow',
      title: _l10n.onNow,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.liveTvOnNow,
    );
  }

  Future<HomeRow> loadResume(String serverId, {int? startIndex}) async {
    final response = await _getResumeItemsWithFallback(
      mediaTypes: 'Video',
      startIndex: startIndex,
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resume',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> loadResumeAudio(String serverId) async {
    final response = await _getResumeItemsWithFallback(
      mediaTypes: 'Audio',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resumeAudio',
      title: _l10n.continueListening,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resumeAudio,
    );
  }

  Future<HomeRow> loadNextUp(String serverId, {int? startIndex}) async {
    final request = _getNextUpWithFallback(
      startIndex: startIndex,
      limit: _defaultLimit,
      enableResumable: false,
    );
    final recentlyPlayed = fetchSeriesLastPlayed(_client);
    final response = await request;
    final row = _buildRow(
      id: 'nextUp',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
      recentlyPlayed,
    );
    return row.copyWith(items: enrichedItems);
  }

  Future<HomeRow> loadResumeRelaxed(String serverId) async {
    final response = await getResumeItemsRelaxed(
      mediaTypes: 'Video',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resume',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> loadNextUpRelaxed(String serverId) async {
    final request = getNextUpRelaxed(limit: _defaultLimit);
    final recentlyPlayed = fetchSeriesLastPlayed(_client);
    final response = await request;
    final row = _buildRow(
      id: 'nextUp',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
      recentlyPlayed,
    );
    return row.copyWith(items: enrichedItems);
  }

  bool? get _hideWatchedInRecentRowsOrNull {
    if (!GetIt.instance.isRegistered<UserPreferences>()) return null;
    final prefs = GetIt.instance<UserPreferences>();
    return prefs.containsPreference(UserPreferences.hideWatchedInRecentRows)
        ? prefs.get(UserPreferences.hideWatchedInRecentRows)
        : null;
  }

  bool get _hideWatchedInRecentRows => _hideWatchedInRecentRowsOrNull ?? false;

  /// Loads a page of a Recently Added or Recently Released row. When the page
  /// comes up short once watched items and collapsed episodes drop out, it's
  /// asked for again at the full ceiling, and a failed retry keeps the first
  /// answer.
  Future<_RecentPage> _loadRecentPage({
    required String serverId,
    required int fetchLimit,
    required int wanted,
    required Future<Map<String, dynamic>> Function(int limit) fetch,
    required List<AggregatedItem> Function(List<AggregatedItem> raw, int limit)
    normalize,
  }) async {
    final response = await fetch(fetchLimit);
    final raw = _parseItems(response, serverId);
    final items = normalize(raw, wanted);
    if (items.length < wanted &&
        items.length < _maxItems &&
        raw.length >= fetchLimit &&
        fetchLimit < _fullRowFetchLimit) {
      try {
        final retryResponse = await fetch(_fullRowFetchLimit);
        final retryRaw = _parseItems(retryResponse, serverId);
        return (
          response: retryResponse,
          raw: retryRaw,
          items: await withSeriesDetails(
            normalize(retryRaw, wanted > _maxItems ? _maxItems : wanted),
            (_) => _client.itemsApi,
          ),
          fetchLimit: _fullRowFetchLimit,
        );
      } catch (_) {}
    }
    return (
      response: response,
      raw: raw,
      items: await withSeriesDetails(items, (_) => _client.itemsApi),
      fetchLimit: fetchLimit,
    );
  }

  /// The server may hold more while it filled the page it was asked for, until
  /// that page reaches the ceiling.
  _MoreOnServer _moreOnServer(_RecentPage page) {
    final reported = page.response['TotalRecordCount'] as int?;
    final serverMayHaveMore =
        page.raw.length >= page.fetchLimit &&
        page.fetchLimit < _fullRowFetchLimit;
    return (
      reported: reported,
      serverMayHaveMore: serverMayHaveMore,
      mayHaveMore:
          serverMayHaveMore ||
          (page.fetchLimit < _fullRowFetchLimit &&
              reported != null &&
              reported > page.raw.length),
    );
  }

  /// The total a recent row shows for [shown] items. While it has more, that's
  /// the server's total when it fits and isn't just the size of a full page.
  int _recentRowTotal(
    _RecentPage page,
    _MoreOnServer more,
    int shown,
    bool hasMore,
  ) {
    if (!hasMore) return shown;
    final reported = more.reported;
    return reported != null &&
            reported <= _maxItems &&
            (!more.serverMayHaveMore || reported > page.raw.length)
        ? reported
        : _maxItems;
  }

  int _firstRecentPageTotal(_RecentPage page) {
    final more = _moreOnServer(page);
    final shown = page.items.length;
    final reported = more.reported;
    final hasMore =
        (shown >= _defaultLimit || (shown > 0 && more.mayHaveMore)) &&
        shown < _maxItems &&
        (reported == null || reported > shown || more.mayHaveMore);
    return _recentRowTotal(page, more, shown, hasMore);
  }

  /// The items and total of a recent row after Load More. A page that brought
  /// nothing new keeps the cards already shown.
  (List<AggregatedItem>, int) _nextRecentPage(
    HomeRow row,
    _RecentPage page,
    int wanted,
  ) {
    final more = _moreOnServer(page);
    var items = page.items;
    if ((more.mayHaveMore || page.raw.length >= page.fetchLimit) &&
        items.length <= row.items.length) {
      items = row.items;
    }
    final reported = more.reported;
    final hasMore =
        ((items.length > row.items.length &&
                    (items.length >= wanted || more.serverMayHaveMore)) ||
                more.mayHaveMore) &&
        items.length < _maxItems &&
        (reported == null ||
            reported > items.length ||
            more.serverMayHaveMore);
    return (items, _recentRowTotal(page, more, items.length, hasMore));
  }

  Future<HomeRow> loadLatestMedia(
    String parentId,
    String libraryName,
    String serverId, [
    String? collectionType,
  ]) async {
    final hideWatched = _hideWatchedInRecentRows;
    final page = await _loadRecentPage(
      serverId: serverId,
      fetchLimit: latestMediaFetchLimitForCollection(
        collectionType,
        defaultLimit: _defaultLimit,
        maxLimit: _maxItems,
        hideWatched: hideWatched,
      ),
      wanted: _defaultLimit,
      fetch: (limit) =>
          _getLatestItemsWithFallback(parentId: parentId, limit: limit),
      normalize: (raw, limit) => normalizeLatestMediaItems(
        raw,
        collectionType: collectionType,
        limit: limit,
        hideWatched: hideWatched,
      ),
    );
    return HomeRow(
      id: 'latest_$parentId',
      title: _l10n.latestLibraryName(libraryName),
      items: page.items,
      rowType: HomeRowType.latestMedia,
      totalCount: _firstRecentPageTotal(page),
      isAudio: collectionType == 'music',
    );
  }

  LibraryScopeService? _ownLibraryScope;

  /// The app's library scope, or one for this client in a background isolate,
  /// which never registers it.
  LibraryScopeService get _libraryScope =>
      GetIt.instance.isRegistered<LibraryScopeService>()
          ? GetIt.instance<LibraryScopeService>()
          : _ownLibraryScope ??= LibraryScopeService(
              _client,
              UserViewsRepository(_client),
            );

  /// Latest items of [includeItemTypes] for launcher rows and widgets.
  Future<List<AggregatedItem>> loadLatestByType(
    String serverId,
    List<String> includeItemTypes, {
    int limit = _defaultLimit,
    bool respectLibraryVisibility = false,
  }) async {
    final isTv =
        includeItemTypes.contains('Series') ||
        includeItemTypes.contains('Episode');
    final hideWatched = _hideWatchedInRecentRows;
    final fetchLimit = latestMediaFetchLimitForCollection(
      isTv ? 'tvshows' : null,
      defaultLimit: limit,
      maxLimit: _maxItems,
      hideWatched: hideWatched,
    );
    Future<Map<String, dynamic>> fetch(String? parentId) =>
        _client.itemsApi.getLatestItems(
          parentId: parentId,
          includeItemTypes: includeItemTypes,
          limit: fetchLimit,
          fields: _fields,
          enableImageTypes: _imageTypes,
          imageTypeLimit: _imageTypeLimit,
        );
    final parentIds = respectLibraryVisibility
        ? await _libraryScope.latestLibraryIds(includeItemTypes)
        : null;
    final responses = parentIds == null
        ? [await fetch(null)]
        : await mapBounded(parentIds, 3, fetch);
    final items = mergeNewestFirst([
      for (final response in responses)
        if (response != null) _parseItems(response, serverId),
    ], latestAddedDate);
    if (isTv) {
      return normalizeLatestMediaItems(
        items,
        collectionType: 'tvshows',
        limit: limit,
        hideWatched: hideWatched,
      );
    }
    if (hideWatched) {
      return normalizeLatestMediaItems(
        items,
        limit: limit,
        hideWatched: true,
      );
    }
    return parentIds == null ? items : items.take(limit).toList();
  }

  /// Recently released items of [includeItemTypes] across every library, the
  /// "upcoming" companion to [loadLatestByType].
  Future<List<AggregatedItem>> loadRecentlyReleasedByType(
    String serverId,
    List<String> includeItemTypes, {
    int limit = _defaultLimit,
  }) async {
    final isTv =
        includeItemTypes.contains('Series') ||
        includeItemTypes.contains('Episode');
    final hideWatched = _hideWatchedInRecentRows;
    final fetchLimit = latestMediaFetchLimitForCollection(
      isTv ? 'tvshows' : null,
      defaultLimit: limit,
      maxLimit: _maxItems,
      hideWatched: hideWatched,
    );
    final serverHideWatched = _hideWatchedInRecentRowsOrNull;
    final response = await _client.itemsApi.getRecentlyReleasedItems(
      includeItemTypes: includeItemTypes,
      limit: fetchLimit,
      fields: _fields,
      enableImageTypes: _imageTypes,
      imageTypeLimit: _imageTypeLimit,
      // No parent to scope to, so without recursion the server only offers
      // the library folders themselves.
      recursive: true,
      hideWatched: serverHideWatched,
    );
    final items = _parseItems(response, serverId);
    if (isTv) {
      return normalizeLatestMediaItems(
        items,
        collectionType: 'tvshows',
        limit: limit,
        hideWatched: hideWatched,
      );
    }
    if (hideWatched) {
      return normalizeLatestMediaItems(
        items,
        limit: limit,
        hideWatched: true,
      );
    }
    return items;
  }

  Future<HomeRow> loadRecentlyReleased(
    String parentId,
    String libraryName,
    String serverId, [
    String? collectionType,
  ]) async {
    final hideWatched = _hideWatchedInRecentRows;
    final includeItemTypes = recentlyReleasedItemTypesFor(
      collectionType,
      seriesType: () => GetIt.instance<UserPreferences>().get(
        UserPreferences.recentlyReleasedSeriesType,
      ),
    );
    final serverHideWatched = _hideWatchedInRecentRowsOrNull;
    final page = await _loadRecentPage(
      serverId: serverId,
      fetchLimit: latestMediaFetchLimitForCollection(
        collectionType,
        defaultLimit: _defaultLimit,
        maxLimit: _maxItems,
        hideWatched: hideWatched,
      ),
      wanted: _defaultLimit,
      fetch: (limit) => _getRecentlyReleasedItemsWithFallback(
        parentId: parentId,
        limit: limit,
        includeItemTypes: includeItemTypes,
        recursive: includeItemTypes != null,
        hideWatched: serverHideWatched,
      ),
      normalize: (raw, limit) => normalizeLatestMediaItems(
        raw,
        collectionType: collectionType,
        limit: limit,
        hideWatched: hideWatched,
      ),
    );
    return HomeRow(
      id: 'recently_released_$parentId',
      title: _l10n.recentlyReleasedLibraryName(libraryName),
      items: page.items,
      rowType: HomeRowType.recentlyReleased,
      totalCount: _firstRecentPageTotal(page),
      isAudio: collectionType == 'music',
    );
  }

  Future<HomeRow> loadPlaylists(
    String serverId, {
    String? mediaType,
    String? sortBy,
    String? sortOrder,
  }) async {
    final response = await _getItemsWithFallback(
      includeItemTypes: const ['Playlist'],
      sortBy: sortBy ?? 'SortName',
      sortOrder: sortOrder ?? 'Ascending',
      recursive: true,
      limit: _defaultLimit,
      fields: '$_fields,ChildCount,RecursiveItemCount',
    );
    var row = _buildRow(
      id: 'playlists',
      title: _l10n.playlists,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.playlists,
    );
    final playlistsOnly = row.items
        .where((item) => item.type == 'Playlist')
        .toList();
    row = row.copyWith(
      items: await filterBrowsablePlaylists(
        _client,
        playlistsOnly,
        mediaType: mediaType,
      ),
      isAudio: mediaType == 'Audio',
    );
    return row;
  }

  Future<HomeRow> loadFavorites(
    String serverId, {
    required String rowId,
    List<String>? includeItemTypes,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _loadSortedItemsRow(
      serverId: serverId,
      id: rowId,
      title: _l10n.favorites,
      rowType: HomeRowType.favorites,
      includeItemTypes: includeItemTypes,
      isFavorite: true,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> loadCollections(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _loadSortedItemsRow(
      serverId: serverId,
      id: 'collections',
      title: _l10n.collections,
      rowType: HomeRowType.collections,
      includeItemTypes: const ['BoxSet'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> loadAudioArtists(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _loadSortedItemsRow(
      serverId: serverId,
      id: 'audioArtists',
      title: _l10n.artists,
      rowType: HomeRowType.audioArtists,
      includeItemTypes: const ['MusicArtist'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> loadAudioAlbums(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _loadSortedItemsRow(
      serverId: serverId,
      id: 'audioAlbums',
      title: _l10n.albums,
      rowType: HomeRowType.audioAlbums,
      includeItemTypes: const ['MusicAlbum'],
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> loadAudioPlaylists(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await loadPlaylists(
      serverId,
      mediaType: 'Audio',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(
      id: 'audioPlaylists',
      title: _l10n.audioPlaylists,
      rowType: HomeRowType.audioPlaylists,
      isAudio: true,
    );
  }

  Future<HomeRow> loadGenres(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    List<String>? includeItemTypes,
    String? parentId,
  }) async {
    final browseItemTypes = normalizeBrowsableGenreItemTypes(includeItemTypes);
    if (_isAccessDenied(parentId)) {
      return _buildRow(
        id: 'genres',
        title: _l10n.genres,
        response: const <String, dynamic>{'Items': <dynamic>[]},
        serverId: serverId,
        rowType: HomeRowType.genres,
      );
    }
    Map<String, dynamic> response;
    try {
      response = await _client.itemsApi.getGenres(
        parentId: parentId,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
        fields: 'ItemCounts,PrimaryImageAspectRatio',
        includeItemTypes: browseItemTypes,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      _recordIfAccessDenied(statusCode, parentId);
      if (!_shouldRetryWithoutFields(e)) rethrow;
      response = await _client.itemsApi.getGenres(
        parentId: parentId,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
        includeItemTypes: browseItemTypes,
      );
    }

    final enrichedResponse = await _enrichGenreResponseForBrowse(
      response,
      includeItemTypes: browseItemTypes,
    );

    final row = _buildRow(
      id: 'genres',
      title: _l10n.genres,
      response: enrichedResponse,
      serverId: serverId,
      rowType: HomeRowType.genres,
    );
    return row.copyWith(
      totalCount: _totalAfter(response, _defaultLimit, row.items),
    );
  }

  Future<HomeRow> loadStudios(
    String serverId, {
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    String selectedIds = '',
    String? title,
    String? parentId,
  }) async {
    final rowTitle = title ?? _l10n.studios;
    if (_isAccessDenied(parentId)) {
      return _buildRow(
        id: 'studios',
        title: rowTitle,
        response: const <String, dynamic>{'Items': <dynamic>[]},
        serverId: serverId,
        rowType: HomeRowType.studios,
      );
    }
    final selectedSet = selectedIds
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();
    if (selectedSet.isEmpty) {
      (sortBy, sortOrder) = unpickedStudioSort(sortBy, sortOrder);
    }

    // Pages are read by name, since Jellyfin's /Studios ignores any sort and
    // the row is sorted here.
    Future<Map<String, dynamic>> fetchPage(int startIndex, int limit) async {
      try {
        return await _client.itemsApi.getStudios(
          parentId: parentId,
          userId: _client.userId,
          sortBy: _defaultSortBy,
          sortOrder: _defaultSortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: limit,
          fields: 'ItemCounts,PrimaryImageAspectRatio,DateCreated,SortName',
        );
      } on DioException catch (e) {
        final statusCode = e.response?.statusCode ?? 0;
        _recordIfAccessDenied(statusCode, parentId);
        if (!_shouldRetryWithoutFields(e)) rethrow;
        return _client.itemsApi.getStudios(
          parentId: parentId,
          userId: _client.userId,
          sortBy: _defaultSortBy,
          sortOrder: _defaultSortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: limit,
        );
      }
    }

    final List<Map<String, dynamic>> items;
    if (selectedSet.isEmpty) {
      final page = await fetchStudioRowPage(
        fetchPage,
        sortBy: sortBy,
        sortOrder: sortOrder,
        limit: _defaultLimit,
        pageSize: _studioPageSize,
      );
      items = (page['Items'] as List? ?? []).cast<Map<String, dynamic>>();
    } else {
      items = await _collectStudios(selectedSet, fetchPage);
    }

    final row = _buildRow(
      id: 'studios',
      title: rowTitle,
      response: {'Items': items},
      serverId: serverId,
      rowType: HomeRowType.studios,
    );
    final sorted = sortAggregatedItems(
      row.items,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    final shown = selectedSet.isEmpty
        ? sorted.take(_defaultLimit).toList()
        : sorted;
    return row.copyWith(items: shown, totalCount: shown.length);
  }

  /// Walks the studio list a page at a time until every id in [wanted] has
  /// turned up.
  ///
  /// The endpoint has no way to ask for particular studios and a library can
  /// report well over a thousand of them, so reading the lot to keep a handful
  /// is a heavy call to make on every home load. Stopping once the selection is
  /// accounted for usually means one page.
  Future<List<Map<String, dynamic>>> _collectStudios(
    Set<String> wanted,
    Future<Map<String, dynamic>> Function(int startIndex, int limit) fetchPage,
  ) async {
    final outstanding = wanted.toSet();
    final found = <Map<String, dynamic>>[];
    var startIndex = 0;

    while (outstanding.isNotEmpty) {
      final response = await fetchPage(startIndex, _studioPageSize);
      final page = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();
      if (page.isEmpty) break;
      for (final studio in page) {
        if (outstanding.remove(studio['Id']?.toString() ?? '')) {
          found.add(studio);
        }
      }
      if (page.length < _studioPageSize) break;
      startIndex += _studioPageSize;
    }

    return found;
  }

  Future<Map<String, dynamic>> _enrichGenreResponseForBrowse(
    Map<String, dynamic> response, {
    required List<String> includeItemTypes,
  }) async {
    final rawItems = response['Items'] as List? ?? const [];
    final genres = rawItems
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .where(
          (genre) => mayHaveBrowsableItems(
            genre,
            normalizedItemTypes: includeItemTypes,
          ),
        )
        .toList(growable: false);

    final resolved = await mapBounded(
      genres,
      _genreArtworkConcurrency,
      (genre) => _enrichSingleGenreForBrowse(
        genre,
        includeItemTypes: includeItemTypes,
      ),
    );

    return {
      ...response,
      'Items': resolved.whereType<Map<String, dynamic>>().toList(),
    };
  }

  Future<Map<String, dynamic>?> _enrichSingleGenreForBrowse(
    Map<String, dynamic> genreData, {
    required List<String> includeItemTypes,
  }) async {
    final genreId = genreData['Id']?.toString();
    if (genreId == null || genreId.isEmpty) {
      return null;
    }

    try {
      final response = await _getItemsWithFallback(
        genreIds: [genreId],
        includeItemTypes: includeItemTypes,
        excludeItemTypes: const ['Episode'],
        sortBy: 'Random',
        sortOrder: 'Ascending',
        recursive: true,
        limit: 10,
      );

      final items = (response['Items'] as List?) ?? const [];
      final maps = List<Map<String, dynamic>>.from(
        items.whereType<Map>().map((item) => item.cast<String, dynamic>()),
      );
      if (maps.isEmpty) {
        return null;
      }

      maps.shuffle();
      final representative = maps[0];
      final backdropRepresentative = maps.length > 1 ? maps[1] : null;

      final rawTotalCount = response['TotalRecordCount'];
      final totalCount = rawTotalCount is num
          ? rawTotalCount.toInt()
          : browsableGenreCount(
              genreData,
              normalizedItemTypes: includeItemTypes,
            );
      if (totalCount <= 0) {
        return null;
      }

      return mergeGenreWithRepresentativeItem(
        genreData: genreData,
        representativeItem: representative,
        itemCount: totalCount,
        backdropRepresentativeItem: backdropRepresentative,
      );
    } catch (_) {
      return null;
    }
  }

  Future<HomeRow> loadCollectionRow(
    String serverId, {
    required String collectionId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    bool usePlaylistOrder = false,
    bool showEpisodes = false,
    int startIndex = 0,
    int limit = _defaultLimit,
  }) async {
    // A stored order is the only thing the flat fetch below is for, so it is
    // asked for first. Servers without the plugin have none, and rebuilding
    // series cards out of episodes for a row that never needed them read is
    // what leaves episodes in it.
    final customOrder = usePlaylistOrder
        ? await _customCollectionOrder(collectionId)
        : null;
    if (customOrder != null) {
      // The order stores episode ids rather than series ids, so a non-recursive
      // fetch returns a series whose id is never in the order and it sinks to
      // the end. Fetching recursively gives the flat movie and episode list the
      // order was built against, which is then collapsed back to series cards
      // unless the caller wants episodes.
      final response = await _getItemsWithFallback(
        parentId: collectionId,
        recursive: true,
        startIndex: 0,
        limit: _fullRowFetchLimit,
      );
      final flatItems = _parseItems(response, serverId);

      final orderMap = {
        for (var i = 0; i < customOrder.length; i++) customOrder[i]: i,
      };
      flatItems.sort((a, b) {
        final ai = orderMap[a.id];
        final bi = orderMap[b.id];
        if (ai == null && bi == null) return 0;
        if (ai == null) return 1;
        if (bi == null) return -1;
        return ai.compareTo(bi);
      });

      final displayItems = showEpisodes
          ? _capItems(flatItems)
          : _collapseEpisodesToSeries(flatItems, serverId);

      return HomeRow(
        id: rowId,
        title: title,
        items: displayItems,
        rowType: HomeRowType.collections,
        // The row holds everything it will ever hold, so paging stays off it.
        totalCount: displayItems.length,
      );
    }

    // Expansion multiplies every series into its episodes, so the top level is
    // fetched narrower to keep the result within reach of low memory devices.
    final fetchLimit = showEpisodes ? _expandSourceFetchLimit : limit;
    final response = await _getItemsWithFallback(
      parentId: collectionId,
      // Playlist Order with nothing stored still means the collection's own
      // order, so the server is left to it rather than told to sort by name.
      sortBy: usePlaylistOrder ? null : sortBy,
      sortOrder: sortOrder,
      recursive: false,
      startIndex: startIndex,
      limit: fetchLimit,
    );
    var row = _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.collections,
    );

    if (!showEpisodes) return row;
    final expanded = await _expandSeriesItems(row.items, serverId);
    return row.copyWith(items: expanded, totalCount: expanded.length);
  }

  /// The stored order for a collection, or null when there is none to apply.
  /// An empty answer counts as none, since sorting against it would leave every
  /// item unplaced.
  Future<List<String>?> _customCollectionOrder(String collectionId) async {
    try {
      final order = await GetIt.instance<PluginSyncService>()
          .fetchCustomCollectionOrder(
            _client,
            collectionId,
            requireAvailable: false,
          );
      return (order == null || order.isEmpty) ? null : order;
    } catch (_) {
      return null;
    }
  }

  Future<HomeRow> loadPlaylistRow(
    String serverId, {
    required String playlistId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    bool usePlaylistOrder = false,
    bool showEpisodes = false,
  }) async {
    // Collapsing dedupes across the whole playlist, so the list is pulled up
    // front either way. Paging can't help here, since the lazy load path keeps
    // only items of type Playlist, which a playlist's own contents never are.
    final response = usePlaylistOrder
        ? await _client.itemsApi.getPlaylistItems(
            playlistId,
            limit: _fullRowFetchLimit,
          )
        : await _getItemsWithFallback(
            parentId: playlistId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: false,
            // A playlist holds individual titles, not the collections they belong to.
            collapseBoxSetItems: false,
            limit: _fullRowFetchLimit,
          );
    final row = _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.playlists,
    );
    final items = showEpisodes
        ? _capItems(row.items)
        : _collapseEpisodesToSeries(row.items, serverId);
    return row.copyWith(items: items, totalCount: items.length);
  }

  Future<HomeRow> loadGenreRow(
    String serverId, {
    required String genreId,
    required String title,
    required String rowId,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    List<String>? includeItemTypes,
    int startIndex = 0,
    int limit = _defaultLimit,
  }) async {
    final response = await _getItemsWithFallback(
      genreIds: [genreId],
      sortBy: sortBy,
      sortOrder: sortOrder,
      recursive: true,
      startIndex: startIndex,
      limit: limit,
      includeItemTypes: includeItemTypes,
      excludeItemTypes: const ['Episode'],
    );
    return _buildRow(
      id: rowId,
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.genres,
    );
  }

  Future<HomeRow> _loadSortedItemsRow({
    required String serverId,
    required String id,
    required String title,
    required HomeRowType rowType,
    List<String>? includeItemTypes,
    bool? isFavorite,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    int limit = _defaultLimit,
  }) async {
    final responses = await _searchVisibleLibraries(
      includeItemTypes ?? const [],
      (parentId) => _getItemsWithFallback(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: limit,
        isFavorite: isFavorite,
      ),
    );

    final items = [
      for (final response in responses) ..._parseItems(response, serverId),
    ];
    // Each library ordered only its own share, so the merged list needs the
    // sort redone before it can be cut back to one row's worth.
    if (responses.length > 1) {
      final merge = _mergeComparatorFor(sortBy, sortOrder);
      if (merge != null) items.sort(merge);
    }

    var totalCount = 0;
    for (final response in responses) {
      totalCount += response['TotalRecordCount'] as int? ?? 0;
    }

    return HomeRow(
      id: id,
      title: title,
      items: items.take(limit).toList(growable: false),
      rowType: rowType,
      totalCount: totalCount == 0 ? items.length : totalCount,
    );
  }

  Future<HomeRow> loadLibraryTiles(
    String serverId, [
    HomeRowType rowType = HomeRowType.libraryTiles,
  ]) async {
    var response = GetIt.instance.isRegistered<UserViewsRepository>()
        ? await GetIt.instance<UserViewsRepository>().getVisibleViewsResponse()
        : await loadVisibleUserViews(_client);

    // Kids Mode routes Live TV back to home, so leaving its tile here would
    // just be a dead end.
    if (GetIt.instance<UserPreferences>().get(UserPreferences.kidsModeEnabled)) {
      response = {
        ...response,
        'Items': _rawItems(response)
            .where(
              (item) =>
                  item['CollectionType']?.toString().toLowerCase() != 'livetv',
            )
            .toList(),
      };
    }

    return _buildRow(
      id: rowType == HomeRowType.libraryTilesSmall
          ? 'libraryTilesSmall'
          : 'libraryTiles',
      title: _l10n.myMedia,
      response: response,
      serverId: serverId,
      rowType: rowType,
    );
  }

  Future<HomeRow> loadLibraryResume(String parentId, String serverId) async {
    final response = await _getResumeItemsWithFallback(
      parentId: parentId,
      mediaTypes: 'Video',
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'resume_$parentId',
      title: _l10n.continueWatching,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> loadLibraryNextUp(String parentId, String serverId) async {
    final request = _getNextUpWithFallback(
      parentId: parentId,
      limit: _defaultLimit,
    );
    final recentlyPlayed = fetchSeriesLastPlayed(_client);
    final response = await request;
    final row = _buildRow(
      id: 'nextUp_$parentId',
      title: _l10n.nextUp,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.nextUp,
    );
    final enrichedItems = await _enrichNextUpItemsWithSeriesLastPlayed(
      row.items,
      recentlyPlayed,
    );
    return row.copyWith(items: enrichedItems);
  }

  Future<HomeRow> loadLibraryFavorites(
    String parentId,
    String serverId, {
    List<String>? includeItemTypes,
    String sortBy = 'SortName',
    String sortOrder = 'Ascending',
  }) async {
    var response = await _getItemsWithFallback(
      parentId: parentId,
      isFavorite: true,
      sortBy: sortBy,
      sortOrder: sortOrder,
      recursive: true,
      limit: _defaultLimit,
      includeItemTypes: includeItemTypes,
    );
    final favList = response['Items'] as List? ?? const [];
    if (favList.isEmpty &&
        includeItemTypes != null &&
        (includeItemTypes.contains('Book') ||
            includeItemTypes.contains('AudioBook'))) {
      final fallbackResponse = await _getItemsWithFallback(
        parentId: parentId,
        isFavorite: true,
        excludeItemTypes: const ['Folder', 'CollectionFolder', 'UserView'],
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
      );
      final rawItems = (fallbackResponse['Items'] as List? ?? const [])
          .whereType<Map>()
          .where((m) {
            final t = m['Type']?.toString();
            return t != null && includeItemTypes.contains(t);
          })
          .toList();
      if (rawItems.isNotEmpty) {
        response = {
          ...fallbackResponse,
          'Items': rawItems,
          'TotalRecordCount': rawItems.length,
        };
      }
    }
    return _buildRow(
      id: 'favorites_$parentId',
      title: _l10n.favorites,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryCollections(
    String parentId,
    String serverId,
  ) async {
    final response = await _getItemsWithFallback(
      parentId: parentId,
      includeItemTypes: ['BoxSet'],
      sortBy: 'SortName',
      sortOrder: 'Ascending',
      recursive: true,
      limit: _defaultLimit,
    );
    return _buildRow(
      id: 'collections_$parentId',
      title: _l10n.collections,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryLastPlayed(
    String parentId,
    String serverId, {
    List<String>? includeItemTypes,
  }) async {
    var response = await _getItemsWithFallback(
      parentId: parentId,
      sortBy: 'DatePlayed',
      sortOrder: 'Descending',
      filters: ['IsPlayed'],
      recursive: true,
      limit: _defaultLimit,
      includeItemTypes: includeItemTypes,
    );
    final lastList = response['Items'] as List? ?? const [];
    if (lastList.isEmpty &&
        includeItemTypes != null &&
        (includeItemTypes.contains('Book') ||
            includeItemTypes.contains('AudioBook'))) {
      final fallbackResponse = await _getItemsWithFallback(
        parentId: parentId,
        sortBy: 'DatePlayed',
        sortOrder: 'Descending',
        filters: ['IsPlayed'],
        excludeItemTypes: const ['Folder', 'CollectionFolder', 'UserView'],
        recursive: true,
        limit: _defaultLimit,
      );
      final rawItems = (fallbackResponse['Items'] as List? ?? const [])
          .whereType<Map>()
          .where((m) {
            final t = m['Type']?.toString();
            return t != null && includeItemTypes.contains(t);
          })
          .toList();
      if (rawItems.isNotEmpty) {
        response = {
          ...fallbackResponse,
          'Items': rawItems,
          'TotalRecordCount': rawItems.length,
        };
      }
    }
    return _buildRow(
      id: 'lastPlayed_$parentId',
      title: _l10n.lastPlayed,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  Future<HomeRow> loadLibraryItemsByType(
    String parentId,
    String serverId, {
    required String title,
    required List<String> includeItemTypes,
    String sortBy = 'SortName',
    String sortOrder = 'Ascending',
  }) async {
    final isAlbumArtistBrowse =
        includeItemTypes.length == 1 && includeItemTypes.first == 'AlbumArtist';
    var response = isAlbumArtistBrowse
        ? await _client.itemsApi.getAlbumArtists(
            parentId: parentId,
            userId: _client.userId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: _defaultLimit,
            fields: 'PrimaryImageAspectRatio,SortName',
          )
        : await _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: _defaultLimit,
          );

    final itemsList = response['Items'] as List? ?? const [];
    if (itemsList.isEmpty &&
        !isAlbumArtistBrowse &&
        (includeItemTypes.contains('Book') ||
            includeItemTypes.contains('AudioBook'))) {
      final fallbackResponse = await _getItemsWithFallback(
        parentId: parentId,
        excludeItemTypes: const ['Folder', 'CollectionFolder', 'UserView'],
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: _defaultLimit,
      );
      final rawItems = (fallbackResponse['Items'] as List? ?? const [])
          .whereType<Map>()
          .where((m) {
            final t = m['Type']?.toString();
            return t != null && includeItemTypes.contains(t);
          })
          .toList();
      if (rawItems.isNotEmpty) {
        response = {
          ...fallbackResponse,
          'Items': rawItems,
          'TotalRecordCount': rawItems.length,
        };
      }
    }

    return _buildRow(
      id: '${includeItemTypes.first.toLowerCase()}_$parentId',
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.latestMedia,
    );
  }

  /// Continue row for book/audiobook libraries. The Resume endpoint omits
  /// Book items on some servers, so an empty result retries with the
  /// IsResumable items filter.
  Future<HomeRow> loadBookResume(
    String parentId,
    String serverId, {
    required List<String> includeItemTypes,
    required String title,
  }) async {
    Map<String, dynamic> response;
    try {
      response = await _getResumeItemsWithFallback(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        limit: _defaultLimit,
      );
    } catch (_) {
      response = const <String, dynamic>{'Items': <dynamic>[]};
    }
    var row = _buildRow(
      id: 'bookResume_$parentId',
      title: title,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.resume,
    );
    if (row.items.isEmpty) {
      try {
        final fallback = await _getItemsWithFallback(
          parentId: parentId,
          includeItemTypes: includeItemTypes,
          filters: ['IsResumable'],
          sortBy: 'DatePlayed',
          sortOrder: 'Descending',
          recursive: true,
          limit: _defaultLimit,
        );
        row = _buildRow(
          id: 'bookResume_$parentId',
          title: title,
          response: fallback,
          serverId: serverId,
          rowType: HomeRowType.resume,
        );
      } catch (_) {}
    }
    if (row.items.isEmpty) {
      try {
        final fallback2 = await _getItemsWithFallback(
          parentId: parentId,
          excludeItemTypes: const ['Folder', 'CollectionFolder', 'UserView'],
          filters: ['IsResumable'],
          sortBy: 'DatePlayed',
          sortOrder: 'Descending',
          recursive: true,
          limit: _defaultLimit,
        );
        final rawItems = (fallback2['Items'] as List? ?? const [])
            .whereType<Map>()
            .where((m) {
              final t = m['Type']?.toString();
              return t != null && includeItemTypes.contains(t);
            })
            .toList();
        if (rawItems.isNotEmpty) {
          row = _buildRow(
            id: 'bookResume_$parentId',
            title: title,
            response: {
              ...fallback2,
              'Items': rawItems,
              'TotalRecordCount': rawItems.length,
            },
            serverId: serverId,
            rowType: HomeRowType.resume,
          );
        }
      } catch (_) {}
    }
    return row;
  }

  /// Book/audiobook authors. Jellyfin indexes book authors as artists, so
  /// /Artists scoped to the library returns them; servers that don't index
  /// them return an empty row and the caller hides it.
  Future<HomeRow> loadBookAuthors(String parentId, String serverId) async {
    Map<String, dynamic> response;
    try {
      response = await _client.itemsApi.getArtists(
        parentId: parentId,
        userId: _client.userId,
        sortBy: _defaultSortBy,
        sortOrder: _defaultSortOrder,
        recursive: true,
        limit: _defaultLimit,
        fields: 'PrimaryImageAspectRatio,SortName',
      );
    } catch (_) {
      response = const <String, dynamic>{'Items': <dynamic>[]};
    }
    return _buildRow(
      id: 'bookAuthors_$parentId',
      title: _l10n.authors,
      response: response,
      serverId: serverId,
      rowType: HomeRowType.audioArtists,
    );
  }

  /// The section Core and Moonbase write for a picked collection, playlist or
  /// genre row.
  static const _pickedSections = {
    HomeSectionPluginSource.collections: 'collection',
    HomeSectionPluginSource.playlists: 'playlist',
    HomeSectionPluginSource.genres: 'genre',
  };

  /// A plugin row's source and the id it was saved with. A picked row's id is
  /// everything after its section, since Silo's ids have colons of their own.
  /// Any other row's is its last part.
  static ({HomeSectionPluginSource source, String additionalData})?
  _parseStableId(String id) {
    if (!id.startsWith('pluginDynamic:')) return null;
    final body = id.substring('pluginDynamic:'.length);
    final sourceEnd = body.indexOf(':');
    if (sourceEnd < 0) return null;
    final source = HomeSectionPluginSource.fromSerialized(
      body.substring(0, sourceEnd),
    );
    final section = _pickedSections[source];
    final marker = section == null ? -1 : body.indexOf(':$section:', sourceEnd);
    return (
      source: source,
      additionalData: marker < 0
          ? body.substring(body.lastIndexOf(':') + 1)
          : body.substring(marker + section!.length + 2),
    );
  }

  Future<(List<AggregatedItem>, int)> loadMore({
    required HomeRow row,
    required String serverId,
    int? offset,
  }) async {
    if (!row.hasMore || row.items.length >= _maxItems) {
      return (row.items, row.items.length);
    }

    final prefs = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;
    Map<String, dynamic> response;
    final currentOffset = offset ?? row.items.length;

    switch (row.rowType) {
      case HomeRowType.playlists:
        final parsed = _parseStableId(row.id);
        if (parsed != null &&
            parsed.source == HomeSectionPluginSource.playlists) {
          final playlistId = parsed.additionalData;
          final sortPref = prefs?.get(UserPreferences.playlistsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          if (usePlaylistOrder) {
            response = await _client.itemsApi.getPlaylistItems(
              playlistId,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          } else {
            final sortOrder =
                prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
                _defaultSortOrder;
            response = await _getItemsWithFallback(
              parentId: playlistId,
              sortBy: sortPref.apiValue,
              sortOrder: sortOrder,
              recursive: false,
              collapseBoxSetItems: false,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          }
        } else {
          final pageCount = (currentOffset / _defaultLimit).ceil();
          final startIndex = pageCount * _defaultLimit;
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'Playlist',
          );
          response = await _getItemsWithFallback(
            includeItemTypes: const ['Playlist'],
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: startIndex,
            limit: _defaultLimit,
            fields: '$_fields,ChildCount,RecursiveItemCount',
          );
        }
      case HomeRowType.favorites:
        final sortBy =
            prefs?.get(UserPreferences.favoritesRowSortBy).apiValue ??
            _defaultSortBy;
        final sortOrder =
            prefs?.get(UserPreferences.favoritesRowSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: FavoriteTypeFilter.fromRowId(row.id).itemTypes,
          sortBy: sortBy,
          sortOrder: sortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
          isFavorite: true,
        );
      case HomeRowType.collections:
        final sortPref = prefs?.get(UserPreferences.collectionsRowSortBy) ??
            LibrarySortBy.playlistOrder;
        final parsed = _parseStableId(row.id);
        final isPinnedCollection =
            parsed != null &&
            parsed.source == HomeSectionPluginSource.collections;
        final parentId = isPinnedCollection
            ? parsed.additionalData
            : (row.id == 'collections' ? null : row.id);
        final includeItemTypes = row.id == 'collections'
            ? const ['BoxSet']
            : null;
        // Playlist Order for a specific pinned collection: fetch without a
        // server sort so the Items API returns items in native linked-children
        // order. The custom plugin order is only applied at the initial load
        // (loadCollectionRow); lazy-load pages simply append in server order.
        final effectiveSortBy = (sortPref.usesDedicatedEndpoint && parentId != null)
            ? null
            : sortPref.apiValue;
        final sortOrder =
            prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          parentId: parentId,
          includeItemTypes: includeItemTypes,
          sortBy: effectiveSortBy,
          sortOrder: sortOrder,
          // A pinned collection pages through its own children, the way its
          // first page was read. Walking it would hand back the episodes inside
          // each series instead.
          recursive: !isPinnedCollection,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioArtists:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['MusicArtist'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioAlbums:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['MusicAlbum'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.audioPlaylists:
        final sortBy =
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
            _defaultSortBy;
        final audioSortOrder =
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
            _defaultSortOrder;
        final pageCount = (currentOffset / _defaultLimit).ceil();
        final startIndex = pageCount * _defaultLimit;
        response = await _getItemsWithFallback(
          includeItemTypes: const ['Playlist'],
          sortBy: sortBy,
          sortOrder: audioSortOrder,
          recursive: true,
          startIndex: startIndex,
          limit: _defaultLimit,
          fields: '$_fields,ChildCount,RecursiveItemCount',
        );
      case HomeRowType.genres:
        final sortBy =
            prefs?.get(UserPreferences.genresRowSortBy).apiValue ??
            _defaultSortBy;
        final genresSortOrder =
            prefs?.get(UserPreferences.genresRowSortOrder).apiValue ??
            _defaultSortOrder;
        final includeItemTypes = prefs
            ?.get(UserPreferences.genresRowItemFilter)
            .includeItemTypes;
        final parsed = _parseStableId(row.id);
        if (row.id == 'genres') {
          final browseItemTypes = normalizeBrowsableGenreItemTypes(
            includeItemTypes,
          );
          final pageCount = (currentOffset / _defaultLimit).ceil();
          final startIndex = pageCount * _defaultLimit;
          try {
            response = await _client.itemsApi.getGenres(
              sortBy: sortBy,
              sortOrder: genresSortOrder,
              recursive: true,
              startIndex: startIndex,
              limit: _defaultLimit,
              fields: 'ItemCounts',
              includeItemTypes: browseItemTypes,
            );
          } on DioException catch (e) {
            if (!worthLighterRetry(e)) rethrow;
            response = await _client.itemsApi.getGenres(
              sortBy: sortBy,
              sortOrder: genresSortOrder,
              recursive: true,
              startIndex: startIndex,
              limit: _defaultLimit,
              includeItemTypes: browseItemTypes,
            );
          }
          final enrichedResponse = await _enrichGenreResponseForBrowse(
            response,
            includeItemTypes: browseItemTypes,
          );
          final items = _withPage(row, _parseItems(enrichedResponse, serverId));
          return (
            items,
            _totalAfter(response, startIndex + _defaultLimit, items),
          );
        } else {
          final genreId =
              (parsed != null &&
                  parsed.source == HomeSectionPluginSource.genres)
              ? parsed.additionalData
              : row.id;
          // Paging a list the server shuffles again each time misses titles,
          // so a shuffled row gets the rest of them in one request.
          final shuffled = sortBy == LibrarySortBy.random.apiValue;
          response = await _getItemsWithFallback(
            genreIds: [genreId],
            sortBy: sortBy,
            sortOrder: genresSortOrder,
            recursive: true,
            startIndex: shuffled ? 0 : currentOffset,
            limit: shuffled ? _maxItems : _defaultLimit,
            includeItemTypes: includeItemTypes,
            excludeItemTypes: const ['Episode'],
          );
          if (shuffled) {
            final items = _withPage(
              row,
              _parseItems(response, serverId),
            ).take(_maxItems).toList();
            return (items, items.length);
          }
        }
      case HomeRowType.studios:
        // The row holds exactly the studios the viewer picked, so it arrives
        // complete and there is no next page to ask the server for.
        return (row.items, row.totalCount);
      case HomeRowType.latestMedia:
        // Stitched from several libraries at load time, so the id names a media
        // kind rather than a parent the server would recognise.
        if (isMergedTypeRowId(row.id)) {
          return (row.items, row.totalCount);
        }
        if (row.id.startsWith('latest_')) {
          final parentId = row.id.substring('latest_'.length);
          final wanted = currentOffset + _defaultLimit;
          final hideWatched = _hideWatchedInRecentRows;
          final page = await _loadRecentPage(
            serverId: serverId,
            fetchLimit: latestMediaFetchLimitForCollection(
              null,
              defaultLimit: wanted,
              maxLimit: _maxItems,
              hideWatched: hideWatched,
            ),
            wanted: wanted,
            fetch: (limit) =>
                _getLatestItemsWithFallback(parentId: parentId, limit: limit),
            normalize: (raw, limit) => normalizeLatestMediaItems(
              raw,
              limit: limit,
              hideWatched: hideWatched,
            ),
          );
          return _nextRecentPage(row, page, wanted);
        } else if (row.id.startsWith('favorites_')) {
          final parentId = row.id.substring('favorites_'.length);
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'Favorites',
          );
          response = await _getItemsWithFallback(
            parentId: parentId,
            isFavorite: true,
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('collections_')) {
          final parentId = row.id.substring('collections_'.length);
          response = await _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: const ['BoxSet'],
            sortBy: 'SortName',
            sortOrder: 'Ascending',
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('lastPlayed_')) {
          final parentId = row.id.substring('lastPlayed_'.length);
          response = await _getItemsWithFallback(
            parentId: parentId,
            sortBy: 'DatePlayed',
            sortOrder: 'Descending',
            filters: const ['IsPlayed'],
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
          );
        } else if (row.id.startsWith('albumartist_')) {
          final parentId = row.id.substring('albumartist_'.length);
          final sortOpt = prefs?.get(UserPreferences.audioSortOption) ?? 'name';
          final (querySortBy, querySortOrder) = _resolveAudioSort(
            sortOpt,
            'AlbumArtist',
          );
          response = await _client.itemsApi.getAlbumArtists(
            parentId: parentId,
            userId: _client.userId,
            sortBy: querySortBy,
            sortOrder: querySortOrder,
            recursive: true,
            startIndex: currentOffset,
            limit: _defaultLimit,
            fields: 'PrimaryImageAspectRatio,SortName',
          );
        } else {
          if (row.id.startsWith('sinceYouWatched')) {
            final cached = _scoredRecommendationsCache[row.id];
            if (cached != null) {
              final nextItems = cached.take(currentOffset + _defaultLimit).toList();
              return (nextItems, cached.length);
            }
            return (row.items, row.totalCount);
          }
          final underscoreIndex = row.id.indexOf('_');
          if (underscoreIndex >= 0) {
            final type = row.id.substring(0, underscoreIndex);
            final parentId = row.id.substring(underscoreIndex + 1);
            var itemType = type.isEmpty
                ? ''
                : '${type[0].toUpperCase()}${type.substring(1)}';
            if (itemType == 'Musicartist') itemType = 'MusicArtist';
            if (itemType == 'Musicalbum') itemType = 'MusicAlbum';

            final sortOpt =
                prefs?.get(UserPreferences.audioSortOption) ?? 'name';
            final (querySortBy, querySortOrder) = _resolveAudioSort(
              sortOpt,
              itemType,
            );

            response = await _getItemsWithFallback(
              parentId: parentId,
              includeItemTypes: [itemType],
              sortBy: querySortBy,
              sortOrder: querySortOrder,
              recursive: true,
              startIndex: currentOffset,
              limit: _defaultLimit,
            );
          } else {
            return (row.items, row.totalCount);
          }
        }
      case HomeRowType.resume:
        response = await _getResumeItemsWithFallback(
          mediaTypes: 'Video',
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.resumeAudio:
        response = await _getResumeItemsWithFallback(
          mediaTypes: 'Audio',
          startIndex: currentOffset,
          limit: _defaultLimit,
        );
      case HomeRowType.nextUp:
        response = await _getNextUpWithFallback(
          startIndex: currentOffset,
          limit: _defaultLimit,
          enableResumable: false,
        );
      case HomeRowType.recentlyReleased:
        // A library's row grows the way its Latest row does: asked again for
        // a longer list, since the query has no start index.
        if (!row.id.startsWith('recently_released_')) {
          return (row.items, row.totalCount);
        }
        final parentId = row.id.substring('recently_released_'.length);
        final collectionType = await _collectionTypeOf(parentId);
        final includeItemTypes = recentlyReleasedItemTypesFor(
          collectionType,
          seriesType: () =>
              prefs?.get(UserPreferences.recentlyReleasedSeriesType) ??
              UserPreferences.recentlyReleasedSeriesType.defaultValue,
        );
        final wanted = currentOffset + _defaultLimit;
        final hideWatched = _hideWatchedInRecentRows;
        final serverHideWatched = _hideWatchedInRecentRowsOrNull;
        final page = await _loadRecentPage(
          serverId: serverId,
          fetchLimit: latestMediaFetchLimitForCollection(
            collectionType,
            defaultLimit: wanted,
            maxLimit: _maxItems,
            hideWatched: hideWatched,
          ),
          wanted: wanted,
          fetch: (limit) => _getRecentlyReleasedItemsWithFallback(
            parentId: parentId,
            limit: limit,
            includeItemTypes: includeItemTypes,
            recursive: includeItemTypes != null,
            hideWatched: serverHideWatched,
          ),
          normalize: (raw, limit) => normalizeLatestMediaItems(
            raw,
            collectionType: collectionType,
            limit: limit,
            hideWatched: hideWatched,
          ),
        );
        return _nextRecentPage(row, page, wanted);
      case HomeRowType.libraryTiles:
      case HomeRowType.libraryTilesSmall:
      case HomeRowType.liveTv:
      case HomeRowType.liveTvOnNow:
      case HomeRowType.liveTvFavorites:
      case HomeRowType.activeRecordings:
      case HomeRowType.mediaBar:
      case HomeRowType.pluginDynamic:
      case HomeRowType.watchParties:
        return (row.items, row.totalCount);
    }

    final newItems =
        (row.rowType == HomeRowType.playlists ||
            row.rowType == HomeRowType.audioPlaylists)
        ? await filterBrowsablePlaylists(
            _client,
            _parseItems(
              response,
              serverId,
            ).where((item) => item.type == 'Playlist').toList(),
            mediaType: row.rowType == HomeRowType.audioPlaylists || row.isAudio
                ? 'Audio'
                : null,
          )
        : _parseItems(response, serverId);
    final items = _withPage(row, newItems);
    return (items, _totalAfter(response, currentOffset + _defaultLimit, items));
  }

  /// [row]'s items with the new ones of [page] added. The server shuffles a
  /// Random sort again for every page, so a page can repeat earlier items.
  static List<AggregatedItem> _withPage(
    HomeRow row,
    List<AggregatedItem> page,
  ) {
    final seen = {for (final item in row.items) item.id};
    return [...row.items, ...page.where((item) => seen.add(item.id))];
  }

  /// The server's count while it lists more past [end], then what the row
  /// holds, since [items] can leave out some of what the server counts.
  static int _totalAfter(
    Map<String, dynamic> response,
    int end,
    List<AggregatedItem> items,
  ) {
    final total = response['TotalRecordCount'] as int? ?? 0;
    return total > end ? total : items.length;
  }

  /// The collection type of library [libraryId] from the libraries list,
  /// or null when it isn't there or the list can't be read.
  Future<String?> _collectionTypeOf(String libraryId) async {
    try {
      final views = await _client.userViewsApi.getUserViews();
      for (final view in (views['Items'] as List? ?? const [])) {
        if (view is Map && view['Id']?.toString() == libraryId) {
          return view['CollectionType']?.toString();
        }
      }
    } catch (_) {}
    return null;
  }

  Future<Map<String, dynamic>> _getItemsWithFallback({
    String? parentId,
    List<String>? includeItemTypes,
    List<String>? excludeItemTypes,
    List<String>? genreIds,
    List<String>? filters,
    String? sortBy,
    String? sortOrder,
    bool? recursive,
    bool? collapseBoxSetItems,
    int? startIndex,
    int? limit,
    bool? isFavorite,
    String? fields,
  }) async {
    if (_isAccessDenied(parentId)) {
      return const <String, dynamic>{'Items': <dynamic>[], 'TotalRecordCount': 0};
    }
    final isMusic = _wantsMusicFields(includeItemTypes: includeItemTypes);
    try {
      final response = await _client.itemsApi.getItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        genreIds: genreIds,
        filters: filters,
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: recursive,
        collapseBoxSetItems: collapseBoxSetItems,
        startIndex: startIndex,
        limit: limit,
        isFavorite: isFavorite,
        fields: fields ?? (isMusic ? _musicFields : _fields),
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode ?? 0;
      _recordIfAccessDenied(statusCode, parentId);
      if (!worthLighterRetry(e)) rethrow;

      final fallbackSort = (sortBy ?? '').toLowerCase().contains('isfolder')
          ? 'SortName'
          : sortBy;

      final response = await _client.itemsApi.getItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        excludeItemTypes: excludeItemTypes,
        genreIds: genreIds,
        filters: filters,
        sortBy: fallbackSort,
        sortOrder: sortOrder,
        recursive: recursive,
        collapseBoxSetItems: collapseBoxSetItems,
        startIndex: startIndex,
        limit: limit,
        isFavorite: isFavorite,
        fields: fields ?? (isMusic ? _musicFallbackFields : _fallbackFields),
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        enableTotalRecordCount: false,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> _getResumeItemsWithFallback({
    String? parentId,
    List<String>? includeItemTypes,
    String? mediaTypes,
    int? startIndex,
    required int limit,
  }) async {
    final isMusic = _wantsMusicFields(
      includeItemTypes: includeItemTypes,
      mediaTypes: mediaTypes,
    );
    try {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            startIndex: startIndex,
            limit: limit,
            fields: isMusic ? _musicFields : _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 8));
      return response;
    } on TimeoutException {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            startIndex: startIndex,
            limit: limit,
            fields: isMusic ? _musicFallbackFields : _fallbackFields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 6));
      return response;
    } on DioException catch (e) {
      if (!worthLighterRetry(e)) rethrow;
      final response = await _client.itemsApi.getResumeItems(
        parentId: parentId,
        includeItemTypes: includeItemTypes,
        mediaTypes: mediaTypes,
        startIndex: startIndex,
        limit: limit,
        fields: isMusic ? _musicFallbackFields : _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> _getNextUpWithFallback({
    String? parentId,
    int? startIndex,
    required int limit,
    bool? enableResumable,
  }) async {
    try {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            startIndex: startIndex,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 8));
      return response;
    } on TimeoutException {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            startIndex: startIndex,
            limit: limit,
            fields: _fallbackFields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 6));
      return response;
    } on DioException catch (e) {
      if (!worthLighterRetry(e)) rethrow;
      final response = await _client.itemsApi.getNextUp(
        parentId: parentId,
        startIndex: startIndex,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        enableResumable: enableResumable,
        nextUpDateCutoff: nextUpDateCutoff,
      );
      return response;
    }
  }

  Future<Map<String, dynamic>> getResumeItemsRelaxed({
    String? parentId,
    List<String>? includeItemTypes,
    String? mediaTypes,
    required int limit,
  }) async {
    try {
      final response = await _client.itemsApi
          .getResumeItems(
            parentId: parentId,
            includeItemTypes: includeItemTypes,
            mediaTypes: mediaTypes,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          )
          .timeout(const Duration(seconds: 20));
      return response;
    } on TimeoutException {
      try {
        final response = await _client.itemsApi
            .getResumeItems(
              parentId: parentId,
              includeItemTypes: includeItemTypes,
              mediaTypes: mediaTypes,
              limit: limit,
              fields: _minimalFields,
              enableImageTypes: _imageTypes,
              imageTypeLimit: _imageTypeLimit,
            )
            .timeout(const Duration(seconds: 12));
        return response;
      } catch (e) {
        return {'Items': []};
      }
    } catch (e) {
      return {'Items': []};
    }
  }

  Future<Map<String, dynamic>> getNextUpRelaxed({
    String? parentId,
    required int limit,
    bool? enableResumable,
  }) async {
    try {
      final response = await _client.itemsApi
          .getNextUp(
            parentId: parentId,
            limit: limit,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
            enableResumable: enableResumable,
            nextUpDateCutoff: nextUpDateCutoff,
          )
          .timeout(const Duration(seconds: 20));
      return response;
    } on TimeoutException {
      try {
        final response = await _client.itemsApi
            .getNextUp(
              parentId: parentId,
              limit: limit,
              fields: _minimalFields,
              enableImageTypes: _imageTypes,
              imageTypeLimit: _imageTypeLimit,
              enableResumable: enableResumable,
              nextUpDateCutoff: nextUpDateCutoff,
            )
            .timeout(const Duration(seconds: 12));
        return response;
      } catch (e) {
        return {'Items': []};
      }
    } catch (e) {
      return {'Items': []};
    }
  }

  Future<Map<String, dynamic>> _getLatestItemsWithFallback({
    required String parentId,
    required int limit,
  }) async {
    try {
      final response = await _client.itemsApi.getLatestItems(
        parentId: parentId,
        limit: limit,
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    } on DioException catch (e) {
      if (!worthLighterRetry(e)) rethrow;
      final response = await _client.itemsApi.getLatestItems(
        parentId: parentId,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );
      return response;
    }
  }

  HomeRow _buildRow({
    required String id,
    required String title,
    required Map<String, dynamic> response,
    required String serverId,
    required HomeRowType rowType,
  }) {
    final items = _parseItems(response, serverId);
    final totalCount = response['TotalRecordCount'] as int? ?? items.length;
    return HomeRow(
      id: id,
      title: title,
      items: items,
      rowType: rowType,
      totalCount: totalCount,
    );
  }

  Future<Map<String, dynamic>> _getRecentlyReleasedItemsWithFallback({
    required String parentId,
    required int limit,
    List<String>? includeItemTypes,
    bool recursive = false,
    bool? hideWatched,
  }) async {
    try {
      final response = await _client.itemsApi.getRecentlyReleasedItems(
        parentId: parentId,
        limit: limit,
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        includeItemTypes: includeItemTypes,
        recursive: recursive,
        hideWatched: hideWatched,
      );
      return response;
    } on DioException catch (e) {
      if (!worthLighterRetry(e)) rethrow;
      final response = await _client.itemsApi.getRecentlyReleasedItems(
        parentId: parentId,
        limit: limit,
        fields: _fallbackFields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
        includeItemTypes: includeItemTypes,
        recursive: recursive,
        hideWatched: hideWatched,
      );
      return response;
    }
  }

  /// The server's own row a server row shows, to name it in the app's
  /// language, read from the server's list of rows (kept for a while, so the
  /// row's own load already fetched it). Null when the list can't be read or
  /// no longer has the row, and the stored [fallback] title stays.
  Future<ServerHomeSection?> _serverSection(
    ServerHomeSectionsApi api,
    String sectionId,
    String fallback,
  ) async {
    try {
      final sections = await api.getServerHomeSections();
      final section = sections.firstWhereOrNull((s) => s.id == sectionId) ??
          sections.firstWhereOrNull((s) => 'type:${s.kind}' == sectionId);
      // Moonbase's admin defaults name a row by its kind ("type:<kind>"),
      // the first row of that kind as the server reads it, and give it a
      // name of their own. Only a row still under the server's own title
      // takes the translation. Case is ignored, since Moonbase's stock names
      // are the server's titles in sentence case ("Hidden gems").
      if (section != null &&
          (section.id == sectionId ||
              section.title.toLowerCase() == fallback.toLowerCase())) {
        return section;
      }
    } catch (e) {
      debugPrint('[RowDataSource] Server row titles unavailable: $e');
    }
    return null;
  }

  /// Loads items for a dynamic section provided by a third-party plugin or dynamic source.
  /// Dispatches on [pluginSource] so callers can mix HSS rows (server-driven
  /// REST endpoint) and other dynamic source rows (like collections, genres, or playlists).
  Future<HomeRow> loadDynamicSection({
    required String rowId,
    required String section,
    required String title,
    required String serverId,
    String? additionalData,
    HomeSectionPluginSource pluginSource = HomeSectionPluginSource.collections,
    bool forceRefresh = false,
  }) async {
    switch (pluginSource) {
      case HomeSectionPluginSource.collections:
        final collectionId = additionalData?.trim();
        if (collectionId == null || collectionId.isEmpty) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.collections,
          );
        }
        try {
          final prefs = GetIt.instance.isRegistered<UserPreferences>()
              ? GetIt.instance<UserPreferences>()
              : null;
          final sortPref = prefs?.get(UserPreferences.collectionsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final collectionsSortOrder =
              prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
              _defaultSortOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          final showEpisodes =
              prefs?.get(UserPreferences.collectionsRowShowEpisodes) ?? false;
          final row = await loadCollectionRow(
            serverId,
            collectionId: collectionId,
            title: title,
            rowId: rowId,
            sortBy: usePlaylistOrder ? _defaultSortBy : sortPref.apiValue,
            sortOrder: collectionsSortOrder,
            usePlaylistOrder: usePlaylistOrder,
            showEpisodes: showEpisodes,
          );
          return row;
        } catch (_) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.collections,
          );
        }
      case HomeSectionPluginSource.genres:
        final genreId = additionalData?.trim();
        if (genreId == null || genreId.isEmpty) {
          return HomeRow(id: rowId, title: title, rowType: HomeRowType.genres);
        }
        try {
          var sortBy = _defaultSortBy;
          var sortOrder = _defaultSortOrder;
          List<String>? includeItemTypes;
          if (GetIt.instance.isRegistered<UserPreferences>()) {
            final prefs = GetIt.instance<UserPreferences>();
            sortBy = prefs.get(UserPreferences.genresRowSortBy).apiValue;
            sortOrder = prefs.get(UserPreferences.genresRowSortOrder).apiValue;
            includeItemTypes = prefs
                .get(UserPreferences.genresRowItemFilter)
                .includeItemTypes;
          }
          final row = await loadGenreRow(
            serverId,
            genreId: genreId,
            title: title,
            rowId: rowId,
            sortBy: sortBy,
            sortOrder: sortOrder,
            includeItemTypes: includeItemTypes,
          );
          return row;
        } catch (_) {
          return HomeRow(id: rowId, title: title, rowType: HomeRowType.genres);
        }
      case HomeSectionPluginSource.playlists:
        final playlistId = additionalData?.trim();
        if (playlistId == null || playlistId.isEmpty) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.playlists,
          );
        }
        try {
          final prefs = GetIt.instance.isRegistered<UserPreferences>()
              ? GetIt.instance<UserPreferences>()
              : null;
          final sortPref = prefs?.get(UserPreferences.playlistsRowSortBy) ??
              LibrarySortBy.playlistOrder;
          final playlistsSortOrder =
              prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
              _defaultSortOrder;
          final usePlaylistOrder = sortPref.usesDedicatedEndpoint;
          final showEpisodes =
              prefs?.get(UserPreferences.playlistsRowShowEpisodes) ?? false;
          final row = await loadPlaylistRow(
            serverId,
            playlistId: playlistId,
            title: title,
            rowId: rowId,
            sortBy: usePlaylistOrder ? _defaultSortBy : sortPref.apiValue,
            sortOrder: playlistsSortOrder,
            usePlaylistOrder: usePlaylistOrder,
            showEpisodes: showEpisodes,
          );
          return row;
        } catch (_) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.playlists,
          );
        }

      case HomeSectionPluginSource.custom:
        try {
          final customService = GetIt.instance<CustomExternalListsService>();
          final config = HomeSectionConfig.pluginDynamic(
            serverId: serverId,
            pluginSection: section,
            pluginAdditionalData: additionalData,
            pluginDisplayText: title,
            pluginSource: pluginSource,
          );
          List<ImdbExternalListItem> items;
          if (forceRefresh) {
            items = await customService.fetchCustomRow(config, forceRefresh: true);
          } else {
            items = await customService.loadCustomRowFromCache(
              config,
              maxAge: CustomExternalListsService.cacheMaxAge,
            );
            if (items.isEmpty) {
              items = await customService.fetchCustomRow(config);
            }
          }
          Map<String, dynamic> rowConfig = {};
          try {
            rowConfig = jsonDecode(additionalData ?? '{}') as Map<String, dynamic>;
          } catch (_) {}
          final showUserRatings = rowConfig['show_user_ratings'] == true;

          final aggregatedItems = await withLibraryCopies(
            serverId,
            items.map((item) {
              return AggregatedItem(
                id: item.imdbId.isNotEmpty ? item.imdbId : item.tmdbId,
                serverId: 'seerr',
                rawData: {
                  ...item.cardData,
                  'UserRating': item.userRating ?? '',
                  'ShowUserRatings': showUserRatings,
                },
              );
            }).toList(),
          );
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.pluginDynamic,
            items: withoutUnratedOrBlockedItems(aggregatedItems),
          );
        } catch (e) {
          debugPrint('[RowDataSource] Failed to load custom dynamic section: $e');
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.pluginDynamic,
          );
        }

      // A row the server curates itself (Silo's home sections). The server
      // sends the whole row at once.
      case HomeSectionPluginSource.server:
        final api = _client.itemsApi;
        if (api is! ServerHomeSectionsApi) {
          return HomeRow(
            id: rowId,
            title: title,
            rowType: HomeRowType.pluginDynamic,
          );
        }
        final serverApi = api as ServerHomeSectionsApi;
        final response = await serverApi.getServerHomeSectionItems(section);
        final items = _parseItems(response, serverId);
        final serverSection = await _serverSection(serverApi, section, title);
        return HomeRow(
          id: rowId,
          title: serverSection == null
              ? title
              : localizeServerSectionTitle(serverSection, _l10n),
          serverSection: serverSection,
          rowType: HomeRowType.pluginDynamic,
          items: items,
          totalCount: items.length,
        );

      // Seerr sliders load through the Seerr repository on Home, since they
      // come from Seerr rather than from the media server.
      case HomeSectionPluginSource.seerr:
        return HomeRow(
          id: rowId,
          title: title,
          rowType: HomeRowType.pluginDynamic,
        );
    }
  }

  /// What an outside list entry keeps when it turns into its library copy:
  /// the list's own sort and rating fields, which the library item lacks.
  static const _listOnlyFields = ['Popularity', 'UserRating', 'ShowUserRatings'];

  /// Swaps the outside list entries the library has for the library items,
  /// matched by TMDB and IMDb id, so the card shows the server's own artwork
  /// and opens the library page without going through Seerr. Only titles the
  /// user can see are matched. An entry the library lacks, or whose lookup
  /// fails, stays the outside entry it was.
  Future<List<AggregatedItem>> withLibraryCopies(
    String serverId,
    List<AggregatedItem> items,
  ) async {
    final keys = [for (final item in items) _providerKeys(item.rawData)];
    final wanted = {for (final itemKeys in keys) ...itemKeys};
    if (wanted.isEmpty) return items;

    final Map<String, Map<String, dynamic>> library;
    try {
      library = switch (_client.serverType) {
        ServerType.emby => await _matchOnEmby(wanted),
        ServerType.jellyfin || ServerType.plex => await _matchThroughIndex(wanted),
        _ => const {},
      };
    } catch (e) {
      debugPrint('[RowDataSource] Matching an outside list to the library failed: $e');
      return items;
    }
    if (library.isEmpty) return items;

    return [
      for (var i = 0; i < items.length; i++)
        switch (keys[i].map((key) => library[key]).nonNulls.firstOrNull) {
          final local? => AggregatedItem(
              id: local['Id'].toString(),
              serverId: serverId,
              rawData: {
                ...local,
                for (final key in _listOnlyFields)
                  if (items[i].rawData[key] != null) key: items[i].rawData[key],
              },
            ),
          null => items[i],
        },
    ];
  }

  /// How many ids one lookup asks for. A hundred keep the query string near
  /// 3.5 KB, well below the 8 KB many proxies allow.
  static const _libraryCopyBatch = 100;
  static const _libraryCopyFields = '$_fields,ProviderIds';
  static const _libraryIndexPage = 1000;
  static const _libraryIndexTtl = Duration(minutes: 30);

  ({String scope, DateTime at, Future<Map<String, String>> index})? _libraryIndex;

  /// The keys a title is matched on, whatever case its provider names come
  /// in. TMDB numbers movies and shows separately, so its id only names a
  /// title together with the type.
  static List<String> _providerKeys(Map data) {
    var tmdb = '';
    var imdb = '';
    if (data['ProviderIds'] case final Map ids) {
      for (final MapEntry(:key, :value) in ids.entries) {
        switch (key.toString().toLowerCase()) {
          case 'tmdb':
            tmdb = value?.toString() ?? '';
          case 'imdb':
            imdb = value?.toString().toLowerCase() ?? '';
        }
      }
    }
    final type = data['Type'];
    return [
      if (tmdb.isNotEmpty && (type == 'Movie' || type == 'Series')) 'tmdb.$type.$tmdb',
      if (imdb.isNotEmpty) 'imdb.$imdb',
    ];
  }

  /// Emby filters by provider id itself, though it takes a TMDB id without
  /// the type.
  Future<Map<String, Map<String, dynamic>>> _matchOnEmby(Set<String> keys) =>
      _libraryItemsByKey(
        {
          for (final key in keys)
            key.startsWith('tmdb.') ? 'tmdb.${key.split('.').last}' : key,
        }.toList(),
        (batch) => _client.itemsApi.getItems(
          recursive: true,
          includeItemTypes: const ['Movie', 'Series'],
          collapseBoxSetItems: false,
          anyProviderIdEquals: batch.join(','),
          // Bounds the answer from a server that ignores the filter.
          limit: batch.length * 2,
          fields: _libraryCopyFields,
          enableTotalRecordCount: false,
        ),
      );

  /// Jellyfin ignores a provider id filter and Plex has none, so the titles
  /// are found in an index of the library and fetched by id.
  Future<Map<String, Map<String, dynamic>>> _matchThroughIndex(Set<String> keys) async {
    final index = await _libraryIndexFor();
    final ids = {for (final key in keys) ?index[key]};
    return _libraryItemsByKey(
      ids.toList(),
      (batch) => _client.itemsApi.getItems(
        ids: batch,
        fields: _libraryCopyFields,
        enableTotalRecordCount: false,
      ),
    );
  }

  /// The user's movies and series by provider key. Rows loading together
  /// share one read, and a failed read isn't kept, so the next load tries again.
  Future<Map<String, String>> _libraryIndexFor() {
    final scope = '${_client.baseUrl}|${_client.userId}';
    final held = _libraryIndex;
    if (held != null &&
        held.scope == scope &&
        DateTime.now().difference(held.at) < _libraryIndexTtl) {
      return held.index;
    }
    final index = _readLibraryIndex();
    _libraryIndex = (scope: scope, at: DateTime.now(), index: index);
    unawaited(index.then<void>((_) {}, onError: (Object _) {
      if (identical(_libraryIndex?.index, index)) _libraryIndex = null;
    }));
    return index;
  }

  Future<Map<String, String>> _readLibraryIndex() async {
    final index = <String, String>{};
    for (var start = 0;; start += _libraryIndexPage) {
      final response = await _client.itemsApi.getItems(
        recursive: true,
        includeItemTypes: const ['Movie', 'Series'],
        // Keep movies inside collections visible so their provider ids enter the index.
        collapseBoxSetItems: false,
        fields: 'ProviderIds',
        imageTypeLimit: 0,
        startIndex: start,
        limit: _libraryIndexPage,
        enableTotalRecordCount: false,
      );
      final page = response['Items'] as List? ?? const [];
      for (final raw in page) {
        if (raw is! Map || raw['Id'] == null) continue;
        for (final key in _providerKeys(raw)) {
          index.putIfAbsent(key, () => raw['Id'].toString());
        }
      }
      if (page.length < _libraryIndexPage) return index;
    }
  }

  /// Sends [request] for every batch of [values] at once and keys the items
  /// that come back by provider key. A failed batch adds nothing, which leaves
  /// only its own entries outside.
  Future<Map<String, Map<String, dynamic>>> _libraryItemsByKey(
    List<String> values,
    Future<Map<String, dynamic>> Function(List<String> batch) request,
  ) async {
    Future<List> attempt(List<String> batch) async {
      try {
        return (await request(batch))['Items'] as List? ?? const [];
      } catch (e) {
        debugPrint('[RowDataSource] Library copies for an outside list failed: $e');
        return const [];
      }
    }

    final pages = await Future.wait([
      for (var i = 0; i < values.length; i += _libraryCopyBatch)
        attempt(values.skip(i).take(_libraryCopyBatch).toList()),
    ]);
    final found = <String, Map<String, dynamic>>{};
    for (final raw in pages.expand((page) => page)) {
      if (raw is! Map || raw['Id'] == null) continue;
      final item = Map<String, dynamic>.from(raw);
      for (final key in _providerKeys(item)) {
        found.putIfAbsent(key, () => item);
      }
    }
    return found;
  }

  List<AggregatedItem> _parseItems(
    Map<String, dynamic> response,
    String serverId,
  ) {
    final rawItems = response['Items'] as List? ?? [];
    final items = rawItems.map((item) {
      final data = item as Map<String, dynamic>;
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: serverId,
        rawData: data,
      );
    }).toList();
    return withoutBlockedItems(items);
  }

  // Ceilings that keep a row within reach of low memory devices like the
  // Firestick when a collection expands into episodes.
  static const int _maxExpandedItems = 200;
  static const int _maxEpisodesPerSeries = 100;
  // How many items a row pulls when it has to see the whole list at once.
  static const int _fullRowFetchLimit = 500;
  // Narrower, since every series here turns into a run of episodes.
  static const int _expandSourceFetchLimit = 100;
  // How many series are asked for their episodes at once.
  static const int _expandBatchSize = 8;

  static List<AggregatedItem> _capItems(List<AggregatedItem> items) =>
      items.length > _maxExpandedItems
      ? items.sublist(0, _maxExpandedItems)
      : items;

  /// Replaces every series in [items] with its episodes in season and episode
  /// order, leaving anything else alone. A series whose episodes fail to load
  /// stays as its own card.
  ///
  /// The result is capped at [_maxExpandedItems], so a long collection loses
  /// its tail rather than the device losing the row.
  Future<List<AggregatedItem>> _expandSeriesItems(
    List<AggregatedItem> items,
    String serverId,
  ) async {
    // A batch at a time. One by one would put a round trip per series in front
    // of the row appearing, and all at once would open a request per series.
    final result = <AggregatedItem>[];
    for (var i = 0; i < items.length; i += _expandBatchSize) {
      if (result.length >= _maxExpandedItems) break;
      final end = i + _expandBatchSize;
      final batch = items.sublist(i, end < items.length ? end : items.length);
      final lists = await Future.wait(
        batch.map((item) => _episodesForSeries(item, serverId)),
      );
      result.addAll(lists.expand((e) => e));
    }
    return _capItems(result);
  }

  /// The episodes of [item] in season and episode order, or [item] on its own
  /// when it is not a series or its episodes are out of reach.
  Future<List<AggregatedItem>> _episodesForSeries(
    AggregatedItem item,
    String serverId,
  ) async {
    if (item.type != 'Series') return [item];
    try {
      final episodeData = await _client.itemsApi.getEpisodes(item.id);
      final rawEpisodes = (episodeData['Items'] as List?) ?? const [];
      final episodes = rawEpisodes
          .whereType<Map<String, dynamic>>()
          .map((data) => AggregatedItem(
                id: data['Id']?.toString() ?? '',
                serverId: serverId,
                rawData: data,
              ))
          .toList()
        ..sort((a, b) {
          // Season 0 holds the specials, which belong after the rest.
          int seasonKey(int s) => s == 0 ? 0x7FFFFFFF : s;
          final aSeason = seasonKey(a.rawData['ParentIndexNumber'] as int? ?? 0);
          final bSeason = seasonKey(b.rawData['ParentIndexNumber'] as int? ?? 0);
          if (aSeason != bSeason) return aSeason.compareTo(bSeason);
          final aEp = a.rawData['IndexNumber'] as int? ?? 0;
          final bEp = b.rawData['IndexNumber'] as int? ?? 0;
          return aEp.compareTo(bEp);
        });
      if (episodes.isEmpty) return [item];
      // A series whose episodes were all filtered out must not come back as
      // its own card, which is what falling through to [item] would do.
      final visible = withoutBlockedItems(
        episodes,
        fallbackRating: item.officialRating,
      );
      if (visible.isEmpty) return const [];
      return visible.length > _maxEpisodesPerSeries
          ? visible.sublist(0, _maxEpisodesPerSeries)
          : visible;
    } catch (_) {
      return [item];
    }
  }

  /// Replaces the episodes in [items] with one card for each series they came
  /// from, sitting where that series first appeared. Anything else is left
  /// alone, including an episode with no series to fold into.
  List<AggregatedItem> _collapseEpisodesToSeries(
    List<AggregatedItem> items,
    String serverId,
  ) {
    final result = <AggregatedItem>[];
    final seenSeriesIds = <String>{};
    for (final item in items) {
      // Track series that arrive whole too, so a playlist holding both a series
      // and one of its episodes still shows a single card.
      if (item.type == 'Series') {
        if (seenSeriesIds.add(item.id)) result.add(item);
        continue;
      }
      if (item.type != 'Episode') {
        result.add(item);
        continue;
      }
      final seriesId = item.seriesId;
      if (seriesId == null || seriesId.isEmpty) {
        result.add(item);
        continue;
      }
      if (!seenSeriesIds.add(seriesId)) continue;
      // Only the fields an episode carries about its series are safe to lift.
      // Anything describing the episode itself, its watched state above all,
      // would read as the whole series being part watched.
      result.add(AggregatedItem(
        id: seriesId,
        serverId: serverId,
        rawData: {
          'Id': seriesId,
          'Name': item.rawData['SeriesName'] ?? '',
          'Type': 'Series',
          'ImageTags': {
            if (item.seriesPrimaryImageTag != null)
              'Primary': item.seriesPrimaryImageTag,
          },
          'BackdropImageTags':
              item.rawData['ParentBackdropImageTags'] ?? const <dynamic>[],
        },
      ));
    }
    return result;
  }

  Future<List<AggregatedItem>> _enrichNextUpItemsWithSeriesLastPlayed(
    List<AggregatedItem> items,
    Future<Map<String, String>?> recentlyPlayed,
  ) => enrichNextUpItemsWithSeriesLastPlayed(items, _client, recentlyPlayed);

  (String, String) _resolveAudioSort(String? sortOpt, String itemType) {
    if (sortOpt == 'release_year' &&
        (itemType == 'MusicAlbum' || itemType == 'Favorites')) {
      return ('ProductionYear,SortName', 'Descending');
    } else if (sortOpt == 'date_added') {
      return ('DateCreated', 'Descending');
    }
    return ('SortName', 'Ascending');
  }

  int? _extractYear(String? dateString) {
    if (dateString == null || dateString.isEmpty) return null;
    final parsed = DateTime.tryParse(dateString);
    return parsed?.year;
  }

  /// Applies the row's watched and parental-rating rules. Both server paths
  /// get their candidates back unfiltered, so the rule lives here rather than
  /// in each of them.
  List<AggregatedItem> _filterServerRecommendations(
    List<AggregatedItem> candidates,
    AggregatedItem baseItem,
  ) {
    final prefs = GetIt.instance<UserPreferences>();
    final includeWatched = prefs.get(
      UserPreferences.sinceYouWatchedIncludeWatched,
    );
    final applyRatingCap = prefs.effectiveRecommendationsApplyParentalRatingCap;

    return candidates.where((item) {
      if (!includeWatched && item.isPlayed) return false;
      if (applyRatingCap &&
          exceedsRatingCap(item.officialRating, baseItem.officialRating)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<HomeRow> loadSinceYouWatchedRow(String serverId, int rowIndex) async {
    final prefs = GetIt.instance<UserPreferences>();
    final sourceType = prefs.get(UserPreferences.sinceYouWatchedSourceType);
    final sourceItemType = prefs.get(UserPreferences.sinceYouWatchedSourceItem);
    final source = prefs.get(UserPreferences.sinceYouWatchedSource);
    final isLocal = source == SinceYouWatchedSource.local;

    final List<String> queryItemTypes;
    if (sourceItemType == SinceYouWatchedSourceItem.recentlyWatched) {
      if (sourceType == SinceYouWatchedSourceType.movies) {
        queryItemTypes = const ['Movie'];
      } else if (sourceType == SinceYouWatchedSourceType.shows) {
        queryItemTypes = const ['Episode'];
      } else {
        queryItemTypes = const ['Movie', 'Episode'];
      }
    } else {
      if (sourceType == SinceYouWatchedSourceType.movies) {
        queryItemTypes = const ['Movie'];
      } else if (sourceType == SinceYouWatchedSourceType.shows) {
        queryItemTypes = const ['Series'];
      } else {
        queryItemTypes = const ['Movie', 'Series'];
      }
    }

    final List<String> candidateItemTypes = switch (sourceType) {
      SinceYouWatchedSourceType.movies => const ['Movie'],
      SinceYouWatchedSourceType.shows => const ['Series'],
      SinceYouWatchedSourceType.both => const ['Movie', 'Series'],
    };

    // Fetch the list of possible base items (specifying Tags and People fields to avoid subsequent detail calls)
    List<AggregatedItem> baseItems = [];
    if (sourceItemType == SinceYouWatchedSourceItem.recentlyWatched) {
      final rawBaseItems = await _searchVisibleLibraryItems(
        serverId,
        queryItemTypes,
        (parentId) => _getItemsWithFallback(
          parentId: parentId,
          sortBy: 'DatePlayed',
          sortOrder: 'Descending',
          filters: const ['IsPlayed'],
          recursive: true,
          includeItemTypes: queryItemTypes,
          limit: 30, // Query more items to ensure we get enough unique shows
          fields: '$_fields,Tags,People,SeriesId',
        ),
        merge: _byLastPlayed,
      );
      
      // Resolve Episode items to their parent Series (Show) items
      final resolvedBaseItems = <AggregatedItem>[];
      final seenSeriesIds = <String>{};
      final episodeToSeriesMap = <String, String>{}; // Episode ID -> Series ID
      final seriesIdsToFetch = <String>[];
      
      for (final item in rawBaseItems) {
        if (item.type == 'Movie') {
          resolvedBaseItems.add(item);
        } else if (item.type == 'Episode') {
          final sId = item.rawData['SeriesId']?.toString();
          if (sId != null && sId.isNotEmpty) {
            episodeToSeriesMap[item.id] = sId;
            if (!seenSeriesIds.contains(sId)) {
              seenSeriesIds.add(sId);
              seriesIdsToFetch.add(sId);
            }
          }
        } else if (item.type == 'Series') {
          resolvedBaseItems.add(item);
        }
      }
      
      if (seriesIdsToFetch.isNotEmpty) {
        try {
          final seriesRes = await _client.itemsApi.getItems(
            ids: seriesIdsToFetch,
            fields: '$_fields,Tags,People',
          );
          final fetchedSeries = _parseItems(seriesRes, serverId);
          final seriesMap = {for (final s in fetchedSeries) s.id: s};
          
          final finalItems = <AggregatedItem>[];
          final addedSeriesIds = <String>{};
          
          for (final item in rawBaseItems) {
            if (item.type == 'Movie') {
              finalItems.add(item);
            } else if (item.type == 'Episode') {
              final sId = episodeToSeriesMap[item.id];
              if (sId != null) {
                final seriesItem = seriesMap[sId];
                if (seriesItem != null && !addedSeriesIds.contains(sId)) {
                  addedSeriesIds.add(sId);
                  finalItems.add(seriesItem);
                }
              }
            } else if (item.type == 'Series') {
              if (!addedSeriesIds.contains(item.id)) {
                addedSeriesIds.add(item.id);
                finalItems.add(item);
              }
            }
          }
          baseItems = finalItems;
        } catch (_) {
          baseItems = rawBaseItems;
        }
      } else {
        baseItems = resolvedBaseItems;
      }
    } else if (sourceItemType == SinceYouWatchedSourceItem.favorites) {
      baseItems = await _searchVisibleLibraryItems(
        serverId,
        queryItemTypes,
        (parentId) => _getItemsWithFallback(
          parentId: parentId,
          isFavorite: true,
          filters: const ['IsPlayed'],
          recursive: true,
          includeItemTypes: queryItemTypes,
          limit: 30,
          fields: '$_fields,Tags,People',
        ),
      );
    } else {
      // Random
      baseItems = await _searchVisibleLibraryItems(
        serverId,
        queryItemTypes,
        (parentId) => _getItemsWithFallback(
          parentId: parentId,
          sortBy: 'Random',
          filters: const ['IsPlayed'],
          recursive: true,
          includeItemTypes: queryItemTypes,
          limit: 30,
          fields: '$_fields,Tags,People',
        ),
      );
    }

    final sourceIdx = rowIndex - 1;
    if (sourceIdx >= baseItems.length) {
      return HomeRow(
        id: 'sinceYouWatched$rowIndex',
        title: 'Since you watched',
        rowType: HomeRowType.latestMedia,
        items: const [],
      );
    }

    final baseItem = baseItems[sourceIdx];
    final baseItemName = baseItem.name;

    List<AggregatedItem> recommendedItems = const [];
    if (source == SinceYouWatchedSource.server) {
      try {
        final data = await _client.itemsApi.getSimilarItems(
          baseItem.id,
          limit: 100,
          bypass: 'moonfin',
        );
        recommendedItems = _filterServerRecommendations(
          _parseItems(data, serverId),
          baseItem,
        );
      } catch (e) {
        debugPrint('[RowDataSource] Server recommendation failed: $e');
        recommendedItems = const [];
      }
    } else {
      bool usedServerRecs = false;
      if (isLocal && GetIt.instance.isRegistered<PluginSyncService>()) {
        final pluginSync = GetIt.instance<PluginSyncService>();
        if (pluginSync.recommendationsSupported) {
          try {
            final data = await pluginSync.fetchSimilarItems(
              _client,
              baseItem.id,
              limit: 100,
            );
            if (data != null) {
              final filtered = _filterServerRecommendations(
                _parseItems(data, serverId),
                baseItem,
              );

              if (filtered.isNotEmpty) {
                recommendedItems = filtered;
                usedServerRecs = true;
              }
            }
          } catch (e) {
            debugPrint('[RowDataSource] Moonbase server recommendation failed, falling back to local: $e');
          }
        }
      }

      if (!usedServerRecs) {
        recommendedItems = await getRecommendations(
          serverId: serverId,
          baseItem: baseItem,
          isLocal: isLocal,
          candidateItemTypes: candidateItemTypes,
          limit: 100,
        );
      }
    }

    final rowId = 'sinceYouWatched$rowIndex';
    _scoredRecommendationsCache[rowId] = recommendedItems;

    return HomeRow(
      id: rowId,
      title: 'Since you watched "$baseItemName"',
      rowType: HomeRowType.latestMedia,
      items: recommendedItems.take(15).toList(),
      totalCount: recommendedItems.length,
    );
  }

  /// Titles of one library to follow [base], from the source picked for
  /// recommendations.
  Future<List<AggregatedItem>> loadLibraryRecommendations(
    String parentId,
    String serverId, {
    required bool isSeries,
    required AggregatedItem base,
  }) async {
    final source = GetIt.instance<UserPreferences>()
        .effectiveRecommendationSystemSource;
    final hybrid = source == RecommendationSystemSource.hybrid;

    var items = const <AggregatedItem>[];
    try {
      if (hybrid || source == RecommendationSystemSource.server) {
        // The plugin would answer with Moonfin's own picks otherwise.
        final data = await _client.itemsApi.getSimilarItems(
          base.id,
          limit: 50,
          bypass: 'moonfin',
        );
        items = _parseItems(data, serverId);
      } else if (source == RecommendationSystemSource.online) {
        final online = await getRecommendations(
          serverId: serverId,
          baseItem: base,
          isLocal: false,
          limit: 40,
        );
        // These carry a TMDB id as their own, which is what they match on.
        items = [
          for (final item in online)
            AggregatedItem(
              id: item.id,
              serverId: item.serverId,
              rawData: {
                ...item.rawData,
                'ProviderIds': {'Tmdb': item.id},
              },
            ),
        ];
      }
      if (items.isNotEmpty) {
        items = [
          for (final item in _filterServerRecommendations(
            await _heldIn(parentId, serverId, items, isSeries: isSeries),
            base,
          ))
            if (!isTitleStarted(item)) item,
        ];
      }
    } catch (e) {
      debugPrint('[RowDataSource] Library recommendations failed: $e');
      items = const [];
    }

    // Hybrid is the server's picks and then Moonfin's. Any other source falls
    // back on those when it has too few to be worth a row, such as an online
    // one with nothing set up.
    if (hybrid || items.length < _minRecommendations) {
      final local = await getRecommendations(
        serverId: serverId,
        baseItem: base,
        isLocal: true,
        parentId: parentId,
        limit: 20,
      );
      final known = {for (final item in items) item.id};
      items = [
        ...items,
        for (final item in local)
          if (!isTitleStarted(item) && !known.contains(item.id)) item,
      ];
    }
    return items.take(20).toList();
  }

  static const _minRecommendations = 5;

  /// What was watched last in a library, newest first and each title once, with
  /// the genres and people that say what they have in common.
  Future<List<AggregatedItem>> loadLibraryHistory(
    String parentId,
    String serverId, {
    required bool isSeries,
  }) async {
    const fields = '$_fields,Tags,People,Studios,ProviderIds';
    final response = await _getItemsWithFallback(
      parentId: parentId,
      includeItemTypes: [isSeries ? 'Episode' : 'Movie'],
      filters: const ['IsPlayed'],
      sortBy: 'DatePlayed',
      sortOrder: 'Descending',
      recursive: true,
      // Episodes only name their series, and a long binge is a single one.
      limit: isSeries ? 200 : 20,
      fields: isSeries ? '' : fields,
    );
    final watched = _parseItems(response, serverId);
    if (!isSeries) return watched;
    final seriesIds = {for (final episode in watched) ?episode.seriesId};
    final series = await Future.wait(
      seriesIds.take(8).map((id) async {
        try {
          return AggregatedItem(
            id: id,
            serverId: serverId,
            rawData: await _client.itemsApi.getItem(id, fields: fields),
          );
        } catch (_) {
          return null;
        }
      }),
    );
    return withoutBlockedItems([...series.nonNulls]);
  }

  /// The library's own copy of each of [items] it holds, matched by id or by
  /// provider id. Jellyfin leaves the library out of a lookup by id, and
  /// another library may hold the same title, so this one is asked for what it
  /// has from around the same years instead.
  Future<List<AggregatedItem>> _heldIn(
    String parentId,
    String serverId,
    List<AggregatedItem> items, {
    required bool isSeries,
  }) async {
    final years = {
      for (final item in items)
        if (item.productionYear case final year?)
          if (item.serverId == serverId)
            year
          else
            // TMDB and the server can date a title a year apart.
            for (final near in [year - 1, year, year + 1]) near,
    };
    final yearless = items.any((item) => item.productionYear == null);
    final held = <String, String>{};
    for (var start = 0; ; start += _libraryIndexPage) {
      final page = _rawItems(
        await _client.itemsApi.getItems(
          parentId: parentId,
          includeItemTypes: [isSeries ? 'Series' : 'Movie'],
          years: yearless ? null : years.toList(),
          recursive: true,
          collapseBoxSetItems: false,
          fields: 'ProviderIds',
          enableUserData: false,
          enableTotalRecordCount: false,
          startIndex: start,
          limit: _libraryIndexPage,
        ),
      );
      for (final raw in page) {
        final id = raw['Id']?.toString();
        if (id == null) continue;
        held[id] = id;
        for (final key in _providerKeys(raw)) {
          held.putIfAbsent(key, () => id);
        }
      }
      if (page.length < _libraryIndexPage) break;
    }
    // Only the server's own picks are matched by id, since a TMDB id could be
    // the id of something else here.
    final ids = <String>{
      for (final item in items)
        if (item.serverId == serverId)
          ?held[item.id]
        else
          ?_providerKeys(item.rawData).map((key) => held[key]).nonNulls.firstOrNull,
    };
    if (ids.isEmpty) return const [];
    final found = {
      for (final item in _parseItems(
        await _client.itemsApi.getItems(
          ids: ids.toList(),
          fields: '$_fields,RecursiveItemCount',
          enableTotalRecordCount: false,
        ),
        serverId,
      ))
        item.id: item,
    };
    return withoutBlockedItems([for (final id in ids) ?found[id]]);
  }

  Future<List<AggregatedItem>> getRecommendations({
    required String serverId,
    required AggregatedItem baseItem,
    required bool isLocal,
    List<String>? candidateItemTypes,
    int limit = 15,
    bool? includeWatched,
    String? parentId,
  }) async {
    final prefs = GetIt.instance<UserPreferences>();
    final itemDetail = baseItem.rawData;
    final types = candidateItemTypes ?? (baseItem.type == 'Series' ? const ['Series'] : const ['Movie']);
    List<AggregatedItem> recommendedItems = [];

    if (isLocal) {
      final genres = (itemDetail['Genres'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
      final tags = (itemDetail['Tags'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
      final people = (itemDetail['People'] as List?)?.map((e) => e is Map ? Map<String, dynamic>.from(e) : null).whereType<Map<String, dynamic>>().toList() ?? const <Map<String, dynamic>>[];
      final baseStudios = (itemDetail['Studios'] as List?)?.map((e) => e is Map ? e['Name']?.toString() : e?.toString()).whereType<String>().toList() ?? const <String>[];
      final baseYear = itemDetail['ProductionYear'] as int?;
      final baseRating = (itemDetail['CommunityRating'] as num?)?.toDouble();

      final actorNames = people
          .where((p) => p['Type'] == 'Actor')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toSet();
      final directorNames = people
          .where((p) => p['Type'] == 'Director')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toSet();
      final writerNames = people
          .where((p) => p['Type'] == 'Writer')
          .map((p) => p['Name']?.toString())
          .whereType<String>()
          .toSet();

      final actorIds = people
          .where((p) => p['Type'] == 'Actor')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();
      final directorIds = people
          .where((p) => p['Type'] == 'Director')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();
      final writerIds = people
          .where((p) => p['Type'] == 'Writer')
          .map((p) => p['Id']?.toString())
          .whereType<String>()
          .toList();

      // A pool gathered from a narrowed set of libraries is not the pool a
      // server wide sweep gives, so the scope belongs in the key or a toggled
      // library would keep answering from the cache.
      final parentIds = parentId != null
          ? [parentId]
          : await _visibleLibraryIds(types);
      final scope = parentIds?.join(',') ?? '';

      final candidatesMap = <String, Map<String, dynamic>>{};
      final futures = <Future<void>>[];

      // Fetch candidates matching genres in parallel
      if (genres.isNotEmpty) {
        futures.add(() async {
          try {
            final cacheKey = '$serverId:$scope:genres:${types.join(",")}:${genres.join(",")}';
            if (_recommendationCache.containsKey(cacheKey)) {
              final cached = _recommendationCache[cacheKey]!;
              for (final item in cached) {
                final id = item['Id']?.toString() ?? '';
                if (id.isNotEmpty) candidatesMap[id] = item;
              }
              return;
            }
            final responses = await _searchLibraries(
              parentIds,
              (parentId) => _client.itemsApi.getItems(
                parentId: parentId,
                includeItemTypes: types,
                genres: genres,
                recursive: true,
                limit: 40,
                fields: 'Genres,Tags,People,UserData,OfficialRating,ProductionYear,CommunityRating,Studios',
                enableTotalRecordCount: false,
              ),
            );
            final items = [
              for (final response in responses) ..._rawItems(response),
            ];
            _cacheRecommendations(cacheKey, items);
            for (final item in items) {
              final id = item['Id']?.toString() ?? '';
              if (id.isNotEmpty) candidatesMap[id] = item;
            }
          } catch (_) {}
        }());
      }

      // Fetch candidates matching tags in parallel
      if (tags.isNotEmpty) {
        futures.add(() async {
          try {
            final cacheKey = '$serverId:$scope:tags:${types.join(",")}:${tags.join(",")}';
            if (_recommendationCache.containsKey(cacheKey)) {
              final cached = _recommendationCache[cacheKey]!;
              for (final item in cached) {
                final id = item['Id']?.toString() ?? '';
                if (id.isNotEmpty) candidatesMap[id] = item;
              }
              return;
            }
            final responses = await _searchLibraries(
              parentIds,
              (parentId) => _client.itemsApi.getItems(
                parentId: parentId,
                includeItemTypes: types,
                tags: tags,
                recursive: true,
                limit: 40,
                fields: 'Genres,Tags,People,UserData,OfficialRating,ProductionYear,CommunityRating,Studios',
                enableTotalRecordCount: false,
              ),
            );
            final items = [
              for (final response in responses) ..._rawItems(response),
            ];
            _cacheRecommendations(cacheKey, items);
            for (final item in items) {
              final id = item['Id']?.toString() ?? '';
              if (id.isNotEmpty) candidatesMap[id] = item;
            }
          } catch (_) {}
        }());
      }

      // Fetch candidates matching any directors, writers, or actors in parallel using a single combined query
      final allPersonIds = [
        ...directorIds,
        ...writerIds,
        ...actorIds.take(10),
      ];
      if (allPersonIds.isNotEmpty) {
        futures.add(() async {
          try {
            final cacheKey = '$serverId:$scope:people:${types.join(",")}:${allPersonIds.join(",")}';
            if (_recommendationCache.containsKey(cacheKey)) {
              final cached = _recommendationCache[cacheKey]!;
              for (final item in cached) {
                final id = item['Id']?.toString() ?? '';
                if (id.isNotEmpty) candidatesMap[id] = item;
              }
              return;
            }
            final responses = await _searchLibraries(
              parentIds,
              (parentId) => _client.itemsApi.getItems(
                parentId: parentId,
                includeItemTypes: types,
                personIds: allPersonIds,
                recursive: true,
                limit: 40,
                fields: 'Genres,Tags,People,UserData,OfficialRating,ProductionYear,CommunityRating,Studios',
                enableTotalRecordCount: false,
              ),
            );
            final items = [
              for (final response in responses) ..._rawItems(response),
            ];
            _cacheRecommendations(cacheKey, items);
            for (final item in items) {
              final id = item['Id']?.toString() ?? '';
              if (id.isNotEmpty) candidatesMap[id] = item;
            }
          } catch (_) {}
        }());
      }

      await Future.wait(futures);

      final bool effectiveIncludeWatched = includeWatched ?? prefs.get(UserPreferences.sinceYouWatchedIncludeWatched);
      final bool applyRatingCap = prefs.effectiveRecommendationsApplyParentalRatingCap;
      final sourceRating = baseItem.officialRating;
      final parentalFilter = activeParentalFilter;

      final scoredCandidates = <MapEntry<Map<String, dynamic>, double>>[];

      for (final candidate in candidatesMap.values) {
        final id = candidate['Id']?.toString() ?? '';
        if (id.isEmpty || id == baseItem.id) continue;

        // Played check
        final userData = candidate['UserData'] as Map?;
        final isPlayed = userData?['Played'] as bool? ?? false;
        if (!effectiveIncludeWatched && isPlayed) continue;

        if (parentalFilter.isBlockedRaw(candidate)) continue;

        // Parental rating constraint upper bound
        if (applyRatingCap &&
            exceedsRatingCap(
              candidate['OfficialRating'] as String?,
              sourceRating,
            )) {
          continue;
        }

        final score = _scoreCandidate(
          candidate,
          genres: genres,
          tags: tags,
          actorNames: actorNames,
          directorNames: directorNames,
          writerNames: writerNames,
          baseStudios: baseStudios,
          baseYear: baseYear,
          baseRating: baseRating,
          baseName: baseItem.name,
        );
        scoredCandidates.add(MapEntry(candidate, score));
      }

      // Asking for more than the filler can ever add would buy a request on every
      // build that can't change the result.
      if (scoredCandidates.length < limit.clamp(0, _fillerCandidateCeiling)) {
        try {
          final fallbackCacheKey =
              '$serverId:$scope:fallback:${types.join(",")}:${genres.join(",")}';
          final List<Map<String, dynamic>> items;
          if (_recommendationCache.containsKey(fallbackCacheKey)) {
            items = _recommendationCache[fallbackCacheKey]!;
          } else {
            final responses = await _searchLibraries(
              parentIds,
              (parentId) => _client.itemsApi.getItems(
                parentId: parentId,
                includeItemTypes: types,
                genres: genres.isNotEmpty ? genres : null,
                recursive: true,
                limit: 30,
                sortBy: 'ProductionYear,SortName',
                sortOrder: 'Descending',
                fields: 'Genres,Tags,People,UserData,OfficialRating,ProductionYear,CommunityRating,Studios',
                enableTotalRecordCount: false,
              ),
            );
            items = [
              for (final res in responses) ..._rawItems(res),
            ];
            _cacheRecommendations(fallbackCacheKey, items);
          }
          for (final item in items) {
            final id = item['Id']?.toString() ?? '';
            if (id.isNotEmpty && !candidatesMap.containsKey(id) && id != baseItem.id) {
              final userData = item['UserData'] as Map?;
              final isPlayed = userData?['Played'] as bool? ?? false;
              if (!effectiveIncludeWatched && isPlayed) continue;

              if (parentalFilter.isBlockedRaw(item)) continue;

              if (applyRatingCap &&
                  exceedsRatingCap(
                    item['OfficialRating'] as String?,
                    sourceRating,
                  )) {
                continue;
              }

              final score = _scoreCandidate(
                item,
                genres: genres,
                tags: tags,
                actorNames: actorNames,
                directorNames: directorNames,
                writerNames: writerNames,
                baseStudios: baseStudios,
                baseYear: baseYear,
                baseRating: baseRating,
                baseName: baseItem.name,
              );

              candidatesMap[id] = item;
              scoredCandidates.add(MapEntry(item, score));

              if (scoredCandidates.length >= _fillerCandidateCeiling) {
                break;
              }
            }
          }
        } catch (_) {}
      }

      // Sort by score desc, then by premiere date desc
      scoredCandidates.sort((a, b) {
        final scoreCompare = b.value.compareTo(a.value);
        if (scoreCompare != 0) return scoreCompare;
        final dateA = a.key['PremiereDate'] as String? ?? '';
        final dateB = b.key['PremiereDate'] as String? ?? '';
        return dateB.compareTo(dateA);
      });

      recommendedItems = scoredCandidates
          .take(limit)
          .map((e) => AggregatedItem(
                id: e.key['Id']?.toString() ?? '',
                serverId: serverId,
                rawData: e.key,
              ))
          .toList();
    } else {
      // Online
      var tmdbId = baseItem.tmdbId;
      if (tmdbId == null || tmdbId.isEmpty) {
        try {
          // Only the provider ids are read here, and this runs while a row is
          // still building, so it must not pull a whole item behind it.
          final details = await _client.itemsApi.getItem(
            baseItem.id,
            fields: 'ProviderIds',
          );
          final pIds = details['ProviderIds'] as Map?;
          tmdbId = pIds?['Tmdb']?.toString();
          if (tmdbId == null || tmdbId.isEmpty) {
            final imdbId = pIds?['Imdb']?.toString();
            if (imdbId != null && imdbId.isNotEmpty) {
              try {
                final repo = await GetIt.instance.getAsync<SeerrRepository>();
                await repo.ensureInitialized();
                if (repo.isAvailable) {
                  final searchPage = await repo.search(imdbId);
                  if (searchPage.results.isNotEmpty) {
                    tmdbId = searchPage.results.first.id.toString();
                  }
                }
              } catch (_) {}
            }
          }
        } catch (e) {
          debugPrint('[RowDataSource] Failed to resolve TMDB ID for online recommendations: $e');
        }
      }

      if (tmdbId != null && tmdbId.isNotEmpty) {
        final tmdbIdInt = int.tryParse(tmdbId);
        if (tmdbIdInt != null) {
          // Seerr goes first. Its results carry the server's mediaInfo, which
          // is what lets the blocklist apply, including tags the server has
          // blocklisted by keyword. Direct TMDB is the fallback and can't
          // honor any of that.
          try {
            final repo = await GetIt.instance.getAsync<SeerrRepository>();
            await repo.ensureInitialized();
            if (repo.isAvailable) {
              final isTv = baseItem.type == 'Series';
              final page = isTv
                  ? await repo.getTvRecommendations(tmdbIdInt)
                  : await repo.getMovieRecommendations(tmdbIdInt);

              final blockNsfw = GetIt.instance<SeerrPreferences>().blockNsfw;

              final filtered = page.results.where((item) {
                if (item.isBlacklisted) return false;
                if (blockNsfw && item.isNsfw) return false;
                return true;
              }).toList();

              recommendedItems = filtered.map((item) {
                return AggregatedItem(
                  id: item.id.toString(),
                  serverId: 'seerr',
                  rawData: {
                    'Name': item.displayTitle,
                    'Type': item.mediaType == 'tv' ? 'Series' : 'Movie',
                    'Overview': item.overview ?? '',
                    'PosterPath': item.posterPath ?? '',
                    'BackdropPath': item.backdropPath ?? '',
                    'ProductionYear': _extractYear(item.releaseDate ?? item.firstAirDate),
                    'SeerrMediaType': item.mediaType,
                    'SeerrStatus': item.mediaInfo?.status,
                  },
                );
              }).take(limit).toList();
            }
          } catch (_) {}

          final apiKey = prefs.get(UserPreferences.tmdbApiKey);
          if (recommendedItems.isEmpty && apiKey.isNotEmpty) {
            try {
              final dio = Dio(BaseOptions(
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
              ));
              final isTv = baseItem.type == 'Series';
              final path = isTv
                  ? 'tv/$tmdbIdInt/recommendations'
                  : 'movie/$tmdbIdInt/recommendations';
              final url = 'https://api.themoviedb.org/3/$path';
              final response = await dio.get(
                url,
                queryParameters: {
                  'api_key': apiKey,
                  'language': 'en-US',
                  'page': 1,
                },
              );
              if (response.statusCode == 200 && response.data != null) {
                final results = response.data['results'] as List? ?? [];
                recommendedItems = results.map((res) {
                  final idVal = res['id'];
                  final id = idVal?.toString() ?? '';
                  final title = (res['title'] as String?) ?? (res['name'] as String?) ?? 'Unknown';
                  final posterPath = res['poster_path'] as String? ?? '';
                  final backdropPath = res['backdrop_path'] as String? ?? '';
                  
                  final dateStr = (res['release_date'] as String?) ?? (res['first_air_date'] as String?);
                  int? year;
                  if (dateStr != null && dateStr.length >= 4) {
                    year = int.tryParse(dateStr.substring(0, 4));
                  }
                  
                  final mediaTypeRaw = res['media_type'] as String?;
                  final String type;
                  if (mediaTypeRaw != null) {
                    type = mediaTypeRaw == 'tv' ? 'Series' : 'Movie';
                  } else {
                    type = isTv ? 'Series' : 'Movie';
                  }
                  
                  return AggregatedItem(
                    id: id,
                    serverId: 'seerr',
                    rawData: {
                      'Name': title,
                      'Type': type,
                      'Overview': res['overview'] as String? ?? '',
                      'PosterPath': posterPath,
                      'BackdropPath': backdropPath,
                      'ProductionYear': year,
                      'SeerrMediaType': type == 'Series' ? 'tv' : 'movie',
                    },
                  );
                }).take(limit).toList();
              }
            } catch (e) {
              debugPrint('[RowDataSource] Direct TMDB recommendation query failed: $e');
            }
          }
        }
      }
    }

    return recommendedItems;
  }

  /// Runs [search] once for every library that could hold [includeItemTypes],
  /// or once across the whole server when the user has hidden nothing, and
  /// hands back every answer.
  ///
  /// Neither server leaves a hidden library out of a search, since hiding one
  /// is a display choice rather than a permission, so a row that would sweep
  /// everything has to narrow the search itself.
  Future<List<Map<String, dynamic>>> _searchVisibleLibraries(
    List<String> includeItemTypes,
    Future<Map<String, dynamic>> Function(String? parentId) search,
  ) async =>
      _searchLibraries(await _visibleLibraryIds(includeItemTypes), search);

  /// The same fan out against libraries already resolved, so a caller making
  /// several searches at one scope resolves it once.
  Future<List<Map<String, dynamic>>> _searchLibraries(
    List<String>? parentIds,
    Future<Map<String, dynamic>> Function(String? parentId) search,
  ) async {
    if (parentIds == null) return [await search(null)];

    Future<Map<String, dynamic>?> attempt(String parentId) async {
      try {
        return await search(parentId);
      } catch (_) {
        return null;
      }
    }

    final responses = await Future.wait(parentIds.map(attempt));
    return responses.whereType<Map<String, dynamic>>().toList(growable: false);
  }

  /// The same search parsed into items, ordered by [merge] when more than one
  /// library answered and their separate orderings have to become one.
  Future<List<AggregatedItem>> _searchVisibleLibraryItems(
    String serverId,
    List<String> includeItemTypes,
    Future<Map<String, dynamic>> Function(String? parentId) search, {
    Comparator<AggregatedItem>? merge,
  }) async {
    final responses = await _searchVisibleLibraries(includeItemTypes, search);
    final items = [
      for (final response in responses) ..._parseItems(response, serverId),
    ];
    if (merge != null && responses.length > 1) items.sort(merge);
    return items;
  }

  static String _lastPlayedOf(AggregatedItem item) =>
      item.rawData['UserData']?['LastPlayedDate']?.toString() ?? '';

  /// Newest play first, the order a DatePlayed sort gives, so libraries
  /// answering separately still read as one list.
  static int _byLastPlayed(AggregatedItem a, AggregatedItem b) =>
      _lastPlayedOf(b).compareTo(_lastPlayedOf(a));

  /// Redoes the server's sort over items several libraries answered
  /// separately, since each one only ordered its own share.
  ///
  /// Null for a sort we can't reproduce here, which leaves the libraries
  /// concatenated. Random is null on purpose, any order is a valid one.
  static Comparator<AggregatedItem>? _mergeComparatorFor(
    String sortBy,
    String sortOrder,
  ) {
    final descending = sortOrder.toLowerCase() == 'descending';
    String? field(AggregatedItem item, String key) =>
        item.rawData[key]?.toString();
    num? number(AggregatedItem item, String key) {
      final raw = item.rawData[key];
      return raw is num ? raw : num.tryParse(raw?.toString() ?? '');
    }

    final field0 = sortBy.split(',').first;
    Comparator<AggregatedItem>? base;
    switch (field0) {
      case 'SortName':
        base = (a, b) => (field(a, 'SortName') ?? a.name)
            .toLowerCase()
            .compareTo((field(b, 'SortName') ?? b.name).toLowerCase());
      case 'DateCreated':
        base = (a, b) => (field(a, 'DateCreated') ?? '')
            .compareTo(field(b, 'DateCreated') ?? '');
      case 'PremiereDate':
        base = (a, b) => (field(a, 'PremiereDate') ?? '')
            .compareTo(field(b, 'PremiereDate') ?? '');
      case 'CommunityRating':
      case 'CriticRating':
      case 'ProductionYear':
      case 'Runtime':
        final key = field0 == 'Runtime' ? 'RunTimeTicks' : field0;
        base = (a, b) => (number(a, key) ?? 0).compareTo(number(b, key) ?? 0);
      default:
        return null;
    }
    final ascending = base;
    return descending ? (a, b) => ascending(b, a) : ascending;
  }

  static List<Map<String, dynamic>> _rawItems(Map<String, dynamic> response) =>
      ((response['Items'] as List?) ?? const [])
          .whereType<Map>()
          .map((item) => item.cast<String, dynamic>())
          .toList(growable: false);

  /// The libraries to search, or null when one sweep of the server is still
  /// right because nothing is hidden.
  Future<List<String>?> _visibleLibraryIds(List<String> includeItemTypes) async {
    if (!GetIt.instance.isRegistered<LibraryScopeService>()) return null;
    return GetIt.instance<LibraryScopeService>().visibleLibraryIds(
      includeItemTypes,
    );
  }

  Future<HomeRow> loadRewatchRow(String serverId) async {
    final prefs = GetIt.instance<UserPreferences>();
    final includeMovies = prefs.get(UserPreferences.rewatchIncludeMovies);
    final includeShows = prefs.get(UserPreferences.rewatchIncludeShows);
    final includeCollections = prefs.get(UserPreferences.rewatchIncludeCollections);
    final sortBy = prefs.get(UserPreferences.rewatchSortBy);

    final watchedItems = <AggregatedItem>[];
    final seriesLastPlayedDates = <String, String>{};

    // 1. Movies
    if (includeMovies) {
      try {
        watchedItems.addAll(
          await _searchVisibleLibraryItems(
            serverId,
            const ['Movie'],
            (parentId) => _getItemsWithFallback(
              parentId: parentId,
              includeItemTypes: const ['Movie'],
              filters: const ['IsPlayed'],
              sortBy: 'DatePlayed',
              sortOrder: 'Descending',
              recursive: true,
              limit: 50,
              fields: '$_fields,UserData',
            ),
            merge: _byLastPlayed,
          ),
        );
      } catch (_) {}
    }

    // 2. Shows
    if (includeShows) {
      try {
        final episodes = await _searchVisibleLibraryItems(
          serverId,
          const ['Episode'],
          (parentId) => _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: const ['Episode'],
            filters: const ['IsPlayed'],
            sortBy: 'DatePlayed',
            sortOrder: 'Descending',
            recursive: true,
            limit: 100,
            fields: 'SeriesId,UserData',
          ),
          merge: _byLastPlayed,
        );
        final seriesIds = <String>[];
        
        for (final ep in episodes) {
          final sId = ep.rawData['SeriesId']?.toString();
          if (sId != null && sId.isNotEmpty) {
            final lpDate = ep.rawData['UserData']?['LastPlayedDate']?.toString() ?? '';
            if (lpDate.isNotEmpty) {
              final existing = seriesLastPlayedDates[sId] ?? '';
              if (lpDate.compareTo(existing) > 0) {
                seriesLastPlayedDates[sId] = lpDate;
              }
            }
            if (!seriesIds.contains(sId)) {
              seriesIds.add(sId);
            }
          }
        }
            
        if (seriesIds.isNotEmpty) {
          final seriesRes = await _client.itemsApi.getItems(
            ids: seriesIds,
            fields: '$_fields,UserData',
          );
          final parsedSeries = _parseItems(seriesRes, serverId);
          
          final checkFutures = parsedSeries.map((s) async {
            final userData = s.rawData['UserData'] as Map?;
            final isPlayed = userData?['Played'] as bool? ?? false;
            final unplayedCount = s.rawData['UnplayedItemCount'] as int? ?? userData?['UnplayedItemCount'] as int? ?? 0;
            
            if (!isPlayed || unplayedCount > 0) return null;
            
            try {
              final episodesRes = await _client.itemsApi.getItems(
                parentId: s.id,
                includeItemTypes: const ['Episode'],
                recursive: true,
                filters: const ['IsUnplayed'],
                limit: 1,
              );
              final itemsCount = episodesRes['TotalRecordCount'] as int? ?? (episodesRes['Items'] as List?)?.length ?? 0;
              if (itemsCount == 0) {
                return s;
              }
            } catch (_) {
              return s;
            }
            return null;
          }).toList();
          
          final checkedResults = await Future.wait(checkFutures);
          final filteredSeries = checkedResults.whereType<AggregatedItem>().toList();
          watchedItems.addAll(filteredSeries);
        }
      } catch (_) {}
    }

    // 3. Collections
    final collectionLastPlayedDates = <String, String>{};
    if (includeCollections) {
      try {
        final collections = await _searchVisibleLibraryItems(
          serverId,
          const ['BoxSet'],
          (parentId) => _getItemsWithFallback(
            parentId: parentId,
            includeItemTypes: const ['BoxSet'],
            recursive: true,
            limit: 50,
            fields: _fields,
          ),
        );
        
        final collectionFutures = collections.map((col) async {
          try {
            final childrenRes = await _client.itemsApi.getItems(
              parentId: col.id,
              recursive: true,
              fields: 'UserData',
            );
            final children = childrenRes['Items'] as List? ?? [];
            if (children.isNotEmpty && children.every((c) => (c['UserData']?['Played'] as bool?) == true)) {
              // Find max LastPlayedDate of children to assign to the collection
              String maxLp = '';
              for (final c in children) {
                final lp = c['UserData']?['LastPlayedDate']?.toString() ?? '';
                if (lp.compareTo(maxLp) > 0) maxLp = lp;
              }
              return {
                'col': col,
                'isPlayed': true,
                'lastPlayed': maxLp,
              };
            }
          } catch (_) {}
          return {
            'col': col,
            'isPlayed': false,
            'lastPlayed': '',
          };
        }).toList();

        final collectionInfos = await Future.wait(collectionFutures);
        for (final info in collectionInfos) {
          if (info['isPlayed'] as bool) {
            watchedItems.add(info['col'] as AggregatedItem);
            collectionLastPlayedDates[(info['col'] as AggregatedItem).id] = info['lastPlayed'] as String;
          }
        }
      } catch (_) {}
    }

    // Sort the watchedItems
    if (sortBy == RewatchSortBy.recentlyWatched) {
      watchedItems.sort((a, b) {
        String lpA = _lastPlayedOf(a);
        if (a.type == 'BoxSet' && collectionLastPlayedDates.containsKey(a.id)) {
          lpA = collectionLastPlayedDates[a.id]!;
        } else if (a.type == 'Series' && seriesLastPlayedDates.containsKey(a.id)) {
          lpA = seriesLastPlayedDates[a.id]!;
        }
        
        String lpB = _lastPlayedOf(b);
        if (b.type == 'BoxSet' && collectionLastPlayedDates.containsKey(b.id)) {
          lpB = collectionLastPlayedDates[b.id]!;
        } else if (b.type == 'Series' && seriesLastPlayedDates.containsKey(b.id)) {
          lpB = seriesLastPlayedDates[b.id]!;
        }
        return lpB.compareTo(lpA);
      });
    } else {
      watchedItems.shuffle();
    }

    // Take top 15 and resolve rewatch entries in parallel
    final resolveFutures = watchedItems.take(15).map((item) async {
      if (item.type == 'Movie') {
        return item;
      } else if (item.type == 'BoxSet') {
        return item;
      } else if (item.type == 'Series') {
        // Fetch first episode of this series
        try {
          final epRes = await _getItemsWithFallback(
            parentId: item.id,
            includeItemTypes: const ['Episode'],
            recursive: true,
            sortBy: 'SortName,ProductionYear',
            sortOrder: 'Ascending',
            limit: 1,
          );
          final eps = _parseItems(epRes, serverId);
          if (eps.isNotEmpty) {
            return eps.first;
          }
        } catch (_) {}
        return item;
      }
      return item;
    }).toList();

    final resolvedItems = await Future.wait(resolveFutures);

    return HomeRow(
      id: 'rewatch',
      title: 'Rewatch',
      rowType: HomeRowType.latestMedia,
      items: resolvedItems,
    );
  }

  static double _scoreDiminishing(int count, double first, double second, [double third = 0.0]) {
    if (count <= 0) return 0.0;
    if (count == 1) return first;
    if (count == 2) return first + second;
    return first + second + third;
  }

  @visibleForTesting
  double scoreCandidateForTesting(
    Map<String, dynamic> candidate, {
    required List<String> genres,
    required List<String> tags,
    required Set<String> actorNames,
    required Set<String> directorNames,
    required Set<String> writerNames,
    required List<String> baseStudios,
    required int? baseYear,
    required double? baseRating,
    required String baseName,
  }) =>
      _scoreCandidate(
        candidate,
        genres: genres,
        tags: tags,
        actorNames: actorNames,
        directorNames: directorNames,
        writerNames: writerNames,
        baseStudios: baseStudios,
        baseYear: baseYear,
        baseRating: baseRating,
        baseName: baseName,
      );

  double _scoreCandidate(
    Map<String, dynamic> candidate, {
    required List<String> genres,
    required List<String> tags,
    required Set<String> actorNames,
    required Set<String> directorNames,
    required Set<String> writerNames,
    required List<String> baseStudios,
    required int? baseYear,
    required double? baseRating,
    required String baseName,
  }) {
    double score = 0.0;

    final cGenres = (candidate['Genres'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
    var genreMatches = 0;
    for (final g in genres) {
      if (cGenres.contains(g)) genreMatches++;
    }
    score += (genreMatches * 7.0).clamp(0.0, 35.0);

    final cTags = (candidate['Tags'] as List?)?.map((e) => e?.toString()).whereType<String>().toList() ?? const <String>[];
    var tagMatches = 0;
    for (final t in tags) {
      if (cTags.contains(t)) tagMatches++;
    }
    score += (tagMatches * 4.0).clamp(0.0, 20.0);

    final cPeople = (candidate['People'] as List?)?.map((e) => e is Map ? Map<String, dynamic>.from(e) : null).whereType<Map<String, dynamic>>().toList() ?? const <Map<String, dynamic>>[];
    final cActors = cPeople.where((p) => p['Type'] == 'Actor').map((p) => p['Name']?.toString()).whereType<String>().toSet();
    final cDirectors = cPeople.where((p) => p['Type'] == 'Director').map((p) => p['Name']?.toString()).whereType<String>().toSet();
    final cWriters = cPeople.where((p) => p['Type'] == 'Writer').map((p) => p['Name']?.toString()).whereType<String>().toSet();
    score += _scoreDiminishing(cActors.intersection(actorNames).length, 10.0, 6.0, 4.0);
    score += _scoreDiminishing(cDirectors.intersection(directorNames).length, 15.0, 10.0, 5.0);
    score += _scoreDiminishing(cWriters.intersection(writerNames).length, 15.0, 10.0, 5.0);

    final cStudios = (candidate['Studios'] as List?)?.map((e) => e is Map ? e['Name']?.toString() : e?.toString()).whereType<String>().toSet() ?? const <String>{};
    var studioMatches = 0;
    for (final s in baseStudios) {
      if (cStudios.contains(s)) studioMatches++;
    }
    score += _scoreDiminishing(studioMatches, 12.0, 8.0);

    final candYear = candidate['ProductionYear'] as int?;
    if (candYear != null && baseYear != null) {
      final diff = (candYear - baseYear).abs();
      if (diff < 15) {
        score += 10.0 * (1.0 - (diff / 15.0));
      }
    }

    if (_isSequelOrSimilarTitle(baseName, candidate['Name']?.toString() ?? '')) {
      score += 25.0;
    }

    final candCommRating = (candidate['CommunityRating'] as num?)?.toDouble();
    if (candCommRating != null) {
      if (baseRating != null) {
        final diff = (candCommRating - baseRating).abs();
        score += 10.0 * (1.0 - (diff / 10.0)).clamp(0.0, 1.0);
      } else {
        score += 10.0 * (candCommRating / 10.0);
      }
    }

    return score;
  }

  bool _isSequelOrSimilarTitle(String titleA, String titleB) {
    const stopWords = {'the', 'and', 'with', 'from', 'under', 'over', 'about', 'chapter', 'part', 'movie', 'film'};

    List<String> keyWords(String s) => s
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.length >= 4 && !stopWords.contains(w))
        .toList();

    final a = keyWords(titleA);
    final b = keyWords(titleB);
    if (a.isEmpty || b.isEmpty) return false;

    final setA = a.toSet();
    final setB = b.toSet();

    // If one title's meaningful words all show up in the other, call it related.
    // That catches "Predator" and "The Predator", "Iron Man" and "Iron Man 2",
    // or "The Dark Knight" and "The Dark Knight Rises", while a single word
    // shared between "Dark Knight" and "Dark Waters" is not enough.
    if (setA.containsAll(setB) || setB.containsAll(setA)) return true;

    // A single subject word differing only by a short suffix (<= 2 chars), so pluralized
    // sequels like "Alien" and "Aliens" match, while unrelated titles sharing a common
    // prefix (such as matching "Alien" to "The Alienist") are excluded.
    if (setA.length == 1 && setB.length == 1) {
      final short = a.first.length <= b.first.length ? a.first : b.first;
      final long = a.first.length <= b.first.length ? b.first : a.first;
      return long.startsWith(short) && long.length - short.length <= 2;
    }

    return false;
  }
}
