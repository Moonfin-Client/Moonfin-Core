import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../../ui/widgets/mediabar/media_bar_layout.dart';
import '../../util/image_fetch_priority.dart';
import '../models/aggregated_item.dart';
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
  final _galleryDetails = <String, GalleryDetail>{};
  final _galleryDetailInFlight = <String>{};
  final _ratingsInFlight = <String>{};
  bool _isLoading = false;
  bool _reloadAfterLoad = false;
  bool _checkingMissing = false;
  bool _checkMissingAgain = false;
  bool _checkAfterLoad = false;
  bool _noneLeft = false;
  bool _refill = false;
  String? _shownKey;
  List<MediaBarSlideItem>? _labeling;
  final _dropped = <String>[];
  int _loadGeneration = 0;

  String get baseUrl => _client.baseUrl;

  late String _lastMode;
  late String _lastContentType;
  late String _lastItemCount;
  late String _lastSources;
  late bool _lastDrawsRatings;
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
    if (!drawnMediaBarStyle(_prefs).drawsRatings) return;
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
      _prefs.effectiveMediaBarMode,
    );
    _lastContentType = _prefs.get(UserPreferences.mediaBarContentType);
    _lastItemCount = _prefs.get(UserPreferences.mediaBarItemCount);
    _lastSources = _sources();
    _lastDrawsRatings = drawnMediaBarStyle(_prefs).drawsRatings;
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
      UserPreferences.blockedParentalRatings,
    ].map(_prefs.get),
    _prefs.get(UserPreferences.mediaBarNewReleaseBanner),
    _prefs.get(UserPreferences.mediaBarNewReleaseDays),
    _prefs.get(UserPreferences.mediaBarNewReleaseKinds),
    _prefs.get(UserPreferences.mediaBarNewMovieDays),
    _prefs.get(UserPreferences.mediaBarNewMovieDetail),
    _prefs.get(UserPreferences.mediaBarFollowedFirst),
    _prefs.get(UserPreferences.hideWatchedInRecentRows),
    _prefs.get(UserPreferences.recentlyReleasedSeriesType),
  ].join('|');

  void _onPrefsChanged() {
    // A theme's tree can take the bar over from a style that draws no ratings
    // without anything reloading, so the slides look theirs up then.
    final drawsRatings = drawnMediaBarStyle(_prefs).drawsRatings;
    if (drawsRatings && !_lastDrawsRatings) _loadRatings(items);
    _lastDrawsRatings = drawsRatings;
    final mode = UserPreferences.normalizeMediaBarMode(
      _prefs.effectiveMediaBarMode,
    );
    final contentType = _prefs.get(UserPreferences.mediaBarContentType);
    final itemCount = _prefs.get(UserPreferences.mediaBarItemCount);
    final sources = _sources();

    if (mode != _lastMode ||
        contentType != _lastContentType ||
        itemCount != _lastItemCount ||
        sources != _lastSources) {
      _lastMode = mode;
      _lastContentType = contentType;
      _lastItemCount = itemCount;
      _lastSources = sources;
      load(force: true);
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
    if (_state is! MediaBarLoading && !force && !_refill) {
      unawaited(_dropMissing());
      return;
    }
    if (_isLoading) {
      // A forced load asks for different titles than the one running, so it
      // runs once that one is done rather than being dropped.
      _reloadAfterLoad = _reloadAfterLoad || force;
      return;
    }
    _isLoading = true;
    final loadGeneration = ++_loadGeneration;
    final droppedBefore = _dropped.length;
    var previousReady = _state is MediaBarReady
        ? _state as MediaBarReady
        : null;
    final cacheKey = _cacheKey();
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
        final cached = await _cache.read(cacheKey, _client.accessToken);
        if (cached != null &&
            loadGeneration == _loadGeneration &&
            _state is MediaBarLoading) {
          previousReady = MediaBarReady(cached);
          _state = previousReady;
          _shownKey = cacheKey;
          _refill = false;
          fromCache = true;
          notifyListeners();
          _keepLookupsFor(cached);
          _loadRatings(cached);
          if (_isRandomSource) unawaited(_dropMissing());
        }
      }

      var nextState = await fresh;
      if (loadGeneration != _loadGeneration || _reloadAfterLoad) return;
      if (nextState is MediaBarReady) {
        final left = _withoutDropped(nextState.items, droppedBefore);
        if (left.isEmpty && nextState.items.isNotEmpty) return;
        if (left.length != nextState.items.length) {
          nextState = MediaBarReady(left);
        }
      }

      // A new random draw would swap the slide out from under the viewer, so
      // it waits on disk for the next start instead.
      if (fromCache && nextState is MediaBarReady && _isRandomSource) {
        unawaited(_saveForNextStart(cacheKey, nextState.items));
        return;
      }

      if (nextState is! MediaBarError ||
          previousReady == null ||
          !preserveCurrent ||
          _noneLeft) {
        _state = nextState;
        _shownKey = cacheKey;
        _refill = nextState is MediaBarError && (_noneLeft || _refill);
        _noneLeft = false;
      } else if (fromCache) {
        unawaited(_dropMissing());
      }

      notifyListeners();

      if (_state is MediaBarReady) {
        _keepLookupsFor((_state as MediaBarReady).items);
        _loadRatings((_state as MediaBarReady).items);
        _loadNewReleases(
          (_state as MediaBarReady).items,
          _shownKey ?? cacheKey,
        );
      }
    } finally {
      _isLoading = false;
      if (_reloadAfterLoad) {
        _reloadAfterLoad = false;
        load(force: true);
      } else if (_checkAfterLoad) {
        _checkAfterLoad = false;
        unawaited(_dropMissing());
      }
    }
  }

  Future<void> dropMissing() {
    _checkAfterLoad = _checkAfterLoad || _isLoading;
    return _dropMissing();
  }

  Future<void> _dropMissing() async {
    if (_checkingMissing) {
      _checkMissingAgain = true;
      return;
    }
    final ids = [
      for (final item in items)
        if (!item.isExternal && item.itemId.isNotEmpty) item.itemId,
    ];
    if (ids.isEmpty) return;
    _checkingMissing = true;
    final checkedKey = _shownKey ?? _cacheKey();
    try {
      final missing = await _missingFrom(
        ids,
      ).timeout(const Duration(minutes: 1));
      if (missing.isEmpty) return;
      _dropped.addAll(missing);
      final cacheKey = _shownKey ?? _cacheKey();
      for (final key in {checkedKey, cacheKey}) {
        unawaited(_cache.drop(key, missing));
      }
      final current = items;
      final kept = [
        for (final item in current)
          if (item.isExternal || !missing.contains(item.itemId)) item,
      ];
      if (kept.length == current.length) return;
      if (kept.isEmpty) {
        _noneLeft = true;
        unawaited(load(force: true));
        return;
      }
      final labelAgain = identical(_labeling, current);
      _state = MediaBarReady(kept);
      notifyListeners();
      _keepLookupsFor(kept);
      if (labelAgain) unawaited(_loadNewReleases(kept, cacheKey));
    } catch (_) {
    } finally {
      _checkingMissing = false;
      if (_checkMissingAgain) {
        _checkMissingAgain = false;
        unawaited(_dropMissing());
      }
    }
  }

  Future<Set<String>> _missingFrom(List<String> ids) async {
    final api = _client.itemsApi;
    if (api case final MissingItemsApi api) return api.missingItems(ids);
    final response = await api.getItems(
      ids: ids,
      recursive: true,
      limit: ids.length,
      enableTotalRecordCount: false,
    );
    final found = response['Items'];
    if (found is! List) return const {};
    final held = {
      for (final raw in found)
        if (raw is Map) _bareId(raw['Id']?.toString() ?? ''),
    };
    return {
      for (final id in ids)
        if (!held.contains(_bareId(id))) id,
    };
  }

  List<MediaBarSlideItem> _withoutDropped(
    List<MediaBarSlideItem> items,
    int since,
  ) {
    final gone = _dropped.skip(since).toSet();
    return [
      for (final item in items)
        if (item.isExternal || !gone.contains(item.itemId)) item,
    ];
  }

  static String _bareId(String id) => id.replaceAll('-', '').toLowerCase();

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
    _labeling = items;
    final labeled = await _withNewReleases(items);
    if (identical(_labeling, items)) _labeling = null;
    final state = _state;
    if (state is! MediaBarReady ||
        !identical(state.items, items) ||
        _noneLeft) {
      return;
    }
    unawaited(_cache.write(cacheKey, labeled, _client.accessToken));
    if (identical(labeled, items)) return;
    _state = MediaBarReady(labeled, labelsOnly: true);
    notifyListeners();
  }

  Future<void> _saveForNextStart(
    String cacheKey,
    List<MediaBarSlideItem> items,
  ) async {
    final droppedBefore = _dropped.length;
    try {
      final labeled = _withoutDropped(
        await _withNewReleases(items),
        droppedBefore,
      );
      await _cache.write(cacheKey, labeled, _client.accessToken);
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

  /// Drops the ratings and details of slides [items] no longer holds, so a
  /// reload keeps what the slides that stay already have.
  void _keepLookupsFor(List<MediaBarSlideItem> items) {
    final ids = {for (final item in items) item.itemId};
    _ratings.removeWhere((id, _) => !ids.contains(id));
    _galleryDetails.removeWhere((id, _) => !ids.contains(id));
  }

  Future<void> _loadRatings(List<MediaBarSlideItem> items) => Future.wait([
    for (final item in items)
      if (item.tmdbId != null) ensureRatings(item.itemId),
  ]);

  Future<void> _loadItemRatings(MediaBarSlideItem item) async {
    try {
      final tmdbId = await _mdbListRepository.resolveTmdbId(
        itemId: item.itemId,
        serverId: item.serverId,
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
