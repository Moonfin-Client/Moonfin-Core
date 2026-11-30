import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart' show MediaStreamResolver;
import 'package:server_core/server_core.dart';

import '../../util/server_url.dart';
import '../models/aggregated_item.dart';
import 'media_server_client_factory.dart';

String serverChannelKey(String serverId, String channelId) => 'channel:$serverId\u0000$channelId';

bool _isServerChannelKey(String key) => key.startsWith('channel:') && key.contains('\u0000');

String serverChannelKeyFor(MediaServerClient client, String channelId) {
  final factory = GetIt.instance.maybeGet<MediaServerClientFactory>();
  return serverChannelKey(factory?.serverIdOf(client) ?? client.baseUrl, channelId);
}

Map<String, dynamic> withServerChannelKey(MediaServerClient client, Map<String, dynamic> item) {
  final id = item['Id']?.toString();
  if (id == null || id.isEmpty) return item;
  // Only an app-created tag can select a scoped favorite cache entry.
  return {...item, 'ChannelFavoriteSyncKey': (key: serverChannelKeyFor(client, id))};
}

String? channelFavoriteKey(Map<String, dynamic> row) => switch (row['ChannelFavoriteSyncKey']) {
  (key: final String key) => key,
  _ => null,
};

String _channelServerId(String stored) {
  if (!stored.contains('://')) return stored;
  final clients = GetIt.instance.maybeGet<MediaServerClientFactory>()?.clients;
  if (clients == null || clients.containsKey(stored)) return stored;
  // Two saved accounts can use the same address. Only accept a unique match.
  final matches = clients.entries.where(
    (entry) => isStoredServer(stored, serverId: entry.key, baseUrl: entry.value.baseUrl),
  );
  return matches.singleOrNull?.key ?? stored;
}

/// The newest watched state, resume position and favourite flag this client
/// knows about, for every item a screen is still holding.
///
/// A list carries the user data the server sent when it was fetched, and a
/// screen parked under a pushed route never asks again, so finishing an episode
/// used to leave every view behind it showing the old ticks until the app was
/// restarted. Anything that changes user data publishes here instead, and the
/// screens patch the items they already hold.
///
/// The socket only reports the changed item and one level above it, so an
/// episode brings its season but never the series holding the unwatched count.
/// That is what [refreshFromServer] is for.
class UserDataSync extends ChangeNotifier {
  /// Ids travel in the query string, so a whole paged-in library goes up in
  /// batches this size.
  static const _refreshChunkSize = 100;

  /// Enough for every list a session realistically keeps alive, and bounded so
  /// a long browse can't grow this without end.
  static const _maxTrackedItems = 2000;

  final Map<String, Map<String, dynamic>> _userData = {};
  // Socket updates can carry a favorite before the guide knows the item's type.
  // Give these server-scoped observations their own bounded cache.
  final Map<String, Map<String, dynamic>> _channelFavorites = {};
  final Map<String, int> _itemRevisions = {};
  final _activeFavoriteReads = <({int start, bool Function(String) includes})>[];
  final Map<String, bool> _pendingFavorites = {};
  final Map<String, bool> _confirmedFavorites = {};
  int _revision = 0;
  int get revision => _revision;
  int revisionFor(String itemId) => _itemRevisions[itemId] ?? 0;

  /// Order overlapping reads by when they start and retain newer observations until they settle.
  Future<T> withChannelFavoriteRead<T>(
    Future<T> Function(int revision) read, {
    required bool Function(String key) includes,
  }) async {
    final pending = (start: ++_revision, includes: includes);
    _activeFavoriteReads.add(pending);
    try {
      return await read(pending.start);
    } finally {
      _activeFavoriteReads.remove(pending);
      _evictOverflow(_channelFavorites);
    }
  }

  /// Bumped by [reset], so work queued for one user can tell it is stale.
  int get session => _session;
  int _session = 0;

  /// Shows [value] as the favorite flag straight away, before the server
  /// has it, so a quick next toggle starts from what the user last chose.
  void requestFavorite(String itemId, bool value) {
    if (!_pendingFavorites.containsKey(itemId)) {
      _confirmedFavorites[itemId] = favoriteFor(itemId) ?? !value;
    }
    _pendingFavorites[itemId] = value;
    _publishFavoriteDisplay(itemId, value);
  }

