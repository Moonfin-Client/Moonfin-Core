import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/utils/blocked_ratings.dart';
import '../../../../data/repositories/seerr_repository.dart';
import '../../../../data/services/plugin_sync_service.dart';
import '../../../../data/services/media_server_client_factory.dart';
import '../../../../data/services/row_data_source.dart';
import '../../../../data/viewmodels/book_browse_view_model.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../util/seerr_credits.dart';
import 'marquee_music.dart';

/// Loads Marquee needs that the details view model doesn't make: an
/// audiobook's chapters, the other books of a book's series and an album's
/// artist with that artist's albums. Through the
/// existing API clients, so the shared view model stays as it is.

/// One chapter of an audiobook: a file of its own in a folder audiobook
/// ([item] set), or a marker in a single file ([start] into it).
class MarqueeChapter {
  final int number;
  final String name;
  final Duration? length;

  /// Where the listener stopped in it, when part way.
  final Duration? position;
  final bool played;
  final AggregatedItem? item;
  final Duration start;

  const MarqueeChapter({
    required this.number,
    required this.name,
    required this.length,
    this.position,
    this.played = false,
    this.item,
    this.start = Duration.zero,
  });

  /// What is left of it, while part way.
  Duration? get left {
    final length = this.length;
    final position = this.position;
    if (length == null || position == null || position <= Duration.zero) {
      return null;
    }
    final left = length - position;
    return left > Duration.zero ? left : null;
  }

  /// How far through it the listener is, 0 to 1.
  double get progress {
    if (played) return 1;
    final length = this.length;
    final position = this.position;
    if (length == null || position == null || length <= Duration.zero) {
      return 0;
    }
    return (position.inMilliseconds / length.inMilliseconds).clamp(0.0, 1.0);
  }
}

/// What is left of the book: the chapters not done, less what was heard of
/// the one part way.
Duration marqueeBookLeft(List<MarqueeChapter> chapters) {
  var left = Duration.zero;
  for (final c in chapters) {
    if (c.played) continue;
    final started = (c.position ?? Duration.zero) > Duration.zero;
    left += (started ? c.left : c.length) ?? Duration.zero;
  }
  return left;
}

Duration _ticks(Object? ticks) =>
    Duration(microseconds: ((ticks as num?) ?? 0).toInt() ~/ 10);

/// A single-file audiobook's chapters, from its markers. Each lasts until
/// the next one starts, the last until the end; the one holding the resume
/// point gets it as its own position.
List<MarqueeChapter> marqueeMarkerChapters(AggregatedItem book) {
  final markers = book.chapters;
  final runtime = book.runtime;
  final resume = book.isPlayed ? null : book.playbackPosition;
  return [
    for (final (i, marker) in markers.indexed)
      () {
        final start = _ticks(marker['StartPositionTicks']);
        final end = i + 1 < markers.length
            ? _ticks(markers[i + 1]['StartPositionTicks'])
            : runtime;
        final inside =
            resume != null &&
            resume > Duration.zero &&
            resume >= start &&
            (end == null || resume < end);
        return MarqueeChapter(
          number: i + 1,
          name: (marker['Name'] as String?)?.trim().isNotEmpty == true
              ? (marker['Name'] as String).trim()
              : '${i + 1}',
          length: end == null ? null : end - start,
          position: inside ? resume - start : null,
          played: book.isPlayed || (resume != null && end != null && resume >= end),
          start: start,
        );
      }(),
  ];
}

/// A folder audiobook's chapters, one per file.
List<MarqueeChapter> marqueeFileChapters(List<AggregatedItem> files) => [
  for (final (i, file) in files.indexed)
    MarqueeChapter(
      number: i + 1,
      name: file.name,
      length: file.runtime,
      position: file.isPlayed ? null : file.playbackPosition,
      played: file.isPlayed,
      item: file,
    ),
];

/// The chapter Play goes on from: the one stopped part way, else the first
/// not finished. Null when none was started (Play starts at the top) or all
/// are done.
int? marqueeCurrentChapter(List<MarqueeChapter> chapters) {
  final started = chapters.indexWhere(
    (c) => !c.played && (c.position ?? Duration.zero) > Duration.zero,
  );
  if (started >= 0) return started;
  final anyDone = chapters.any((c) => c.played);
  if (!anyDone) return null;
  final next = chapters.indexWhere((c) => !c.played);
  return next >= 0 ? next : null;
}

