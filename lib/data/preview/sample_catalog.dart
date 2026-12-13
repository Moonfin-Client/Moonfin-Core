import 'dart:convert';

import 'package:http/http.dart' as http;

import '../database/offline_database.dart';
import '../offline/offline_catalog.dart';
import '../offline/offline_views.dart';

/// The sample server's id, on every item it serves.
const sampleServerId = 'moonfin-sample-server';

/// The theme preview's sample library, `preview/library.json`, served through
/// the offline APIs.
///
/// Library ids become the offline view ids for their collection type, so the
/// offline items API scopes them the way it scopes downloads.
class SampleCatalog implements OfflineCatalog {
  SampleCatalog._(
    this.licenseLine,
    this.views,
    this.channels,
    this._programs,
    this._images,
    this._base,
    List<Map<String, dynamic>> items,
  ) {
    for (final (index, item) in items.indexed) {
      final entry = _entryFor(item, index);
      _entries.add(entry);
      _byId[entry.id] = entry;
    }
    // The credits name people the file has no items for. Each gets an item
    // with only a name, so a person's page opens, and stays out of [entries]
    // so no row, search or library lists them.
    for (final item in items) {
      for (final credit in (item['People'] as List?) ?? const []) {
        if (credit case {'Id': final String id, 'Name': final String name}
            when !_byId.containsKey(id)) {
          _byId[id] = _entryFor({
            'Id': id,
            'Name': name,
            'Type': 'Person',
            'ServerId': sampleServerId,
          }, 0);
        }
      }
    }
  }

  /// Reads [url] and resolves its image paths against the folder it sits in.
  static Future<SampleCatalog> load(
    Uri url, {
    Future<String> Function(Uri url)? read,
  }) async {
    final text = await (read ?? http.read)(url);
    return SampleCatalog.fromJson(
      jsonDecode(text) as Map<String, dynamic>,
      url.resolve('.'),
    );
  }

  factory SampleCatalog.fromJson(Map<String, dynamic> json, Uri base) {
    List<Map<String, dynamic>> list(String key) => [
      for (final e in (json[key] as List?) ?? const [])
        if (e is Map) Map<String, dynamic>.from(e),
    ];
    final views = list('views');
    final viewIds = {
      for (final view in views)
        if ((view['Id'], _offlineViewFor(view['CollectionType']))
            case (final String id, final String offlineId))
          id: offlineId,
    };
    String remap(Object? id) => viewIds[id] ?? '$id';

    final images = <String, Map<String, dynamic>>{};
    for (final MapEntry(:key, :value)
        in ((json['images'] as Map?) ?? const {}).entries) {
      if (value is Map) images[remap(key)] = Map<String, dynamic>.from(value);
    }
    return SampleCatalog._(
      json['licenseLine'] as String?,
      [
        for (final view in views)
          {
            ...view,
            'Id': remap(view['Id']),
            'ServerId': sampleServerId,
            'IsFolder': true,
          },
      ],
      [
        for (final channel in list('channels'))
          {...channel, 'ServerId': sampleServerId},
      ],
      list('programs'),
      images,
      base,
      [
        for (final item in list('items'))
          {
            ...item,
            'ServerId': sampleServerId,
            if (viewIds.containsKey(item['ParentId']))
              'ParentId': remap(item['ParentId']),
          },
      ],
    );
  }

  /// Live TV and any other kind of library keep their own id.
  static String? _offlineViewFor(Object? collectionType) =>
      switch (collectionType) {
        'movies' => OfflineViews.movies,
        'tvshows' => OfflineViews.tvshows,
        'music' => OfflineViews.music,
        'books' => OfflineViews.books,
        _ => null,
      };

  final String? licenseLine;

