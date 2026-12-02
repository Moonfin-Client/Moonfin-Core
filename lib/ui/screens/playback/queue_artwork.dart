import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../util/image_file_service.dart';
import 'episode_browser.dart';

/// Queue art uses only server image APIs, not home-only raw URL enrichment.
/// A configured LAN/HTTP server is valid; a different origin or scheme is not.
String? queueArtworkUrl(
  ImageApi images,
  AggregatedItem item, {
  required String serverBaseUrl,
}) {
  try {
    String? url;
    if (item.type == 'Episode') {
      url = episodeStillUrl(images, item, maxWidth: 360);
    } else if (item.type == 'Movie') {
      if (item.backdropImageTags.isNotEmpty) {
        url = images.getBackdropImageUrl(
          item.id,
          maxWidth: 360,
          tag: item.backdropImageTags.first,
        );
      } else if (item.thumbImageTag?.isNotEmpty == true) {
        url = images.getThumbImageUrl(
          item.id,
          maxWidth: 360,
          tag: item.thumbImageTag,
        );
      } else if (item.primaryImageTag?.isNotEmpty == true) {
        url = images.getPrimaryImageUrl(
          item.id,
          maxWidth: 360,
          tag: item.primaryImageTag,
        );
      }
    }
    final trusted = Uri.tryParse(serverBaseUrl);
    final candidate = url == null ? null : Uri.tryParse(url);
    if (trusted == null ||
        candidate == null ||
        !['http', 'https'].contains(trusted.scheme) ||
        trusted.host.isEmpty ||
        candidate.userInfo.isNotEmpty ||
        candidate.scheme != trusted.scheme ||
        candidate.host != trusted.host ||
        candidate.port != trusted.port) {
      return null;
    }
    return url;
  } catch (_) {
    return null;
  }
}

/// Scoped to queue artwork. Never follow a redirect (including same-origin);
/// a redirect becomes the existing image placeholder instead of another fetch.
class QueueArtworkClient extends http.BaseClient {
  QueueArtworkClient(this._inner);
  final http.Client _inner;
  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    request.followRedirects = false;
    return _inner.send(request);
  }

  @override
  void close() => _inner.close();
}

// Separate cache avoids accepting content fetched through the old raw-URL path.
// Retain the existing bounded fetch implementation; no global image policy change.
final BaseCacheManager queueArtworkCacheManager = CacheManager(
  Config(
    'videoQueueServerArtworkV1',
    fileService: BoundedImageFileService(
      QueueArtworkClient(http.Client()),
      concurrentFetches: 2,
    ),
  ),
);
