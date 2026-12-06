import 'package:collection/collection.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/app_localizations.dart';
import '../../preference/preference_constants.dart';
import '../models/aggregated_item.dart';

/// A server names a TV library 'tvshows' or 'shows', so both count.
bool _isTvCollectionType(String? collectionType) {
  final normalized = collectionType?.toLowerCase();
  return normalized == 'tvshows' || normalized == 'shows';
}

int latestMediaFetchLimitForCollection(
  String? collectionType, {
  required int defaultLimit,
  required int maxLimit,
  bool hideWatched = false,
}) {
  if (_isTvCollectionType(collectionType) || hideWatched) {
    final expandedLimit = defaultLimit * 4;
    if (expandedLimit > maxLimit) {
      return maxLimit;
    }
    return expandedLimit;
  }

  return defaultLimit;
}

/// The item types a Recently Released row asks a library for.
///
/// Asking by type is what lets the query recurse and reach a title the server
/// left sitting inside a folder of its own. A library that reports no type, or
/// one nothing here covers, gets null, and the caller then leaves recursion off
/// so the row keeps to the titles sitting directly in the library.
///
/// [seriesType] is only called for a TV library, so nothing else has to have
/// the setting to hand.
List<String>? recentlyReleasedItemTypesFor(
  String? collectionType, {
  required RecentlyReleasedSeriesType Function() seriesType,
}) => switch (collectionType?.toLowerCase()) {
  'tvshows' || 'shows' => switch (seriesType()) {
    RecentlyReleasedSeriesType.series => const ['Series'],
    RecentlyReleasedSeriesType.season => const ['Season'],
    RecentlyReleasedSeriesType.episode => const ['Episode'],
  },
  'movies' => const ['Movie'],
  'music' => const ['MusicAlbum'],
  // A books library holds both kinds.
  'books' => const ['Book', 'AudioBook'],
  'audiobooks' => const ['AudioBook', 'Audio'],
  _ => null,
};

/// Marks a row stitched together from several libraries of one kind. Such a row
/// has no single parent library, so nothing can ask the server for more of it.
const mergedTypeRowIdPrefix = 'mergedtype_';

bool isMergedTypeRowId(String rowId) => rowId.startsWith(mergedTypeRowIdPrefix);

/// Names the kind of media a merged row holds, standing in for the library
/// names it replaced.
String genericDescriptorForCollectionType(
  AppLocalizations l10n,
  String? collectionType,
) {
  return switch (collectionType?.toLowerCase()) {
    'movies' => l10n.movies,
    'tvshows' || 'shows' => l10n.tvShows,
    'music' => l10n.music,
    'books' => l10n.books,
    'audiobooks' => l10n.audiobooks,
    'musicvideos' => l10n.musicVideos,
    'homevideos' || 'photos' => l10n.homeVideos,
    _ => l10n.library,
  };
}

int? _toNullableInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

bool isRawItemWatchedForRecentRow(Map<String, dynamic> rawData) {
  final userData = rawData['UserData'];
  if (userData is! Map) return false;
  if (userData['Played'] == true) return true;
  final type = rawData['Type']?.toString();
  final unplayedCount = _toNullableInt(userData['UnplayedItemCount']);
  final childCount = _toNullableInt(rawData['ChildCount']);
  if ((type == 'Series' || type == 'Season') &&
      unplayedCount != null &&
      unplayedCount <= 0 &&
      (childCount == null || childCount > 0)) {
    return true;
  }
  return false;
}

bool _isItemWatchedForRecentRow(AggregatedItem item) =>
    isRawItemWatchedForRecentRow(item.rawData);

/// When something in [item] was last added. A show's own DateCreated is when
/// it first arrived, so a new season only moves its DateLastMediaAdded.
DateTime? latestAddedDate(AggregatedItem item) {
  final created = item.dateCreated;
  final lastAdded = parseServerDate(item.rawData['DateLastMediaAdded']);
  if (created == null || lastAdded == null) return created ?? lastAdded;
  return lastAdded.isAfter(created) ? lastAdded : created;
}

