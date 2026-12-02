import 'dart:async';
import 'dart:convert';

import 'package:server_silo/server_silo.dart';

import '../../data/services/media_server_client_factory.dart';
import '../models/server.dart';
import '../models/user.dart';
import '../store/authentication_store.dart';
import 'silo_token_storage.dart';

/// Keeps a Silo account's household profiles stored as Moonfin users.
///
/// A Silo login belongs to an account, and each of the account's profiles
/// (each with its own progress, favorites and limits) becomes one Moonfin
/// user, so the server's user grid, the account switcher and everything
/// Moonfin keeps per user work per household member. All of them share the
/// account's one token pair, stored once under (server, account)
/// ([SiloTokenStorage]), and a user carries only its profile.
class SiloHousehold {
  SiloHousehold(this._store);

  final AuthenticationStore _store;

  /// The time a profile that has never been used here is sorted by: oldest.
  static final neverUsed = DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);

  /// Stores every profile in [members] as a user of [accountId] on
  /// [serverId], and forgets stored profiles of that account Silo no longer
  /// lists (deleted on the web). Returns the users in Silo's order.
  ///
  /// A profile already stored keeps when it was last used, and its download
  /// permission (Silo decides that per profile, and it is read again when the
  /// profile is used). A new one is sorted last. [accessToken] is kept on
  /// each user for the code that checks a stored user has a token, but the
  /// session restores from the account's pair.
  Future<List<PrivateUser>> store({
    required String serverId,
    required String accountId,
    required List<SiloHouseholdMember> members,
    required String accessToken,
  }) async {
    final stored = {
      for (final user in _store.getUsers(serverId))
        if (user.siloAccountId == accountId) user.id: user,
    };
    final users = <PrivateUser>[];
    for (final member in members) {
      final existing = stored[member.profile.id];
      final policy = member.user.policy;
      final name = (member.user.name ?? '').trim();
      final user = PrivateUser(
        id: member.profile.id,
        name: name.isNotEmpty ? name : member.profile.name,
        serverId: serverId,
        accessToken: accessToken,
        lastUsed: existing?.lastUsed ?? neverUsed,
        imageTag: member.user.primaryImageTag,
        isAdministrator: policy?.isAdministrator ?? false,
        canDownload:
            existing?.canDownload ?? policy?.enableContentDownloading ?? false,
        canManageSubtitles: policy?.canFetchRemoteSubtitles ?? false,
        canManageCollections: policy?.enableCollectionManagement ?? false,
        siloAccountId: accountId,
        siloHasPin: member.profile.hasPin,
      );
      // Each save rewrites the whole store, and this runs at every start, so
      // a profile that hasn't changed isn't written again.
      if (existing == null ||
          jsonEncode(existing.toJson()) != jsonEncode(user.toJson())) {
        await _store.putUser(user);
      }
      users.add(user);
    }
    // After the new ones are in, so the account's tokens (which go with its
    // last stored user) stay.
    final listed = {for (final member in members) member.profile.id};
    for (final id in stored.keys) {
      if (!listed.contains(id)) await _store.removeUser(serverId, id);
    }
    return users;
  }

  /// The profile to read a Silo server as when it isn't the active one,
  /// since Home's and search's rows merge every signed-in server, one user
  /// each. Of [users] (a server's stored users), the most recently used
  /// profile that can act without asking for a PIN, or null when every one
  /// is locked. Profiles of one household are never merged: they are the same
  /// library with different watch state and limits.
  static PrivateUser? profileForOtherServer(
    List<PrivateUser> users,
    SiloTokenStorage storage,
  ) {
    final usable = [
      for (final user in users)
        if (!storage.needsPin(user)) user,
    ]..sort((a, b) => b.lastUsed.compareTo(a.lastUsed));
    return usable.firstOrNull;
  }

  /// The stored profiles of [accountId] on [serverId].
  List<PrivateUser> users(String serverId, String accountId) => [
    for (final user in _store.getUsers(serverId))
      if (user.siloAccountId == accountId) user,
  ];
}

/// A stored Silo profile's avatar URL, or null when it has none or the
/// server's client hasn't read the household yet. Silo has no
/// `/Users/{id}/Images/Primary`. The URL came with the profile, and
/// only that server's client knows it.
String? siloProfileImageUrl(
  MediaServerClientFactory clients, {
  required String serverId,
  required String userId,
}) {
  final url = clients
      .getClientIfExists(serverId)
      ?.imageApi
      .getUserImageUrl(userId);
  return url == null || url.isEmpty ? null : url;
}

/// Reads the profiles of every Silo account stored for [server], each with
/// its own login, and records their avatars on the server's client.
///
/// Silo lists only the calling account's profiles, so the client knows the
/// avatars of the account it is signed in as. Another account's profiles
/// stay unknown, and their pictures can't load in the account switcher or
/// the user grid. Reading again also replaces signed avatar URLs that have
/// expired. Returns whether anything was recorded; failures are skipped.
Future<bool> refreshSiloAvatars(
  MediaServerClientFactory clients,
  AuthenticationStore store,
  Server server,
) {
  // One read per server at a time: two runs would refresh the same stored
  // login at once, and Silo may retire a refresh token once used.
  return _refreshingAvatars[server.id] ??= _refreshSiloAvatars(
    clients,
    store,
    server,
  ).whenComplete(() => _refreshingAvatars.remove(server.id));
}

final Map<String, Future<bool>> _refreshingAvatars = {};

/// Waits for a [refreshSiloAvatars] run on [serverId] to finish.
///
/// The run reads with each stored login on a client of its own, and Silo
/// retires a refresh token once used. Putting one of those logins on another
/// client meanwhile could refresh the same token twice and end the session,
/// so restores wait here; the run saves any refreshed pair before it ends.
Future<void> siloAvatarsSettled(String serverId) async {
  await _refreshingAvatars[serverId]?.catchError((_) => false);
}

Future<bool> _refreshSiloAvatars(
  MediaServerClientFactory clients,
  AuthenticationStore store,
  Server server,
) async {
  final existing = clients.getClientIfExists(server.id);
  final shared = existing == null ? null : siloClientOf(existing);
  if (shared == null) return false;
  final tokens = SiloTokenStorage(store);
  var recorded = false;
  for (final accountId in store.getSiloAccountIds(server.id)) {
    final pair = tokens.read(server.id, accountId);
    if (pair == null) continue;
    final own = shared.session.tokens?.refreshToken == pair.refreshToken;
    SiloMediaServerClient? other;
    try {
      final SiloMediaServerClient client;
      if (own) {
        client = shared;
      } else {
        client = other = siloClientOf(
          clients.createStandaloneClient(
            serverId: server.id,
            serverType: server.serverType,
            baseUrl: server.address,
          ),
        )!;
        client.session.setTokens(pair);
        // Silo rotates refresh tokens, so a refresh here is kept, but only
        // over the login it came from: not one signed out, or signed in
        // anew, meanwhile.
        var from = pair.refreshToken;
        client.session.onTokensChanged = (refreshed) {
          if (tokens.read(server.id, accountId)?.refreshToken != from) return;
          from = refreshed.refreshToken;
          tokens.save(server.id, accountId, refreshed).ignore();
        };
      }
      final profiles = await client.profilesApi.list().timeout(
        const Duration(seconds: 10),
      );
      for (final profile in profiles) {
        registerSiloProfileAvatar(shared.images, profile);
      }
      recorded = true;
    } catch (_) {
      // The switcher shows initials for this account, as before.
    } finally {
      other?.dispose();
    }
  }
  return recorded;
}