  /// Library views as `BaseItemDto` JSON, with offline view ids.
  final List<Map<String, dynamic>> views;
  final List<Map<String, dynamic>> channels;
  final List<Map<String, dynamic>> _programs;
  final Map<String, Map<String, dynamic>> _images;
  final Uri _base;
  final List<OfflineEntry> _entries = [];
  final Map<String, OfflineEntry> _byId = {};

  /// Every image file the library names, as absolute URLs.
  Iterable<String> get imageUrls sync* {
    for (final byType in _images.values) {
      for (final value in byType.values) {
        if (value is String) yield _url(value);
        if (value is List) yield* value.whereType<String>().map(_url);
      }
    }
  }

  String _url(String path) => _base.resolve(path).toString();

  /// The URL of [itemId]'s image of [type], or null when it has none.
  String? imageUrl(String itemId, String type, {int index = 0}) {
    final value = _images[itemId]?[type];
    final path = value is List
        ? (index < value.length ? value[index] : null)
        : (index == 0 ? value : null);
    return path is String ? _url(path) : null;
  }

  /// The guide, laid out around [now]: each program's start is relative to
  /// the current half hour.
  List<Map<String, dynamic>> programsAt(DateTime now) {
    final halfHour = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute < 30 ? 0 : 30,
    );
    return [
      for (final (index, program) in _programs.indexed)
        () {
          final start = halfHour.add(
            Duration(
              minutes: (program['startOffsetMinutes'] as num?)?.toInt() ?? 0,
            ),
          );
          final end = start.add(
            Duration(
              minutes: (program['durationMinutes'] as num?)?.toInt() ?? 30,
            ),
          );
          final copy = Map<String, dynamic>.from(program)
            ..remove('startOffsetMinutes')
            ..remove('durationMinutes');
          return <String, dynamic>{
            'Id': 'sample-program-$index',
            'Type': 'Program',
            'ServerId': sampleServerId,
            ...copy,
            'StartDate': start.toUtc().toIso8601String(),
            'EndDate': end.toUtc().toIso8601String(),
          };
        }(),
    ];
  }

  OfflineEntry _entryFor(Map<String, dynamic> item, int index) {
    final id = item['Id'] as String;
    final type = item['Type'] as String? ?? 'Video';
    String? text(String key) => item[key] as String?;
    int? number(String key) => (item[key] as num?)?.toInt();
    final ticks =
        ((item['UserData'] as Map?)?['PlaybackPositionTicks'] as num?)
            ?.toInt() ??
        0;
    if (type == 'Audio' && item['AlbumId'] == null) {
      item['AlbumId'] = item['ParentId'];
    }
    return OfflineEntry(
      DownloadedItem(
        itemId: id,
        serverId: sampleServerId,
        type: type,
        name: text('Name') ?? '',
        metadataJson: '',
        posterPath: imageUrl(id, 'Primary'),
        backdropPath: imageUrl(id, 'Backdrop'),
        logoPath: imageUrl(id, 'Logo'),
        thumbPath: imageUrl(id, 'Thumb'),
        downloadStatus: 2,
        downloadProgress: 1,
        fileSizeBytes: 0,
        playbackPositionTicks: ticks,
        progressSynced: true,
        played: false,
        // Newest first in the order the file lists them, for the Latest rows.
        downloadedAt:
            DateTime.tryParse(text('DateCreated') ?? '') ??
            DateTime(2026).subtract(Duration(days: index)),
        qualityPreset: 'original',
        seriesId: text('SeriesId'),
        seasonId: text('SeasonId'),
        seriesName: text('SeriesName'),
        seasonName: text('SeasonName'),
        indexNumber: number('IndexNumber'),
        parentIndexNumber: number('ParentIndexNumber'),
        downloadSource: 'manual',
      ),
      item,
    );
  }

  @override
  List<OfflineEntry> get entries => _entries;

  @override
  OfflineEntry? byId(String itemId) => _byId[itemId];

  @override
  Stream<void> get changes => const Stream.empty();

  @override
  Future<void> warm() async {}

  @override
  void dispose() {}
}
