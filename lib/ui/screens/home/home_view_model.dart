import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';
import 'package:collection/collection.dart';
import 'package:intl/intl.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/aggregated_library.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/multi_server_repository.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../../data/utils/latest_media_row_normalizer.dart';
import '../../../data/services/connectivity_service.dart';
import '../../../data/services/home_row_cache_store.dart';
import '../../../data/services/ios_widget_service.dart';
import '../../../data/services/leaving_soon.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/services/topshelf_service.dart';
import '../../../data/services/tv_channels_service.dart';
import '../../../data/services/watch_next_service.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/repositories/tmdb_repository.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/seerr/seerr_discover_sliders.dart';
import '../../../data/utils/bounded_concurrency.dart';
import '../../../util/calendar_days.dart';
import '../../../util/date_format_util.dart';
import '../../../util/episode_labels.dart';
import '../../../util/game_library.dart';
import '../../../util/platform_detection.dart';
import '../../../util/server_section_title.dart';
import '../../../util/server_url.dart';
import '../../../util/trace.dart';
import '../../../util/home_row_server.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../data/services/custom_external_lists_service.dart';
import '../../../data/utils/blocked_ratings.dart';
import '../../../util/seasonal_country.dart';
import '../../util/home_row_title_localizer.dart';
import '../../navigation/app_router.dart' show PlayerRouteObserver;
import 'external_row_sort.dart';
import 'home_row_source.dart';
import 'seerr_row_loader.dart';

class HomeViewModel extends ChangeNotifier implements HomeRowSource {
  /// Cards in a merged row, matching what a single library row shows.
  static const _mergedRowItemLimit = 15;

  final RowDataSource _dataSource;
  final UserPreferences _prefs;
  final MediaServerClient _client;
  final MediaBarViewModel _mediaBarViewModel;
  final MultiServerRepository _multiServerRepo;
  final String _ownerUserId;
  final HomeRowCacheStore _cacheStore;
  final Set<String> _inFlightPagingRowIds = {};
  final Map<String, int> _rowOffsets = {};
  late final SeerrRowLoader _seerrRows = SeerrRowLoader(_prefs);
  final Set<String> _rowsPagedThisLoad = {};

  /// How many items a row asks for per page, matching what RowDataSource
  /// requests so the offsets tracked here stay in step with it.
  static const _rowPageSize = 15;

  final TopShelfService _topShelf = TopShelfService();
  final WatchNextService _watchNext = WatchNextService();
  final TvChannelsService _tvChannels = TvChannelsService();

  List<HomeRow> _rows = [];
  @override
  List<HomeRow> get rows {
    final base = _emptySectionIds.isEmpty
        ? _rows
        : _rows.where((row) => !_isEmptySectionPlaceholder(row)).toList();
    final party = _watchPartyRow;
    return party == null ? base : [party, ...base];
  }

  /// The Watch Parties row, first while rooms exist. It isn't one of the
  /// layout's sections, so it never reaches the row cache.
  HomeRow? _watchPartyRow;

  void setWatchPartyRow(HomeRow? row) {
    if (identical(row, _watchPartyRow)) return;
    _watchPartyRow = row;
    notifyListeners();
  }

  /// Placeholder ids of sections expected to come back empty, because their
  /// last load did or a cold start found nothing cached for them. Their
  /// placeholders still hold their place in the order, but aren't shown, so
  /// an empty section doesn't flash its title on every load.
  final Set<String> _emptySectionIds = {};

  bool _isEmptySectionPlaceholder(HomeRow row) =>
      row.isLoading && row.items.isEmpty && _emptySectionIds.contains(row.id);

  bool _isLoading = false;
  @override
  bool get isLoading => _isLoading;
  Future<void> _loadDone = Future<void>.value();
  Future<void> _bgMerge = Future<void>.value();
  bool _bgMergeInFlight = false;
  bool _bgResumeRefreshInFlight = false;
  Future<void>? _onNowRefresh;
  bool _reloadRequestedWhileLoading = false;
  bool _pendingReloadPreserveExisting = true;
  bool _pendingReloadForceRefresh = false;
  bool _pendingReloadNewSectionsOnly = true;

  /// How many sections from the top load with Home. The single row sections
  /// below them, such as collections, genres and playlists, wait in
  /// [_deferredSections] until Home scrolls near their row, so a Home with
  /// hundreds of collections doesn't fetch them all up front.
  static const _eagerSectionCount = 8;

  /// Sections waiting to load, keyed by the id their row has on Home.
  final Map<String, HomeSectionConfig> _deferredSections = {};

  /// Loads a section the way the last [load] did.
  Future<void> Function(HomeSectionConfig cfg)? _loadDeferredSection;

  /// The last seasonal answer, kept for the session so every Home reload doesn't
  /// ask Moonbase again. The daily refresh clears it, which is when the server's
  /// shuffle changes too.
  Map<String, dynamic>? _seasonalMemo;
  String? _seasonalMemoKey;

  String get _serverId => _client.baseUrl;
  MediaBarViewModel get mediaBarViewModel => _mediaBarViewModel;

  // TV can't download, so it never enters offline browsing mode and keeps
  // rendering its cached rows instead.
  bool get _isOffline =>
      !PlatformDetection.isTV &&
      GetIt.instance.isRegistered<ConnectivityService>() &&
      !GetIt.instance<ConnectivityService>().canReachServer;

  bool get _multiServerEnabled =>
      !_isOffline && _prefs.get(UserPreferences.enableMultiServerLibraries);

  /// Whether a stored address is the server this client is on, ignoring the
  /// harmless ways the two spellings differ, such as a trailing slash or the
  /// `/web/index.html` the dashboard runs under.
  bool _isThisServer(String? storedServerId) {
    if (storedServerId == null || storedServerId.isEmpty) return false;
    return normalizeServerBaseUrl(storedServerId) ==
        normalizeServerBaseUrl(_serverId);
  }

  /// Whether a section should show on this server's home screen.
  ///
  /// The admin config page stamps dynamic rows with whatever address Moonbase
  /// was opened at, which is often not how users reach the server, so a LAN
  /// address against a public domain never matches however it is spelled. With
  /// one server there is nowhere else the row could belong, so keep it anyway.
  /// A collection picked from another signed-in server shows only while
  /// multi-server libraries are on. With several servers saved, a row stamped
  /// with an address none of the others has can only be this server's.
  bool _belongsToThisServer(HomeSectionConfig cfg) {
    if (cfg.isBuiltin || cfg.pluginSource == HomeSectionPluginSource.custom) {
      return true;
    }
    if (_otherServerRows.containsKey(cfg.stableId)) return _multiServerEnabled;
    if (!_multiServerEnabled) return true;
    return isActiveServerRow(cfg.serverId, _serverId, _otherSavedServers);
  }

  /// The other saved servers' addresses as of the last [load].
  Set<String>? _otherSavedServers;

  /// The signed-in server each collection row picked from another server
  /// loads and pages from, by row id.
  Map<String, ServerUserSession> _otherServerRows = const {};

  Future<Map<String, ServerUserSession>> _findOtherServerRows(
    List<HomeSectionConfig> configs,
  ) async {
    final foreign = configs.where(
      (c) =>
          c.pluginSource == HomeSectionPluginSource.collections &&
          !_isThisServer(c.serverId),
    );
    if (foreign.isEmpty) return const {};
    try {
      final sessions = {
        for (final s in await _multiServerRepo.getLoggedInServers())
          normalizeServerBaseUrl(s.client.baseUrl): s,
      };
      return {
        for (final c in foreign)
          c.stableId: ?sessions[normalizeServerBaseUrl(c.serverId ?? '')],
      };
    } catch (_) {
      return const {};
    }
  }

  String _homeCacheKey() {
    final userId = _ownerUserId;
    final sections = _prefs.get(UserPreferences.homeSectionsJson);
    final multiServer = _prefs.get(UserPreferences.enableMultiServerLibraries);
    final merge = _prefs.effectiveMergeContinueWatchingNextUp;
    final blocked = _prefs.get(UserPreferences.blockedParentalRatings);
    final kids = _prefs.get(UserPreferences.kidsModeEnabled);
    // Offline rows are cached separately so cached online rows never hydrate
    // an offline home (and vice versa).
    final offline = _isOffline;
    final shape = RowDataSource.fieldShapeToken;
    return '$_serverId|$userId|$sections|$multiServer|$merge|$blocked|kids:$kids|offline:$offline|fields:$shape';
  }

  /// Called again when the resume and next up rows refresh on their own, or
  /// the next cold start paints the ones from before the last episode
  /// finished.
  void _saveRowCache() => unawaited(_cacheStore.write(_homeCacheKey(), _rows));

