import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../../util/platform_detection.dart';
import '../models/media_bar_slide_item.dart';

/// Keeps the media bar's slides on disk so a cold start shows them at once
/// while the bar loads in the background. One slot, so another server, user
/// or bar setting reads as a miss. Never throws to the caller.
class MediaBarCacheStore {
  static const _fileName = 'media_bar_cache.json';

  static const _maxAge = Duration(days: 3);

  /// Stands in for the access token in the file, so the art URLs that carry
  /// one don't leave it on disk.
  static const _tokenMark = '{moonfin-token}';

  Future<File> _file() async {
    final dir = PlatformDetection.isAppleTV
        ? await getApplicationCacheDirectory()
        : await getApplicationSupportDirectory();
    return File('${dir.path}/$_fileName');
  }

  /// The slides saved under [cacheKey], or null on any miss.
  Future<List<MediaBarSlideItem>?> read(String cacheKey, String? token) async {
    try {
      final file = await _file();
      if (!file.existsSync()) return null;
      final saved = await file.readAsString();
      final decoded = jsonDecode(
        token == null ? saved : saved.replaceAll(_tokenMark, token),
      );
      if (decoded is! Map || decoded['key'] != cacheKey) return null;
      final savedAt = decoded['savedAt'];
      if (savedAt is! int) return null;
      final age = DateTime.now().millisecondsSinceEpoch - savedAt;
      if (age < 0 || age > _maxAge.inMilliseconds) return null;
      final slides = [
        for (final raw in (decoded['slides'] as List?) ?? const [])
          ?MediaBarSlideItem.fromJson(raw),
      ];
      return slides.isEmpty ? null : slides;
    } catch (_) {
      return null;
    }
  }

  Future<void> drop(String cacheKey, Set<String> itemIds) {
    return _lastWrite = _lastWrite.then((_) async {
      try {
        final file = await _file();
        if (!file.existsSync()) return;
        final decoded = jsonDecode(await file.readAsString());
        if (decoded is! Map || decoded['key'] != cacheKey) return;
        final slides = decoded['slides'] as List;
        final kept = [
          for (final slide in slides)
            if (slide is! Map ||
                slide['serverId'] == MediaBarSlideItem.externalServerId ||
                !itemIds.contains(slide['itemId']))
              slide,
        ];
        if (kept.length == slides.length) return;
        await file.writeAsString(
          jsonEncode({...decoded, 'slides': kept}),
          flush: true,
        );
      } catch (_) {}
    });
  }

  static Future<void> _lastWrite = Future.value();

  /// Writes land in the order they were asked for, so a slower older write
  /// never lands on top of a newer one.
  Future<void> write(
    String cacheKey,
    List<MediaBarSlideItem> slides,
    String? token,
  ) {
    if (slides.isEmpty) return _lastWrite;
    final encoded = jsonEncode({
      'key': cacheKey,
      'savedAt': DateTime.now().millisecondsSinceEpoch,
      'slides': [for (final slide in slides) slide.toJson()],
    });
    final payload = token == null || token.isEmpty
        ? encoded
        : encoded.replaceAll(token, _tokenMark);
    return _lastWrite = _lastWrite.then((_) async {
      try {
        await (await _file()).writeAsString(payload, flush: true);
      } catch (_) {}
    });
  }
}
