import 'dart:async';

import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../playback/car_artwork.dart';
import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import 'deep_link_service.dart';

class WatchNextService {
  static const _channel = MethodChannel('org.moonfin.androidtv/watch_next');
  static const _maxItems = 20;
  // This window lets the progressive home-section loads on a cold start
  // coalesce into a single publish.
  static const _debounceDelay = Duration(seconds: 5);

  Timer? _debounce;
  String? _lastPublishedSignature;

  bool get _enabled => PlatformDetection.isAndroid && PlatformDetection.isTV;

  void update(List<HomeRow> rows) {
    if (!_enabled) return;
    _debounce?.cancel();
    _debounce = Timer(_debounceDelay, () => unawaited(_publish(rows)));
  }

  void clear() {
    if (!_enabled) return;
    _debounce?.cancel();
    _lastPublishedSignature = null;
    unawaited(_channel.invokeMethod('clear').catchError((_) {}));
  }

  void schedulePeriodicRefresh() {
    if (!_enabled) return;
    unawaited(_channel.invokeMethod('schedulePeriodic').catchError((_) {}));
  }

  void cancelPeriodicRefresh() {
    if (!_enabled) return;
    unawaited(_channel.invokeMethod('cancelPeriodic').catchError((_) {}));
  }

  Future<void> _publish(List<HomeRow> rows) async {
    try {
      // Built payloads embed DateTime.now() fallbacks, so change detection
      // uses the source rows instead.
      final signature = _signatureFor(rows);
      if (signature == _lastPublishedSignature) return;

      await CarArtwork.instance.ensureReady();
      final client = GetIt.instance<MediaServerClient>();
      final items = buildItems(rows, client);

      if (items.isEmpty) {
        await _channel.invokeMethod('clear');
        _lastPublishedSignature = signature;
        return;
      }

      await CarArtwork.instance.persistHosts();
      await _channel.invokeMethod('publish', {'items': items});
      _lastPublishedSignature = signature;
    } catch (_) {}
  }

  /// A stable fingerprint of everything that can change the published payload,
  /// mirroring the row/item filtering in [buildItems].
  static String _signatureFor(List<HomeRow> rows) {
    final buffer = StringBuffer();
    for (final row in rows.where(
      (r) => r.rowType == HomeRowType.resume || r.rowType == HomeRowType.nextUp,
    )) {
      buffer.write(row.rowType.name);
      for (final item in row.items) {
        buffer
          ..write('|')
          ..write(item.id)
          ..write(':')
          ..write(item.serverId)
          ..write(':')
          ..write(item.playbackPositionTicks ?? 0)
          ..write(':')
          ..write(item.rawData['UserData']?['LastPlayedDate'] ?? '')
          ..write(':')
          ..write(item.primaryImageTag ?? '');
      }
      buffer.write(';');
    }
    return buffer.toString();
  }

  static List<Map<String, dynamic>> buildItems(
    List<HomeRow> rows,
    MediaServerClient client,
  ) {
    // One card per show, the way the merged home row keeps it: Continue
    // Watching first so the episode with progress wins, except one already
    // marked watched, which gives way to the show's Next Up episode.
    List<AggregatedItem> itemsOf(HomeRowType type) => [
      for (final row in rows.where((r) => r.rowType == type)) ...row.items,
    ];
    final resume = itemsOf(HomeRowType.resume);
    final ordered = [
      ...resume.where((item) => !item.isPlayed),
      ...itemsOf(HomeRowType.nextUp),
      ...resume.where((item) => item.isPlayed),
    ];
    final seen = <String>{};
    final items = <Map<String, dynamic>>[];
    for (final item in ordered) {
      if (item.id.isEmpty || !seen.add(item.seriesId ?? item.id)) continue;
      final payload = buildProgramPayload(item, client, index: items.length);
      if (payload != null) items.add(payload);
      if (items.length >= _maxItems) break;
    }
    return items;
  }