  static bool _isFavoriteSectionType(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies ||
      HomeSectionType.favoriteSeries ||
      HomeSectionType.favoriteEpisodes ||
      HomeSectionType.favoritePeople ||
      HomeSectionType.favoriteArtists ||
      HomeSectionType.favoriteMusicVideos ||
      HomeSectionType.favoriteAlbums ||
      HomeSectionType.favoriteSongs => true,
      _ => false,
    };
  }

  static bool _isCollectionsSectionType(HomeSectionType type) {
    return type == HomeSectionType.collections;
  }

  static bool _isGenresSectionType(HomeSectionType type) {
    return type == HomeSectionType.genres;
  }

  static bool _isPlaylistsSectionType(HomeSectionType type) {
    return type == HomeSectionType.playlists;
  }

  static bool _isAudioSectionType(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.audioArtists ||
      HomeSectionType.audioAlbums ||
      HomeSectionType.audioPlaylists => true,
      _ => false,
    };
  }

  /// Sections the offline downloads catalog can answer. Everything else
  /// (live TV, seerr/tmdb/arr externals, server plugin rows) is skipped when
  /// the server is unreachable.
  static bool _isOfflineCapableSection(HomeSectionConfig c) {
    if (!c.isBuiltin) return false;
    return switch (c.type) {
      HomeSectionType.liveTv ||
      HomeSectionType.onNow ||
      HomeSectionType.activeRecordings ||
      HomeSectionType.playlists ||
      HomeSectionType.audioPlaylists ||
      HomeSectionType.radarrCalendar ||
      HomeSectionType.sonarrCalendar ||
      HomeSectionType.seasonal ||
      HomeSectionType.leavingSoon =>
        false,
      final t
          when _isSeerrSectionType(t) ||
              _isTmdbSectionType(t) ||
              externalCharts.containsKey(t) =>
        false,
      _ => true,
    };
  }

  static bool _isSeerrSectionType(HomeSectionType type) {
    return type == HomeSectionType.seerrShortcuts ||
        type == HomeSectionType.seerrRecentRequests ||
        type == HomeSectionType.seerrWatchlist ||
        type == HomeSectionType.seerrRecentlyAdded ||
        type == HomeSectionType.seerrPopularMovies ||
        type == HomeSectionType.seerrUpcomingMovies ||
        type == HomeSectionType.seerrPopularSeries ||
        type == HomeSectionType.seerrUpcomingSeries ||
        type == HomeSectionType.seerrTrending ||
        type == HomeSectionType.seerrMovieGenres ||
        type == HomeSectionType.seerrStudios ||
        type == HomeSectionType.seerrSeriesGenres ||
        type == HomeSectionType.seerrNetworks;
  }

  static bool _isTmdbSectionType(HomeSectionType type) =>
      UserPreferences.isTmdbSectionType(type);

  @override
  ImageApi imageApiForServer(String serverId) {
    if (!_multiServerEnabled) return _dataSource.imageApi;
    return _multiServerRepo.getImageApiForServer(serverId);
  }

  Map<String, String> _serverNames = const {};
  bool _disposed = false;

  @override
  Map<String, String> get serverNames => _serverNames;

  /// Runs beside the rows' own loading, so they never wait for it.
  Future<void> _loadServerNames() async {
    var names = const <String, String>{};
    if (_multiServerEnabled) {
      try {
        final sessions = await _multiServerRepo.getLoggedInServers();
        // The setting can go off while the lookup runs.
        if (_disposed || !_multiServerEnabled) return;
        names = serverNamesOf(sessions);
        if (names.isNotEmpty) {
          // Rows only this server loads carry its address as their server id.
          for (final s in sessions) {
            if (_isThisServer(s.client.baseUrl)) {
              names[_serverId] = s.server.name;
            }
          }
        }
      } catch (_) {
        return;
      }
    }
    if (mapEquals(names, _serverNames)) return;
    _serverNames = names;
    notifyListeners();
  }

  HomeViewModel({
    required RowDataSource dataSource,
    required UserPreferences prefs,
    required MediaServerClient client,
    required MediaBarViewModel mediaBarViewModel,
    required MultiServerRepository multiServerRepo,
    HomeRowCacheStore? cacheStore,
  }) : _dataSource = dataSource,
       _prefs = prefs,
       _client = client,
       _mediaBarViewModel = mediaBarViewModel,
       _multiServerRepo = multiServerRepo,
       _cacheStore = cacheStore ?? HomeRowCacheStore(),
       _ownerUserId = client.userId ?? '';

  /// Whether a section whose load threw keeps what is already on screen.
  ///
  /// A thrown load is a transient failure rather than an empty result, so a
  /// populated row stays, and rows the cache restored count too since a first
  /// load is exactly when the cache put them there. With nothing worth keeping
  /// the row clears, so a cold load still drops its placeholder.
  @visibleForTesting
  static bool keepsRowsOnFailure({
    required bool preserveExisting,
    required bool hydratedFromCache,
    required bool hasVisibleRow,
  }) => (preserveExisting || hydratedFromCache) && hasVisibleRow;

  /// Whether a freshly fetched row gives way to the one already on screen.
  ///
  /// A section fetch only brings back the first page, so a row that paged while
  /// it was out would lose those pages and be handed straight back to the
  /// viewport to page in again. A row nobody paged takes the shorter answer,
  /// since that is how an item leaving a row reaches the screen.
  @visibleForTesting
  static bool keepsPagedRow({
    required bool pagedDuringLoad,
    required int existingItemCount,
    required int freshItemCount,
  }) => pagedDuringLoad && existingItemCount > freshItemCount;

  @visibleForTesting
  void setRowsForTesting(List<HomeRow> rows) {
    _rows = rows;
  }

  /// Whether the home has to load again because the server came back.
  ///
  /// Rows built while it was unreachable came from the downloads catalog, so
  /// they hold only what was downloaded. Connectivity reports every probe it
  /// runs, so only the crossing counts.
  static bool reloadsOnReachability({
    required bool canReachServer,
    required bool couldReachServer,
  }) => canReachServer && !couldReachServer;

  /// [newSectionsOnly] loads just the sections that have no rows yet, such as
  /// the Seerr rows that show up once Seerr signs in, and leaves the others
  /// as they are.
  ///
  /// Home's rows go out as background requests, so a screen opened while
  /// they load gets its own requests through first.
  Future<void> load({
    bool preserveExisting = false,
    bool forceRefresh = false,
    bool newSectionsOnly = false,
  }) => runAsBackgroundRequests(
    () => _load(
      preserveExisting: preserveExisting,
      forceRefresh: forceRefresh,
      newSectionsOnly: newSectionsOnly,
    ),
  );

  Future<void> _load({
    required bool preserveExisting,
    required bool forceRefresh,
    required bool newSectionsOnly,
  }) async {
    _checkAndTriggerDailyExternalRowsRefresh();
    // Ahead of the early return, so names go as soon as the setting is off.
    unawaited(_loadServerNames());
    if (_isLoading) {
      _reloadRequestedWhileLoading = true;
      _pendingReloadPreserveExisting =
          _pendingReloadPreserveExisting && preserveExisting;
      _pendingReloadForceRefresh =
          _pendingReloadForceRefresh || forceRefresh;
      _pendingReloadNewSectionsOnly =
          _pendingReloadNewSectionsOnly && newSectionsOnly;
      return;
    }
    newSectionsOnly = newSectionsOnly && _rows.isNotEmpty;
    if (newSectionsOnly) preserveExisting = true;
    _isLoading = true;
    final done = Completer<void>();
    _loadDone = done.future;
    if (!newSectionsOnly) {
      _mediaBarViewModel.load(force: forceRefresh);
      _rowOffsets.clear();
      _multiServerRepo.clearOffsets();
      _rowsPagedThisLoad.clear();
    }
    notifyListeners();
    try {
      var hydratedFromCache = false;
      if (_rows.isEmpty) {
        final cached = await _cacheStore.read(_homeCacheKey());
        if (cached != null && _rows.isEmpty) {
          _rows = cached;
          hydratedFromCache = true;
          notifyListeners();
        }
      }

      final activeConfigs = _withoutLeavingSoonWhenOff(
        _prefs.activeHomeSectionConfigs,
      );
      final fallbackUsed = activeConfigs.isEmpty;
      final configs = fallbackUsed
          ? const [
              HomeSectionConfig(
                type: HomeSectionType.resume,
                enabled: true,
                order: 0,
              ),
              HomeSectionConfig(
                type: HomeSectionType.nextUp,
                enabled: true,
                order: 1,
              ),
              HomeSectionConfig(
                type: HomeSectionType.latestMedia,
                enabled: true,
                order: 2,
              ),
            ]
          : activeConfigs;
      _otherServerRows = await _findOtherServerRows(configs);
      _otherSavedServers = otherSavedServerAddresses(_serverId);
      final showFavoritesRows = _prefs.get(
        UserPreferences.displayFavoritesRows,
      );
      final showCollectionsRows = _prefs.get(
        UserPreferences.displayCollectionsRows,
      );
      final showGenresRows = _prefs.get(UserPreferences.displayGenresRows);
      final showPlaylistsRows = _prefs.get(
        UserPreferences.displayPlaylistsRows,
      );
      final showAudioRows = _prefs.get(UserPreferences.displayAudioRows);
      final showSeerrRows = GetIt.instance<PluginSyncService>().seerrAvailable;
      final seerrPrefs = GetIt.instance<SeerrPreferences>();
      final showSinceYouWatched = _prefs.get(UserPreferences.displaySinceYouWatchedRows);
      final sinceYouWatchedNum = _prefs.get(UserPreferences.sinceYouWatchedNumRows).value;
      final showRewatch = _prefs.get(UserPreferences.displayRewatchRow);
      final showStudiosRows = _prefs.get(UserPreferences.displayStudiosRows);
      final sync = GetIt.instance<PluginSyncService>();
      bool externalRowShown(HomeSectionType type) =>
          sync.externalRowAvailable(
            type,
            serverBuildsSeasonal: () => _client.itemsApi is ServerHomeSectionsApi,
          ) ??
          true;

      final offline = _isOffline;
      final visibleConfigsRaw = configs
          .where(
            (c) =>
                // When offline, only sections the downloads catalog can
                // answer are shown.
                (!offline || _isOfflineCapableSection(c)) &&
                _belongsToThisServer(c) &&
                (showFavoritesRows || !_isFavoriteSectionType(c.type)) &&
                (showCollectionsRows ||
                    !((c.isBuiltin && _isCollectionsSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.collections))) &&
                (showGenresRows ||
                    !((c.isBuiltin && _isGenresSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.genres))) &&
                (showStudiosRows || c.type != HomeSectionType.studios) &&
                (showPlaylistsRows ||
                    !((c.isBuiltin && _isPlaylistsSectionType(c.type)) ||
                        (c.isPluginDynamic &&
                            c.pluginSource ==
                                HomeSectionPluginSource.playlists))) &&
                (showAudioRows || !_isAudioSectionType(c.type)) &&
                (!_isSeerrSectionType(c.type) || (showSeerrRows && seerrPrefs.isSeerrHomeRowEnabled(c.type))) &&
                (showSeerrRows || !isSeerrSliderSection(c)) &&
                externalRowShown(c.type) &&
                (c.type.sinceYouWatchedRow == 0 || (showSinceYouWatched && c.type.sinceYouWatchedRow <= sinceYouWatchedNum)) &&
                (c.type != HomeSectionType.rewatch || showRewatch),
          )
          .toList(growable: false);

      // Filter out plugin-dynamic rows that duplicate already-enabled built-ins
      // and collapse equivalent plugin-dynamic rows so only the first
      // configured plugin row in a duplicate group remains visible.
      final enabledBuiltinKeys = visibleConfigsRaw
          .where((c) => c.isBuiltin)
          .expand(_duplicateKeysForConfig)
          .toSet();
      final seenPluginKeys = <String>{};
      final visibleConfigs = visibleConfigsRaw
          .where((c) {
            if (!c.isPluginDynamic) return true;
            final duplicateKeys = _duplicateKeysForConfig(c);
            if (duplicateKeys.any(enabledBuiltinKeys.contains)) {
              return false;
            }
            final duplicatesExistingPlugin = duplicateKeys.any(
              seenPluginKeys.contains,
            );
            if (!duplicatesExistingPlugin) {
              seenPluginKeys.addAll(duplicateKeys);
            }
            return !duplicatesExistingPlugin;
          })
          .toList(growable: false);

      final sections = visibleConfigs
          .where((c) => c.isBuiltin)
          .map((c) => c.type)
          .toList();

      if (!sections.contains(HomeSectionType.mdblistWatchingNow)) {
        _watchingNowTimer?.cancel();
        _watchingNowTimer = null;
      }

      if (!sections.contains(HomeSectionType.mediaBar)) {
        _mediaBarViewModel.load(force: forceRefresh);
      }

      final merge = _prefs.effectiveMergeContinueWatchingNextUp;
      final effectiveConfigs = visibleConfigs
          .where(
            (c) => !(c.isBuiltin && merge && c.type == HomeSectionType.nextUp),
          )
          .toList();

      final nonResumeEffectiveConfigs = merge
          ? effectiveConfigs
                .where(
                  (c) => !(c.isBuiltin && c.type == HomeSectionType.resume),
                )
                .toList()
          : effectiveConfigs;

      final showMergedResume =
          merge &&
          effectiveConfigs.any(
            (c) => c.isBuiltin && c.type == HomeSectionType.resume,
          );

      final List<HomeSectionConfig> sectionsToLoad;
      if (newSectionsOnly) {
        sectionsToLoad = nonResumeEffectiveConfigs
            .where((c) => !_rows.any((r) => _rowBelongsToConfig(r, c)))
            .toList();
      } else {
        _deferredSections.clear();
        sectionsToLoad = [];
        for (final (index, cfg) in nonResumeEffectiveConfigs.indexed) {
          if (index >= _eagerSectionCount && _isDeferrable(cfg)) {
            _deferredSections[cfg.stableId] = cfg;
          } else {
            sectionsToLoad.add(cfg);
          }
        }
      }

      if ((!preserveExisting && !hydratedFromCache) || _rows.isEmpty) {
        final placeholders = <HomeRow>[];
        for (final cfg in effectiveConfigs) {
          final placeholder = _placeholderForConfig(cfg);
          if (placeholder != null) {
            placeholders.add(placeholder);
          }
        }
        _rows = placeholders;
        notifyListeners();
      } else {
        final reconciledRows = _reconcilePreservedRows(
          effectiveConfigs,
          hydratedFromCache: hydratedFromCache,
        );
        if (!listEquals(_rows, reconciledRows)) {
          _rows = reconciledRows;
          notifyListeners();
        }
      }

      Future<void> loadConfigItem(HomeSectionConfig cfg) async {
        List<HomeRow> sectionRows;
        var failed = false;
        try {
          sectionRows = await _loadConfig(cfg, forceRefresh: forceRefresh);
        } catch (e) {
          failed = true;
          debugPrint('[Home] Failed to load section $cfg: $e');
          final hasVisibleRow = _rowsForConfig(
            _rows,
            cfg,
          ).any((r) => !r.isLoading);
          if (cfg.type == HomeSectionType.mdblistWatchingNow) {
            _ensureWatchingNowTimer();
          }
          if (keepsRowsOnFailure(
            preserveExisting: preserveExisting,
            hydratedFromCache: hydratedFromCache,
            hasVisibleRow: hasVisibleRow,
          )) {
            if (cfg.type != HomeSectionType.mdblistWatchingNow) return;
            // Kept Watching Now cards still follow the parental settings,
            // which may have changed since they were fetched.
            sectionRows = [
              for (final row in _rowsForConfig(_rows, cfg))
                if (!row.isLoading)
                  row.copyWith(items: withoutUnratedOrBlockedItems(row.items)),
            ];
          } else {
            sectionRows = const <HomeRow>[];
          }
        }
        final currentConfigs = _withoutLeavingSoonWhenOff(
          _prefs.activeHomeSectionConfigs,
        );
        // The fallback rows are never saved, so they stay active while nothing is.
        final isStillActive = currentConfigs.isEmpty
            ? fallbackUsed
            : currentConfigs.any((c) => c.stableId == cfg.stableId);
        if (!isStillActive) return;
        // Cleanup runs even when the load failed, so the section's loading
        // placeholder is cleared instead of spinning forever.
        final loadedRows = sectionRows
            .map((r) => r.copyWith(items: filterEmptyElements(r.items)))
            .where(
              (r) => r.items.isNotEmpty || r.rowType == HomeRowType.liveTv,
            )
            .map((freshRow) {
              final existing = _rows.firstWhereOrNull(
                (r) => r.id == freshRow.id,
              );
              if (existing == null) return freshRow;
              if (keepsPagedRow(
                pagedDuringLoad: _rowsPagedThisLoad.contains(freshRow.id),
                existingItemCount: existing.items.length,
                freshItemCount: freshRow.items.length,
              )) {
                return existing;
              }
              return freshRow;
            })
            .toList();
        final placeholder = _placeholderForConfig(cfg);
        if (placeholder != null && !failed) {
          if (loadedRows.isEmpty) {
            _emptySectionIds.add(placeholder.id);
          } else {
            _emptySectionIds.remove(placeholder.id);
          }
        }
        final loadedIds = loadedRows.map((r) => r.id).toSet();
        // Find the row that immediately follows this section's placeholder /
        // existing rows, so we can re-anchor after removals.

        String? anchorId;
        {
          // Walk forward past the section's current rows to find the next
          // sibling row that won't be removed.
          bool pastSection = false;
          for (final r in _rows) {
            final willRemove =
                (placeholder != null && r.id == placeholder.id) ||
                loadedIds.contains(r.id) ||
                _rowBelongsToConfig(r, cfg);
            if (willRemove) {
              pastSection = true;
            } else if (pastSection) {
              anchorId = r.id;
              break;
            }
          }
        }
        final newRows = List<HomeRow>.from(_rows);
        newRows.removeWhere(
          (r) =>
              (placeholder != null && r.id == placeholder.id) ||
              loadedIds.contains(r.id) ||
              // Also clear any stale rows that belonged to this section from a
              // prior load but were not included in the fresh result. This
              // prevents phantom rows when the section's row-set changes
              // (e.g. library added/removed, latestItemsExcludes updated).
              _rowBelongsToConfig(r, cfg),
        );

        if (loadedRows.isNotEmpty) {
          final insertIndex = anchorId != null
              ? newRows.indexWhere((r) => r.id == anchorId)
              : -1;
          if (insertIndex < 0) {
            newRows.addAll(loadedRows);
          } else {
            newRows.insertAll(insertIndex, loadedRows);
          }
        }
        _rows = newRows;
        notifyListeners();
      }

      // The merged row is the one a viewer checks first, so it doesn't wait
      // behind every other section while its cached copy sits on screen.
      if (showMergedResume) {
        unawaited(_loadResumeAndNextUpInBackground());
      }

      _loadDeferredSection = loadConfigItem;
      await mapBounded<HomeSectionConfig, void>(
        sectionsToLoad,
        3,
        (cfg) => loadConfigItem(cfg),
      );

      _saveRowCache();
      _topShelf.update(_rows);
      _updateIosWidget();
      _watchNext.update(_rows);
      _tvChannels.update();
    } finally {
      _isLoading = false;
      done.complete();
      notifyListeners();
      if (_reloadRequestedWhileLoading) {
        final nextPreserveExisting = _pendingReloadPreserveExisting;
        final nextForceRefresh = _pendingReloadForceRefresh;
        final nextNewSectionsOnly = _pendingReloadNewSectionsOnly;
        _reloadRequestedWhileLoading = false;
        _pendingReloadPreserveExisting = true;
        _pendingReloadForceRefresh = false;
        _pendingReloadNewSectionsOnly = true;
        await load(
          preserveExisting: nextPreserveExisting,
          forceRefresh: nextForceRefresh,
          newSectionsOnly: nextNewSectionsOnly,
        );
      }
    }
  }

  @override
  bool get hasDeferredSections => _deferredSections.isNotEmpty;

  /// Loads the deferred sections behind [nearRows], the rows on or near the
  /// screen.
  @override
  void loadSectionsNear(Iterable<HomeRow> nearRows) {
    final loadSection = _loadDeferredSection;
    if (loadSection == null) return;
    final due = [
      for (final row in nearRows) ?_deferredSections.remove(row.id),
    ];
    if (due.isEmpty) return;
    unawaited(
      mapBounded<HomeSectionConfig, void>(due, 3, loadSection)
          .then((_) => _saveRowCache()),
    );
  }

  /// Single row sections, which a layout can hold hundreds of, and whose row
  /// takes the section's id.
  static bool _isDeferrable(HomeSectionConfig cfg) =>
      cfg.isPluginDynamic && (cfg.pluginSection?.isNotEmpty ?? false);

  /// Repaints the watched ticks on the rows already built, without refetching
  /// them. The home screen drives this so the listener lives and dies with the
  /// widget rather than with this singleton.
  void applyUserDataChanges() {
    List<HomeRow>? rows;
    for (var i = 0; i < _rows.length; i++) {
      final patched = userDataSync.applyAll(_rows[i].items);
      if (identical(patched, _rows[i].items)) continue;
      rows ??= List<HomeRow>.of(_rows);
      rows[i] = _rows[i].copyWith(items: patched);
    }
    _updateIosWidget();
    if (rows == null) return;
    _rows = rows;
    notifyListeners();
  }

  List<HomeRow> _reconcilePreservedRows(
    List<HomeSectionConfig> effectiveConfigs, {
    bool hydratedFromCache = false,
  }) {
    final currentRows = _rows;
    final reconciledRows = <HomeRow>[];

    for (final cfg in effectiveConfigs) {
      final existingRows = _rowsForConfig(currentRows, cfg);
      if (existingRows.isNotEmpty) {
        reconciledRows.addAll(existingRows);
        continue;
      }

      final placeholder = _placeholderForConfig(cfg);
      if (placeholder != null) {
        // The cache holds every section that had something to show, apart
        // from rows too short lived to keep. A deferred section may never
        // have loaded, and hiding it would keep Home from scrolling near it.
        if (hydratedFromCache &&
            !HomeRowCacheStore.isNeverCached(placeholder) &&
            !_deferredSections.containsKey(cfg.stableId)) {
          _emptySectionIds.add(placeholder.id);
        }
        reconciledRows.add(placeholder);
      }
    }

    return reconciledRows;
  }

  List<HomeRow> _rowsForConfig(List<HomeRow> rows, HomeSectionConfig cfg) {
    return rows
        .where((row) => _rowBelongsToConfig(row, cfg))
        .toList(growable: false);
  }

  /// [items] without the collections and playlists that have nothing in
  /// them, which Home leaves out.
  static List<AggregatedItem> filterEmptyElements(List<AggregatedItem> items) {
    return items.where((item) {
      if (item.type == 'BoxSet' || item.type == 'Playlist') {
        if (item.childCount == 0 || item.recursiveItemCount == 0) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  /// The section in [configs] that built [row], or null when none of them did.
  ///
  /// Built-in rows are keyed by what they show rather than by their section's
  /// stable id, so this asks each section the same question the row
  /// reconciliation asks.
  static HomeSectionConfig? sectionConfigForRow(
    HomeRow row,
    List<HomeSectionConfig> configs,
  ) {
    // The merged calendar comes from the Radarr section when that one is on
    // and from the Sonarr section otherwise, the way the two loaders split it.
    if (row.id == 'merged_calendar') {
      return configs.firstWhereOrNull(
            (c) =>
                c.isBuiltin &&
                c.enabled &&
                c.type == HomeSectionType.radarrCalendar,
          ) ??
          configs.firstWhereOrNull(
            (c) => c.isBuiltin && c.type == HomeSectionType.sonarrCalendar,
          );
    }
    return configs.firstWhereOrNull((c) => _rowBelongsToConfig(row, c));
  }

  static bool _rowBelongsToConfig(HomeRow row, HomeSectionConfig cfg) {
    if (cfg.isPluginDynamic) {
      return row.id == cfg.stableId;
    }

    switch (cfg.type) {
      case HomeSectionType.mdblistMostWatchedWeekMovies ||
          HomeSectionType.mdblistMostWatchedWeekShows ||
          HomeSectionType.mdblistMostWatchedYearMovies ||
          HomeSectionType.mdblistMostWatchedYearShows ||
          HomeSectionType.mdblistAnticipatedMovies ||
          HomeSectionType.mdblistAnticipatedShows ||
          HomeSectionType.mdblistStreamingChartsMovies ||
          HomeSectionType.mdblistStreamingChartsShows ||
          HomeSectionType.justwatchTopMovies ||
          HomeSectionType.justwatchTopShows ||
          HomeSectionType.tmdbTrendingAllDaily ||
          HomeSectionType.tmdbKoreanDramas ||
          HomeSectionType.tmdbAnime ||
          HomeSectionType.tmdbNewDigitalMovies ||
          HomeSectionType.tmdbHiddenGems ||
          HomeSectionType.tmdbNetflix ||
          HomeSectionType.tmdbPrimeVideo ||
          HomeSectionType.tmdbDisneyPlus ||
          HomeSectionType.tmdbHboMax ||
          HomeSectionType.tmdbAppleTv ||
          HomeSectionType.tmdbParamountPlus:
        return row.id == cfg.type.serializedName;
      case HomeSectionType.resume:
        return row.rowType == HomeRowType.resume;
      case HomeSectionType.resumeAudio:
        return row.rowType == HomeRowType.resumeAudio;
      case HomeSectionType.nextUp:
        return row.rowType == HomeRowType.nextUp;
      case HomeSectionType.latestMedia:
        // Only claim rows that belong to the built-in latest-media section.
        // Plugin-dynamic rows (per-collection, per-playlist, etc.) have IDs
        // starting with 'pluginDynamic:' and must NOT be claimed here.
        return row.rowType == HomeRowType.latestMedia &&
            !row.id.startsWith('pluginDynamic:') &&
            !row.id.startsWith('sinceYouWatched') &&
            row.id != 'rewatch';
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        return row.rowType == HomeRowType.favorites &&
            row.id == _favoriteRowIdForSection(cfg.type);
      case HomeSectionType.collections:
        // Only claim the single aggregated collections row (id == 'collections').
        // Individual per-collection plugin rows have stableId-based IDs and
        // must NOT be claimed by the built-in section.
        return row.rowType == HomeRowType.collections &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.genres:
        return row.rowType == HomeRowType.genres &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.studios:
        return row.rowType == HomeRowType.studios &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.libraryTilesSmall:
        return row.rowType == HomeRowType.libraryTiles;
      case HomeSectionType.libraryButtons:
        return row.rowType == HomeRowType.libraryTilesSmall;
      case HomeSectionType.playlists:
        return row.rowType == HomeRowType.playlists &&
            !row.id.startsWith('pluginDynamic:');
      case HomeSectionType.audioArtists:
        return row.rowType == HomeRowType.audioArtists;
      case HomeSectionType.audioAlbums:
        return row.rowType == HomeRowType.audioAlbums;
      case HomeSectionType.audioPlaylists:
        return row.rowType == HomeRowType.audioPlaylists;
      case HomeSectionType.liveTv:
        return row.rowType == HomeRowType.liveTv ||
            (row.rowType == HomeRowType.liveTvOnNow && row.id != 'onNow') ||
            row.rowType == HomeRowType.liveTvFavorites;
      case HomeSectionType.onNow:
        return row.rowType == HomeRowType.liveTvOnNow && row.id == 'onNow';
      case HomeSectionType.activeRecordings:
        return row.rowType == HomeRowType.activeRecordings;
      case HomeSectionType.seerrShortcuts:
        return row.id == 'seerr_shortcuts';
      case HomeSectionType.seerrRecentRequests:
        return row.id == 'seerr_recent_requests';
      case HomeSectionType.seerrWatchlist:
        return row.id == 'seerr_watchlist';
      case HomeSectionType.seerrRecentlyAdded:
        return row.id == 'seerr_recently_added';
      case HomeSectionType.seerrPopularMovies:
        return row.id == 'seerr_popular_movies';
      case HomeSectionType.seerrUpcomingMovies:
        return row.id == 'seerr_upcoming_movies';
      case HomeSectionType.seerrPopularSeries:
        return row.id == 'seerr_popular_series';
      case HomeSectionType.seerrUpcomingSeries:
        return row.id == 'seerr_upcoming_series';
      case HomeSectionType.seerrTrending:
        return row.id == 'seerr_trending';
      case HomeSectionType.seerrMovieGenres:
        return row.id == 'seerr_movie_genres';
      case HomeSectionType.seerrStudios:
        return row.id == 'seerr_studios';
      case HomeSectionType.seerrSeriesGenres:
        return row.id == 'seerr_series_genres';
      case HomeSectionType.seerrNetworks:
        return row.id == 'seerr_networks';
      case HomeSectionType.imdbTop250Movies:
        return row.id == 'imdb_top_250_movies';
      case HomeSectionType.imdbTop250TvShows:
        return row.id == 'imdb_top_250_tv_shows';
      case HomeSectionType.imdbMostPopularMovies:
        return row.id == 'imdb_most_popular_movies';
      case HomeSectionType.imdbMostPopularTvShows:
        return row.id == 'imdb_most_popular_tv_shows';
      case HomeSectionType.imdbLowestRatedMovies:
        return row.id == 'imdb_lowest_rated_movies';
      case HomeSectionType.tmdbPopularMovies:
        return row.id == 'tmdb_popular_movies';
      case HomeSectionType.tmdbTopRatedMovies:
        return row.id == 'tmdb_top_rated_movies';
      case HomeSectionType.tmdbNowPlayingMovies:
        return row.id == 'tmdb_now_playing_movies';
      case HomeSectionType.tmdbUpcomingMovies:
        return row.id == 'tmdb_upcoming_movies';
      case HomeSectionType.tmdbPopularTv:
        return row.id == 'tmdb_popular_tv';
      case HomeSectionType.tmdbTopRatedTv:
        return row.id == 'tmdb_top_rated_tv';
      case HomeSectionType.tmdbAiringTodayTv:
        return row.id == 'tmdb_airing_today_tv';
      case HomeSectionType.tmdbOnTheAirTv:
        return row.id == 'tmdb_on_the_air_tv';
      case HomeSectionType.tmdbTrendingMovieDaily:
        return row.id == 'tmdb_trending_movie_daily';
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return row.id == 'tmdb_trending_movie_weekly';
      case HomeSectionType.tmdbTrendingTvDaily:
        return row.id == 'tmdb_trending_tv_daily';
      case HomeSectionType.tmdbTrendingTvWeekly:
        return row.id == 'tmdb_trending_tv_weekly';
      case HomeSectionType.tmdbTrendingAllWeekly:
        return row.id == 'tmdb_trending_all_weekly';
      case HomeSectionType.mdblistWatchingNow:
        return row.id == 'mdblist_watching_now';
      case HomeSectionType.radarrCalendar:
        return row.id == 'radarr_calendar';
      case HomeSectionType.sonarrCalendar:
        return row.id == 'sonarr_calendar';
      case HomeSectionType.seasonal:
        return row.id == 'seasonal';
      case HomeSectionType.leavingSoon:
        return row.id == leavingSoonRowId;
      case HomeSectionType.recentlyReleased:
        return row.rowType == HomeRowType.recentlyReleased;
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final idx = cfg.type.sinceYouWatchedRow;
        return row.rowType == HomeRowType.latestMedia && row.id == 'sinceYouWatched$idx';
      case HomeSectionType.rewatch:
        return row.rowType == HomeRowType.latestMedia && row.id == 'rewatch';
      // The media bar builds no row of its own.
      case HomeSectionType.mediaBar:
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return false;
    }
  }

  @override
  Future<void> refresh({
    bool preserveExisting = true,
    bool newMediaBar = false,
    bool newSectionsOnly = false,
  }) async {
    if (newMediaBar) {
      unawaited(_mediaBarViewModel.load(force: true));
      // The user asked for a fresh Home, so the libraries are read again too.
      final getIt = GetIt.instance;
      if (getIt.isRegistered<GameLibraryRegistry>()) {
        getIt<GameLibraryRegistry>().invalidate();
      }
      if (getIt.isRegistered<UserViewsRepository>()) {
        getIt<UserViewsRepository>().invalidateViews();
      }
    }
    await load(
      preserveExisting: preserveExisting,
      newSectionsOnly: newSectionsOnly,
    );
  }

  /// Lightweight refresh for returning to home from a pushed route. Viewing or
  /// playing an item changes the resume and next-up rows, time spent away
  /// moves On Now along, and a Keep elsewhere changes Leaving Soon, so this
  /// refetches just those and updates them in place, leaving every other row
  /// (and its pagination, scroll, and focus state) untouched. A full [refresh] still runs on the Home button,
  /// pull-to-refresh, cold start, and periodic refresh.
  Future<void> refreshResumeAndNextUp() async {
    // A full load can start before the server has the playback stop and fetch
    // the old rows, so wait for it to finish and fetch again.
    while (_isLoading) {
      await _loadDone;
    }
    await Future.wait([
      _refreshResumeRows(),
      _refreshOnNowRows(),
      _refreshLeavingSoonRow(),
    ]);
  }

  static bool _isLeavingSoon(HomeSectionConfig c) =>
      c.isBuiltin && c.type == HomeSectionType.leavingSoon;

  /// Whether the server's admin turned Leaving Soon on.
  bool get _leavingSoonSupported =>
      GetIt.instance.isRegistered<PluginSyncService>() &&
      GetIt.instance<PluginSyncService>().externalRowAvailable(
            HomeSectionType.leavingSoon,
          ) ==
          true;

  /// Whether Home shows Leaving Soon: the server's admin turned it on and the
  /// user's Home sections have it on. Kids Mode leaves it out of those, like
  /// every row outside its allow list.
  bool get _leavingSoonOn =>
      _leavingSoonSupported &&
      _prefs.activeHomeSectionConfigs.any(_isLeavingSoon);

  /// [configs] without the Leaving Soon section while the server has the
  /// feature off. It is a normal section otherwise, on by default, that users
  /// can move or hide.
  List<HomeSectionConfig> _withoutLeavingSoonWhenOff(
    List<HomeSectionConfig> configs,
  ) => _leavingSoonSupported
      ? configs
      : configs.where((c) => !_isLeavingSoon(c)).toList();

  /// Counts Leaving Soon refreshes, so an older read that lands after a newer
  /// one can't put a kept title back on the row.
  int _leavingSoonRefreshes = 0;

  /// Reloads the Leaving Soon row, since a title leaves or is kept from other
  /// devices and the web page too. A failed read keeps the row as it was. A row
  /// Home may no longer show, because Kids Mode came on or the server turned
  /// the feature off, is taken off instead.
  Future<void> _refreshLeavingSoonRow() async {
    final refresh = ++_leavingSoonRefreshes;
    if (!_leavingSoonOn) {
      _dropLeavingSoonRow();
      return;
    }
    if (_rows.any((r) => r.id == leavingSoonRowId)) {
      await _refreshRowInPlace(
        leavingSoonRowId,
        () async {
          final fresh = await _fetchLeavingSoonRow(currentAppLocalizations());
          // Throwing keeps the row, the same as a failed read does.
          if (refresh != _leavingSoonRefreshes || !_leavingSoonOn) {
            throw StateError('A newer Leaving Soon refresh took over');
          }
          return fresh;
        },
        (items) => items,
      );
      return;
    }
    await _restoreMissingLeavingSoon(refresh);
  }

  void _dropLeavingSoonRow() {
    _emptySectionIds.remove(leavingSoonRowId);
    _rowOffsets.remove(leavingSoonRowId);
    if (!_rows.any((r) => r.id == leavingSoonRowId)) return;
    _rows = _rows.where((r) => r.id != leavingSoonRowId).toList();
    notifyListeners();
  }

  /// Brings Leaving Soon back when the row is missing: it was left out for
  /// having nothing leaving, or the first read failed, or the server only
  /// turned the feature on after Home loaded. Like On Now, it checks the row on
  /// its own first, so a row that stays empty costs one small request per
  /// return rather than a reload of every empty section.
  Future<void> _restoreMissingLeavingSoon(int refresh) async {
    final HomeRow fresh;
    try {
      fresh = await _fetchLeavingSoonRow(currentAppLocalizations());
    } catch (_) {
      return;
    }
    if (refresh != _leavingSoonRefreshes || !_leavingSoonOn) return;
    if (filterEmptyElements(fresh.items).isEmpty) return;
    await load(preserveExisting: true, newSectionsOnly: true);
  }

  /// Refetches the programs airing now for the On Now rows: the standalone
  /// section and the row inside the Live TV section, which share one fetch.
  Future<void> _refreshOnNowRows() async {
    // A quick second return waits on the request already out rather than
    // sending its own, since an older answer landing last would bring back
    // programs that have ended.
    if (_onNowRefresh case final running?) return running;
    final done = Completer<void>();
    _onNowRefresh = done.future;
    try {
      final ids = [
        for (final row in _rows)
          if ((row.id == 'onNow' || row.id == 'liveTvOnNow') && !row.isLoading)
            row.id,
      ];
      if (ids.isEmpty) {
        await _restoreMissingOnNow();
        return;
      }
      final fresh = _dataSource.loadOnNow(_serverId);
      // Each row handles a failure itself, and this keeps the shared request
      // from surfacing one as uncaught.
      fresh.ignore();
      await Future.wait([
        for (final id in ids)
          _refreshRowInPlace(id, () => fresh, (items) => items),
      ]);
    } finally {
      _onNowRefresh = null;
      done.complete();
    }
  }

  /// Brings On Now back when its section is on but the row was left out for
  /// having nothing airing, e.g. the guide was filled in while the user was
  /// away. Checks for programs first, so a section that stays empty costs one
  /// small request per return. Once there are some, the row is loaded back
  /// in the user's section order.
  Future<void> _restoreMissingOnNow() async {
    final standalone = _prefs.activeHomeSections.contains(
      HomeSectionType.onNow,
    );
    // Inside Live TV, On Now only shows once that section found channels.
    if (!standalone && !_rows.any((row) => row.id == 'liveTv')) return;
    final HomeRow fresh;
    try {
      fresh = await _dataSource.loadOnNow(_serverId);
    } catch (_) {
      return;
    }
    if (filterEmptyElements(fresh.items).isEmpty) return;
    // The standalone section has no row left, so loading only the sections
    // missing from Home puts it back in place and leaves the other rows and
    // their loaded pages alone. The Live TV section keeps its own row, so it
    // takes the same full refresh as the Home button.
    await load(preserveExisting: true, newSectionsOnly: standalone);
  }

  Future<void> _refreshResumeRows() async {
    // A row that came back empty was dropped, so there's no row to refresh in
    // place. Loading it as a new section brings it back once it has items.
    if (const ['resume', 'nextUp', 'resumeAudio'].any(
      (id) => _emptySectionIds.contains(id) && !_rows.any((r) => r.id == id),
    )) {
      await load(preserveExisting: true, newSectionsOnly: true);
      // That load refreshes the merged row too.
      if (_prefs.effectiveMergeContinueWatchingNextUp) return;
    }

    if (_prefs.effectiveMergeContinueWatchingNextUp) {
      // The full load starts a merged fetch of its own, so wait for that first.
      await _bgMerge;
      // Pages loaded before leaving Home are out of date now, so the row
      // starts over from its first page like the separate rows do. Paging
      // after this point still keeps the row.
      _rowsPagedThisLoad.remove('resume');
      await _loadResumeAndNextUpInBackground();
      return;
    }

    if (_bgResumeRefreshInFlight) return;
    _bgResumeRefreshInFlight = true;
    try {
      await Future.wait([
        _refreshRowInPlace(
          'resume',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedResume()
              : _dataSource.loadResume(_serverId),
          _prefs.filterContinueWatching,
        ),
        _refreshRowInPlace(
          'nextUp',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedNextUp()
              : _dataSource.loadNextUp(_serverId),
          _prefs.filterNextUp,
        ),
        _refreshRowInPlace(
          'resumeAudio',
          () => _multiServerEnabled
              ? _multiServerRepo.getAggregatedResumeAudio()
              : _dataSource.loadResumeAudio(_serverId),
          _prefs.filterContinueWatching,
        ),
      ]);
    } finally {
      _bgResumeRefreshInFlight = false;
    }
    _saveRowCache();
    _topShelf.update(_rows);
    _updateIosWidget(playbackOnly: true);
    _watchNext.update(_rows);
    _tvChannels.update();
  }

  void _updateIosWidget({bool playbackOnly = false}) {
    IosWidgetService.scheduleRefresh(
      _dataSource,
      ownerClient: _client,
      ownerUserId: _ownerUserId,
      playbackOnly: playbackOnly,
    );
  }

  /// Refetches the row with [rowId] and replaces it in place, or removes it when
  /// it becomes empty. Does nothing when the row isn't currently present (e.g.
  /// the section is disabled), so it never disturbs the rest of the list.
  Future<void> _refreshRowInPlace(
    String rowId,
    Future<HomeRow> Function() fetch,
    List<AggregatedItem> Function(List<AggregatedItem>) filter,
  ) async {
    if (!_rows.any((r) => r.id == rowId)) return;
    final HomeRow fresh;
    try {
      fresh = await fetch();
    } catch (_) {
      // Transient failure: keep the existing row rather than wiping it.
      return;
    }
    final index = _rows.indexWhere((r) => r.id == rowId);
    if (index < 0) return;
    final items = filterEmptyElements(filter(fresh.items));
    // The row is back to its first page, so paging starts over from there.
    _rowOffsets.remove(rowId);
    _rows = List.of(_rows);
    if (items.isEmpty) {
      _emptySectionIds.add(rowId);
      _rows.removeAt(index);
    } else {
      _emptySectionIds.remove(rowId);
      _rows[index] = _rows[index].copyWith(
        items: items,
        subtitle: fresh.subtitle,
        isLoading: false,
      );
    }
    notifyListeners();
  }

  @override
  Future<void> loadMoreForRow(int rowIndex) async {
    final displayedRows = rows;
    if (rowIndex < 0 || rowIndex >= displayedRows.length) return;
    // Placeholders of sections expected to be empty are hidden, so the index
    // on screen can differ from the one the paging loaders use.
    rowIndex = _rows.indexWhere((row) => row.id == displayedRows[rowIndex].id);
    if (rowIndex < 0) return;
    final row = _rows[rowIndex];
    if (!row.hasMore || _inFlightPagingRowIds.contains(row.id)) return;

    _inFlightPagingRowIds.add(row.id);
    _rowsPagedThisLoad.add(row.id);
    final trace = traceStart('mf.home.pageRow');
    try {
      if (_seerrRows.pages(row)) {
        final paged = await _seerrRows.loadMore(row);
        if (paged != null) _replaceRowById(paged);
        return;
      }

      // The aggregated multi-server rows take no offset, so they keep the
      // paging they already had.
      if (row.id == 'resume' &&
          !_multiServerEnabled &&
          _prefs.effectiveMergeContinueWatchingNextUp) {
        await _loadMoreMergedResume(rowIndex);
        return;
      }

      final pagesAcrossServers =
          _multiServerEnabled && !row.id.startsWith('pluginDynamic:');
      final hide = pagesAcrossServers ? null : _hideFilterFor(row.id);
      // Hidden items are dropped after the server answers, so the first page
      // of these rows used up a full page of the server's list.
      final int currentOffset =
          _rowOffsets[row.id] ?? (hide == null ? row.items.length : _rowPageSize);
      final (List<AggregatedItem> items, int totalCount) result;
      if (pagesAcrossServers) {
        result = await _multiServerRepo.loadMore(row: row);
      } else {
        final other = _otherServerRows[row.id];
        result = await _dataSourceFor(other).loadMore(
          row: row,
          serverId: other?.server.id ?? _serverId,
          offset: currentOffset,
        );
      }
      final nextOffset = currentOffset + _rowPageSize;
      _rowOffsets[row.id] = nextOffset;

      if (hide != null) {
        final seen = <String>{};
        final items = filterEmptyElements(
          hide(result.$1).where((item) => seen.add(item.id)).toList(),
        );
        // Counted from the server's list, so a page that held only hidden
        // items still leads on to the next one. A page that brought nothing
        // ends the row.
        final unread =
            result.$1.length > row.items.length && result.$2 > nextOffset
            ? result.$2 - nextOffset
            : 0;
        _replaceRowById(
          row.copyWith(items: items, totalCount: items.length + unread),
        );
        return;
      }

      final filteredItems = filterEmptyElements(result.$1);
      final isCumulativeRecentRow = row.rowType == HomeRowType.latestMedia ||
          row.rowType == HomeRowType.recentlyReleased;
      final newTotalCount = filteredItems.length <= row.items.length
          ? (isCumulativeRecentRow && result.$2 > filteredItems.length
              ? result.$2
              : filteredItems.length)
          : (result.$2 - (result.$1.length - filteredItems.length));
      _replaceRowById(
        row.copyWith(items: filteredItems, totalCount: newTotalCount),
      );
    } catch (_) {
    } finally {
      _inFlightPagingRowIds.remove(row.id);
      trace?.finish();
    }
  }

  /// The filter for what the user hid from the row with [rowId], or null when
  /// that row can't hide anything.
  List<AggregatedItem> Function(List<AggregatedItem>)? _hideFilterFor(
    String rowId,
  ) => switch (rowId) {
    'nextUp' => _prefs.filterNextUp,
    'resume' || 'resumeAudio' => _prefs.filterContinueWatching,
    _ => null,
  };

  /// Puts a paged [row] back wherever its id sits now. A section that
  /// finished loading during the page request can have moved it.
  void _replaceRowById(HomeRow row) {
    final index = _rows.indexWhere((r) => r.id == row.id);
    if (index < 0) return;
    _rows = List.of(_rows)..[index] = row;
    notifyListeners();
  }

  Future<List<HomeRow>> _loadConfig(HomeSectionConfig cfg, {bool forceRefresh = false}) async {
    if (isSeerrSliderSection(cfg)) return _seerrRows.loadSliderRow(cfg);
    if (cfg.isPluginDynamic) {
      final section = cfg.pluginSection;
      if (section == null || section.isEmpty) return const [];
      final other = _otherServerRows[cfg.stableId];
      final row = await _dataSourceFor(other).loadDynamicSection(
        rowId: cfg.stableId,
        section: section,
        title: cfg.pluginDisplayText ?? section,
        serverId: other?.server.id ?? _serverId,
        additionalData: cfg.pluginAdditionalData,
        pluginSource: cfg.pluginSource,
        forceRefresh: forceRefresh,
      );
      return [row];
    }
    return _loadSection(cfg.type, forceRefresh: forceRefresh);
  }

  /// Kept per server so a collection the user can't open isn't asked for
  /// again on every load.
  final Map<String, RowDataSource> _otherServerSources = {};

  RowDataSource _dataSourceFor(ServerUserSession? other) => other == null
      ? _dataSource
      : _otherServerSources.putIfAbsent(
          other.server.id,
          () => RowDataSource(other.client),
        );

  HomeRow? _placeholderForConfig(HomeSectionConfig cfg) {
    if (cfg.isPluginDynamic) {
      final section = cfg.pluginSection;
      if (section == null || section.isEmpty) return null;
      return HomeRow(
        id: cfg.stableId,
        title: cfg.pluginDisplayText ?? section,
        rowType: HomeRowType.pluginDynamic,
        isLoading: true,
      );
    }
    return _placeholderForSection(cfg.type);
  }

  static Set<String> _duplicateKeysForConfig(HomeSectionConfig cfg) {
    if (cfg.isBuiltin) {
      return _duplicateKeysForBuiltin(cfg.type);
    }
    return const <String>{};
  }

  static Set<String> _duplicateKeysForBuiltin(HomeSectionType type) {
    switch (type) {
      case HomeSectionType.mdblistMostWatchedWeekMovies ||
          HomeSectionType.mdblistMostWatchedWeekShows ||
          HomeSectionType.mdblistMostWatchedYearMovies ||
          HomeSectionType.mdblistMostWatchedYearShows ||
          HomeSectionType.mdblistAnticipatedMovies ||
          HomeSectionType.mdblistAnticipatedShows ||
          HomeSectionType.mdblistStreamingChartsMovies ||
          HomeSectionType.mdblistStreamingChartsShows ||
          HomeSectionType.justwatchTopMovies ||
          HomeSectionType.justwatchTopShows ||
          HomeSectionType.tmdbTrendingAllDaily ||
          HomeSectionType.tmdbKoreanDramas ||
          HomeSectionType.tmdbAnime ||
          HomeSectionType.tmdbNewDigitalMovies ||
          HomeSectionType.tmdbHiddenGems ||
          HomeSectionType.tmdbNetflix ||
          HomeSectionType.tmdbPrimeVideo ||
          HomeSectionType.tmdbDisneyPlus ||
          HomeSectionType.tmdbHboMax ||
          HomeSectionType.tmdbAppleTv ||
          HomeSectionType.tmdbParamountPlus:
        return {type.serializedName};
      case HomeSectionType.latestMedia:
        return const {'latestMedia'};
      case HomeSectionType.recentlyReleased:
        return const {'recentlyReleased'};
      case HomeSectionType.resume:
        return const {'resume'};
      case HomeSectionType.resumeAudio:
        return const {'resumeAudio'};
      case HomeSectionType.resumeBook:
        return const {'resumeBook'};
      case HomeSectionType.nextUp:
        return const {'nextUp'};
      case HomeSectionType.liveTv:
        return const {'liveTv'};
      case HomeSectionType.onNow:
        return const {'onNow'};
      case HomeSectionType.libraryTilesSmall:
        return const {'libraryTiles'};
      case HomeSectionType.libraryButtons:
        return const {'libraryButtons'};
      case HomeSectionType.playlists:
        return const {'playlists'};
      case HomeSectionType.favoriteMovies:
        return const {'favoriteMovies'};
      case HomeSectionType.favoriteSeries:
        return const {'favoriteSeries'};
      case HomeSectionType.favoriteEpisodes:
        return const {'favoriteEpisodes'};
      case HomeSectionType.favoritePeople:
        return const {'favoritePeople'};
      case HomeSectionType.favoriteArtists:
        return const {'favoriteArtists'};
      case HomeSectionType.favoriteMusicVideos:
        return const {'favoriteMusicVideos'};
      case HomeSectionType.favoriteAlbums:
        return const {'favoriteAlbums'};
      case HomeSectionType.favoriteSongs:
        return const {'favoriteSongs'};
      case HomeSectionType.collections:
        return const {'collections'};
      case HomeSectionType.genres:
        return const {'genres'};
      case HomeSectionType.studios:
        return const {'studios'};
      case HomeSectionType.activeRecordings:
        return const {'activeRecordings'};
      case HomeSectionType.seerrShortcuts:
        return const {'seerrShortcuts'};
      case HomeSectionType.seerrRecentRequests:
        return const {'seerrRecentRequests'};
      case HomeSectionType.seerrWatchlist:
        return const {'seerrWatchlist'};
      case HomeSectionType.seerrRecentlyAdded:
        return const {'seerrRecentlyAdded'};
      case HomeSectionType.seerrPopularMovies:
        return const {'seerrPopularMovies'};
      case HomeSectionType.seerrUpcomingMovies:
        return const {'seerrUpcomingMovies'};
      case HomeSectionType.seerrPopularSeries:
        return const {'seerrPopularSeries'};
      case HomeSectionType.seerrUpcomingSeries:
        return const {'seerrUpcomingSeries'};
      case HomeSectionType.seerrTrending:
        return const {'seerrTrending'};
      case HomeSectionType.seerrMovieGenres:
        return const {'seerrMovieGenres'};
      case HomeSectionType.seerrStudios:
        return const {'seerrStudios'};
      case HomeSectionType.seerrSeriesGenres:
        return const {'seerrSeriesGenres'};
      case HomeSectionType.seerrNetworks:
        return const {'seerrNetworks'};
      case HomeSectionType.audioArtists:
        return const {'audioArtists'};
      case HomeSectionType.audioAlbums:
        return const {'audioAlbums'};
      case HomeSectionType.audioPlaylists:
        return const {'audioPlaylists'};
      case HomeSectionType.imdbTop250Movies:
        return const {'imdbTop250Movies'};
      case HomeSectionType.imdbTop250TvShows:
        return const {'imdbTop250TvShows'};
      case HomeSectionType.imdbMostPopularMovies:
        return const {'imdbMostPopularMovies'};
      case HomeSectionType.imdbMostPopularTvShows:
        return const {'imdbMostPopularTvShows'};
      case HomeSectionType.imdbLowestRatedMovies:
        return const {'imdbLowestRatedMovies'};
      case HomeSectionType.tmdbPopularMovies:
        return const {'tmdbPopularMovies'};
      case HomeSectionType.tmdbTopRatedMovies:
        return const {'tmdbTopRatedMovies'};
      case HomeSectionType.tmdbNowPlayingMovies:
        return const {'tmdbNowPlayingMovies'};
      case HomeSectionType.tmdbUpcomingMovies:
        return const {'tmdbUpcomingMovies'};
      case HomeSectionType.tmdbPopularTv:
        return const {'tmdbPopularTv'};
      case HomeSectionType.tmdbTopRatedTv:
        return const {'tmdbTopRatedTv'};
      case HomeSectionType.tmdbAiringTodayTv:
        return const {'tmdbAiringTodayTv'};
      case HomeSectionType.tmdbOnTheAirTv:
        return const {'tmdbOnTheAirTv'};
      case HomeSectionType.tmdbTrendingMovieDaily:
        return const {'tmdbTrendingMovieDaily'};
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return const {'tmdbTrendingMovieWeekly'};
      case HomeSectionType.tmdbTrendingTvDaily:
        return const {'tmdbTrendingTvDaily'};
      case HomeSectionType.tmdbTrendingTvWeekly:
        return const {'tmdbTrendingTvWeekly'};
      case HomeSectionType.tmdbTrendingAllWeekly:
        return const {'tmdbTrendingAllWeekly'};
      case HomeSectionType.mdblistWatchingNow:
        return const {'mdblistWatchingNowEnabled'};
      case HomeSectionType.radarrCalendar:
        return const {'radarrCalendar'};
      case HomeSectionType.sonarrCalendar:
        return const {'sonarrCalendar'};
      case HomeSectionType.seasonal:
        return const {'seasonal'};
      case HomeSectionType.leavingSoon:
        return const {'leavingSoon'};
      case HomeSectionType.sinceYouWatched1:
        return const {'sinceYouWatched1'};
      case HomeSectionType.sinceYouWatched2:
        return const {'sinceYouWatched2'};
      case HomeSectionType.sinceYouWatched3:
        return const {'sinceYouWatched3'};
      case HomeSectionType.sinceYouWatched4:
        return const {'sinceYouWatched4'};
      case HomeSectionType.sinceYouWatched5:
        return const {'sinceYouWatched5'};
      case HomeSectionType.rewatch:
        return const {'rewatch'};
      case HomeSectionType.mediaBar:
      case HomeSectionType.none:
        return const <String>{};
    }
  }

  /// [section] as Home loads it, sorted by [sortBy] and [sortOrder] rather
  /// than the saved sort, so the settings preview can show a sort before
  /// it's picked.
  Future<List<HomeRow>> loadSectionSorted(
    HomeSectionType section, {
    required LibrarySortBy sortBy,
    required SortDirection sortOrder,
    GenresRowItemFilter? genresFilter,
  }) => _loadSection(
    section,
    sort: (sortBy, sortOrder),
    genresFilter: genresFilter,
  );

  Future<List<HomeRow>> _loadSection(
    HomeSectionType section, {
    bool forceRefresh = false,
    (LibrarySortBy, SortDirection)? sort,
    GenresRowItemFilter? genresFilter,
  }) async {
    String sortBy(Preference<LibrarySortBy> saved) =>
        (sort?.$1 ?? _prefs.get<LibrarySortBy>(saved)).apiValue;
    String sortOrder(Preference<SortDirection> saved) =>
        (sort?.$2 ?? _prefs.get<SortDirection>(saved)).apiValue;
    final l10n = currentAppLocalizations();
    final favoritesSortBy = sortBy(UserPreferences.favoritesRowSortBy);
    final favoritesSortOrder = sortOrder(UserPreferences.favoritesRowSortOrder);
    final collectionsSortBy = sortBy(UserPreferences.collectionsRowSortBy);
    final collectionsSortOrder = sortOrder(
      UserPreferences.collectionsRowSortOrder,
    );
    final genresSortBy = sortBy(UserPreferences.genresRowSortBy);
    final genresSortOrder = sortOrder(UserPreferences.genresRowSortOrder);
    final genresItemFilter =
        (genresFilter ??
                _prefs.get<GenresRowItemFilter>(
                  UserPreferences.genresRowItemFilter,
                ))
            .includeItemTypes;
    switch (section) {
      case HomeSectionType.mdblistMostWatchedWeekMovies ||
          HomeSectionType.mdblistMostWatchedWeekShows ||
          HomeSectionType.mdblistMostWatchedYearMovies ||
          HomeSectionType.mdblistMostWatchedYearShows ||
          HomeSectionType.mdblistAnticipatedMovies ||
          HomeSectionType.mdblistAnticipatedShows ||
          HomeSectionType.mdblistStreamingChartsMovies ||
          HomeSectionType.mdblistStreamingChartsShows ||
          HomeSectionType.justwatchTopMovies ||
          HomeSectionType.justwatchTopShows ||
          HomeSectionType.tmdbTrendingAllDaily ||
          HomeSectionType.tmdbKoreanDramas ||
          HomeSectionType.tmdbAnime ||
          HomeSectionType.tmdbNewDigitalMovies ||
          HomeSectionType.tmdbHiddenGems ||
          HomeSectionType.tmdbNetflix ||
          HomeSectionType.tmdbPrimeVideo ||
          HomeSectionType.tmdbDisneyPlus ||
          HomeSectionType.tmdbHboMax ||
          HomeSectionType.tmdbAppleTv ||
          HomeSectionType.tmdbParamountPlus:
        final chart = externalCharts[section]!;
        return _loadChartRow(section, chart.title, section.serializedName, {
          'source': chart.source,
          'type': chart.type,
          'params': {
            ...chart.params,
            if (chart.regional) 'region': ?deviceCountryCode(),
          },
        });
      case HomeSectionType.resume:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedResume()
            : await _dataSource.loadResume(_serverId);
        return [row.copyWith(items: _prefs.filterContinueWatching(row.items))];
      case HomeSectionType.resumeAudio:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedResumeAudio()
            : await _dataSource.loadResumeAudio(_serverId);
        return [row.copyWith(items: _prefs.filterContinueWatching(row.items))];
      case HomeSectionType.nextUp:
        final row = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedNextUp()
            : await _dataSource.loadNextUp(_serverId);
        return [row.copyWith(items: _prefs.filterNextUp(row.items))];
      case HomeSectionType.latestMedia:
        return _multiServerEnabled
            ? await _multiServerRepo.getAggregatedLatestMediaRows()
            : _loadLatestMediaRows();
      case HomeSectionType.playlists:
        final playlistsSortBy = sortBy(UserPreferences.playlistsRowSortBy);
        final playlistsSortOrder = sortOrder(
          UserPreferences.playlistsRowSortOrder,
        );
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedPlaylists(
                  sortBy: playlistsSortBy,
                  sortOrder: playlistsSortOrder,
                )
              : await _dataSource.loadPlaylists(
                  _serverId,
                  sortBy: playlistsSortBy,
                  sortOrder: playlistsSortOrder,
                ),
        ];
      case HomeSectionType.audioArtists:
        final audioSortBy = sortBy(UserPreferences.audioRowsSortBy);
        final audioSortOrder = sortOrder(UserPreferences.audioRowsSortOrder);
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioArtists(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioArtists(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.audioAlbums:
        final audioSortBy = sortBy(UserPreferences.audioRowsSortBy);
        final audioSortOrder = sortOrder(UserPreferences.audioRowsSortOrder);
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioAlbums(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioAlbums(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.audioPlaylists:
        final audioSortBy = sortBy(UserPreferences.audioRowsSortBy);
        final audioSortOrder = sortOrder(UserPreferences.audioRowsSortOrder);
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedAudioPlaylists(
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                )
              : await _dataSource.loadAudioPlaylists(
                  _serverId,
                  sortBy: audioSortBy,
                  sortOrder: audioSortOrder,
                ),
        ];
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        final rowId = _favoriteRowIdForSection(section);
        final itemTypes = FavoriteTypeFilter.fromRowId(rowId).itemTypes;
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedFavorites(
                  rowId: rowId,
                  includeItemTypes: itemTypes,
                  sortBy: favoritesSortBy,
                  sortOrder: favoritesSortOrder,
                )
              : await _dataSource.loadFavorites(
                  _serverId,
                  rowId: rowId,
                  includeItemTypes: itemTypes,
                  sortBy: favoritesSortBy,
                  sortOrder: favoritesSortOrder,
                ),
        ];
      case HomeSectionType.collections:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedCollections(
                  sortBy: collectionsSortBy,
                  sortOrder: collectionsSortOrder,
                )
              : await _dataSource.loadCollections(
                  _serverId,
                  sortBy: collectionsSortBy,
                  sortOrder: collectionsSortOrder,
                ),
        ];
      case HomeSectionType.genres:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedGenres(
                  sortBy: genresSortBy,
                  sortOrder: genresSortOrder,
                  includeItemTypes: genresItemFilter,
                )
              : await _dataSource.loadGenres(
                  _serverId,
                  sortBy: genresSortBy,
                  sortOrder: genresSortOrder,
                  includeItemTypes: genresItemFilter,
                ),
        ];
      case HomeSectionType.studios:
        final studiosSortBy = sortBy(UserPreferences.studiosRowSortBy);
        final studiosSortOrder = sortOrder(UserPreferences.studiosRowSortOrder);
        final selectedIds = _prefs.get(UserPreferences.studiosRowSelectedIds);
        final logoUrls = GetIt.instance<TmdbRepository>().getStudioLogoUrls();
        final studiosRow = _multiServerEnabled
            ? await _multiServerRepo.getAggregatedStudios(
                sortBy: studiosSortBy,
                sortOrder: studiosSortOrder,
                selectedIds: selectedIds,
                title: l10n.studios,
              )
            : await _dataSource.loadStudios(
                _serverId,
                sortBy: studiosSortBy,
                sortOrder: studiosSortOrder,
                selectedIds: selectedIds,
                title: l10n.studios,
              );
        attachStudioLogoUrls(studiosRow.items, await logoUrls);
        return [studiosRow];
      case HomeSectionType.libraryTilesSmall:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedLibraryTiles(
                  rowType: HomeRowType.libraryTiles,
                )
              : await _dataSource.loadLibraryTiles(
                  _serverId,
                  HomeRowType.libraryTiles,
                ),
        ];
      case HomeSectionType.libraryButtons:
        return [
          _multiServerEnabled
              ? await _multiServerRepo.getAggregatedLibraryTiles(
                  rowType: HomeRowType.libraryTilesSmall,
                )
              : await _dataSource.loadLibraryTiles(
                  _serverId,
                  HomeRowType.libraryTilesSmall,
                ),
        ];
      case HomeSectionType.liveTv:
        try {
          if (!await _dataSource.hasLiveTvChannels()) return [];
        } catch (_) {
          return [];
        }
        final rows = <HomeRow>[
          HomeRow(
            id: 'liveTv',
            title: l10n.liveTv,
            rowType: HomeRowType.liveTv,
            items: const [],
          ),
        ];
        try {
          // The standalone On Now section shows this row in its own spot.
          if (!_prefs.activeHomeSections.contains(HomeSectionType.onNow)) {
            final onNow = await _dataSource.loadOnNow(_serverId);
            if (onNow.items.isNotEmpty) rows.add(onNow);
          }
          final favorites = await _dataSource.loadFavoritesChannels(_serverId);
          if (favorites.items.isNotEmpty) rows.add(favorites);
        } catch (_) {}
        return rows;
      case HomeSectionType.onNow:
        if (!await _dataSource.hasLiveTvChannels()) return [];
        return [(await _dataSource.loadOnNow(_serverId)).copyWith(id: 'onNow')];
      case HomeSectionType.activeRecordings:
        return [
          HomeRow(
            id: 'activeRecordings',
            title: l10n.activeRecordings,
            rowType: HomeRowType.activeRecordings,
          ),
        ];
      case HomeSectionType.mediaBar:
        _mediaBarViewModel.load();
        return [];
      case HomeSectionType.seerrShortcuts ||
          HomeSectionType.seerrRecentRequests ||
          HomeSectionType.seerrWatchlist ||
          HomeSectionType.seerrRecentlyAdded ||
          HomeSectionType.seerrPopularMovies ||
          HomeSectionType.seerrUpcomingMovies ||
          HomeSectionType.seerrPopularSeries ||
          HomeSectionType.seerrUpcomingSeries ||
          HomeSectionType.seerrTrending ||
          HomeSectionType.seerrMovieGenres ||
          HomeSectionType.seerrStudios ||
          HomeSectionType.seerrSeriesGenres ||
          HomeSectionType.seerrNetworks:
        return _seerrRows.load(section.seerrRowType!, l10n);
      case HomeSectionType.radarrCalendar:
        return _loadRadarrCalendarRow(forceRefresh: forceRefresh);
      case HomeSectionType.sonarrCalendar:
        return _loadSonarrCalendarRow(forceRefresh: forceRefresh);
      case HomeSectionType.imdbTop250Movies:
        return _loadImdbRow(
          HomeSectionType.imdbTop250Movies,
          l10n.imdbTop250Movies,
          'imdb_top_250_movies',
        );
      case HomeSectionType.imdbTop250TvShows:
        return _loadImdbRow(
          HomeSectionType.imdbTop250TvShows,
          l10n.imdbTop250TvShows,
          'imdb_top_250_tv_shows',
        );
      case HomeSectionType.imdbMostPopularMovies:
        return _loadImdbRow(
          HomeSectionType.imdbMostPopularMovies,
          l10n.imdbMostPopularMovies,
          'imdb_most_popular_movies',
        );
      case HomeSectionType.imdbMostPopularTvShows:
        return _loadImdbRow(
          HomeSectionType.imdbMostPopularTvShows,
          l10n.imdbMostPopularTvShows,
          'imdb_most_popular_tv_shows',
        );
      case HomeSectionType.imdbLowestRatedMovies:
        return _loadImdbRow(
          HomeSectionType.imdbLowestRatedMovies,
          l10n.imdbLowestRatedMovies,
          'imdb_lowest_rated_movies',
        );
      case HomeSectionType.tmdbPopularMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbPopularMovies, 'Popular Movies', 'tmdb_popular_movies');
      case HomeSectionType.tmdbTopRatedMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbTopRatedMovies, 'Top Rated Movies', 'tmdb_top_rated_movies');
      case HomeSectionType.tmdbNowPlayingMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbNowPlayingMovies, 'Now Playing Movies', 'tmdb_now_playing_movies');
      case HomeSectionType.tmdbUpcomingMovies:
        return _loadTmdbChartRow(HomeSectionType.tmdbUpcomingMovies, 'Upcoming Movies', 'tmdb_upcoming_movies');
      case HomeSectionType.tmdbPopularTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbPopularTv, 'Popular TV', 'tmdb_popular_tv');
      case HomeSectionType.tmdbTopRatedTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbTopRatedTv, 'Top Rated TV', 'tmdb_top_rated_tv');
      case HomeSectionType.tmdbAiringTodayTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbAiringTodayTv, 'Airing Today TV', 'tmdb_airing_today_tv');
      case HomeSectionType.tmdbOnTheAirTv:
        return _loadTmdbChartRow(HomeSectionType.tmdbOnTheAirTv, 'On The Air TV', 'tmdb_on_the_air_tv');
      case HomeSectionType.tmdbTrendingMovieDaily:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingMovieDaily, 'Trending Movies (Daily)', 'tmdb_trending_movie_daily');
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingMovieWeekly, 'Trending Movies (Weekly)', 'tmdb_trending_movie_weekly');
      case HomeSectionType.tmdbTrendingTvDaily:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingTvDaily, 'Trending TV (Daily)', 'tmdb_trending_tv_daily');
      case HomeSectionType.tmdbTrendingTvWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingTvWeekly, 'Trending TV (Weekly)', 'tmdb_trending_tv_weekly');
      case HomeSectionType.tmdbTrendingAllWeekly:
        return _loadTmdbChartRow(HomeSectionType.tmdbTrendingAllWeekly, 'Trending All (Weekly)', 'tmdb_trending_all_weekly');
      case HomeSectionType.mdblistWatchingNow:
        return _loadMdblistWatchingNowRow(l10n);
      case HomeSectionType.recentlyReleased:
        return _loadRecentlyReleasedRow();
      case HomeSectionType.seasonal:
        return _loadSeasonalRow(l10n, forceRefresh: forceRefresh);
      case HomeSectionType.leavingSoon:
        return _fetchLeavingSoonRow(l10n).then((row) {
          // A return refresh still out started before this answer, so its
          // reply must not replace what this load is about to apply.
          _leavingSoonRefreshes++;
          return [row];
        });
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final rowIndex = section.sinceYouWatchedRow;
        final row = await _dataSource.loadSinceYouWatchedRow(_serverId, rowIndex);
        return [row];
      case HomeSectionType.rewatch:
        final row = await _dataSource.loadRewatchRow(_serverId);
        return [row];
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return [];
    }
  }

  Future<List<HomeRow>> _loadLatestMediaRows() {
    return _loadRecentRows(
      load: (lib, type) =>
          _dataSource.loadLatestMedia(lib.id, lib.name, _serverId, type),
      sortKey: latestAddedDate,
      idPrefix: 'latest',
      rowType: HomeRowType.latestMedia,
      mergedTitle: (l10n, descriptor) => l10n.latestLibraryName(descriptor),
    );
  }

  Future<List<HomeRow>> _loadRecentlyReleasedRow() {
    return _loadRecentRows(
      load: (lib, type) =>
          _dataSource.loadRecentlyReleased(lib.id, lib.name, _serverId, type),
      sortKey: _premiereDateOf,
      idPrefix: 'recently_released',
      rowType: HomeRowType.recentlyReleased,
      mergedTitle: (l10n, descriptor) =>
          l10n.recentlyReleasedLibraryName(descriptor),
    );
  }

  /// One row per library, or one row per media kind when the user has asked for
  /// libraries of a kind to be merged.
  Future<List<HomeRow>> _loadRecentRows({
    required Future<HomeRow> Function(AggregatedLibrary lib, String type) load,
    required DateTime? Function(AggregatedItem item) sortKey,
    required String idPrefix,
    required HomeRowType rowType,
    required String Function(AppLocalizations l10n, String descriptor)
        mergedTitle,
  }) async {
    final viewsRepo = GetIt.instance<UserViewsRepository>();
    final viewsFuture = viewsRepo.getAllViewsIncludingHidden();
    final configFuture = viewsRepo
        .cachedUserConfiguration()
        .then<Set<String>>((config) => config.latestItemsExcludes.toSet())
        .catchError((_) => const <String>{});

    final views = await viewsFuture;
    final Set<String> latestExcludes = await configFuture;
    if (GetIt.instance.isRegistered<GameLibraryRegistry>()) {
      await GetIt.instance<GameLibraryRegistry>().refresh();
    }

    bool isGames(AggregatedLibrary lib) =>
        isGameLibrary(lib.id, lib.collectionType, lib.name);

    // In Kids Mode games are only reachable through My Games.
    final kidsMode = _prefs.get(UserPreferences.kidsModeEnabled);
    final filteredViews = views.where((lib) {
      final collectionType = lib.collectionType.toLowerCase();
      if (collectionType == 'playlists' ||
          collectionType == 'boxsets' ||
          collectionType == 'livetv' ||
          (kidsMode && isGames(lib))) {
        return false;
      }
      return !latestExcludes.contains(lib.id);
    }).toList();

    Future<HomeRow?> rowFor(AggregatedLibrary lib) async {
      try {
        if (isGames(lib)) {
          return await _loadGameRow(
            lib,
            id: '${idPrefix}_${lib.id}',
            title: mergedTitle(currentAppLocalizations(), lib.name),
            rowType: rowType,
          );
        }
        return await load(lib, lib.collectionType.toLowerCase());
      } catch (_) {
        return null;
      }
    }

    if (!_prefs.get(UserPreferences.mergeRecentRowsByType)) {
      final resolved = await Future.wait(filteredViews.map(rowFor));
      return resolved
          .whereType<HomeRow>()
          .where((row) => row.items.isNotEmpty)
          .toList();
    }

    // Game rows hold games, not media, so they never merge with a library's.
    final gameRows = Future.wait(filteredViews.where(isGames).map(rowFor));
    final grouped = <String, List<AggregatedLibrary>>{};
    for (final lib in filteredViews.where((lib) => !isGames(lib))) {
      grouped.putIfAbsent(lib.collectionType.toLowerCase(), () => []).add(lib);
    }

    final l10n = currentAppLocalizations();
    final mergedRows = <HomeRow>[];
    for (final entry in grouped.entries) {
      final collectionType = entry.key;
      final loadedRows = (await Future.wait(entry.value.map(rowFor)))
          .whereType<HomeRow>();

      // The same title can sit in more than one library, so it is kept once.
      final seenIds = <String>{};
      final allItems = [
        for (final item in mergeNewestFirst([
          for (final row in loadedRows) row.items,
        ], sortKey))
          if (seenIds.add(item.id)) item,
      ];
      if (allItems.isEmpty) continue;

      // Trimmed to the same length a single library row gets, so merging
      // changes what a row holds rather than how big it is.
      final items = normalizeLatestMediaItems(
        allItems,
        collectionType: collectionType,
        limit: _mergedRowItemLimit,
        hideWatched: _prefs.get(UserPreferences.hideWatchedInRecentRows),
      );
      if (items.isEmpty) continue;

      mergedRows.add(
        HomeRow(
          id: '$mergedTypeRowIdPrefix${idPrefix}_$collectionType',
          title: mergedTitle(
            l10n,
            genericDescriptorForCollectionType(l10n, collectionType),
          ),
          items: items,
          rowType: rowType,
          // Everything the row will ever hold is already here.
          totalCount: items.length,
          isAudio: collectionType == 'music',
        ),
      );
    }

    return [
      ...mergedRows,
      ...(await gameRows).whereType<HomeRow>().where((row) => row.items.isNotEmpty),
    ];
  }

  /// A game library's recent row comes from Moonbase, since the server
  /// itself can't see the games. A server without the route leaves it out.
  Future<HomeRow?> _loadGameRow(
    AggregatedLibrary lib, {
    required String id,
    required String title,
    required HomeRowType rowType,
  }) async {
    final gamesApi = _client.gamesApi;
    if (gamesApi == null) return null;
    final games = await gamesApi.getRecentGames(
      lib.id,
      released: rowType == HomeRowType.recentlyReleased,
    );
    final items = [for (final game in games) gameHomeItem(game, lib.id, _serverId)];
    return HomeRow(
      id: id,
      title: title,
      items: items,
      rowType: rowType,
      totalCount: items.length,
    );
  }

  static DateTime? _parseDate(dynamic value) => parseServerDate(value);

  /// Release date, falling back to the production year and then to when the
  /// item was added, so an item missing one still lands somewhere sensible.
  static DateTime? _premiereDateOf(AggregatedItem item) {
    final premiere = _parseDate(item.rawData['PremiereDate']);
    if (premiere != null) return premiere;
    final year = item.rawData['ProductionYear'];
    if (year is int) return DateTime(year);
    return _parseDate(item.rawData['DateCreated']);
  }

  HomeRow? _placeholderForSection(HomeSectionType section) {
    final l10n = currentAppLocalizations();
    switch (section) {
      case HomeSectionType.mdblistMostWatchedWeekMovies ||
          HomeSectionType.mdblistMostWatchedWeekShows ||
          HomeSectionType.mdblistMostWatchedYearMovies ||
          HomeSectionType.mdblistMostWatchedYearShows ||
          HomeSectionType.mdblistAnticipatedMovies ||
          HomeSectionType.mdblistAnticipatedShows ||
          HomeSectionType.mdblistStreamingChartsMovies ||
          HomeSectionType.mdblistStreamingChartsShows ||
          HomeSectionType.justwatchTopMovies ||
          HomeSectionType.justwatchTopShows ||
          HomeSectionType.tmdbTrendingAllDaily ||
          HomeSectionType.tmdbKoreanDramas ||
          HomeSectionType.tmdbAnime ||
          HomeSectionType.tmdbNewDigitalMovies ||
          HomeSectionType.tmdbHiddenGems ||
          HomeSectionType.tmdbNetflix ||
          HomeSectionType.tmdbPrimeVideo ||
          HomeSectionType.tmdbDisneyPlus ||
          HomeSectionType.tmdbHboMax ||
          HomeSectionType.tmdbAppleTv ||
          HomeSectionType.tmdbParamountPlus:
        return HomeRow(
          id: section.serializedName,
          title: externalCharts[section]!.title,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.resume:
        return HomeRow(
          id: 'resume',
          title: l10n.continueWatching,
          rowType: HomeRowType.resume,
          isLoading: true,
        );
      case HomeSectionType.resumeAudio:
        return HomeRow(
          id: 'resumeAudio',
          title: l10n.continueListening,
          rowType: HomeRowType.resumeAudio,
          isLoading: true,
        );
      case HomeSectionType.nextUp:
        return HomeRow(
          id: 'nextUp',
          title: l10n.nextUp,
          rowType: HomeRowType.nextUp,
          isLoading: true,
        );
      case HomeSectionType.latestMedia:
        return HomeRow(
          id: 'latestMedia',
          title: l10n.latestMedia,
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.playlists:
        return HomeRow(
          id: 'playlists',
          title: l10n.playlists,
          rowType: HomeRowType.playlists,
          isLoading: true,
        );
      case HomeSectionType.audioArtists:
        return HomeRow(
          id: 'audioArtists',
          title: l10n.artists,
          rowType: HomeRowType.audioArtists,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.audioAlbums:
        return HomeRow(
          id: 'audioAlbums',
          title: l10n.albums,
          rowType: HomeRowType.audioAlbums,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.audioPlaylists:
        return HomeRow(
          id: 'audioPlaylists',
          title: l10n.audioPlaylists,
          rowType: HomeRowType.audioPlaylists,
          isLoading: true,
          isAudio: true,
        );
      case HomeSectionType.favoriteMovies:
      case HomeSectionType.favoriteSeries:
      case HomeSectionType.favoriteEpisodes:
      case HomeSectionType.favoritePeople:
      case HomeSectionType.favoriteArtists:
      case HomeSectionType.favoriteMusicVideos:
      case HomeSectionType.favoriteAlbums:
      case HomeSectionType.favoriteSongs:
        return HomeRow(
          id: _favoriteRowIdForSection(section),
          title: l10n.favorites,
          rowType: HomeRowType.favorites,
          isLoading: true,
        );
      case HomeSectionType.collections:
        return HomeRow(
          id: 'collections',
          title: l10n.collections,
          rowType: HomeRowType.collections,
          isLoading: true,
        );
      case HomeSectionType.genres:
        return HomeRow(
          id: 'genres',
          title: l10n.genres,
          rowType: HomeRowType.genres,
          isLoading: true,
        );
      case HomeSectionType.studios:
        return HomeRow(
          id: 'studios',
          title: l10n.studios,
          rowType: HomeRowType.studios,
          isLoading: true,
        );
      case HomeSectionType.libraryTilesSmall:
        return HomeRow(
          id: 'libraryTiles',
          title: l10n.myMedia,
          rowType: HomeRowType.libraryTiles,
          isLoading: true,
        );
      case HomeSectionType.libraryButtons:
        return HomeRow(
          id: 'libraryTilesSmall',
          title: l10n.myMedia,
          rowType: HomeRowType.libraryTilesSmall,
          isLoading: true,
        );
      case HomeSectionType.seerrRecentRequests:
        return HomeRow(
          id: 'seerr_recent_requests',
          title: l10n.recentRequests,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrWatchlist:
        return HomeRow(
          id: 'seerr_watchlist',
          title: l10n.yourWatchlist,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrRecentlyAdded:
        return HomeRow(
          id: 'seerr_recently_added',
          title: l10n.recentlyAdded,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrPopularMovies:
        return HomeRow(
          id: 'seerr_popular_movies',
          title: l10n.popularMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrUpcomingMovies:
        return HomeRow(
          id: 'seerr_upcoming_movies',
          title: l10n.upcomingMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrPopularSeries:
        return HomeRow(
          id: 'seerr_popular_series',
          title: l10n.popularSeries,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrUpcomingSeries:
        return HomeRow(
          id: 'seerr_upcoming_series',
          title: l10n.upcomingSeries,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrShortcuts:
        return _seerrRows.shortcutsRow(l10n);
      case HomeSectionType.seerrTrending:
        return HomeRow(
          id: 'seerr_trending',
          title: l10n.trending,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrMovieGenres:
        return HomeRow(
          id: 'seerr_movie_genres',
          title: l10n.movieGenres,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrStudios:
        return HomeRow(
          id: 'seerr_studios',
          title: l10n.studios,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrSeriesGenres:
        return HomeRow(
          id: 'seerr_series_genres',
          title: l10n.seriesGenres,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seerrNetworks:
        return HomeRow(
          id: 'seerr_networks',
          title: l10n.networks,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.radarrCalendar:
        return HomeRow(
          id: 'radarr_calendar',
          title: 'Upcoming Movies (Radarr)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.sonarrCalendar:
        return HomeRow(
          id: 'sonarr_calendar',
          title: 'Upcoming TV Shows (Sonarr)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbTop250Movies:
        return HomeRow(
          id: 'imdb_top_250_movies',
          title: l10n.imdbTop250Movies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbTop250TvShows:
        return HomeRow(
          id: 'imdb_top_250_tv_shows',
          title: l10n.imdbTop250TvShows,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbMostPopularMovies:
        return HomeRow(
          id: 'imdb_most_popular_movies',
          title: l10n.imdbMostPopularMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbMostPopularTvShows:
        return HomeRow(
          id: 'imdb_most_popular_tv_shows',
          title: l10n.imdbMostPopularTvShows,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.imdbLowestRatedMovies:
        return HomeRow(
          id: 'imdb_lowest_rated_movies',
          title: l10n.imdbLowestRatedMovies,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbPopularMovies:
        return HomeRow(
          id: 'tmdb_popular_movies',
          title: 'Popular Movies',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTopRatedMovies:
        return HomeRow(
          id: 'tmdb_top_rated_movies',
          title: 'Top Rated Movies',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbNowPlayingMovies:
        return HomeRow(
          id: 'tmdb_now_playing_movies',
          title: 'Now Playing Movies',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbUpcomingMovies:
        return HomeRow(
          id: 'tmdb_upcoming_movies',
          title: 'Upcoming Movies',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbPopularTv:
        return HomeRow(
          id: 'tmdb_popular_tv',
          title: 'Popular TV',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTopRatedTv:
        return HomeRow(
          id: 'tmdb_top_rated_tv',
          title: 'Top Rated TV',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbAiringTodayTv:
        return HomeRow(
          id: 'tmdb_airing_today_tv',
          title: 'Airing Today TV',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbOnTheAirTv:
        return HomeRow(
          id: 'tmdb_on_the_air_tv',
          title: 'On The Air TV',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingMovieDaily:
        return HomeRow(
          id: 'tmdb_trending_movie_daily',
          title: 'Trending Movies (Daily)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingMovieWeekly:
        return HomeRow(
          id: 'tmdb_trending_movie_weekly',
          title: 'Trending Movies (Weekly)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingTvDaily:
        return HomeRow(
          id: 'tmdb_trending_tv_daily',
          title: 'Trending TV (Daily)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingTvWeekly:
        return HomeRow(
          id: 'tmdb_trending_tv_weekly',
          title: 'Trending TV (Weekly)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.tmdbTrendingAllWeekly:
        return HomeRow(
          id: 'tmdb_trending_all_weekly',
          title: 'Trending All (Weekly)',
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.mdblistWatchingNow:
        return HomeRow(
          id: 'mdblist_watching_now',
          title: l10n.mdblistWatchingNow,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.seasonal:
        return HomeRow(
          id: 'seasonal',
          title: l10n.seasonalRow,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.leavingSoon:
        return HomeRow(
          id: leavingSoonRowId,
          title: l10n.leavingSoon,
          rowType: HomeRowType.pluginDynamic,
          isLoading: true,
        );
      case HomeSectionType.onNow:
        return HomeRow(
          id: 'onNow',
          title: l10n.onNow,
          rowType: HomeRowType.liveTvOnNow,
          isLoading: true,
        );
      case HomeSectionType.liveTv:
        return HomeRow(
          id: 'liveTv',
          title: l10n.liveTv,
          rowType: HomeRowType.liveTv,
          isLoading: true,
        );
      case HomeSectionType.recentlyReleased:
        return HomeRow(
          id: 'recentlyReleased',
          title: l10n.recentlyReleased,
          rowType: HomeRowType.recentlyReleased,
          isLoading: true,
        );
      case HomeSectionType.sinceYouWatched1:
      case HomeSectionType.sinceYouWatched2:
      case HomeSectionType.sinceYouWatched3:
      case HomeSectionType.sinceYouWatched4:
      case HomeSectionType.sinceYouWatched5:
        final index = section.sinceYouWatchedRow;
        return HomeRow(
          id: 'sinceYouWatched$index',
          title: 'Since you watched',
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.rewatch:
        return HomeRow(
          id: 'rewatch',
          title: 'Rewatch',
          rowType: HomeRowType.latestMedia,
          isLoading: true,
        );
      case HomeSectionType.mediaBar:
      case HomeSectionType.activeRecordings:
      case HomeSectionType.resumeBook:
      case HomeSectionType.none:
        return null;
    }
  }

  static String _favoriteRowIdForSection(HomeSectionType type) {
    return switch (type) {
      HomeSectionType.favoriteMovies => 'favorites_movies',
      HomeSectionType.favoriteSeries => 'favorites_series',
      HomeSectionType.favoriteEpisodes => 'favorites_episodes',
      HomeSectionType.favoritePeople => 'favorites_people',
      HomeSectionType.favoriteArtists => 'favorites_artists',
      HomeSectionType.favoriteMusicVideos => 'favorites_musicvideos',
      HomeSectionType.favoriteAlbums => 'favorites_albums',
      HomeSectionType.favoriteSongs => 'favorites_songs',
      _ => 'favorites',
    };
  }

  Future<void> _loadResumeAndNextUpInBackground() {
    if (_bgMergeInFlight) return Future<void>.value();
    _bgMergeInFlight = true;
    return _bgMerge = () async {
      try {
        // Fetched side by side but tolerated separately. A server that is
        // slow to answer one of these must not take the other down with it,
        // which would leave the merged row empty and drop it from the home
        // screen.
        if (_multiServerEnabled) {
          final resumeFuture = _loadRowOrNull(
            'resume',
            () => _multiServerRepo.getAggregatedResume(),
          );
          final nextUpFuture = _loadRowOrNull(
            'next up',
            () => _multiServerRepo.getAggregatedNextUp(),
          );
          _applyMergedResumeRows(await resumeFuture, await nextUpFuture);
        } else {
          final resumeFuture = _loadRowOrNull(
            'resume',
            () => _dataSource.loadResume(_serverId),
          );
          final nextUpFuture = _loadRowOrNull(
            'next up',
            () => _dataSource.loadNextUp(_serverId),
          );
          _applyMergedResumeRows(await resumeFuture, await nextUpFuture);
        }
      } catch (e) {
        debugPrint('[Home] Merged resume and next up load failed: $e');
      } finally {
        _bgMergeInFlight = false;
      }
    }();
  }

  static String _lastPlayedOf(AggregatedItem item) =>
      item.rawData['UserData']?['LastPlayedDate'] as String? ?? '';

  /// Newest first by when the user last played the item.
  static int _byLastPlayedDate(AggregatedItem a, AggregatedItem b) =>
      _lastPlayedOf(b).compareTo(_lastPlayedOf(a));

  /// [existing] with the unseen items of [incoming] appended. The first id
  /// wins, so Continue Watching keeps an episode Next Up also offers, unless
  /// that copy has no last played date and a later one does. Emby's Resume
  /// repeats Next Up episodes without one.
  ///
  /// The row is never sorted as a whole. A Next Up episode carries the last
  /// played date of its series, so it would sort in among items the viewer
  /// has already scrolled past and slide the row under them.
  @visibleForTesting
  static List<AggregatedItem> appendNewArrivals(
    List<AggregatedItem> existing,
    List<AggregatedItem> incoming,
  ) {
    final seen = {for (final item in existing) item.id};
    final added = <String, AggregatedItem>{};
    for (final item in incoming) {
      if (seen.contains(item.id)) continue;
      final kept = added[item.id];
      if (kept == null ||
          (_lastPlayedOf(kept).isEmpty && _lastPlayedOf(item).isNotEmpty)) {
        added[item.id] = item;
      }
    }
    final arrivals = added.values.toList()..sort(_byLastPlayedDate);
    return [...existing, ...arrivals];
  }

  /// Returns null rather than throwing, so a caller merging several sources
  /// can keep the ones that answered. The failure is logged because a merged
  /// row that quietly loses one of its sources looks the same as a server with
  /// nothing to offer, which makes the difference impossible to report.
  static Future<HomeRow?> _loadRowOrNull(
    String label,
    Future<HomeRow> Function() load,
  ) async {
    try {
      return await load();
    } catch (e) {
      debugPrint('[Home] Failed to load $label for the merged row: $e');
      return null;
    }
  }

  /// Merges a fresh first page of Continue Watching and Next Up into the
  /// resume row, deduped the way [appendNewArrivals] does it.
  void _applyMergedResumeRows(HomeRow? resumeRow, HomeRow? nextUpRow) {
    if (resumeRow == null && nextUpRow == null) return;
    _updateIosWidget(playbackOnly: true);
    final sorted = appendNewArrivals(const [], [
      ..._prefs.filterContinueWatching(resumeRow?.items ?? const []),
      ..._prefs.filterNextUp(nextUpRow?.items ?? const []),
    ]);
    final existing = _rows.firstWhereOrNull((r) => r.id == 'resume');
    if (existing != null &&
        keepsPagedRow(
          pagedDuringLoad: _rowsPagedThisLoad.contains('resume'),
          existingItemCount: existing.items.length,
          freshItemCount: sorted.length,
        )) {
      return;
    }
    // Each source contributed its first page, and the merged item count can't
    // stand in for a per source offset, so the paging cursor starts at one
    // page no matter how many unique items the merge kept.
    _rowOffsets['resume'] = _rowPageSize;
    _applyMergedResumeResult(
      sorted,
      totalCount: (resumeRow?.totalCount ?? 0) + (nextUpRow?.totalCount ?? 0),
    );
  }

  void _applyMergedResumeResult(
    List<AggregatedItem> mergedItems, {
    int? totalCount,
  }) {
    final resumeIndex = _rows.indexWhere((r) => r.id == 'resume');
    if (resumeIndex < 0) return;
    _rows = List.of(_rows);
    if (mergedItems.isEmpty) {
      _emptySectionIds.add('resume');
      _rows.removeAt(resumeIndex);
    } else {
      _emptySectionIds.remove('resume');
      _rows[resumeIndex] = _rows[resumeIndex].copyWith(
        items: mergedItems,
        isLoading: false,
        totalCount: totalCount ?? _rows[resumeIndex].totalCount,
      );
    }
    notifyListeners();
    _saveRowCache();
    _watchNext.update(_rows);
    _tvChannels.update();
  }

  /// The merged row draws on two endpoints, so it pages both at the same offset
  /// and appends what comes back. Each source is walked in full and the dedupe
  /// only drops what is already on screen, so nothing gets skipped. The counts
  /// the two report overlap, so a page that adds nothing new closes the row.
  Future<void> _loadMoreMergedResume(int rowIndex) async {
    final row = _rows[rowIndex];
    final offset = _rowOffsets[row.id] ?? row.items.length;

    final resumeFuture = _loadRowOrNull(
      'resume',
      () => _dataSource.loadResume(_serverId, startIndex: offset),
    );
    final nextUpFuture = _loadRowOrNull(
      'next up',
      () => _dataSource.loadNextUp(_serverId, startIndex: offset),
    );
    final resumeRow = await resumeFuture;
    final nextUpRow = await nextUpFuture;
    if (resumeRow == null && nextUpRow == null) return;
    _rowOffsets[row.id] = offset + _rowPageSize;

    final appended = appendNewArrivals(row.items, [
      ..._prefs.filterContinueWatching(resumeRow?.items ?? const []),
      ..._prefs.filterNextUp(nextUpRow?.items ?? const []),
    ]);
    final addedNothing = appended.length == row.items.length;

    final items = filterEmptyElements(appended);
    final index = _rows.indexWhere((r) => r.id == row.id);
    if (index < 0) return;
    _rows = List.of(_rows);
    _rows[index] = _rows[index].copyWith(
      items: items,
      totalCount: addedNothing ? items.length : null,
    );
    notifyListeners();
  }

  /// The cards of an IMDb or TMDB chart row: outside entries, with the titles
  /// the library has swapped for their library copies.
  Future<List<AggregatedItem>> _externalListCards(
    List<ImdbExternalListItem> items,
  ) => _dataSource.withLibraryCopies(_serverId, [
    for (final item in items)
      AggregatedItem(
        id: item.imdbId.isNotEmpty ? item.imdbId : item.tmdbId,
        serverId: 'seerr',
        rawData: {
          ...item.cardData,
          'CommunityRating': item.rating,
          'Popularity': item.popularity,
        },
      ),
  ]);

  Future<List<HomeRow>> _loadImdbRow(
    HomeSectionType sectionType,
    String title,
    String rowId,
  ) async {
    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final config = HomeSectionConfig.pluginDynamic(
        serverId: 'seerr', // placeholder
        pluginSection: rowId,
        pluginDisplayText: title,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode({
          'source': 'imdb',
          'type': rowId,
        }),
      );

      var items = await customService.loadCustomRowFromCache(
        config,
        maxAge: CustomExternalListsService.cacheMaxAge,
      );
      if (items.isEmpty) {
        items = await customService.fetchCustomRow(config);
      }

      if (items.isEmpty) {
        return const [];
      }

      final aggregatedItems = await _externalListCards(items);

      return [
        HomeRow(
          id: rowId,
          title: title,
          rowType: HomeRowType.pluginDynamic,
          items: applyExternalRowSort(
            withoutUnratedOrBlockedItems(aggregatedItems),
            _prefs.get(UserPreferences.imdbRowsSortBy),
            _prefs.get(UserPreferences.imdbRowsSortOrder),
          ),
        )
      ];
    } catch (e) {
      debugPrint('[ImdbRow] Failed to load IMDb row $sectionType: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> _loadTmdbChartRow(
    HomeSectionType sectionType,
    String title,
    String rowId,
  ) => _loadChartRow(sectionType, title, rowId, {
    'source': 'tmdb_chart',
    'type': tmdbChartPaths[sectionType] ?? 'movie/popular',
  });

  /// A row of an outside chart that Moonbase's custom rows endpoint serves,
  /// asked for with [request]'s source, type and params.
  Future<List<HomeRow>> _loadChartRow(
    HomeSectionType sectionType,
    String title,
    String rowId,
    Map<String, Object> request,
  ) async {
    try {
      final customService = GetIt.instance<CustomExternalListsService>();
      final config = HomeSectionConfig.pluginDynamic(
        serverId: 'seerr', // placeholder
        pluginSection: rowId,
        pluginDisplayText: title,
        pluginSource: HomeSectionPluginSource.custom,
        pluginAdditionalData: jsonEncode(request),
      );

      var items = await customService.loadCustomRowFromCache(
        config,
        maxAge: CustomExternalListsService.cacheMaxAge,
      );
      if (items.isEmpty) {
        items = await customService.fetchCustomRow(config);
      }

      if (items.isEmpty) {
        return const [];
      }

      final aggregatedItems = await _externalListCards(items);

      return [
        HomeRow(
          id: rowId,
          title: title,
          rowType: HomeRowType.pluginDynamic,
          items: applyExternalRowSort(
            withoutUnratedOrBlockedItems(aggregatedItems),
            _prefs.get(UserPreferences.tmdbRowsSortBy),
            _prefs.get(UserPreferences.tmdbRowsSortOrder),
          ),
        )
      ];
    } catch (e) {
      debugPrint('[ChartRow] Failed to load chart row $sectionType: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> _loadMdblistWatchingNowRow(AppLocalizations l10n) async {
    try {
      if (!GetIt.instance.isRegistered<MdbListRepository>()) return const [];
      final repo = GetIt.instance<MdbListRepository>();
      final data = await repo.getWatchingNow();
      if (data == null) {
        throw Exception('Failed to fetch MDBList watching now feed');
      }
      if (data.error?.isNotEmpty == true) {
        throw Exception('MDBList watching now feed error: ${data.error}');
      }
      if (data.items.isEmpty) {
        _ensureWatchingNowTimer();
        return const [];
      }

      final identifiedItems = data.items
          .where((item) =>
              item.imdbId.isNotEmpty ||
              item.tmdbId != null ||
              item.publicId.isNotEmpty)
          .toList();
      if (identifiedItems.isEmpty) {
        _ensureWatchingNowTimer();
        return const [];
      }

      final aggregatedItems = <AggregatedItem>[];
      for (var i = 0; i < identifiedItems.length; i++) {
        final item = identifiedItems[i];
        final itemId = item.imdbId.isNotEmpty
            ? item.imdbId
            : (item.tmdbId != null ? item.tmdbId.toString() : item.publicId);
        aggregatedItems.add(
          AggregatedItem(
            id: itemId,
            serverId: 'seerr',
            rawData: {
              'Name': item.title,
              'Type': item.mediaType == 'show' ? 'Series' : 'Movie',
              'ProductionYear': item.year,
              'Rank': i + 1,
              'Watchers': item.watchers,
              'LogoUrl': item.logo ?? '',
              'BackdropPath': item.backdrop ?? '',
              'PosterPath': item.backdrop ?? '',
              'ProviderIds': {
                if (item.imdbId.isNotEmpty) 'Imdb': item.imdbId,
                if (item.tmdbId != null) 'Tmdb': item.tmdbId.toString(),
              },
              'TmdbId': item.tmdbId != null ? item.tmdbId.toString() : '',
              'ImdbId': item.imdbId,
              'MediaType': item.mediaType,
              'IsWatchingNow': true,
            },
          ),
        );
      }

      final formatter = NumberFormat.decimalPattern();
      final usersStr = formatter.format(data.users);
      final moviesStr = formatter.format(data.movies);
      final showsStr = formatter.format(data.shows);
      final subtitle = data.mode == 'today'
          ? l10n.watchingNowLiveSummaryToday(usersStr, moviesStr, showsStr)
          : l10n.watchingNowLiveSummary(usersStr, moviesStr, showsStr);

      final filteredItems = withoutUnratedOrBlockedItems(aggregatedItems);
      if (filteredItems.isEmpty) {
        _ensureWatchingNowTimer();
        return const [];
      }

      _ensureWatchingNowTimer();

      return [
        HomeRow(
          id: 'mdblist_watching_now',
          title: l10n.mdblistWatchingNow,
          subtitle: subtitle,
          rowType: HomeRowType.pluginDynamic,
          items: filteredItems,
        ),
      ];
    } catch (e) {
      debugPrint('[HomeViewModel] Failed to load mdblistWatchingNow: $e');
      rethrow;
    }
  }

  Timer? _watchingNowTimer;

  void _ensureWatchingNowTimer() {
    if (_watchingNowTimer != null && _watchingNowTimer!.isActive) return;
    _watchingNowTimer = Timer.periodic(const Duration(minutes: 5), (_) {
      final isConfigured = (GetIt.instance<PluginSyncService>()
                  .externalRowAvailable(HomeSectionType.mdblistWatchingNow) ??
              false) &&
          _prefs.activeHomeSectionConfigs.any((c) => c.type == HomeSectionType.mdblistWatchingNow);
      if (!isConfigured) {
        _watchingNowTimer?.cancel();
        _watchingNowTimer = null;
        return;
      }
      // Nobody sees Home under the player or with the app in the background,
      // so those ticks are skipped and the next one catches up.
      final lifecycle = WidgetsBinding.instance.lifecycleState;
      if (PlayerRouteObserver.instance.isPlayerActive.value ||
          lifecycle == AppLifecycleState.paused ||
          lifecycle == AppLifecycleState.hidden) {
        return;
      }
      final l10n = currentAppLocalizations();
      if (!_rows.any((row) => row.id == 'mdblist_watching_now')) {
        unawaited(load(preserveExisting: true, newSectionsOnly: true));
        return;
      }
      _refreshRowInPlace(
        'mdblist_watching_now',
        () async {
          final rows = await _loadMdblistWatchingNowRow(l10n);
          if (rows.isEmpty) {
            throw Exception('Transient error refreshing mdblist_watching_now');
          }
          return rows.first;
        },
        (items) => items,
      );
    });
  }

  @override
  void dispose() {
    _disposed = true;
    _watchingNowTimer?.cancel();
    super.dispose();
  }

  Future<List<HomeRow>> _loadSeasonalRow(
    AppLocalizations l10n, {
    bool forceRefresh = false,
  }) async {
    try {
      final api = _client.itemsApi;
      if (api is ServerHomeSectionsApi) {
        return await _loadServerSeasonalRow(api as ServerHomeSectionsApi);
      }
      final sync = GetIt.instance<PluginSyncService>();
      final country = seasonalCountryParam(
        _prefs.get(UserPreferences.seasonalRowCountry),
        deviceCountry: deviceCountryCode(),
      );
      final allYear = _prefs.get(UserPreferences.seasonalRowAllYear);
      final memoKey = '$country|$allYear';
      if (forceRefresh || memoKey != _seasonalMemoKey) _seasonalMemo = null;
      var body = _seasonalMemo;
      if (body == null) {
        body = await sync.fetchSeasonalRow(_client, country: country, allYear: allYear);
        if (body == null) return const [];
        _seasonalMemo = body;
        _seasonalMemoKey = memoKey;
      }

      final mapped = mapSeasonalResponse(
        body,
        serverId: _serverId,
        hiddenHolidays: UserPreferences.parseSeasonalRowHiddenHolidays(
          _prefs.get(UserPreferences.seasonalRowHiddenHolidays),
        ),
      );
      if (mapped == null) return const [];

      // Suggestions are Seerr cards, so a device with Seerr switched off keeps
      // them out even though the server was happy to send them.
      final items = [
        ...withoutBlockedItems(mapped.owned),
        if (sync.seerrAvailable) ...withoutUnratedOrBlockedItems(mapped.suggestions),
      ];
      if (items.isEmpty) return const [];

      return [
        HomeRow(
          id: 'seasonal',
          title: seasonalHolidayTitle(mapped.holiday, l10n),
          rowType: HomeRowType.pluginDynamic,
          items: items,
        ),
      ];
    } catch (e) {
      debugPrint('[SeasonalRow] Failed to load the seasonal row: $e');
      return const [];
    }
  }

  /// A server that curates its own seasonal row (Silo's Seasonal Picks)
  /// picks the holiday and titles itself, so Moonbase isn't asked.
  Future<List<HomeRow>> _loadServerSeasonalRow(ServerHomeSectionsApi api) async {
    final section = (await api.getServerHomeSections())
        .firstWhereOrNull((s) => s.kind == 'seasonal_themed');
    if (section == null) return const [];
    final response = await api.getServerHomeSectionItems(section.id);
    // A new order on each load, so the same picks don't always lead.
    final items = [
      ...withoutBlockedItems([
        for (final raw in (response['Items'] as List? ?? const []))
          if (raw is Map<String, dynamic> && raw['Id'] != null)
            AggregatedItem(id: raw['Id'].toString(), serverId: _serverId, rawData: raw),
      ]),
    ]..shuffle();
    if (items.isEmpty) return const [];
    return [
      HomeRow(
        id: 'seasonal',
        title: localizeServerSectionTitle(section, currentAppLocalizations()),
        serverSection: section,
        rowType: HomeRowType.pluginDynamic,
        items: items,
      ),
    ];
  }

  /// The parts of a seasonal answer Home can show, or null when the viewer hid
  /// the holiday, there is no holiday, or nothing came back for it.
  @visibleForTesting
  static SeasonalRowData? mapSeasonalResponse(
    Map<String, dynamic> body, {
    required String serverId,
    required Set<String> hiddenHolidays,
  }) {
    final holiday = body['holiday'] as String?;
    if (holiday == null || holiday.isEmpty || hiddenHolidays.contains(holiday)) {
      return null;
    }

    final owned = <AggregatedItem>[];
    for (final raw in (body['items'] as List? ?? const [])) {
      if (raw is! Map) continue;
      final data = Map<String, dynamic>.from(raw);
      final id = data['Id']?.toString();
      if (id == null || id.isEmpty) continue;
      owned.add(AggregatedItem(id: id, serverId: serverId, rawData: data));
    }

    final suggestions = <AggregatedItem>[];
    for (final raw in (body['suggestions'] as List? ?? const [])) {
      if (raw is! Map) continue;
      final providerIds = raw['providerIds'];
      final tmdbId = (providerIds is Map ? providerIds['Tmdb'] : null)?.toString() ?? raw['id']?.toString() ?? '';
      final imdbId = (providerIds is Map ? providerIds['Imdb'] : null)?.toString() ?? '';
      if (tmdbId.isEmpty && imdbId.isEmpty) continue;
      final poster = raw['posterUrl'] as String?;
      suggestions.add(AggregatedItem(
        id: tmdbId.isNotEmpty ? tmdbId : imdbId,
        serverId: 'seerr',
        rawData: {
          'Name': raw['name'] ?? '',
          'Type': 'Movie',
          'Overview': raw['overview'] ?? '',
          'PosterPath': poster ?? '',
          'BackdropPath': raw['backdropUrl'] ?? '',
          'ProductionYear': raw['productionYear'],
          'CommunityRating': raw['rating'],
          'Genres': raw['genres'],
          'RunTimeTicks': raw['runTimeTicks'],
          'SeerrMediaType': 'movie',
          'OfficialRating': raw['officialRating'],
          'ProviderIds': {
            if (imdbId.isNotEmpty) 'Imdb': imdbId,
            if (tmdbId.isNotEmpty) 'Tmdb': tmdbId,
          },
        },
      ));
    }

    if (owned.isEmpty && suggestions.isEmpty) return null;
    return SeasonalRowData(holiday: holiday, owned: owned, suggestions: suggestions);
  }

  /// The row, empty when no title is leaving. Throws when Moonbase can't be
  /// read, which isn't the same as nothing leaving.
  Future<HomeRow> _fetchLeavingSoonRow(AppLocalizations l10n) async {
    final body = await GetIt.instance<PluginSyncService>().fetchLeavingSoonRow(
      _client,
    );
    if (body == null) throw StateError('Moonbase did not answer');
    // A 200 that says it failed isn't an empty answer, and reading it as one
    // would wipe the row that is showing.
    if (body['success'] == false) throw StateError('Moonbase reported failure');
    return HomeRow(
      id: leavingSoonRowId,
      title: l10n.leavingSoon,
      rowType: HomeRowType.pluginDynamic,
      items: withoutBlockedItems(mapLeavingSoonRow(body, serverId: _serverId)),
    );
  }

  List<AggregatedItem> _filterAndFormatRadarrItems(List<AggregatedItem> rawItems) {
    final now = DateTime.now();
    final showCinema = _prefs.get(UserPreferences.radarrCalendarShowCinema);
    final showDigital = _prefs.get(UserPreferences.radarrCalendarShowDigital);
    final showPhysical = _prefs.get(UserPreferences.radarrCalendarShowPhysical);
    final showDate = _prefs.get(UserPreferences.radarrCalendarShowDate);
    final hideDownloaded = _prefs.get(UserPreferences.radarrCalendarHideDownloaded);
    final l10n = currentAppLocalizations();
    // Cinema dates keep their label, so a date alone never reads as a server
    // release. Digital and physical together keep it too, since a stream and a
    // disc can come out months apart. A single one on its own needs none.
    final showFormat = showCinema || (showDigital && showPhysical);

    // From today on. A release from yesterday isn't upcoming any more.
    bool upcoming(DateTime date) => calendarDaysBetween(now, date) >= 0;

    final List<AggregatedItem> filtered = [];

    for (final item in rawItems) {
      // Radarr already has a file for it, so it's on the server and not upcoming.
      // Applied here rather than at fetch, so the cached row follows the setting.
      if (hideDownloaded && item.rawData['HasFile'] == true) continue;

      final inCinemasStr = item.rawData['InCinemas'] as String?;
      final digitalReleaseStr = item.rawData['DigitalRelease'] as String?;
      final physicalReleaseStr = item.rawData['PhysicalRelease'] as String?;

      final inCinemas = inCinemasStr != null ? DateTime.tryParse(inCinemasStr) : null;
      final digitalRelease = digitalReleaseStr != null ? DateTime.tryParse(digitalReleaseStr) : null;
      final physicalRelease = physicalReleaseStr != null ? DateTime.tryParse(physicalReleaseStr) : null;

      final enabledReleases = <DateTime, String>{};
      if (showCinema && inCinemas != null && upcoming(inCinemas)) {
        enabledReleases[inCinemas] = l10n.calendarReleaseCinema;
      }
      if (showDigital && digitalRelease != null && upcoming(digitalRelease)) {
        enabledReleases[digitalRelease] = l10n.calendarReleaseDigital;
      }
      if (showPhysical && physicalRelease != null && upcoming(physicalRelease)) {
        enabledReleases[physicalRelease] = l10n.calendarReleasePhysical;
      }

      if (enabledReleases.isEmpty) continue;

      final sortedDates = enabledReleases.keys.toList()..sort();
      final targetReleaseDate = sortedDates.first;

      String? subtitleText;
      if (showDate) {
        final release = l10n.calendarReleaseIn(
          calendarDaysBetween(now, targetReleaseDate),
          _formatDateHuman(targetReleaseDate),
        );
        subtitleText = showFormat ? '${enabledReleases[targetReleaseDate]} · $release' : release;
      }

      final newRawData = Map<String, dynamic>.from(item.rawData);
      newRawData['Subtitle'] = subtitleText;
      newRawData['CalendarDate'] = targetReleaseDate.toIso8601String();

      filtered.add(AggregatedItem(
        id: item.id,
        serverId: item.serverId,
        rawData: newRawData,
      ));
    }

    filtered.sort((a, b) {
      final dateA = a.rawData['CalendarDate'] as String? ?? '';
      final dateB = b.rawData['CalendarDate'] as String? ?? '';
      return dateA.compareTo(dateB);
    });

    return filtered;
  }

  /// The episode the Sonarr row shows for one series: the first one airing
  /// today or later, skipping downloaded ones when [hideDownloaded] is on.
  /// Null when none is left, and the series then drops out of the row.
  @visibleForTesting
  static Map? pickSonarrEpisode(
    List episodes, {
    required DateTime now,
    required bool hideDownloaded,
  }) {
    Map? picked;
    DateTime? pickedAirDate;

    for (final episode in episodes) {
      if (episode is! Map) continue;
      if (hideDownloaded && episode['HasFile'] == true) continue;

      final airDateUtc = DateTime.tryParse(episode['AirDateUtc'] as String? ?? '');
      if (airDateUtc == null) continue;
      if (calendarDaysBetween(now, airDateUtc.toLocal()) < 0) continue;

      if (pickedAirDate == null || airDateUtc.isBefore(pickedAirDate)) {
        picked = episode;
        pickedAirDate = airDateUtc;
      }
    }

    return picked;
  }

  List<AggregatedItem> _formatSonarrItems(List<AggregatedItem> rawItems) {
    final showDate = _prefs.get(UserPreferences.sonarrCalendarShowDate);
    final showEpisodeInfo = _prefs.get(UserPreferences.sonarrCalendarShowEpisodeInfo);
    final hideDownloaded = _prefs.get(UserPreferences.sonarrCalendarHideDownloaded);
    final now = DateTime.now();
    final l10n = currentAppLocalizations();

    final formatted = <AggregatedItem>[];

    for (final item in rawItems) {
      final picked = pickSonarrEpisode(
        item.rawData['Episodes'] as List? ?? const [],
        now: now,
        hideDownloaded: hideDownloaded,
      );
      if (picked == null) continue;

      final airDateUtc = DateTime.parse(picked['AirDateUtc'] as String);
      final sNum = picked['SeasonNumber'] as String? ?? '0';
      final eNum = picked['EpisodeNumber'] as String? ?? '0';
      final episode = seasonEpisodeText(l10n, season: sNum, episode: eNum);
      // Same wording as the Radarr row, so both read "In 3 days (Nov 3)".
      final release = l10n.calendarReleaseIn(
        calendarDaysBetween(now, airDateUtc.toLocal()),
        sonarrAirDay(airDateUtc),
      );

      String? subtitleText;
      if (showDate && showEpisodeInfo) {
        subtitleText = '$episode · $release';
      } else if (showDate) {
        subtitleText = release;
      } else if (showEpisodeInfo) {
        subtitleText = episode;
      }

      final newRawData = Map<String, dynamic>.from(item.rawData);
      newRawData['Subtitle'] = subtitleText;
      newRawData['SeasonNumber'] = sNum;
      newRawData['EpisodeNumber'] = eNum;
      newRawData['CalendarDate'] = airDateUtc.toIso8601String();

      formatted.add(AggregatedItem(
        id: item.id,
        serverId: item.serverId,
        rawData: newRawData,
      ));
    }

    // The episode picked can be a later one than the fetch sorted by.
    formatted.sort((a, b) {
      final dateA = a.rawData['CalendarDate'] as String? ?? '';
      final dateB = b.rawData['CalendarDate'] as String? ?? '';
      return dateA.compareTo(dateB);
    });

    return formatted;
  }

  Future<List<HomeRow>> _loadRadarrCalendarRow({bool forceRefresh = false}) async {
    final merge = _prefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    if (merge) {
      return _loadMergedCalendarRow(forceRefresh: forceRefresh);
    }
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final lastFetch = _prefs.get(UserPreferences.lastRadarrCalendarFetchTime);
      final cacheAge = nowMs - lastFetch;
      final shouldFetch = forceRefresh || cacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> items;
      if (shouldFetch) {
        final fetchedItems = await _fetchRadarrCalendarFromApi();
        if (fetchedItems != null) {
          await _saveRadarrCalendarToCache(fetchedItems);
          await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
          items = _filterAndFormatRadarrItems(fetchedItems);
        } else {
          final cached = await _loadRadarrCalendarFromCache();
          items = _filterAndFormatRadarrItems(cached);
        }
      } else {
        final cached = await _loadRadarrCalendarFromCache();
        items = _filterAndFormatRadarrItems(cached);
        // Only an empty cache is a miss. A cache the filters empty is still
        // fresh, so it isn't fetched again on every refresh.
        if (cached.isEmpty) {
          final fetchedItems = await _fetchRadarrCalendarFromApi();
          if (fetchedItems != null) {
            await _saveRadarrCalendarToCache(fetchedItems);
            await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
            items = _filterAndFormatRadarrItems(fetchedItems);
          }
        }
      }

      return [
        HomeRow(
          id: 'radarr_calendar',
          title: 'Upcoming Movies (Radarr)',
          rowType: HomeRowType.pluginDynamic,
          items: items,
        )
      ];
    } catch (e) {
      debugPrint('[RadarrCalendar] Failed to load: $e');
      return const [];
    }
  }

  Future<List<HomeRow>> _loadSonarrCalendarRow({bool forceRefresh = false}) async {
    final merge = _prefs.get(UserPreferences.mergeRadarrSonarrCalendars);
    if (merge) {
      final hasRadarrConfig = _prefs.homeSectionsConfig.any((c) => c.enabled && c.type == HomeSectionType.radarrCalendar);
      if (hasRadarrConfig) {
        return const [];
      } else {
        return _loadMergedCalendarRow(forceRefresh: forceRefresh);
      }
    }
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final lastFetch = _prefs.get(UserPreferences.lastSonarrCalendarFetchTime);
      final cacheAge = nowMs - lastFetch;
      final shouldFetch = forceRefresh || cacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> items;
      if (shouldFetch) {
        final fetchedItems = await _fetchSonarrCalendarFromApi();
        if (fetchedItems != null) {
          await _saveSonarrCalendarToCache(fetchedItems);
          await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
          items = _formatSonarrItems(fetchedItems);
        } else {
          final cached = await _loadSonarrCalendarFromCache();
          items = _formatSonarrItems(cached);
        }
      } else {
        final cached = await _loadSonarrCalendarFromCache();
        items = _formatSonarrItems(cached);
        // Same as Radarr: only an empty cache is a miss.
        if (cached.isEmpty) {
          final fetchedItems = await _fetchSonarrCalendarFromApi();
          if (fetchedItems != null) {
            await _saveSonarrCalendarToCache(fetchedItems);
            await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
            items = _formatSonarrItems(fetchedItems);
          }
        }
      }

      return [
        HomeRow(
          id: 'sonarr_calendar',
          title: 'Upcoming TV Shows (Sonarr)',
          rowType: HomeRowType.pluginDynamic,
          items: items,
        )
      ];
    } catch (e) {
      debugPrint('[SonarrCalendar] Failed to load: $e');
      return const [];
    }
  }

  /// Entries written before CacheVerV4 have a different shape, so the marker on
  /// its own decides staleness. V4 keeps the library's own id for a title,
  /// which older entries lack.
  /// Artwork fields are deliberately not checked, because an entry whose poster
  /// is genuinely missing is still valid and refetching it only writes the same
  /// empty value back.
  static bool _isStaleCalendarCache(List<AggregatedItem> items) =>
      items.any((x) => !x.rawData.containsKey('CacheVerV4'));

  Future<List<AggregatedItem>> _loadRadarrCalendarFromCache() async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/radarr_calendar_cache.json');
      if (await file.exists()) {
        final content = await file.readAsString();
        final list = jsonDecode(content) as List;
        final items = list.map((x) => _aggregatedItemFromJson(x as Map<String, dynamic>)).toList();
        if (_isStaleCalendarCache(items)) {
          debugPrint('[RadarrCalendarCache] Old cache detected, invalidating to force fresh fetch');
          try {
            await file.delete();
          } catch (_) {}
          return const [];
        }
        return items;
      }
    } catch (e) {
      debugPrint('[RadarrCalendarCache] Failed to load: $e');
    }
    return const [];
  }

  Future<void> _saveRadarrCalendarToCache(List<AggregatedItem> items) async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/radarr_calendar_cache.json');
      final content = jsonEncode(items.map((x) => _aggregatedItemToJson(x)).toList());
      await file.writeAsString(content, flush: true);
    } catch (e) {
      debugPrint('[RadarrCalendarCache] Failed to save: $e');
    }
  }

  Future<List<AggregatedItem>> _loadSonarrCalendarFromCache() async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/sonarr_calendar_cache.json');
      if (await file.exists()) {
        final content = await file.readAsString();
        final list = jsonDecode(content) as List;
        final items = list.map((x) => _aggregatedItemFromJson(x as Map<String, dynamic>)).toList();
        if (_isStaleCalendarCache(items)) {
          debugPrint('[SonarrCalendarCache] Old cache detected, invalidating to force fresh fetch');
          try {
            await file.delete();
          } catch (_) {}
          return const [];
        }
        return items;
      }
    } catch (e) {
      debugPrint('[SonarrCalendarCache] Failed to load: $e');
    }
    return const [];
  }

  Future<void> _saveSonarrCalendarToCache(List<AggregatedItem> items) async {
    try {
      final dir = await getApplicationSupportDirectory();
      final file = File('${dir.path}/sonarr_calendar_cache.json');
      final content = jsonEncode(items.map((x) => _aggregatedItemToJson(x)).toList());
      await file.writeAsString(content, flush: true);
    } catch (e) {
      debugPrint('[SonarrCalendarCache] Failed to save: $e');
    }
  }

  Map<String, dynamic> _aggregatedItemToJson(AggregatedItem item) {
    return {
      'id': item.id,
      'serverId': item.serverId,
      'rawData': item.rawData,
    };
  }

  AggregatedItem _aggregatedItemFromJson(Map<String, dynamic> json) {
    return AggregatedItem(
      id: json['id'] as String,
      serverId: json['serverId'] as String,
      rawData: Map<String, dynamic>.from(json['rawData'] as Map),
    );
  }

  Future<List<AggregatedItem>?> _fetchRadarrCalendarFromApi() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final now = DateTime.now();
      final start = now.toIso8601String().substring(0, 10);
      final end = now.add(const Duration(days: 90)).toIso8601String().substring(0, 10);

      // The plugin fetches the Radarr calendar server side, so the API key stays on the server and
      // this still works when a remote client cant reach a LAN only Radarr.
      final results = await repo.getRadarrCalendar(start: start, end: end);

      final enrichCompleters = await mapBounded(
        results,
        5,
        (res) async {
          if (res is! Map) return null;
          final tmdbIdVal = res['tmdbId'];
          if (tmdbIdVal == null || tmdbIdVal == 0) return null;
          final tmdbId = tmdbIdVal.toString();

          final title = res['title'] as String? ?? 'Unknown';
          final overview = res['overview'] as String? ?? '';
          final year = res['year'] as int?;

          final inCinemasStr = res['inCinemas'] as String?;
          final digitalReleaseStr = res['digitalRelease'] as String?;
          final physicalReleaseStr = res['physicalRelease'] as String?;

          final inCinemas = inCinemasStr != null ? DateTime.tryParse(inCinemasStr) : null;
          final digitalRelease = digitalReleaseStr != null ? DateTime.tryParse(digitalReleaseStr) : null;
          final physicalRelease = physicalReleaseStr != null ? DateTime.tryParse(physicalReleaseStr) : null;

          final allReleases = <DateTime>[];
          if (inCinemas != null && inCinemas.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(inCinemas);
          }
          if (digitalRelease != null && digitalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(digitalRelease);
          }
          if (physicalRelease != null && physicalRelease.isAfter(now.subtract(const Duration(days: 1)))) {
            allReleases.add(physicalRelease);
          }

          if (allReleases.isEmpty) return null;

          final sortedDates = allReleases..sort();
          final defaultReleaseDate = sortedDates.first;

          String? posterPath;
          String? backdropPath;
          final images = res['images'] as List?;
          if (images != null) {
            for (final img in images) {
              if (img is! Map) continue;
              final type = img['coverType'] as String?;
              final remoteUrl = img['remoteUrl'] as String? ?? img['url'] as String?;
              // Only external image URLs are used. A local arr image would need the API key and
              // wouldnt be reachable from a remote client anyway.
              if (remoteUrl != null && remoteUrl.startsWith('http')) {
                if (type == 'poster') {
                  posterPath = remoteUrl;
                } else if (type == 'fanart') {
                  backdropPath = remoteUrl;
                }
              }
            }
          }

          if (posterPath == null || posterPath.isEmpty) {
            try {
              final details = await repo.getMovieDetails(int.parse(tmdbId));
              posterPath = _tmdbImageUrl(details.posterPath, 300) ?? '';
              backdropPath = _tmdbImageUrl(details.backdropPath, 1280) ?? '';
            } catch (_) {}
          }

          return _CalendarItemWithDate(
            item: AggregatedItem(
              id: tmdbId,
              serverId: 'seerr',
              rawData: {
                'Name': title,
                'Type': 'Movie',
                'Overview': overview,
                'PosterPath': posterPath,
                'BackdropPath': backdropPath,
                'ProductionYear': year,
                'SeerrMediaType': 'movie',
                'InCinemas': inCinemasStr,
                'DigitalRelease': digitalReleaseStr,
                'PhysicalRelease': physicalReleaseStr,
                'CalendarDate': defaultReleaseDate.toIso8601String(),
                'HasFile': res['hasFile'] == true,
                'LibraryItemId': res['moonfinItemId'],
                'CacheVerV4': true,
              },
            ),
            date: defaultReleaseDate,
          );
        },
      );

      final calendarItems = enrichCompleters.whereType<_CalendarItemWithDate>().toList()
        ..sort((a, b) => a.date.compareTo(b.date));

      return calendarItems.map((c) => c.item).toList();
    } catch (e) {
      debugPrint('[RadarrCalendarApi] Failed to fetch: $e');
      return null;
    }
  }

  Future<List<AggregatedItem>?> _fetchSonarrCalendarFromApi() async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final now = DateTime.now();
      final start = now.toIso8601String().substring(0, 10);
      final end = now.add(const Duration(days: 90)).toIso8601String().substring(0, 10);

      // The plugin fetches the Sonarr calendar server side, so the API key stays on the server and
      // this still works when a remote client cant reach a LAN only Sonarr.
      final results = await repo.getSonarrCalendar(start: start, end: end);

      final groupedEpisodes = <int, Map<String, dynamic>>{};
      for (final res in results) {
        if (res is! Map) continue;
        final seriesMap = res['series'];
        if (seriesMap is! Map) continue;

        final tvdbIdVal = seriesMap['tvdbId'];
        if (tvdbIdVal == null || tvdbIdVal == 0) continue;
        final tvdbId = tvdbIdVal as int;

        final airDateUtcStr = res['airDateUtc'] as String?;
        final airDateUtc = airDateUtcStr != null ? DateTime.tryParse(airDateUtcStr) : null;
        if (airDateUtc == null) continue;

        // Every episode is kept, downloaded or not, so the row picks the one to
        // show when it's drawn and follows the hide setting without a refetch.
        final episode = {
          'SeasonNumber': (res['seasonNumber'] ?? 0).toString(),
          'EpisodeNumber': (res['episodeNumber'] ?? 0).toString(),
          'AirDateUtc': airDateUtc.toIso8601String(),
          'HasFile': res['hasFile'] == true,
        };

        final existing = groupedEpisodes[tvdbId];
        if (existing == null) {
          groupedEpisodes[tvdbId] = {
            'series': seriesMap,
            'airDate': airDateUtc,
            'episodes': [episode],
            'libraryItemId': res['moonfinItemId'],
          };
        } else {
          (existing['episodes'] as List).add(episode);
          existing['libraryItemId'] ??= res['moonfinItemId'];
          final existingAirDate = existing['airDate'] as DateTime;
          if (airDateUtc.isBefore(existingAirDate)) {
            existing['airDate'] = airDateUtc;
          }
        }
      }

      final enrichCompleters = await mapBounded(
        groupedEpisodes.values.toList(),
        5,
        (episodeInfo) async {
          final seriesMap = episodeInfo['series'] as Map;
          final tvdbId = seriesMap['tvdbId'] as int;
          final seriesTitle = seriesMap['title'] as String? ?? 'Unknown';
          final overview = seriesMap['overview'] as String? ?? '';
          final airDateUtc = episodeInfo['airDate'] as DateTime;

          int? tmdbId;
          final tmdbIdVal = seriesMap['tmdbId'];
          if (tmdbIdVal != null && tmdbIdVal != 0) {
            tmdbId = tmdbIdVal as int;
          } else {
            try {
              final tvDetails = await repo.getTvDetailsByTvdb(tvdbId);
              tmdbId = tvDetails.id;
            } catch (_) {}
          }

          if (tmdbId == null || tmdbId == 0) return null;

          String? posterPath;
          String? backdropPath;
          final images = seriesMap['images'] as List?;
          if (images != null) {
            for (final img in images) {
              if (img is! Map) continue;
              final type = img['coverType'] as String?;
              final remoteUrl = img['remoteUrl'] as String? ?? img['url'] as String?;
              // Only external image URLs are used. A local arr image would need the API key and
              // wouldnt be reachable from a remote client anyway.
              if (remoteUrl != null && remoteUrl.startsWith('http')) {
                if (type == 'poster') {
                  posterPath = remoteUrl;
                } else if (type == 'fanart') {
                  backdropPath = remoteUrl;
                }
              }
            }
          }

          if (posterPath == null || posterPath.isEmpty) {
            try {
              final details = await repo.getTvDetails(tmdbId);
              posterPath = _tmdbImageUrl(details.posterPath, 300) ?? '';
              backdropPath = _tmdbImageUrl(details.backdropPath, 1280) ?? '';
            } catch (_) {}
          }

          return _CalendarItemWithDate(
            item: AggregatedItem(
              id: tmdbId.toString(),
              serverId: 'seerr',
              rawData: {
                'Name': seriesTitle,
                'Type': 'Series',
                'Overview': overview,
                'PosterPath': posterPath,
                'BackdropPath': backdropPath,
                'SeerrMediaType': 'tv',
                'Episodes': episodeInfo['episodes'],
                'LibraryItemId': episodeInfo['libraryItemId'],
                'CalendarDate': airDateUtc.toIso8601String(),
                'CacheVerV4': true,
              },
            ),
            date: airDateUtc,
          );
        },
      );

      final calendarItems = enrichCompleters.whereType<_CalendarItemWithDate>().toList()
        ..sort((a, b) => a.date.compareTo(b.date));

      return calendarItems.map((c) => c.item).toList();
    } catch (e) {
      debugPrint('[SonarrCalendarApi] Failed to fetch: $e');
      return null;
    }
  }

  String? _tmdbImageUrl(String? path, int width) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return path;
    return 'https://image.tmdb.org/t/p/w$width$path';
  }

  /// The day a Sonarr episode airs, such as "Oct 24". Sonarr gives the
  /// moment in UTC, so the day is the viewer's local one.
  @visibleForTesting
  static String sonarrAirDay(DateTime airDateUtc) =>
      _formatDateHuman(airDateUtc.toLocal());

  static String _formatDateHuman(DateTime date) =>
      formatShortDate(date, locale: currentAppLocalizations().localeName);

  Future<List<HomeRow>> _loadMergedCalendarRow({bool forceRefresh = false}) async {
    try {
      final nowMs = DateTime.now().millisecondsSinceEpoch;

      // 1. Load Radarr items
      final lastRadarrFetch = _prefs.get(UserPreferences.lastRadarrCalendarFetchTime);
      final radarrCacheAge = nowMs - lastRadarrFetch;
      final shouldFetchRadarr = forceRefresh || radarrCacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> radarrItems;
      if (shouldFetchRadarr) {
        final fetched = await _fetchRadarrCalendarFromApi();
        if (fetched != null) {
          radarrItems = fetched;
          await _saveRadarrCalendarToCache(radarrItems);
          await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
        } else {
          radarrItems = await _loadRadarrCalendarFromCache();
        }
      } else {
        radarrItems = await _loadRadarrCalendarFromCache();
        if (radarrItems.isEmpty) {
          final fetched = await _fetchRadarrCalendarFromApi();
          if (fetched != null) {
            radarrItems = fetched;
            await _saveRadarrCalendarToCache(radarrItems);
            await _prefs.set(UserPreferences.lastRadarrCalendarFetchTime, nowMs);
          }
        }
      }

      // 2. Load Sonarr items
      final lastSonarrFetch = _prefs.get(UserPreferences.lastSonarrCalendarFetchTime);
      final sonarrCacheAge = nowMs - lastSonarrFetch;
      final shouldFetchSonarr = forceRefresh || sonarrCacheAge > const Duration(days: 1).inMilliseconds;

      List<AggregatedItem> sonarrItems;
      if (shouldFetchSonarr) {
        final fetched = await _fetchSonarrCalendarFromApi();
        if (fetched != null) {
          sonarrItems = fetched;
          await _saveSonarrCalendarToCache(sonarrItems);
          await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
        } else {
          sonarrItems = await _loadSonarrCalendarFromCache();
        }
      } else {
        sonarrItems = await _loadSonarrCalendarFromCache();
        if (sonarrItems.isEmpty) {
          final fetched = await _fetchSonarrCalendarFromApi();
          if (fetched != null) {
            sonarrItems = fetched;
            await _saveSonarrCalendarToCache(sonarrItems);
            await _prefs.set(UserPreferences.lastSonarrCalendarFetchTime, nowMs);
          }
        }
      }

      // 3. Merge and sort
      final filteredRadarr = _filterAndFormatRadarrItems(radarrItems);
      final filteredSonarr = _formatSonarrItems(sonarrItems);
      final mergedItems = [...filteredRadarr, ...filteredSonarr];
      mergedItems.sort((a, b) {
        final dateA = a.rawData['CalendarDate'] as String? ?? '';
        final dateB = b.rawData['CalendarDate'] as String? ?? '';
        return dateA.compareTo(dateB);
      });

      return [
        HomeRow(
          id: 'merged_calendar',
          title: 'Upcoming Releases',
          rowType: HomeRowType.pluginDynamic,
          items: mergedItems,
        )
      ];
    } catch (e) {
      debugPrint('[MergedCalendar] Failed to load merged calendar: $e');
      return const [];
    }
  }

  Future<void> _checkAndTriggerDailyExternalRowsRefresh() async {
    final lastRefreshMs = _prefs.get(UserPreferences.lastExternalRowsRefreshTime);
    final now = DateTime.now();
    final lastRefreshDate = DateTime.fromMillisecondsSinceEpoch(lastRefreshMs);
    final isDifferentDay = lastRefreshMs == 0 ||
        now.year != lastRefreshDate.year ||
        now.month != lastRefreshDate.month ||
        now.day != lastRefreshDate.day ||
        now.difference(lastRefreshDate).inHours >= 24;

    if (!isDifferentDay) return;

    debugPrint('[DailyRefresh] Day changed or first run. Triggering background cache refresh of enabled lists...');

    await _prefs.set(UserPreferences.lastExternalRowsRefreshTime, now.millisecondsSinceEpoch);
    _seasonalMemo = null;

    unawaited(() async {
      try {
        // Let the initial home load settle before this network sweep and its
        // follow-up load() run.
        await Future.delayed(const Duration(seconds: 15));
        if (_client.userId != _ownerUserId) return;

        final futures = <Future<void>>[];

        final customService = GetIt.instance<CustomExternalListsService>();
        final configs = _prefs.homeSectionsConfig;
        for (final config in configs) {
          if (config.pluginSource == HomeSectionPluginSource.custom && config.enabled) {
            futures.add(() async {
              try {
                await customService.fetchCustomRow(config, forceRefresh: true);
              } catch (e) {
                debugPrint('[DailyRefresh] Failed to refresh custom row ${config.pluginSection}: $e');
              }
            }());
          }
        }

        if (futures.isNotEmpty) {
          await Future.wait(futures);
          debugPrint('[DailyRefresh] Background cache refresh complete. Reloading HomeViewModel rows...');
          await load(preserveExisting: true);
        }
      } catch (e) {
        debugPrint('[DailyRefresh] Error during background refresh: $e');
      }
    }());
  }
}

class _CalendarItemWithDate {
  final AggregatedItem item;
  final DateTime date;
  _CalendarItemWithDate({required this.item, required this.date});
}

/// A seasonal answer from Moonbase, mapped to Home items. Owned movies belong
/// to this server and play, suggestions are Seerr cards.
class SeasonalRowData {
  final String holiday;
  final List<AggregatedItem> owned;
  final List<AggregatedItem> suggestions;
  const SeasonalRowData({
    required this.holiday,
    required this.owned,
    required this.suggestions,
  });
}