/// Several recent rows as one, newest first. Each row comes in its server's
/// order, but a season card only carries the date it first arrived, so a card
/// counts as no older than the cards after it in its own row. That way merging
/// never reorders a row against itself.
List<AggregatedItem> mergeNewestFirst(
  Iterable<List<AggregatedItem>> rows,
  DateTime? Function(AggregatedItem item) dateOf,
) {
  final dated = <(AggregatedItem, DateTime?)>[];
  for (final row in rows) {
    DateTime? newest;
    final lifted = <(AggregatedItem, DateTime?)>[];
    for (final item in row.reversed) {
      final date = dateOf(item);
      if (date != null && (newest == null || date.isAfter(newest))) {
        newest = date;
      }
      lifted.add((item, newest));
    }
    dated.addAll(lifted.reversed);
  }
  mergeSort(
    dated,
    compare: (a, b) => switch ((a.$2, b.$2)) {
      (final da?, final db?) => db.compareTo(da),
      (_?, null) => -1,
      (null, _?) => 1,
      _ => 0,
    },
  );
  return [for (final (item, _) in dated) item];
}

List<AggregatedItem> normalizeLatestMediaItems(
  List<AggregatedItem> items, {
  String? collectionType,
  required int limit,
  bool hideWatched = false,
}) {
  final sourceItems = hideWatched
      ? items.where((item) => !_isItemWatchedForRecentRow(item)).toList()
      : items;

  // Paging asks without a collection type, so a row that opened with series
  // cards would start handing back seasons part way along.
  final shouldCollapse =
      _isTvCollectionType(collectionType) ||
      (collectionType == null &&
          sourceItems.any((i) => i.type == 'Episode' || i.type == 'Season'));

  final normalized = shouldCollapse
      ? _collapseLatestTvItems(sourceItems)
      : sourceItems;

  if (normalized.length <= limit) {
    return normalized;
  }

  return normalized.take(limit).toList();
}

/// Gives each series card built from an episode or season the show's own
/// watched state, since an episode has no unwatched count and a season only
/// counts its own episodes, and the show's provider ids, so the card folds
/// with other servers' copies of the show. A failed lookup keeps the cards as
/// they were.
Future<List<AggregatedItem>> withSeriesDetails(
  List<AggregatedItem> cards,
  ItemsApi? Function(String serverId) itemsApiFor,
) async {
  // A card built from an episode or season keeps that item's SeriesId, while
  // a show the server sent as a series already has its own counts.
  final idsByServer = <String, List<String>>{};
  for (final card in cards) {
    if (card.type == 'Series' && card.seriesId == card.id) {
      idsByServer.putIfAbsent(card.serverId, () => []).add(card.id);
    }
  }
  final details = <String, Map<String, dynamic>>{};
  await Future.wait([
    for (final MapEntry(key: serverId, value: ids) in idsByServer.entries)
      if (itemsApiFor(serverId) case final api?)
        _seriesDetails(api, ids).then((found) {
          for (final MapEntry(:key, :value) in found.entries) {
            details['$serverId|$key'] = value;
          }
        }),
  ]);
  if (details.isEmpty) return cards;
  return [
    for (final card in cards)
      if (details['${card.serverId}|${card.id}'] case final found?)
        AggregatedItem(
          id: card.id,
          serverId: card.serverId,
          rawData: {...card.rawData, ...found},
        )
      else
        card,
  ];
}

/// The user data and provider ids of each of the series [ids], by id, with
/// only the fields the server sent.
Future<Map<String, Map<String, dynamic>>> _seriesDetails(
  ItemsApi api,
  List<String> ids,
) async {
  try {
    final response = await api
        .getItems(ids: ids, fields: 'UserData,ProviderIds')
        .timeout(const Duration(seconds: 6));
    return {
      for (final item in response['Items'] as List? ?? const [])
        if (item is Map && item['Id'] != null)
          item['Id'].toString(): {
            if (item['UserData'] is Map)
              'UserData': Map<String, dynamic>.from(item['UserData'] as Map),
            if (item['ProviderIds'] is Map && (item['ProviderIds'] as Map).isNotEmpty)
              'ProviderIds': Map<String, dynamic>.from(
                item['ProviderIds'] as Map,
              ),
          },
    }..removeWhere((_, found) => found.isEmpty);
  } catch (_) {
    return const {};
  }
}