  /// The flag the user last asked for, while the server is catching up.
  bool? pendingFavorite(String itemId) => _pendingFavorites[itemId];

  /// The flag the server last confirmed for a change still in progress.
  bool? confirmedFavorite(String itemId) => _confirmedFavorites[itemId];

  /// The server now holds [value]. The change ends if that's what was asked.
  void confirmFavorite(String itemId, bool value) {
    _confirmedFavorites[itemId] = value;
    final settles = _pendingFavorites[itemId] == value;
    if (settles || _isServerChannelKey(itemId)) _itemRevisions[itemId] = ++_revision;
    if (!settles) return;
    _pendingFavorites.remove(itemId);
    _confirmedFavorites.remove(itemId);
  }

  /// Drops the change and shows what the server last confirmed.
  void failFavoriteChange(String itemId) {
    final confirmed = _confirmedFavorites.remove(itemId);
    if (_pendingFavorites.remove(itemId) == null) return;
    if (!_isServerChannelKey(itemId)) _itemRevisions[itemId] = ++_revision;
    if (confirmed != null) _publishFavoriteDisplay(itemId, confirmed);
  }

  // Local display changes leave the last confirmed channel read revision intact.
  void _publishFavoriteDisplay(String itemId, bool value) =>
      _publishAll({itemId: {'IsFavorite': value}}, channelObservation: false);

  bool favoriteChangePending(String itemId) =>
      _pendingFavorites.containsKey(itemId);
  StreamSubscription<ServerWebSocketMessage>? _socketSubscription;

  /// The synced favorite flag, or null when none is known.
  bool? favoriteFor(String itemId) =>
      _pendingFavorites[itemId] ??
      (_channelFavorites[itemId] ?? _userData[itemId])?['IsFavorite'] as bool?;

  /// Records this client's own change before the server confirms it. Merges, so
  /// a patch that only carries `Played` leaves a known play count alone.
  void publish(String itemId, Map<String, dynamic> userData) {
    publishAll({itemId: userData});
  }

  /// [replace] is for values that came from the server, which always sends an
  /// item's whole user data and is therefore allowed to undo an optimistic
  /// patch that turned out to be wrong.
  void publishAll(
    Map<String, Map<String, dynamic>> changes, {
    bool replace = false,
    int? channelReadRevision,
  }) => _publishAll(changes, replace: replace, channelReadRevision: channelReadRevision);

  void _publishAll(
    Map<String, Map<String, dynamic>> changes, {
    bool replace = false,
    int? channelReadRevision,
    bool channelObservation = true,
  }) {
    if (changes.isEmpty) return;
    var changed = false;
    changes.forEach((itemId, patch) {
      if (itemId.isEmpty || patch.isEmpty) return;
      final scoped = _isServerChannelKey(itemId);
      final cache = scoped ? _channelFavorites : _userData;
      final readAt = scoped ? channelReadRevision : null;
      if (readAt != null) {
        if (favoriteChangePending(itemId) || revisionFor(itemId) > readAt) return;
        // An unchanged reply also supersedes reads that started earlier.
        _itemRevisions[itemId] = readAt;
      }
      final existing = cache[itemId];
      // The server leaves out a percentage it has cleared, and a missing key
      // would keep the old progress bar on the item it is merged into. Only a
      // whole user data record says that, and every server's record carries
      // the position: a partial one (a Silo event whose read-back failed, only
      // `IsFavorite` or `Played`) says nothing about progress.
      final merged = replace
          ? <String, dynamic>{
              if (patch.containsKey('PlaybackPositionTicks'))
                'PlayedPercentage': null,
              ...patch,
            }
          : <String, dynamic>{...?existing, ...patch};
      if (_pendingFavorites.containsKey(itemId)) {
        merged['IsFavorite'] = _pendingFavorites[itemId];
      }
      // Even an unchanged confirmation renews this favorite in eviction order.
      if (scoped) cache.remove(itemId);
      cache[itemId] = merged;
      if (existing != null && mapEquals(existing, merged)) return;
      if (readAt == null && (!scoped || channelObservation)) {
        _itemRevisions[itemId] = ++_revision;
      }
      changed = true;
    });
    if (!changed) return;
    _evictOverflow(_userData);
    // Let listeners see this lineup's confirmed favorites before the active
    // read releases its protection and trims the cache.
    _evictOverflow(
      _channelFavorites,
      keepForNotification: channelReadRevision == null ? null : changes.containsKey,
    );
    notifyListeners();
  }