  /// Shapes a movie, series or episode into the native program payload. Public
  /// so the launcher channel rows reuse the same fields. Returns null for other
  /// types.
  static Map<String, dynamic>? buildProgramPayload(
    AggregatedItem item,
    MediaServerClient client, {
    int index = 0,
  }) {
    final id = item.id;
    final isMovie = item.type == 'Movie';
    final isEpisode = item.type == 'Episode';
    final isSeries = item.type == 'Series';
    if (!isMovie && !isEpisode && !isSeries) return null;

    final serverId = item.serverId;
    final imageApi = client.imageApi;

    final poster = CarArtwork.instance
        .wrap(
          carAuthedImageUrl(
            client,
            isEpisode
                ? _episodePoster(item, imageApi)
                : (isSeries
                      ? _seriesPoster(item, imageApi)
                      : _moviePoster(item, imageApi)),
          ),
        )
        ?.toString();

    final resumeMs = item.playbackPositionTicks != null
        ? item.playbackPositionTicks! ~/ 10000
        : 0;
    final durationMs =
        item.runTimeTicks != null ? item.runTimeTicks! ~/ 10000 : null;

    final lastPlayed =
        parseServerDate(item.rawData['UserData']?['LastPlayedDate']);
    final lastEngagementMs = lastPlayed?.millisecondsSinceEpoch ??
        (DateTime.now().millisecondsSinceEpoch - index);

    return {
      'id': id,
      'serverId': serverId,
      'kind': isEpisode ? 'episode' : (isSeries ? 'series' : 'movie'),
      'title': isEpisode ? (item.seriesName ?? item.name) : item.name,
      if (isEpisode) 'episodeTitle': item.name,
      if (isEpisode && item.parentIndexNumber != null)
        'seasonNumber': item.parentIndexNumber,
      if (isEpisode && item.indexNumber != null) 'episodeNumber': item.indexNumber,
      'description': ?item.overview,
      'posterUri': ?poster,
      'resumePositionMs': resumeMs,
      'durationMs': ?durationMs,
      'lastEngagementMs': lastEngagementMs,
    };
  }

  /// A show's card wants the wide 16:9 thumb that carries its title, then its
  /// poster, and only falls back to fanart that names nothing.
  ///
  /// Each tag is asked for against the item it came from, so a show's own tag
  /// never goes out paired with its parent folder's id.
  static String? _seriesPoster(AggregatedItem item, ImageApi imageApi) {
    final thumb = item.thumbImageTag;
    if (thumb != null && thumb.isNotEmpty) {
      return imageApi.getThumbImageUrl(item.id, maxWidth: 960, tag: thumb);
    }
    final parentThumbId = item.parentThumbItemId;
    final parentThumb = item.parentThumbImageTag;
    if (parentThumbId != null && parentThumb != null && parentThumb.isNotEmpty) {
      return imageApi.getThumbImageUrl(
        parentThumbId,
        maxWidth: 960,
        tag: parentThumb,
      );
    }
    final primary = item.primaryImageTag;
    if (primary != null && primary.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(item.id, maxHeight: 720, tag: primary);
    }
    final seriesId = item.seriesId;
    final seriesPrimary = item.seriesPrimaryImageTag;
    if (seriesId != null && seriesPrimary != null && seriesPrimary.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(
        seriesId,
        maxHeight: 720,
        tag: seriesPrimary,
      );
    }
    final backdrops = item.backdropImageTags;
    if (backdrops.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: 960,
        tag: backdrops.first,
      );
    }
    final parentBackdropId = item.parentBackdropItemId;
    final parentBackdrops = item.parentBackdropImageTags;
    if (parentBackdropId != null && parentBackdrops.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        parentBackdropId,
        maxWidth: 960,
        tag: parentBackdrops.first,
      );
    }
    return null;
  }

  /// The launcher card is 16:9, so a wide image is asked for first and the
  /// upright poster is only a last resort.
  static String? _moviePoster(AggregatedItem item, ImageApi imageApi) {
    final thumb = item.thumbImageTag;
    if (thumb != null && thumb.isNotEmpty) {
      return imageApi.getThumbImageUrl(item.id, maxWidth: 960, tag: thumb);
    }
    final backdrops = item.backdropImageTags;
    if (backdrops.isNotEmpty) {
      return imageApi.getBackdropImageUrl(item.id, maxWidth: 960, tag: backdrops.first);
    }
    final tag = item.primaryImageTag;
    if (tag != null && tag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(item.id, maxHeight: 720, tag: tag);
    }
    return null;
  }

  static String? _episodePoster(AggregatedItem item, ImageApi imageApi) {
    final tag = item.primaryImageTag;
    if (tag != null && tag.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(item.id, maxWidth: 960, tag: tag);
    }
    final seriesId = item.seriesId;
    final seriesThumb = item.seriesThumbImageTag;
    if (seriesId != null && seriesThumb != null && seriesThumb.isNotEmpty) {
      return imageApi.getThumbImageUrl(seriesId, maxWidth: 960, tag: seriesThumb);
    }
    final seriesPrimary = item.seriesPrimaryImageTag;
    if (seriesId != null && seriesPrimary != null && seriesPrimary.isNotEmpty) {
      return imageApi.getPrimaryImageUrl(seriesId, maxHeight: 720, tag: seriesPrimary);
    }
    return null;
  }

  void startDeepLinkListener(void Function(String route) onRoute) {
    if (!_enabled) return;

    void dispatch(String? url) {
      if (url == null) return;
      final uri = Uri.tryParse(url);
      if (uri == null) return;
      final route = DeepLinkService.routeForDeepLink(uri);
      if (route != null) onRoute(route);
    }

    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink') {
        dispatch(call.arguments as String?);
      }
      return null;
    });

    () async {
      try {
        dispatch(await _channel.invokeMethod<String>('getInitialDeepLink'));
      } catch (_) {}
    }();
  }
}
