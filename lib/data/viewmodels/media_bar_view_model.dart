import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../../util/image_fetch_priority.dart';
import '../models/aggregated_item.dart';
import '../models/bookshelf_detail.dart';
import '../models/gallery_detail.dart';
import '../models/media_bar_slide_item.dart';
import '../models/media_bar_state.dart';
import '../repositories/mdblist_repository.dart';
import '../repositories/media_bar_repository.dart';
import '../services/media_bar_cache_store.dart';
import '../services/plugin_sync_service.dart';

class MediaBarViewModel extends ChangeNotifier {
  final MediaBarRepository _repository;
  final MdbListRepository _mdbListRepository;
  final UserPreferences _prefs;
  final MediaServerClient _client;
  final MediaBarCacheStore _cache;

  MediaBarState _state = const MediaBarLoading();
  MediaBarState get state => _state;

  final _ratings = <String, Map<String, double>>{};
  final _bookshelfDetails = <String, BookshelfDetail>{};
  final _bookshelfDetailInFlight = <String>{};
  final _galleryDetails = <String, GalleryDetail>{};
  final _galleryDetailInFlight = <String>{};
  final _ratingsInFlight = <String>{};
  bool _isLoading = false;
  bool _reloadAfterLoad = false;
  bool _preserveCurrentOnReload = true;
  int _loadGeneration = 0;

  String get baseUrl => _client.baseUrl;

  late String _lastMode;
  late String _lastContentType;
  late String _lastItemCount;
  late String _lastSources;
  late bool _lastHideWatched;
  PluginSyncService? _sync;
  bool _lastPluginAvailable = false;

  List<MediaBarSlideItem> get items =>
      _state is MediaBarReady ? (_state as MediaBarReady).items : const [];

  Map<String, double> ratingsFor(String itemId) => _ratings[itemId] ?? const {};

  // Outside titles aren't on the server, so there is no item to read.
  bool _isExternal(String itemId) =>
      items.any((item) => item.itemId == itemId && item.isExternal);

  Future<void> ensureRatings(String itemId) async {
    if (itemId.isEmpty) return;
    if (!_prefs.get(UserPreferences.mediaBarEnableAdditionalRatings)) return;
    if (_ratings.containsKey(itemId)) return;
    if (!_ratingsInFlight.add(itemId)) return;
    try {
      final item = items.where((i) => i.itemId == itemId).firstOrNull;
      if (item == null) return;
      await _loadItemRatings(item);
      if (_ratings.containsKey(itemId)) {
        notifyListeners();
      }
    } finally {
      _ratingsInFlight.remove(itemId);
    }
  }

  BookshelfDetail? bookshelfDetailFor(String itemId) =>
      _bookshelfDetails[itemId];

  Future<void> ensureBookshelfDetail(String itemId) async {
    if (itemId.isEmpty) return;
    if (_bookshelfDetails.containsKey(itemId)) return;
    if (_isExternal(itemId)) return;
    if (!_bookshelfDetailInFlight.add(itemId)) return;

    try {
      final raw = await _client.itemsApi.getItem(itemId);
      if (raw.isEmpty) return;
      final aggregated = AggregatedItem(
        id: itemId,
        serverId: raw['ServerId']?.toString() ?? '',
        rawData: raw,
      );
      _bookshelfDetails[itemId] = BookshelfDetail.fromItem(itemId, aggregated);
      notifyListeners();
    } catch (_) {
      // Leave uncached so a later selection can retry.
    } finally {
      _bookshelfDetailInFlight.remove(itemId);
    }
  }

  GalleryDetail? galleryDetailFor(String itemId) => _galleryDetails[itemId];

  Future<void> ensureGalleryDetail(String itemId) async {
    if (itemId.isEmpty) return;
    if (_galleryDetails.containsKey(itemId)) return;
    if (_isExternal(itemId)) return;
    if (!_galleryDetailInFlight.add(itemId)) return;

    try {
      final raw = await _client.itemsApi.getItem(itemId);
      if (raw.isEmpty) return;
      final aggregated = AggregatedItem(
        id: itemId,
        serverId: raw['ServerId']?.toString() ?? '',
        rawData: raw,
      );
      _galleryDetails[itemId] = GalleryDetail.fromItem(itemId, aggregated);
      notifyListeners();
    } catch (_) {
    } finally {
      _galleryDetailInFlight.remove(itemId);
    }
  }

