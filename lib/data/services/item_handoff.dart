import 'package:server_core/server_core.dart';

import 'user_data_sync.dart';

/// The whole item a screen fetched for the card the focus rests on, held for a
/// moment so the item page opened from that card starts from it instead of
/// asking the server for the same item again.
///
/// Home's carousel panel fetches each focused card's item for its badges.
/// Fetching it here, with the same call the item page makes, lets pressing OK
/// skip one round trip. Each copy is handed over once, so a page opened again
/// asks the server as before.
class ItemHandoff {
  ItemHandoff({DateTime Function()? now, this._sync})
      : _now = now ?? DateTime.now;

  /// Long enough to cover a pause on a card before OK, short enough that the
  /// rest of the item can't have drifted far from what the server holds.
  static const maxAge = Duration(seconds: 30);

  /// Every card the focus settles on adds a copy, and only the last few can
  /// still be opened within [maxAge].
  static const _maxEntries = 24;

  final DateTime Function() _now;
  final UserDataSync? _sync;
  final Map<String, _Copy> _copies = {};

  /// Orders requests, so an older one that answers last never replaces a
  /// newer copy.
  int _requests = 0;

  /// Bumped whenever a page opens or the copies are dropped. A request that
  /// started before then keeps nothing, since what it answers may predate a
  /// change the page made or saw.
  int _epoch = 0;

  UserDataSync get _userData => _sync ?? userDataSync;

  /// Fetches [itemId] through [client] the way the item page does and keeps
  /// the answer for it.
  Future<Map<String, dynamic>> fetch(
    MediaServerClient client, {
    required String serverId,
    required String itemId,
  }) async {
    // Read before the request, so a change that lands while it is in flight
    // leaves the copy unused.
    final api = client.itemsApi;
    final startedAt = _now();
    final request = ++_requests;
    final epoch = _epoch;
    final revision = _userData.revisionFor(itemId);
    final seenRevision = _userData.revision;
    final session = _userData.session;
    final raw = await api.getItem(itemId);
    final key = _key(serverId, itemId);
    final held = _copies[key];
    if (epoch == _epoch && (held == null || held.request < request)) {
      _copies.remove(key);
      _copies[key] = _Copy(
        raw,
        api: api,
        startedAt: startedAt,
        request: request,
        revision: revision,
        seenRevision: seenRevision,
        session: session,
      );
      while (_copies.length > _maxEntries) {
        _copies.remove(_copies.keys.first);
      }
    }
    return raw;
  }

  /// The copy fetched for [itemId], or null when there is none still good to
  /// read through [api]. Any request still in flight keeps nothing after this.
  Map<String, dynamic>? take(
    ItemsApi api, {
    required String serverId,
    required String itemId,
  }) {
    _epoch++;
    final copy = _copies.remove(_key(serverId, itemId));
    if (copy == null) return null;
    // Offline the client reads through the downloads instead, and a fallback
    // client is another server's: neither may get this server's copy.
    if (!identical(copy.api, api)) return null;
    if (_now().difference(copy.startedAt) > maxAge) return null;
    // The watched state or resume position changed since, or another user
    // signed in, and the copy still carries the old one.
    if (_userData.session != copy.session ||
        _userData.revisionFor(itemId) != copy.revision ||
        // A change made since was forgotten, so the revision can't tell.
        _userData.forgottenThrough > copy.seenRevision) {
      return null;
    }
    return copy.raw;
  }

  /// Drops every copy, for when the server's items changed in a way the
  /// watched state doesn't track, such as new artwork or edited details.
  void clear() {
    _epoch++;
    _copies.clear();
  }

  static String _key(String serverId, String itemId) => '$serverId\n$itemId';
}

class _Copy {
  _Copy(
    this.raw, {
    required this.api,
    required this.startedAt,
    required this.request,
    required this.revision,
    required this.seenRevision,
    required this.session,
  });

  final Map<String, dynamic> raw;
  final ItemsApi api;
  final DateTime startedAt;
  final int request;
  final int revision;
  final int seenRevision;
  final int session;
}

final itemHandoff = ItemHandoff();