/// An audiobook's chapters: its files when it is a folder, else its
/// markers. A failed lookup gives none.
Future<List<MarqueeChapter>> loadMarqueeChapters(
  MediaServerClient client,
  AggregatedItem book,
) async {
  if (!book.isFolder) return marqueeMarkerChapters(book);
  try {
    final data = await client.itemsApi.getItems(
      parentId: book.id,
      includeItemTypes: const ['Audio', 'AudioBook'],
      sortBy: 'ParentIndexNumber,IndexNumber,SortName',
      fields: 'RunTimeTicks,UserData,MediaSources,IndexNumber,ParentIndexNumber',
    );
    final files = [
      for (final raw in (data['Items'] as List?) ?? const [])
        if (raw is Map<String, dynamic>)
          AggregatedItem(
            id: raw['Id'] as String,
            serverId: book.serverId,
            rawData: raw,
          ),
    ];
    return marqueeFileChapters(files);
  } catch (_) {
    return const [];
  }
}

/// The books of [book]'s series in reading order: under its series id when
/// it has one, else through the library's books as the series page gathers
/// them, without the ones Kids Mode blocks. Empty when it has no series or
/// the lookup fails.
Future<List<AggregatedItem>> loadMarqueeSeriesBooks(
  ItemDetailViewModel vm,
  MediaServerClient client,
  AggregatedItem book,
) async => withoutBlockedItems(await _seriesBooks(vm, client, book));

Future<List<AggregatedItem>> _seriesBooks(
  ItemDetailViewModel vm,
  MediaServerClient client,
  AggregatedItem book,
) async {
  // A server that names the series by id (Audiobookshelf) lists its books
  // in order under it.
  if (book.seriesId case final seriesId?) {
    try {
      final data = await client.itemsApi.getItems(parentId: seriesId);
      final books = [
        for (final raw in (data['Items'] as List?) ?? const [])
          if (raw is Map<String, dynamic> &&
              (raw['Type'] == 'Book' || raw['Type'] == 'AudioBook'))
            AggregatedItem(
              id: raw['Id'] as String,
              serverId: book.serverId,
              rawData: raw,
            ),
      ];
      if (books.isNotEmpty) return books;
    } catch (_) {
      // Falls back to the series' name below.
    }
  }
  final name = book.seriesName?.trim();
  if (name == null || name.isEmpty) return const [];
  BookBrowseViewModel? books;
  try {
    final libraryId = await vm.libraryIdOf(book);
    if (libraryId == null) return const [];
    books = BookBrowseViewModel(
      libraryId: libraryId,
      dataSource: GetIt.instance<RowDataSource>(),
      client: client,
    );
    final series = await books.loadSeries(name);
    return series?.books ?? const [];
  } catch (_) {
    return const [];
  } finally {
    books?.dispose();
  }
}

/// The client for [serverId], the active one when it has none.
MediaServerClient marqueeClientFor(String? serverId) {
  final factory = GetIt.instance<MediaServerClientFactory>();
  return serverId != null
      ? factory.getClientIfExists(serverId) ??
            GetIt.instance<MediaServerClient>()
      : GetIt.instance<MediaServerClient>();
}

/// An album's artist and that artist's albums, oldest first and without the
/// ones Kids Mode blocks, for the album's Artist tab. No artist and no albums when the album names no
/// artist the server knows, or the lookup fails.
Future<({AggregatedItem? artist, List<AggregatedItem> albums})>
loadMarqueeArtistAlbums(MediaServerClient client, AggregatedItem album) async {
  const none = (artist: null, albums: <AggregatedItem>[]);
  final id = marqueeAlbumArtist(album)?.id;
  if (id == null) return none;
  AggregatedItem mapped(Map<String, dynamic> raw) => AggregatedItem(
    id: raw['Id']?.toString() ?? '',
    serverId: album.serverId,
    rawData: raw,
  );
  try {
    final (artist, data) = await (
      client.itemsApi.getItem(id),
      client.itemsApi.getItems(
        artistIds: [id],
        includeItemTypes: const ['MusicAlbum'],
        sortBy: 'ProductionYear,SortName',
        recursive: true,
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
      ),
    ).wait;
    return (
      artist: mapped(artist),
      albums: withoutBlockedItems([
        for (final raw in (data['Items'] as List?) ?? const [])
          if (raw is Map<String, dynamic>) mapped(raw),
      ]),
    );
  } catch (_) {
    return none;
  }
}

/// A person's credits from Seerr, the titles the library may lack. Null when
/// Seerr isn't set up, the person has no TMDB id, or the lookup fails.
Future<SeerrPersonCredits?> loadMarqueePersonCredits(
  AggregatedItem person,
) async {
  final id = int.tryParse(person.tmdbId ?? '');
  if (id == null || !GetIt.instance<PluginSyncService>().seerrAvailable) {
    return null;
  }
  try {
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    await repo.ensureInitialized();
    return await loadSeerrPersonCredits(repo, id);
  } catch (_) {
    return null;
  }
}