  MediaBarViewModel(
    this._repository,
    this._mdbListRepository,
    this._prefs,
    this._client, {
    MediaBarCacheStore? cache,
  }) : _cache = cache ?? MediaBarCacheStore() {
    _lastMode = UserPreferences.normalizeMediaBarMode(
      _prefs.get(UserPreferences.mediaBarMode),
    );
    _lastContentType = _prefs.get(UserPreferences.mediaBarContentType);
    _lastItemCount = _prefs.get(UserPreferences.mediaBarItemCount);
    _lastSources = _sources();
    _lastHideWatched = _prefs.get(UserPreferences.mediaBarHideWatched);
    _prefs.addListener(_onPrefsChanged);
    if (GetIt.instance.isRegistered<PluginSyncService>()) {
      _sync = GetIt.instance<PluginSyncService>();
      _lastPluginAvailable = _sync!.pluginAvailable;
      _sync!.addListener(_onPluginChanged);
    }
  }

  // The bar can load before Moonbase answers its ping, and picked outside
  // lists need Moonbase, so they get another go once it does.
  void _onPluginChanged() {
    final available = _sync!.pluginAvailable;
    if (available == _lastPluginAvailable) return;
    _lastPluginAvailable = available;
    if (available &&
        _prefs.get(UserPreferences.mediaBarExternalLists).isNotEmpty) {
      load(force: true);
    }
  }

  /// Everything that picks which titles the bar draws from, and the new
  /// release banner those titles carry.
  String _sources() => [
    ...[
      UserPreferences.mediaBarSourceType,
      UserPreferences.mediaBarSortOrder,
      UserPreferences.mediaBarLibraryIds,
      UserPreferences.mediaBarCollectionIds,
      UserPreferences.mediaBarExcludedGenres,
      UserPreferences.mediaBarExternalLists,
    ].map(_prefs.get),
    _prefs.get(UserPreferences.mediaBarNewReleaseBanner),
    _prefs.get(UserPreferences.mediaBarNewReleaseDays),
    _prefs.get(UserPreferences.mediaBarNewReleaseKinds),
    _prefs.get(UserPreferences.mediaBarNewMovieDays),
    _prefs.get(UserPreferences.mediaBarNewMovieDetail),
    _prefs.get(UserPreferences.mediaBarFollowedFirst),
    _prefs.get(UserPreferences.mediaBarHideWatched),
    _prefs.get(UserPreferences.recentlyReleasedSeriesType),
  ].join('|');

  void _onPrefsChanged() {
    final mode = UserPreferences.normalizeMediaBarMode(
      _prefs.get(UserPreferences.mediaBarMode),
    );
    final contentType = _prefs.get(UserPreferences.mediaBarContentType);
    final itemCount = _prefs.get(UserPreferences.mediaBarItemCount);
    final sources = _sources();
    final hideWatched = _prefs.get(UserPreferences.mediaBarHideWatched);

    if (mode != _lastMode ||
        contentType != _lastContentType ||
        itemCount != _lastItemCount ||
        sources != _lastSources) {
      final enablingHideWatched = !_lastHideWatched && hideWatched;
      _lastMode = mode;
      _lastContentType = contentType;
      _lastItemCount = itemCount;
      _lastSources = sources;
      _lastHideWatched = hideWatched;
      load(force: true, preserveCurrent: !enablingHideWatched);
    }
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    _sync?.removeListener(_onPluginChanged);
    super.dispose();
  }

