import 'dart:async';
import 'dart:io';
import 'dart:typed_data' show BytesBuilder;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:path/path.dart' as path;
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../../util/server_url.dart';
import '../models/aggregated_item.dart';
import '../offline/connectivity_aware_media_server_client.dart';
import '../utils/blocked_ratings.dart';
import '../utils/bounded_concurrency.dart';
import 'row_data_source.dart';
import 'storage_path_service.dart';

class IosWidgetService {
  static const _channel = MethodChannel('moonfin/ios_widgets');
  static const _limit = 6;
  static const _imageLimit = 1536 * 1024;
  static const _artworkTimeout = Duration(seconds: 6);
  static const _allSections = {
    'continueWatching',
    'nextUp',
    'recentlyAdded',
    'favorites',
  };
  static const _shows = ['Series', 'Episode'];
  static const _moviesAndShows = ['Movie', 'Series'];

  static Timer? _debounce;
  static Future<bool> Function()? _pendingRefresh;
  static bool _refreshing = false;
  static final _scheduledSections = <String>{};
  static int _generation = 0;
  static bool _clearRequired = false;

  static bool displaysHistory(UserPreferences preferences) =>
      !preferences.get(UserPreferences.kidsModeEnabled);

  static SessionRepository? _sessionForOwner(
    MediaServerClient ownerClient,
    String ownerUserId,
  ) {
    final services = GetIt.instance;
    if (!services.isRegistered<SessionRepository>() ||
        !services.isRegistered<MediaServerClient>() ||
        !identical(services<MediaServerClient>(), ownerClient)) {
      return null;
    }
    final session = services<SessionRepository>();
    if (session.accountSelectionGeneration == null ||
        session.activeServerId == null ||
        session.activeUserId != ownerUserId) {
      return null;
    }
    return session;
  }

