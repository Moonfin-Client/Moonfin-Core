import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'image_file_service.dart';
import 'platform_detection.dart';
import 'server_url.dart';

/// Prefix for per-system game-artwork caches. Sharing the global media cache
/// would let game browsing evict movie, TV, and music artwork.
const gameArtworkCacheKey = 'moonfin-game-artwork';

/// Game artwork deliberately has a dedicated global disk ceiling. It must not
/// consume the user-configured media image cache budget, which is reserved for
/// Movies, TV, and Music artwork.
const gameArtworkCacheBudgetBytes = 150 * 1024 * 1024;
const gameArtworkCacheMaxObjectsPerSystem = 900;

/// A compact, path-safe cache key for one `libraryId/systemId` scope.
///
/// Base64-url encoding avoids leaking directory separators into the cache
/// directory name while retaining a deterministic, collision-free mapping.
String gameArtworkCacheKeyForScope(String scope) {
  final encoded = base64Url.encode(utf8.encode(scope)).replaceAll('=', '');
  return '$gameArtworkCacheKey-$encoded';
}

String gameArtworkScope(String libraryId, String systemId) =>
    '$libraryId/$systemId';

bool isGameArtworkCacheDirectoryName(String name) =>
    name == gameArtworkCacheKey || name.startsWith('$gameArtworkCacheKey-');

/// Keeps a cache's index in the app's cache folder. Apple TV has no Application
/// Support folder and won't let the app create one, so the default index never
/// opens there and every image fails to save.
@visibleForTesting
class CacheFolderJsonRepository extends JsonCacheInfoRepository {
  CacheFolderJsonRepository(String cacheKey) : super(databaseName: cacheKey);

  @override
  Future<bool> open() async {
    path ??=
        '${(await getApplicationCacheDirectory()).path}/$databaseName.json';
    return super.open();
  }
}

/// Keeps access tokens out of a cache's index. Cover URLs carry one, and the
/// index it wraps would save it with every row.
@visibleForTesting
class TokenFreeCacheRepository implements CacheInfoRepository {
  TokenFreeCacheRepository(this._inner, this._files);

  final CacheInfoRepository _inner;
  final FileSystem _files;

  static CacheObject _clean(CacheObject object, {bool keepId = true}) =>
      CacheObject(
        withoutTokenParam(object.url),
        key: withoutTokenParam(object.key),
        id: keepId ? object.id : null,
        relativePath: object.relativePath,
        validTill: object.validTill,
        eTag: object.eTag,
        length: object.length,
        touched: object.touched,
      );

  @override
  Future<bool> open() async {
    final opened = await _inner.open();
    // Several rows can end on one key, such as one per sign in. The row used
    // last stays and the others go with their files.
    final rows = await _inner.getAllObjects();
    final never = DateTime(0);
    final kept = <String, CacheObject>{};
    for (final row in rows) {
      final key = withoutTokenParam(row.key);
      final other = kept[key];
      if (other == null ||
          (row.touched ?? never).isAfter(other.touched ?? never)) {
        kept[key] = row;
      }
    }
    for (final row in rows) {
      final keep = kept[withoutTokenParam(row.key)]!;
      if (identical(row, keep)) continue;
      await _inner.delete(row.id!);
      if (row.relativePath == keep.relativePath) continue;
      try {
        final file = await _files.createFile(row.relativePath);
        if (await file.exists()) await file.delete();
      } catch (_) {}
    }
    // Rows from before tokens were left out move to the keys covers have now,
    // so they aren't downloaded again.
    for (final row in kept.values) {
      final clean = _clean(row, keepId: false);
      if (clean.url == row.url && clean.key == row.key) continue;
      await _inner.delete(row.id!);
      await _inner.insert(clean, setTouchedToNow: false);
    }
    return opened;
  }

  @override
  Future<CacheObject?> get(String key) => _inner.get(withoutTokenParam(key));

  @override
  Future<CacheObject> insert(
    CacheObject cacheObject, {
    bool setTouchedToNow = true,
  }) => _inner.insert(_clean(cacheObject), setTouchedToNow: setTouchedToNow);

