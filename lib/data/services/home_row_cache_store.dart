import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:collection/collection.dart';
import 'package:path_provider/path_provider.dart';

import '../../util/platform_detection.dart';
import '../models/aggregated_item.dart';
import '../models/home_row.dart';
import 'leaving_soon.dart';

/// Persists the home rows to a single JSON file so a cold start can paint
/// cached content immediately, then revalidate in the background.
///
/// Single-slot: only the last-written (server + section config) signature is
/// kept, so switching servers or changing the home layout invalidates it on the
/// next read. All operations are best-effort and never throw to the caller.
class HomeRowCacheStore {
  static const _fileName = 'home_rows_cache.json';

  static const _maxAge = Duration(days: 3);

  /// Rows whose items are only true for the minutes they describe. Replaying
  /// them from disk paints programs that already ended.
  static bool isTimeBound(HomeRowType rowType) =>
      rowType == HomeRowType.liveTvOnNow;

  /// Rows never written to the cache: the time-bound ones, and Leaving Soon,
  /// where a title kept since the save would come back with it. A cold start
  /// finds nothing cached for these, which says nothing about whether they
  /// are empty.
  static bool isNeverCached(HomeRow row) =>
      isTimeBound(row.rowType) || row.id == leavingSoonRowId;

  Future<File> _file() async {
    final dir = PlatformDetection.isAppleTV
        ? await getApplicationCacheDirectory()
        : await getApplicationSupportDirectory();
    return File('${dir.path}/$_fileName');
  }

  /// Returns the cached rows for [cacheKey], or null on any miss (no file,
  /// signature mismatch, too old, corrupt, or empty).
  Future<List<HomeRow>?> read(String cacheKey) async {
    try {
      final file = await _file();
      if (!file.existsSync()) return null;
      final raw = await file.readAsString();
      // The cache file can be hundreds of KB; keep JSON off the UI isolate.
      final decoded = await Isolate.run(() => jsonDecode(raw));
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['key'] != cacheKey) return null;
      final savedAt = decoded['savedAt'];
      if (savedAt is int) {
        final age = DateTime.now().millisecondsSinceEpoch - savedAt;
        if (age < 0 || age > _maxAge.inMilliseconds) return null;
      }
      final rawRows = decoded['rows'];
      if (rawRows is! List) return null;
      final rows = <HomeRow>[];
      for (final raw in rawRows) {
        if (raw is! Map) continue;
        final row = _rowFromJson(raw.cast<String, dynamic>());
        // Drop rows a build before this one may have written.
        if (row != null && !isNeverCached(row)) rows.add(row);
      }
      return rows.isEmpty ? null : rows;
    } catch (_) {
      return null;
    }
  }

  Future<void> _lastWrite = Future.value();

  /// What the file holds, or will once the writes under way finish.
  ({String key, List<HomeRow> rows, DateTime at})? _saved;

  /// Home asks for a save every time it comes back into view. Copying every
  /// row over to the writing isolate stalls the screen, so rows that match the
  /// saved ones are left alone. Now and then they're written anyway, or a Home
  /// that never changes would age past [_maxAge].
  bool _isSaved(String cacheKey, List<HomeRow> rows) {
    final saved = _saved;
    if (saved == null ||
        saved.key != cacheKey ||
        saved.rows.length != rows.length ||
        DateTime.now().difference(saved.at).abs() > const Duration(hours: 1)) {
      return false;
    }
    for (final (i, row) in rows.indexed) {
      if (!_sameRow(row, saved.rows[i])) return false;
    }
    return true;
  }

  static bool _sameRow(HomeRow a, HomeRow b) {
    if (identical(a, b)) return true;
    if (a.id != b.id ||
        a.title != b.title ||
        a.rowType != b.rowType ||
        a.totalCount != b.totalCount ||
        a.items.length != b.items.length) {
      return false;
    }
    if (identical(a.items, b.items)) return true;
    for (final (i, item) in a.items.indexed) {
      final other = b.items[i];
      if (identical(item, other)) continue;
      if (item.id != other.id ||
          item.serverId != other.serverId ||
          !const DeepCollectionEquality().equals(item.rawData, other.rawData)) {
        return false;
      }
    }
    return true;
  }

  /// Persists the populated, non-placeholder rows under [cacheKey]. With none
  /// to save, the rows already saved for that key are dropped, or every cold
  /// start would paint them again until they aged out.
  ///
  /// Writes land in the order they were asked for, so an older set of rows
  /// that took longer to encode never lands on top of a newer one.
  Future<void> write(String cacheKey, List<HomeRow> rows) {
    final kept = rows
        .where(
          (r) => !r.isLoading && r.items.isNotEmpty && !isNeverCached(r),
        )
        .toList(growable: false);
    if (kept.isEmpty) {
      _saved = null;
      return _lastWrite = _lastWrite.then((_) => _clear(cacheKey));
    }
    if (_isSaved(cacheKey, kept)) return _lastWrite;
    final now = DateTime.now();
    _saved = (key: cacheKey, rows: kept, at: now);
    final envelope = {
      'key': cacheKey,
      'savedAt': now.millisecondsSinceEpoch,
      'rows': kept.map(_rowToJson).toList(growable: false),
    };
    return _lastWrite = _lastWrite.then((_) => _writeEnvelope(envelope));
  }

  /// Rows saved under another key, such as the online home while offline,
  /// stay put.
  Future<void> _clear(String cacheKey) async {
    try {
      if (await read(cacheKey) == null) return;
      await (await _file()).delete();
    } catch (_) {}
  }

  Future<void> _writeEnvelope(Map<String, Object> envelope) async {
    try {
      final path = (await _file()).path;
      // Turning hundreds of KB into bytes is slow too, so the isolate does the
      // whole write.
      await Isolate.run(
        () => File(
          path,
        ).writeAsBytesSync(JsonUtf8Encoder().convert(envelope), flush: true),
      );
    } catch (_) {
      _saved = null;
    }
  }

  Map<String, dynamic> _rowToJson(HomeRow row) => {
    'id': row.id,
    'title': row.title,
    'rowType': row.rowType.name,
    'totalCount': row.totalCount,
    'items': row.items
        .map((i) => {'id': i.id, 'serverId': i.serverId, 'rawData': i.rawData})
        .toList(growable: false),
  };

  HomeRow? _rowFromJson(Map<String, dynamic> json) {
    final id = json['id']?.toString();
    final title = json['title'] as String?;
    final rowTypeName = json['rowType'] as String?;
    if (id == null || title == null || rowTypeName == null) return null;

    HomeRowType? rowType;
    for (final t in HomeRowType.values) {
      if (t.name == rowTypeName) {
        rowType = t;
        break;
      }
    }
    if (rowType == null) return null;

    final items = <AggregatedItem>[];
    final rawItems = json['items'];
    if (rawItems is List) {
      for (final raw in rawItems) {
        if (raw is! Map) continue;
        final m = raw.cast<String, dynamic>();
        final itemId = m['id']?.toString();
        final serverId = m['serverId']?.toString();
        final rawData = m['rawData'];
        if (itemId == null || serverId == null || rawData is! Map) continue;
        items.add(
          AggregatedItem(
            id: itemId,
            serverId: serverId,
            rawData: rawData.cast<String, dynamic>(),
          ),
        );
      }
    }

    return HomeRow(
      id: id,
      title: title,
      items: items,
      rowType: rowType,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? items.length,
      isLoading: false,
    );
  }
}