  /// Home refreshes after playback and also on foreground. Coalesce its
  /// progressive row loads into one widget refresh.
  static void scheduleRefresh(
    RowDataSource source, {
    required MediaServerClient ownerClient,
    required String ownerUserId,
    bool playbackOnly = false,
  }) {
    if (!PlatformDetection.isIOS ||
        _sessionForOwner(ownerClient, ownerUserId) == null) {
      return;
    }
    _scheduledSections.addAll(
      playbackOnly ? const {'continueWatching', 'nextUp'} : _allSections,
    );
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), () {
      _pendingRefresh = () {
        final sections = {..._scheduledSections};
        _scheduledSections.clear();
        return refresh(
          source,
          ownerClient: ownerClient,
          ownerUserId: ownerUserId,
          requested: sections,
        );
      };
      unawaited(_drain());
    });
  }

  static Future<void> _drain() async {
    if (_refreshing) return;
    _refreshing = true;
    try {
      while (_pendingRefresh != null) {
        final next = _pendingRefresh!;
        _pendingRefresh = null;
        try {
          if (!await next()) debugPrint('[iOS widgets] refresh incomplete');
        } catch (error) {
          debugPrint('[iOS widgets] refresh failed: ${error.runtimeType}');
        }
      }
    } finally {
      _refreshing = false;
    }
  }

  /// Reads the active server directly so hidden, rearranged, or merged Home
  /// rows do not remove a widget’s underlying feed.
  @visibleForTesting
  static Future<bool> refresh(
    RowDataSource source, {
    required MediaServerClient ownerClient,
    required String ownerUserId,
    Set<String> requested = _allSections,
  }) async {
    if (!PlatformDetection.isIOS || requested.isEmpty) return true;
    final session = _sessionForOwner(ownerClient, ownerUserId);
    if (session == null) return true;
    final selection = session.accountSelectionGeneration;
    final serverId = session.activeServerId!;
    final preferences = GetIt.instance<UserPreferences>();
    if (!displaysHistory(preferences)) {
      await clear(retry: true);
      return true;
    }

    final generation = _generation;
    final blockedRatings = preferences.get(
      UserPreferences.blockedParentalRatings,
    );
    // Offline rows come from the downloads catalog and would replace the last
    // online snapshot.
    bool current() =>
        !shouldUseOfflineCatalog() &&
        generation == _generation &&
        session.accountSelectionGeneration == selection &&
        session.activeServerId == serverId &&
        identical(_sessionForOwner(ownerClient, ownerUserId), session) &&
        displaysHistory(preferences) &&
        preferences.get(UserPreferences.blockedParentalRatings) ==
            blockedRatings;

    if (await _send<bool>('isAvailable') != true || !current()) return true;
    if (_clearRequired) {
      await _clearCache();
      if (!current()) return true;
    }

    final url = ownerClient.baseUrl;
    final sections = <String, List<AggregatedItem>>{};
    var failed = false;
    Future<void> load(
      String section,
      Future<List<AggregatedItem>> Function() fetch,
    ) async {
      if (!requested.contains(section)) return;
      try {
        sections[section] = await fetch().timeout(const Duration(seconds: 15));
      } catch (error) {
        // Recent items may belong to a library hidden since the last snapshot.
        if (section == 'recentlyAdded') sections[section] = const [];
        failed = true;
        debugPrint('[iOS widgets] $section fetch failed: ${error.runtimeType}');
      }
    }

    await Future.wait([
      load('continueWatching', () async {
        final row = await source.loadResume(url);
        return preferences.filterContinueWatching(row.items);
      }),
      load('nextUp', () async {
        final row = await source.loadNextUp(url);
        return preferences.filterNextUp(row.items);
      }),
      load('recentlyAdded', () async {
        final rows = await Future.wait([
          source.loadLatestByType(
            url,
            const ['Movie'],
            limit: _limit,
            respectLibraryVisibility: true,
          ),
          source.loadLatestByType(
            url,
            _shows,
            limit: _limit,
            respectLibraryVisibility: true,
          ),
        ]);
        return rows.expand((items) => items).toList()..sort(
          (a, b) => (b.dateCreated?.millisecondsSinceEpoch ?? 0).compareTo(
            a.dateCreated?.millisecondsSinceEpoch ?? 0,
          ),
        );
      }),
      load('favorites', () async {
        final row = await source.loadFavorites(
          url,
          rowId: 'favorites',
          title: 'Favorites',
          includeItemTypes: _moviesAndShows,
        );
        return row.items;
      }),
    ]);
    if (!current() || sections.isEmpty) return !failed;

    bool belongsToServer(AggregatedItem item) =>
        isStoredServer(item.serverId, serverId: serverId, baseUrl: url);
    final ratingFilter = activeParentalFilter;
    final seriesRatings = <String, String?>{};
    if (ratingFilter.isActive) {
      final seriesIds = {
        for (final MapEntry(key: section, value: items) in sections.entries)
          for (final item in items)
            if (belongsToServer(item) && _usesSeriesRating(item, section))
              if (item.seriesId case final id? when id.isNotEmpty) id,
      };
      if (seriesIds.isNotEmpty) {
        try {
          final response = await ownerClient.itemsApi
              .getItems(ids: seriesIds.toList())
              .timeout(const Duration(seconds: 6));
          for (final item in response['Items'] as List? ?? const []) {
            if (item is Map && seriesIds.contains(item['Id']?.toString())) {
              seriesRatings[item['Id'].toString()] = item['OfficialRating']
                  ?.toString();
            }
          }
        } catch (error) {
          failed = true;
          debugPrint(
            '[iOS widgets] series ratings fetch failed: ${error.runtimeType}',
          );
        }
        if (!current()) return !failed;
      }
    }

    final images = <String, Future<Uint8List?>>{};
    final payload = <String, List<Map<String, Object?>>>{};
    final artworkJobs = <Future<void> Function()>[];
    final transport = HttpClient()
      ..connectionTimeout = _artworkTimeout
      ..maxConnectionsPerHost = 4;
    try {
      Future<String?>? localImageRoot;
      for (final section in sections.entries) {
        final records = <Map<String, Object?>>[];
        final collection =
            section.key == 'favorites' || section.key == 'recentlyAdded';
        final ids = <String>{};
        for (final item in section.value) {
          if (item.id.isEmpty ||
              item.name.trim().isEmpty ||
              !belongsToServer(item)) {
            continue;
          }
          var rating = item.officialRating;
          if (ratingFilter.isActive && _usesSeriesRating(item, section.key)) {
            if (!seriesRatings.containsKey(item.seriesId)) continue;
            rating = seriesRatings[item.seriesId];
          }
          if (ratingFilter.isBlockedRating(rating)) continue;
          final itemId =
              section.key == 'recentlyAdded' && item.type == 'Episode'
              ? item.seriesId ?? item.id
              : item.id;
          final record = _record(item, itemId, section.key, serverId);
          if (record == null || !ids.add(itemId)) continue;
          final featured = records.isEmpty;
          records.add(record);
          artworkJobs.add(() async {
            if (!current()) return;
            final poster = _poster(ownerClient.imageApi, item);
            final backdrop = _backdrop(ownerClient.imageApi, item);
            Future<Uint8List?> artwork(String? url) => url == null
                ? Future.value()
                : images.putIfAbsent(
                    url,
                    () => _fetchArt(
                      ownerClient,
                      transport,
                      url,
                      () => localImageRoot ??= _imageRoot(),
                    ),
                  );
            final needsWide = featured || !collection;
            final image = needsWide ? await artwork(backdrop) : null;
            if (image != null) record['backdrop'] = image;
            if (collection || image == null) {
              final portrait = await artwork(poster);
              if (portrait != null) record['poster'] = portrait;
            }
          });
          if (records.length >= (collection ? _limit : 4)) break;
        }
        payload[section.key] = records;
      }
      await mapBounded(artworkJobs, 4, (job) => job());
      if (current()) {
        await _channel.invokeMethod<void>('update', {
          ...payload,
          'owner': _owner(serverId, ownerUserId),
        });
      }
    } finally {
      transport.close(force: true);
    }
    return !failed;
  }

  static bool _usesSeriesRating(AggregatedItem item, String section) =>
      (item.type == 'Episode' &&
          (section == 'recentlyAdded' ||
              (item.officialRating?.trim().isEmpty ?? true))) ||
      // Recent can turn an episode into a series card with the episode's metadata.
      (item.type == 'Series' && item.seriesId == item.id);

  static Map<String, Object?>? _record(
    AggregatedItem item,
    String itemId,
    String section,
    String serverId,
  ) {
    final episode = item.type == 'Episode';
    if (!episode && item.type != 'Movie' && item.type != 'Series') return null;
    final resume = section == 'continueWatching';
    if (resume && item.type == 'Series') return null;
    if (section == 'nextUp' && !episode) return null;
    final duration = item.runTimeTicks ?? 0;
    final position = item.playbackPositionTicks ?? 0;
    if (resume && (position <= 0 || (duration > 0 && position >= duration))) {
      return null;
    }
    final show = episode ? item.seriesName?.trim() : null;
    final season = item.parentIndexNumber;
    final number = item.indexNumber;
    final year = item.productionYear;
    final detail = episode && number != null
        ? season == null
              ? 'E$number'
              : 'S$season E$number'
        : year?.toString();
    return {
      'id': itemId,
      'title': show != null && show.isNotEmpty ? show : item.name,
      'detail': ?detail,
      if (episode) 'subtitle': item.name,
      if (resume && duration > 0) ...{
        'progress': position / duration,
        'minutesLeft':
            ((duration - position) / (Duration.microsecondsPerMinute * 10))
                .ceil(),
      },
      'destination': Uri(
        scheme: 'moonfin',
        host: resume ? 'play' : 'item',
        queryParameters: {'id': itemId, 'serverId': serverId},
      ).toString(),
    };
  }

  static String? _poster(ImageApi api, AggregatedItem item) {
    if (item.type == 'Episode') {
      final series = item.seriesId ?? item.parentPrimaryImageItemId;
      final tag = item.seriesPrimaryImageTag ?? item.parentPrimaryImageTag;
      if (series != null && tag != null) {
        return api.getPrimaryImageUrl(series, maxWidth: 320, tag: tag);
      }
    }
    final tag = item.primaryImageTag ?? item.primaryImageTagField;
    return tag == null
        ? null
        : api.getPrimaryImageUrl(item.id, maxWidth: 320, tag: tag);
  }

  static String? _backdrop(ImageApi api, AggregatedItem item) {
    final parent = item.parentBackdropItemId;
    if (item.type == 'Episode' && parent != null) {
      final tag = item.parentBackdropImageTags.firstOrNull;
      if (tag != null) {
        return api.getBackdropImageUrl(parent, maxWidth: 640, tag: tag);
      }
    }
    final thumb = item.thumbImageTag;
    if (thumb != null) {
      return api.getThumbImageUrl(item.id, maxWidth: 640, tag: thumb);
    }
    final tag = item.backdropImageTags.firstOrNull;
    if (tag != null) {
      return api.getBackdropImageUrl(item.id, maxWidth: 640, tag: tag);
    }
    return null;
  }

  static Future<String?> _imageRoot() async {
    final services = GetIt.instance;
    if (!services.isRegistered<StoragePathService>()) return null;
    final directory = await services<StoragePathService>().getImageCacheDir();
    return directory.resolveSymbolicLinks();
  }

  static Future<Uint8List?> _fetchArt(
    MediaServerClient client,
    HttpClient transport,
    String url,
    Future<String?> Function() localImageRoot,
  ) async {
    try {
      final pending = CachedNetworkImageProvider.urlResolver?.call(url);
      final resolved = pending == null
          ? url
          : await pending.timeout(_artworkTimeout);
      if (resolved == null || resolved.isEmpty) return null;
      final uri = Uri.tryParse(resolved);
      if (uri == null || uri.userInfo.isNotEmpty) return null;
      if (uri.scheme != 'https' && uri.scheme != 'http') {
        if (uri.hasScheme && uri.scheme != 'file') return null;
        final local = uri.scheme == 'file' ? File.fromUri(uri) : File(resolved);
        final root = await localImageRoot();
        if (root == null) return null;
        final real = await local.resolveSymbolicLinks();
        return path.isWithin(root, real) ? await _readArt(File(real)) : null;
      }

      final base = Uri.parse(client.baseUrl);
      final sameOrigin = base.origin == uri.origin;
      if (!sameOrigin && uri.scheme != 'https') return null;
      final manager = CachedNetworkImageProvider.defaultCacheManager;
      final key =
          CachedNetworkImageProvider.cacheKeyFor?.call(resolved) ?? resolved;
      final cached = await manager
          .getFileFromCache(key)
          .timeout(_artworkTimeout)
          .catchError((Object _) => null);
      if (cached != null && cached.validTill.isAfter(DateTime.now())) {
        final bytes = await _readArt(cached.file);
        if (bytes != null) return bytes;
      }

      // Only the selected server receives its auth headers. Signed CDN URLs
      // already carry their own proof. Reject redirects to keep auth scoped.
      final request = await transport.getUrl(uri);
      request.followRedirects = false;
      serverImageHeaders.forEach(request.headers.set);
      if (sameOrigin && client.serverType != ServerType.silo) {
        serverAuthHeaders(client).forEach(request.headers.set);
      }
      try {
        final response = await request.close().timeout(_artworkTimeout);
        if (response.statusCode != HttpStatus.ok ||
            response.contentLength > _imageLimit) {
          await response.listen(null).cancel();
          return null;
        }
        final bytes = BytesBuilder(copy: false);
        final elapsed = Stopwatch()..start();
        await for (final chunk in response.timeout(_artworkTimeout)) {
          if (bytes.length + chunk.length > _imageLimit ||
              elapsed.elapsed >= _artworkTimeout) {
            return null;
          }
          bytes.add(chunk);
        }
        return bytes.isEmpty ? null : bytes.takeBytes();
      } finally {
        // Also abort a response whose headers didn't arrive in time.
        request.abort();
      }
    } catch (_) {
      return null;
    }
  }

  static Future<Uint8List?> _readArt(File file) async {
    if (await file.length() > _imageLimit) return null;
    return file.readAsBytes();
  }

  static void setPalette(ThemeColorTokens colors) {
    unawaited(
      _send<void>('palette', {
        'background': colors.background.toARGB32() & 0xffffff,
        'surface': colors.surface.toARGB32() & 0xffffff,
        'text': colors.onBackground.toARGB32() & 0xffffff,
        'accent': colors.accent.toARGB32() & 0xffffff,
      }),
    );
  }

  static String _owner(String serverId, String userId) => '$serverId/$userId';

  /// Hides every snapshot unless [keep] is the account that wrote them, so
  /// restoring the same account at launch leaves the widgets in place.
  static Future<void> clear({
    bool retry = false,
    ({String serverId, String userId})? keep,
  }) async {
    if (!PlatformDetection.isIOS) return;
    _generation++;
    _debounce?.cancel();
    _pendingRefresh = null;
    _scheduledSections.clear();
    _clearRequired = true;
    final generation = _generation;
    final owner = keep == null ? null : _owner(keep.serverId, keep.userId);
    for (var attempt = 0; ; attempt++) {
      try {
        await _clearCache(owner);
        return;
      } catch (_) {
        if (!retry || attempt == 2) rethrow;
        await Future<void>.delayed(Duration(seconds: attempt + 1));
        if (!_clearRequired || generation != _generation) return;
      }
    }
  }

  static Future<void> _clearCache([String? keepOwner]) async {
    final generation = _generation;
    await _channel.invokeMethod<void>('clear', keepOwner);
    if (generation == _generation) _clearRequired = false;
  }

  static Future<T?> _send<T>(String method, [Object? arguments]) async {
    if (!PlatformDetection.isIOS) return null;
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on PlatformException catch (error) {
      debugPrint('[iOS widgets] ${error.code}');
    } on MissingPluginException {
      // The bridge is only present in the native iOS runner.
    }
    return null;
  }
}