  @override
  Future<int> update(CacheObject cacheObject, {bool setTouchedToNow = true}) =>
      _inner.update(_clean(cacheObject), setTouchedToNow: setTouchedToNow);

  @override
  Future<dynamic> updateOrInsert(CacheObject cacheObject) =>
      _inner.updateOrInsert(_clean(cacheObject));

  @override
  Future<bool> exists() => _inner.exists();

  @override
  Future<int> delete(int id) => _inner.delete(id);

  @override
  Future<int> deleteAll(Iterable<int> ids) => _inner.deleteAll(ids);

  @override
  Future<List<CacheObject>> getAllObjects() => _inner.getAllObjects();

  @override
  Future<List<CacheObject>> getObjectsOverCapacity(int capacity) =>
      _inner.getObjectsOverCapacity(capacity);

  @override
  Future<List<CacheObject>> getOldObjects(Duration maxAge) =>
      _inner.getOldObjects(maxAge);

  @override
  Future<bool> close() => _inner.close();

  @override
  Future<void> deleteDataFile() => _inner.deleteDataFile();
}

Config _gameArtworkConfig(String cacheKey, int maxObjects) {
  // The index and file system the cache picks for this platform when it's
  // given none.
  final stock = Config(cacheKey);
  return Config(
    cacheKey,
    stalePeriod: const Duration(days: 14),
    maxNrOfCacheObjects: maxObjects,
    fileService: BoundedImageFileService(http.Client()),
    fileSystem: stock.fileSystem,
    repo: TokenFreeCacheRepository(
      PlatformDetection.isAppleTV
          ? CacheFolderJsonRepository(cacheKey)
          : stock.repo,
      stock.fileSystem,
    ),
  );
}

final Map<String, BaseCacheManager> _gameArtworkCacheManagers =
    <String, BaseCacheManager>{};

/// Returns the cache dedicated to one game system. A system's art remains
/// available while the user filters or scrolls within it; inactive systems are
/// evicted as whole units only when the shared game-art budget needs room.
BaseCacheManager gameArtworkCacheManagerForScope(String scope) {
  final cacheKey = gameArtworkCacheKeyForScope(scope);
  return _gameArtworkCacheManagers.putIfAbsent(
    cacheKey,
    () => CacheManager(
      _gameArtworkConfig(cacheKey, gameArtworkCacheMaxObjectsPerSystem),
    ),
  );
}

/// Clears a cache managed in this process without invalidating the manager's
/// own metadata database. Returns false for a cache created by an older app
/// session, where deleting its directory is safe.
Future<bool> clearLiveGameArtworkCache(String cacheKey) async {
  final manager = _gameArtworkCacheManagers[cacheKey];
  if (manager == null) return false;
  await manager.emptyCache();
  return true;
}

/// Test-only: a manager left registered makes a later test's cache look live to
/// [clearLiveGameArtworkCache], so test order would decide the result.
@visibleForTesting
void resetGameArtworkCacheManagers() => _gameArtworkCacheManagers.clear();

/// Backward-compatible fallback for callers that do not know a system. New
/// game screens should use [gameArtworkCacheManagerForScope] instead.
final BaseCacheManager gameArtworkCacheManager =
    gameArtworkCacheManagerForScope('_unscoped');

/// Systems-list tiles use a handful of preview thumbnails per system (up to
/// four) drawn from every system the user has ever browsed. Kept in its own
/// cache manager, with its own tiny budget, so the per-system sweep below
/// never touches it: revisiting the systems list must never re-download tile
/// art, even right after switching away from a system purges its own cache.
const gameSystemArtworkCacheKey = 'moonfin-game-systems';

/// Tens of systems times up to four preview thumbnails each is a small,
/// roughly fixed working set, so this budget is deliberately small.
const gameSystemArtworkCacheBudgetBytes = 24 * 1024 * 1024;

final BaseCacheManager gameSystemArtworkCacheManager = CacheManager(
  _gameArtworkConfig(gameSystemArtworkCacheKey, 300),
);