  Future<void> load({
    BuildContext? context,
    bool preserveCurrent = true,
    bool force = false,
  }) async {
    if (_state is! MediaBarLoading && !force) return;
    if (_isLoading) {
      // A forced load asks for different titles than the one running, so it
      // runs once that one is done rather than being dropped.
      _reloadAfterLoad = _reloadAfterLoad || force;
      if (force && !preserveCurrent) {
        _preserveCurrentOnReload = false;
      }
      return;
    }
    _isLoading = true;
    final loadGeneration = ++_loadGeneration;
    var previousReady = _state is MediaBarReady
        ? _state as MediaBarReady
        : null;
    final cacheKey = _cacheKey();
    _ratings.clear();
    _bookshelfDetails.clear();
    _bookshelfDetailInFlight.clear();
    _galleryDetails.clear();
    _galleryDetailInFlight.clear();
    _ratingsInFlight.clear();
    if (!preserveCurrent || previousReady == null) {
      _state = const MediaBarLoading();
      notifyListeners();
    }

    final fresh = _repository.loadItems();
    try {
      var fromCache = false;
      if (previousReady == null) {
        // The saved slides are read while the load runs. A load that fails
        // first still reaches the await below.
        fresh.ignore();
        final cached = await _cache.read(cacheKey);
        if (cached != null &&
            loadGeneration == _loadGeneration &&
            _state is MediaBarLoading) {
          previousReady = MediaBarReady(cached);
          _state = previousReady;
          fromCache = true;
          notifyListeners();
          _loadRatings(cached);
        }
      }

      final nextState = await fresh;
      if (loadGeneration != _loadGeneration || _reloadAfterLoad) return;

      // A new random draw would swap the slide out from under the viewer, so
      // it waits on disk for the next start instead — unless Hide Watched is
      // on, where fresh server state may have filtered out newly watched items.
      if (fromCache &&
          nextState is MediaBarReady &&
          _isRandomSource &&
          !_prefs.get(UserPreferences.mediaBarHideWatched)) {
        unawaited(_saveForNextStart(cacheKey, nextState.items));
        return;
      }

      if (nextState is MediaBarError &&
          previousReady != null &&
          preserveCurrent) {
        _state = previousReady;
      } else {
        _state = nextState;
      }

      notifyListeners();

      if (_state is MediaBarReady) {
        _loadRatings((_state as MediaBarReady).items);
        _loadNewReleases((_state as MediaBarReady).items, cacheKey);
      }
    } finally {
      _isLoading = false;
      if (_reloadAfterLoad) {
        final preserve = _preserveCurrentOnReload;
        _reloadAfterLoad = false;
        _preserveCurrentOnReload = true;
        load(force: true, preserveCurrent: preserve);
      }
    }
  }

  bool get _isRandomSource =>
      _prefs.get(UserPreferences.mediaBarSourceType) ==
      UserPreferences.mediaBarSourceRandom;

  String _cacheKey() => [
    _client.baseUrl,
    _client.userId,
    _lastMode,
    _lastContentType,
    _lastItemCount,
    _lastSources,
    _prefs.get(UserPreferences.blockedParentalRatings),
    _prefs.resolveDevicePerformanceTier().name,
  ].join('|');

  Future<List<MediaBarSlideItem>> _withNewReleases(
    List<MediaBarSlideItem> items,
  ) async {
    final releases = await _repository.loadNewReleases(items);
    if (releases.isEmpty) return items;
    return [
      for (final item in items)
        if (releases[item.itemId] case final release?)
          item.withNewRelease(release)
        else
          item,
    ];
  }

  Future<void> _loadNewReleases(
    List<MediaBarSlideItem> items,
    String cacheKey,
  ) async {
    final labeled = await _withNewReleases(items);
    final state = _state;
    if (state is! MediaBarReady || !identical(state.items, items)) return;
    unawaited(_cache.write(cacheKey, labeled));
    if (identical(labeled, items)) return;
    _state = MediaBarReady(labeled);
    notifyListeners();
  }

  Future<void> _saveForNextStart(
    String cacheKey,
    List<MediaBarSlideItem> items,
  ) async {
    try {
      final labeled = await _withNewReleases(items);
      await _cache.write(cacheKey, labeled);
      final first = labeled.first;
      // The next start opens on this slide, so its art is fetched to disk now
      // rather than while someone waits for it.
      for (final url in [
        first.backdropUrl,
        first.logoUrl,
        first.posterUrl,
        first.bannerUrl,
      ]) {
        if (url == null || !url.startsWith('http')) continue;
        final manager = CachedNetworkImageProvider.defaultCacheManager;
        final key = CachedNetworkImageProvider.cacheKeyFor?.call(url) ?? url;
        if (await manager.getFileFromCache(key) != null) continue;
        await manager.downloadFile(
          url,
          key: key,
          authHeaders: artworkFetchHeaders(url, ImageFetchPriority.low),
        );
      }
    } catch (_) {}
  }

  Future<void> _loadRatings(List<MediaBarSlideItem> items) async {
    if (!_prefs.get(UserPreferences.mediaBarEnableAdditionalRatings)) return;

    await Future.wait(
      items.map((item) async {
        if (item.tmdbId == null) return;
        await _loadItemRatings(item);
        if (_ratings.containsKey(item.itemId)) {
          notifyListeners();
        }
      }),
    );
  }

  Future<void> _loadItemRatings(MediaBarSlideItem item) async {
    try {
      final tmdbId = await _mdbListRepository.resolveTmdbId(
        itemId: item.itemId,
        serverId: null,
        knownTmdbId: item.tmdbId,
      );
      if (tmdbId == null) return;
      final result = await _mdbListRepository.getRatings(
        tmdbId: tmdbId,
        mediaType: item.itemType,
      );
      if (result != null && result.isNotEmpty) {
        _ratings[item.itemId] = result;
      }
    } catch (_) {}
  }
}
