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

  Future<File> _file() async {
    final dir = PlatformDetection.isAppleTV
        ? await getApplicationCacheDirectory()
        : await getApplicationSupportDirectory();
    return File('${dir.path}/$_fileName');
  }

  /// The slides saved under [cacheKey], or null on any miss.
  Future<List<MediaBarSlideItem>?> read(String cacheKey) async {
    try {
      final file = await _file();
      if (!file.existsSync()) return null;
      final decoded = jsonDecode(await file.readAsString());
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

  Future<void> _lastWrite = Future.value();

  /// Writes land in the order they were asked for, so a slower older write
  /// never lands on top of a newer one.
  Future<void> write(String cacheKey, List<MediaBarSlideItem> slides) {
    if (slides.isEmpty) return _lastWrite;
    final payload = jsonEncode({
      'key': cacheKey,
      'savedAt': DateTime.now().millisecondsSinceEpoch,
      'slides': [for (final slide in slides) slide.toJson()],
    });
    return _lastWrite = _lastWrite.then((_) async {
      try {
        await (await _file()).writeAsString(payload, flush: true);
      } catch (_) {}
    });
  }
}