List<AggregatedItem> _collapseLatestTvItems(List<AggregatedItem> items) {
  final collapsed = <AggregatedItem>[];
  final seenIds = <String>{};

  for (final item in items) {
    final normalized = _seriesCardForLatestTvItem(item) ?? item;
    // By server too: a merged row mixes servers, which can share an id.
    if (seenIds.add('${normalized.serverId}|${normalized.id}')) {
      collapsed.add(normalized);
    }
  }

  return collapsed;
}

AggregatedItem? _seriesCardForLatestTvItem(AggregatedItem item) {
  if (item.type == 'Series') {
    return item;
  }

  if (item.type != 'Episode' && item.type != 'Season') {
    return null;
  }

  final seriesId = item.seriesId;
  final seriesName = item.seriesName?.trim();
  if (seriesId == null || seriesName == null || seriesName.isEmpty) {
    return null;
  }

  final rawData = Map<String, dynamic>.from(item.rawData);
  rawData['Id'] = seriesId;
  rawData['Type'] = 'Series';
  rawData['Name'] = seriesName;
  rawData.remove('IndexNumber');
  rawData.remove('ParentIndexNumber');
  // The episode's or season's own ids would match a different title than the
  // series when copies are folded across servers.
  rawData.remove('ProviderIds');

  // A season's parent is the series so its tag fits the id set below, but an
  // episode's parent is the season and that tag would not match the series.
  final seriesPrimaryImageTag =
      item.seriesPrimaryImageTag ??
      (item.type == 'Season' ? item.parentPrimaryImageTag : null);
  // The parent tag only fits the id below when the parent really is the
  // series. An episode whose season has a thumb of its own would otherwise
  // stamp the season's tag onto the series card, the mismatch the primary
  // tag above already guards against.
  final seriesThumbImageTag = item.parentThumbItemId == seriesId
      ? item.parentThumbImageTag
      : null;

  // A tag the episode or season brought along points at one scene, so the card
  // drops it rather than letting it stand in for the show.
  if (item.parentBackdropItemId == seriesId &&
      item.parentBackdropImageTags.isNotEmpty) {
    rawData['BackdropImageTags'] = List<String>.from(
      item.parentBackdropImageTags,
    );
  } else {
    rawData.remove('BackdropImageTags');
  }

  final imageTags = Map<String, dynamic>.from(
    rawData['ImageTags'] as Map? ?? const {},
  );
  if (seriesPrimaryImageTag != null && seriesPrimaryImageTag.isNotEmpty) {
    imageTags['Primary'] = seriesPrimaryImageTag;
    rawData['PrimaryImageTag'] = seriesPrimaryImageTag;
  } else {
    imageTags.remove('Primary');
    rawData.remove('PrimaryImageTag');
  }
  rawData['PrimaryImageItemId'] = seriesId;

  if (seriesThumbImageTag != null && seriesThumbImageTag.isNotEmpty) {
    imageTags['Thumb'] = seriesThumbImageTag;
  } else {
    imageTags.remove('Thumb');
  }

  // The show's logo comes as the parent logo, so it only fits when the
  // parent is the series.
  final seriesLogoImageTag = item.parentLogoItemId == seriesId
      ? item.seriesLogoImageTag
      : null;
  if (seriesLogoImageTag != null && seriesLogoImageTag.isNotEmpty) {
    imageTags['Logo'] = seriesLogoImageTag;
  } else {
    imageTags.remove('Logo');
  }

  rawData['ImageTags'] = imageTags;

  return AggregatedItem(
    id: seriesId,
    serverId: item.serverId,
    rawData: rawData,
  );
}
