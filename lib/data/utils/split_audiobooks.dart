import '../models/aggregated_item.dart';

final _separator = RegExp(r'[\\/]');

/// A book split into a file per chapter comes back as an item per file. Files
/// in one folder under one album name fold into a card with that name, which
/// opens the first file not played yet. Jellyfin gives a book in a folder of
/// its own the author's folder as its parent, so the folder is read from the
/// path, and a file with no path is left alone. The card carries the files'
/// length together, or none when [items] may hold only some of a book's files
/// and [wholeBooks] is off. This is the card of every file that folds, by the
/// file's server and id.
Map<(String, String), AggregatedItem> splitBookCards(
  Iterable<AggregatedItem> items, {
  bool wholeBooks = true,
}) {
  final books = <(String, String, String), List<AggregatedItem>>{};
  for (final item in items) {
    final album = item.album;
    final path = item.rawData['Path'];
    if (item.type != 'AudioBook' || album == null || album.isEmpty) continue;
    if (path is! String) continue;
    final slash = path.lastIndexOf(_separator);
    if (slash < 0) continue;
    books
        .putIfAbsent((item.serverId, path.substring(0, slash), album), () => [])
        .add(item);
  }
  final cards = <(String, String), AggregatedItem>{};
  for (final MapEntry(key: (_, _, album), value: files) in books.entries) {
    if (files.length < 2) continue;
    files.sort(readingOrder);
    final next = files.firstWhere(
      (file) => !file.isPlayed,
      orElse: () => files.first,
    );
    final length = files.fold(
      Duration.zero,
      (sum, file) => sum + (file.runtime ?? Duration.zero),
    );
    final card = AggregatedItem(
      id: next.id,
      serverId: next.serverId,
      rawData: {
        ...next.rawData,
        'Name': album,
        'RunTimeTicks': wholeBooks ? length.inMicroseconds * 10 : null,
      },
    );
    for (final file in files) {
      cards[(file.serverId, file.id)] = card;
    }
  }
  return cards;
}

/// [items] with each split book as its one card, from [cards] when the books
/// were found in a fuller list.
List<AggregatedItem> oneCardPerBook(
  List<AggregatedItem> items, {
  Map<(String, String), AggregatedItem>? cards,
  bool wholeBooks = true,
}) {
  cards ??= splitBookCards(items, wholeBooks: wholeBooks);
  final shown = <AggregatedItem>{};
  return [
    for (final item in items)
      if (cards[(item.serverId, item.id)] case final card?) ...[
        if (shown.add(card)) card,
      ] else
        item,
  ];
}

/// Books by number, then by name.
int readingOrder(AggregatedItem a, AggregatedItem b) {
  final (x, y) = (a.indexNumber, b.indexNumber);
  if (x != null && y != null && x != y) return x.compareTo(y);
  if ((x == null) != (y == null)) return x == null ? 1 : -1;
  return a.name.toLowerCase().compareTo(b.name.toLowerCase());
}
