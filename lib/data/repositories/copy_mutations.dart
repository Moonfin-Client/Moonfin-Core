import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';
import '../services/media_server_client_factory.dart';
import '../services/user_data_sync.dart';
import '../utils/merged_copies.dart';
import 'item_mutation_repository.dart';

/// Marks [item] watched or a favorite on every server that holds it and
/// returns the ids of the servers that refused. A title only one server holds
/// takes the usual path and throws when it fails.
///
/// [keepGoing] is asked before each copy. Once it says no, the copies left are
/// skipped and nothing is published, as after the account changed.
///
/// With [skipWatched] a server that already has its copy as watched isn't sent
/// that again, since Plex would count another play. Only the server knows: the
/// card has no watched state for some copies, and an old one for others.
Future<List<String>> changeEveryCopy(
  AggregatedItem item, {
  bool? played,
  bool? favorite,
  bool Function()? keepGoing,
  bool skipWatched = false,
}) async {
  final copies = copiesOf(item);
  final factory = GetIt.instance<MediaServerClientFactory>();
  if (copies.length == 1) {
    final mutations = ItemMutationRepository(
      factory.clientForServerOrActive(item.serverId),
    );
    await (played != null
        ? mutations.setPlayed(
            item.id,
            isPlayed: played,
            stillWanted: keepGoing,
          )
        : mutations.setFavorite(item.id, isFavorite: favorite!));
    return const [];
  }
  // The shared user data is keyed by item id alone, and another server can
  // use a copy's id for a different title. So every server is asked directly
  // and only the card's own entry changes.
  final refused = <String>[];
  for (final copy in copies) {
    if (keepGoing?.call() == false) return refused;
    final client = factory.clientForServerOrActive(copy.serverId);
    if (skipWatched && played == true && await _isWatched(client, copy)) {
      continue;
    }
    if (keepGoing?.call() == false) return refused;
    final api = client.userLibraryApi;
    try {
      await switch ((played, favorite)) {
        (true, _) => api.markPlayed(copy.id),
        (false, _) => api.unmarkPlayed(copy.id),
        (_, true) => api.markFavorite(copy.id),
        _ => api.unmarkFavorite(copy.id),
      };
    } catch (_) {
      refused.add(copy.serverId);
    }
  }
  if (refused.length < copies.length && keepGoing?.call() != false) {
    userDataSync.publish(
      item.id,
      played != null
          ? {
              'Played': played,
              'PlayedPercentage': null,
              'PlaybackPositionTicks': 0,
            }
          : {'IsFavorite': favorite},
    );
  }
  return refused;
}

/// Whether [copy] is watched to the end by what its server says now. False
/// when that doesn't answer.
Future<bool> _isWatched(MediaServerClient client, AggregatedItem copy) async {
  try {
    final data = await client.itemsApi.getItems(
      ids: [copy.id],
      fields: 'UserData',
      recursive: true,
      limit: 1,
      enableTotalRecordCount: false,
    );
    final raw = (data['Items'] as List?)?.firstOrNull;
    if (raw is! Map) return false;
    return AggregatedItem(
      id: copy.id,
      serverId: copy.serverId,
      rawData: raw.cast<String, dynamic>(),
    ).isWatchedThrough;
  } catch (_) {
    return false;
  }
}