  /// Returns [item] itself when nothing newer is known, so callers can compare
  /// with `identical` and skip rebuilding a list that did not move.
  AggregatedItem apply(AggregatedItem item, {
    bool? Function(AggregatedItem)? favoriteFallback,
  }) {
    final original = _userData[item.id];
    final scopedKey = channelFavoriteKey(item.rawData) ??
        (item.serverId.isNotEmpty && MediaStreamResolver.isLiveTvItem(item.rawData)
            ? serverChannelKey(_channelServerId(item.serverId), item.id)
            : null);
    final scopedFavorite = scopedKey is String
        ? favoriteFor(scopedKey) ?? favoriteFallback?.call(item)
        : null;
    if (original == null && scopedFavorite == null) return item;
    final patch = <String, dynamic>{...?original};
    if (scopedKey is String) {
      // A raw item ID can identify different channels on different servers.
      patch.remove('IsFavorite');
      if (scopedFavorite != null) patch['IsFavorite'] = scopedFavorite;
    }
    if (patch.isEmpty) return item;
    final current = item.rawData['UserData'];
    if (current is Map && _alreadyHolds(current, patch)) return item;
    final merged = <String, dynamic>{
      if (current is Map) ...Map<String, dynamic>.from(current),
      ...patch,
    };
    return AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: {...item.rawData, 'UserData': merged},
    );
  }

  AggregatedItem? applyOrNull(AggregatedItem? item) =>
      item == null ? null : apply(item);

  /// Returns [items] itself when no entry changed, which keeps list identity
  /// stable for the caches that key off it.
  List<AggregatedItem> applyAll(List<AggregatedItem> items, {
    bool? Function(AggregatedItem)? favoriteFallback,
  }) {
    if (_userData.isEmpty && _channelFavorites.isEmpty && favoriteFallback == null) return items;
    List<AggregatedItem>? patched;
    for (var i = 0; i < items.length; i++) {
      final updated = apply(items[i], favoriteFallback: favoriteFallback);
      if (identical(updated, items[i])) continue;
      patched ??= List<AggregatedItem>.of(items);
      patched[i] = updated;
    }
    return patched ?? items;
  }

  /// Asks the server what it now holds for [itemIds]. Covers the ancestors the
  /// socket never mentions, and changes that landed while the socket was down.
  Future<void> refreshFromServer(
    MediaServerClient client,
    Iterable<String> itemIds,
  ) async {
    final all = <String>{
      for (final id in itemIds)
        if (id.isNotEmpty && !_isServerChannelKey(id)) id,
    }.toList();
    // A server that reads items one at a time narrows the list to what may
    // have changed (Silo).
    final api = client.itemsApi;
    final ids = api is UserDataRefreshScope
        ? (api as UserDataRefreshScope).userDataMayHaveChanged(all)
        : all;
    if (ids.isEmpty) return;

    final readSession = session;
    for (var start = 0; start < ids.length; start += _refreshChunkSize) {
      final chunk = ids.sublist(
        start,
        min(start + _refreshChunkSize, ids.length),
      );
      try {
        if (session != readSession) return;
        late final keys = {for (final id in chunk) serverChannelKeyFor(client, id)};
        await withChannelFavoriteRead((readRevision) async {
          final data = await client.itemsApi.getItems(
            ids: chunk,
            fields: 'UserData',
            recursive: true,
            limit: chunk.length,
            enableTotalRecordCount: false,
          );
          if (session != readSession) return;
          final changes = <String, Map<String, dynamic>>{};
          for (final raw in (data['Items'] as List? ?? const [])) {
            if (raw is! Map) continue;
            final id = raw['Id']?.toString();
            final userData = raw['UserData'];
            if (id == null || id.isEmpty || _isServerChannelKey(id) || userData is! Map) continue;
            changes[id] = Map<String, dynamic>.from(userData);
            if (userData['IsFavorite'] is bool && MediaStreamResolver.isLiveTvItem(raw)) {
              final key = serverChannelKeyFor(client, id);
              changes[key] = {'IsFavorite': userData['IsFavorite']};
            }
          }
          publishAll(changes, replace: true, channelReadRevision: readRevision);
        }, includes: (key) => keys.contains(key));
      } catch (_) {
        // A dropped connection or a library the user lost access to. The next
        // visit asks again.
      }
    }
  }

  /// Follows the session websocket for the signed-in user. Safe to call again
  /// on a reconnect or a user switch, which drops the previous subscription.
  void bindTo(Stream<ServerWebSocketMessage> events, {String? userId, String? serverId}) {
    _socketSubscription?.cancel();
    final expectedUser = _normalizeId(userId);
    _socketSubscription = events.listen((event) {
      if (event is! UserDataChangedMessage) return;
      // The server only sends this to the owning user's sessions. The check is
      // so a binding left over from the last account can't write over this one.
      final messageUser = _normalizeId(event.userId);
      if (expectedUser != null &&
          messageUser != null &&
          messageUser != expectedUser) {
        return;
      }
      final changes = <String, Map<String, dynamic>>{};
      for (final entry in event.userDataList) {
        final id = entry['ItemId']?.toString();
        // Preserve the app-owned channel key namespace at the server boundary.
        if (id == null || id.isEmpty || _isServerChannelKey(id)) continue;
        final patch = Map<String, dynamic>.from(entry)..remove('ItemId');
        if (patch.isNotEmpty) changes[id] = patch;
        if (serverId != null && patch['IsFavorite'] is bool) {
          final key = serverChannelKey(serverId, id);
          // An identical socket confirmation still supersedes an older read.
          _itemRevisions[key] = ++_revision;
          changes[key] = {'IsFavorite': patch['IsFavorite']};
        }
      }
      publishAll(changes, replace: true);
    });
  }

  /// Drops everything on sign-out or a user switch, so one account's watched
  /// state is never painted onto another's library.
  void reset() {
    _socketSubscription?.cancel();
    _socketSubscription = null;
    _session++;
    _activeFavoriteReads.clear();
    if (_userData.isEmpty && _channelFavorites.isEmpty && _pendingFavorites.isEmpty) return;
    _userData.clear();
    _channelFavorites.clear();
    _itemRevisions.clear();
    _pendingFavorites.clear();
    _confirmedFavorites.clear();
    _revision++;
    notifyListeners();
  }

  void _evictOverflow(
    Map<String, Map<String, dynamic>> cache, {
    bool Function(String)? keepForNotification,
  }) {
    final excess = cache.length - _maxTrackedItems;
    if (excess <= 0) return;
    final removable = cache.keys.where((key) {
      if (favoriteChangePending(key) || keepForNotification?.call(key) == true) return false;
      return !_isServerChannelKey(key) ||
          !_activeFavoriteReads.any((read) => revisionFor(key) > read.start && read.includes(key));
    });
    for (final key in removable.take(excess).toList()) {
      cache.remove(key);
      _itemRevisions.remove(key);
    }
  }

  /// Values are flat scalars, so this is a key by key compare. A null in the
  /// patch clears a field, which a missing key already says.
  static bool _alreadyHolds(Map current, Map<String, dynamic> patch) {
    for (final entry in patch.entries) {
      if (!current.containsKey(entry.key)) {
        if (entry.value == null) continue;
        return false;
      }
      if (current[entry.key] != entry.value) return false;
    }
    return true;
  }

  static String? _normalizeId(String? id) {
    if (id == null) return null;
    final normalized = id.replaceAll('-', '').toLowerCase();
    return normalized.isEmpty ? null : normalized;
  }

  @override
  void dispose() {
    _socketSubscription?.cancel();
    super.dispose();
  }
}

/// Process wide, because the lists that need patching outlive any one screen or
/// server client.
final userDataSync = UserDataSync();
