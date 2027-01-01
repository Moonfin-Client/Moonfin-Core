import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/server.dart';
import '../models/user.dart';
import 'credential_store_base.dart';

/// The servers and users signed in on this device. Their tokens are kept in
/// secure storage where the platform has one that works, and next to the rest
/// in shared preferences where it doesn't.
class AuthenticationStore {
  AuthenticationStore([this._credentials]);

  static const _storeKey = 'authentication_store_json';
  static const _currentVersion = 2;
  static const _secretsEntry = 'authentication_store';
  static const _userSecretKeys = [
    'accessToken',
    'plexToken',
    'jellyfinWebToken',
  ];

  final _logger = Logger();
  final CredentialStore? _credentials;
  SharedPreferences? _prefs;
  Map<String, dynamic> _data = {'version': _currentVersion, 'servers': {}};

  // Set once secure storage has answered a read. Until then the tokens in
  // memory may be missing, and writing them would replace the good copy.
  bool _secure = false;
  String? _storedSecrets;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();

    final raw = _prefs!.getString(_storeKey);
    if (raw != null && raw.trim().isNotEmpty) {
      try {
        _data = jsonDecode(raw) as Map<String, dynamic>;
        if (_data['version'] != _currentVersion) {
          _data = {'version': _currentVersion, 'servers': {}};
        }
      } catch (e) {
        _logger.e('Failed to load authentication store', error: e);
        _data = {'version': _currentVersion, 'servers': {}};
      }
    }

    final credentials = _credentials;
    if (credentials == null) return;
    final secrets = await credentials.getToken(_secretsEntry);
    if (credentials.consumeSecureStorageUnavailable()) return;
    _secure = true;
    _storedSecrets = secrets ?? '{}';
    final unmoved = _servers.values.whereType<Map>().any(_holdsSecrets);
    _restoreSecrets(secrets);
    // Also drops what a sign out left behind while secure storage was out of
    // reach.
    if (unmoved || jsonEncode(_secrets()) != _storedSecrets) await _save();
  }

  /// Takes in what another browser tab saved, which the next write here would
  /// otherwise drop.
  Future<void> reload() async {
    await _prefs?.reload();
    await init();
  }

  Future<void> _save() async {
    final prefs = _prefs;
    if (prefs == null) return;
    await prefs.setString(
      _storeKey,
      jsonEncode(await _secretsStored() ? _withoutSecrets() : _data),
    );
  }

  static Iterable<MapEntry> _userRecords(Map server) {
    final users = server['users'];
    return users is Map ? users.entries.where((e) => e.value is Map) : const [];
  }

  // A start that couldn't read secure storage saves its users with empty
  // tokens, so an empty one counts as not there.
  static bool _filled(Object? secret) =>
      secret is String ? secret.isNotEmpty : secret is Map && secret.isNotEmpty;

  static bool _holdsSecrets(Map server) =>
      _filled(server[_siloAccountsKey]) ||
      _userRecords(server).any(
        (user) => _userSecretKeys.any((key) => _filled(user.value[key])),
      );

  /// The tokens in [_data], laid out the way it is.
  Map<String, dynamic> _secrets() => {
    for (final server in _servers.entries)
      if (server.value is Map && _holdsSecrets(server.value))
        server.key: {
          'users': {
            for (final user in _userRecords(server.value))
              user.key: {
                for (final key in _userSecretKeys)
                  if (_filled(user.value[key])) key: user.value[key],
              },
          },
          if (_filled(server.value[_siloAccountsKey]))
            _siloAccountsKey: server.value[_siloAccountsKey],
        },
  };

  Map<String, dynamic> _withoutSecrets() {
    final copy = jsonDecode(jsonEncode(_data)) as Map<String, dynamic>;
    for (final server in (copy['servers'] as Map).values.whereType<Map>()) {
      server.remove(_siloAccountsKey);
      for (final user in _userRecords(server)) {
        _userSecretKeys.forEach(user.value.remove);
      }
    }
    return copy;
  }

  /// Fills in the tokens shared preferences no longer holds. One still there
  /// is newer than the secure copy, since it's only written when that copy
  /// couldn't be. A Silo account comes back only for a user still stored.
  void _restoreSecrets(String? stored) {
    Object? secrets;
    try {
      secrets = stored == null ? null : jsonDecode(stored);
    } on FormatException {
      return;
    }
    if (secrets is! Map) return;
    for (final server in _servers.entries) {
      final record = server.value;
      final kept = secrets[server.key];
      if (record is! Map || kept is! Map) continue;
      final keptUsers = kept['users'];
      for (final user in _userRecords(record)) {
        final keptUser = keptUsers is Map ? keptUsers[user.key] : null;
        if (keptUser is! Map) continue;
        for (final key in _userSecretKeys) {
          if (!_filled(user.value[key]) && _filled(keptUser[key])) {
            user.value[key] = keptUser[key];
          }
        }
      }
      final keptAccounts = kept[_siloAccountsKey];
      final accounts = record[_siloAccountsKey];
      final restored = {
        if (keptAccounts is Map)
          for (final account in keptAccounts.entries)
            if (_userRecords(record).any(
              (user) => user.value['siloAccountId'] == account.key,
            ))
              account.key: account.value,
        if (accounts is Map) ...accounts,
      };
      if (restored.isNotEmpty) record[_siloAccountsKey] = restored;
    }
  }

  /// Whether secure storage holds the tokens in [_data], after writing them
  /// there if they've changed. It's read back so shared preferences only lets
  /// go of a token that's known to be stored.
  Future<bool> _secretsStored() async {
    final credentials = _credentials;
    if (credentials == null || !_secure) return false;
    final secrets = jsonEncode(_secrets());
    if (secrets == _storedSecrets) return true;
    await credentials.saveToken(_secretsEntry, secrets);
    _storedSecrets = await credentials.getToken(_secretsEntry);
    // The token stays in shared preferences when this fails, so there's
    // nothing to warn about.
    credentials.consumeSecureStorageUnavailable();
    return _storedSecrets == secrets;
  }

  Map<String, dynamic> get _servers {
    final servers = _data['servers'];
    if (servers is Map) return Map<String, dynamic>.from(servers);
    return {};
  }

  List<Server> getServers() {
    return _servers.entries.map((entry) {
      return Server.fromJson(
        entry.key,
        Map<String, dynamic>.from(entry.value as Map),
      );
    }).toList();
  }

  Server? getServer(String serverId) {
    final raw = _servers[serverId];
    if (raw == null) return null;
    final serverData = Map<String, dynamic>.from(raw as Map);
    return Server.fromJson(serverId, serverData);
  }

  Future<void> putServer(Server server) async {
    final servers = Map<String, dynamic>.from(_servers);
    final serverJson = Map<String, dynamic>.from(server.toJson());
    final existing = servers[server.id];
    if (existing is Map) {
      final existingMap = Map<String, dynamic>.from(existing);
      final existingUsers = existingMap['users'];
      if (existingUsers != null) {
        serverJson['users'] = existingUsers;
      }
      // Editing a server (name, address) must not sign its Silo accounts out.
      final existingSiloAccounts = existingMap[_siloAccountsKey];
      if (existingSiloAccounts != null) {
        serverJson[_siloAccountsKey] = existingSiloAccounts;
      }
    }
    servers[server.id] = serverJson;
    _data['servers'] = servers;
    await _save();
  }

  Future<void> removeServer(String serverId) async {
    final servers = Map<String, dynamic>.from(_servers);
    servers.remove(serverId);
    _data['servers'] = servers;
    await _save();
  }

  List<PrivateUser> getUsers(String serverId) {
    final raw = _servers[serverId];
    if (raw == null) return [];
    final serverData = Map<String, dynamic>.from(raw as Map);

    final usersRaw = serverData['users'];
    final users = usersRaw is Map ? Map<String, dynamic>.from(usersRaw) : <String, dynamic>{};
    return users.entries.map((entry) {
      return PrivateUser.fromJson(
        entry.key,
        serverId,
        Map<String, dynamic>.from(entry.value as Map),
      );
    }).toList();
  }

  PrivateUser? getUser(String serverId, String userId) {
    final raw = _servers[serverId];
    if (raw == null) return null;
    final serverData = Map<String, dynamic>.from(raw as Map);

    final usersRaw = serverData['users'];
    final users = usersRaw is Map ? Map<String, dynamic>.from(usersRaw) : <String, dynamic>{};
    final userRaw = users[userId];
    if (userRaw == null) return null;
    final userData = Map<String, dynamic>.from(userRaw as Map);

    return PrivateUser.fromJson(userId, serverId, userData);
  }

  Future<void> putUser(PrivateUser user) async {
    final servers = Map<String, dynamic>.from(_servers);
    final serverData =
        Map<String, dynamic>.from(servers[user.serverId] as Map? ?? {});
    final users =
        Map<String, dynamic>.from(serverData['users'] as Map? ?? {});

    users[user.id] = user.toJson();
    serverData['users'] = users;
    servers[user.serverId] = serverData;
    _data['servers'] = servers;
    await _save();
  }

  Future<void> removeUser(String serverId, String userId) async {
    final servers = Map<String, dynamic>.from(_servers);
    final serverData = servers[serverId] as Map<String, dynamic>?;
    if (serverData == null) return;

    final mutableServerData = Map<String, dynamic>.from(serverData);
    final users =
        Map<String, dynamic>.from(mutableServerData['users'] as Map? ?? {});
    final removed = users.remove(userId);
    mutableServerData['users'] = users;
    // A Silo account's tokens go with its last user on this server, so a
    // signed-out login leaves no refresh token behind.
    final accountId = removed is Map ? removed['siloAccountId'] : null;
    if (accountId is String &&
        !users.values.any((u) => u is Map && u['siloAccountId'] == accountId)) {
      final accounts = Map<String, dynamic>.from(
        mutableServerData[_siloAccountsKey] as Map? ?? {},
      );
      accounts.remove(accountId);
      mutableServerData[_siloAccountsKey] = accounts;
    }
    servers[serverId] = mutableServerData;
    _data['servers'] = servers;
    await _save();
  }

  // Silo accounts. A Silo login belongs to an account, and the Moonfin user is
  // one of its profiles. The account's token pair is stored once per
  // (server, account), so its profiles share it and a refresh replaces it in
  // one place. Stored like every other Moonfin access token.

  static const _siloAccountsKey = 'siloAccounts';

  Map<String, dynamic> _siloAccounts(String serverId) {
    final raw = _servers[serverId];
    if (raw is! Map) return {};
    final accounts = Map<String, dynamic>.from(raw)[_siloAccountsKey];
    return accounts is Map ? Map<String, dynamic>.from(accounts) : {};
  }

  /// The stored token pair of a Silo account (the JSON from
  /// `SiloTokens.toJson`), or null when that account isn't signed in here.
  Map<String, dynamic>? getSiloTokens(String serverId, String accountId) {
    final record = _siloAccounts(serverId)[accountId];
    if (record is! Map) return null;
    final tokens = record['tokens'];
    return tokens is Map ? Map<String, dynamic>.from(tokens) : null;
  }

  /// The Silo accounts with stored tokens on [serverId].
  List<String> getSiloAccountIds(String serverId) =>
      _siloAccounts(serverId).keys.toList();

  /// Stores (or replaces) a Silo account's token pair.
  ///
  /// A refresh renews the same login, so the profiles' PIN proofs, which are
  /// bound to that login, are kept. A new login ([newLogin], at sign-in)
  /// drops them because Silo no longer accepts them, keeping only which
  /// profiles ask for their PIN every time.
  Future<void> putSiloTokens(
    String serverId,
    String accountId,
    Map<String, dynamic> tokens, {
    bool newLogin = false,
  }) async {
    final servers = Map<String, dynamic>.from(_servers);
    final serverData =
        Map<String, dynamic>.from(servers[serverId] as Map? ?? {});
    final accounts = Map<String, dynamic>.from(
      serverData[_siloAccountsKey] as Map? ?? {},
    );
    final previous = accounts[accountId];
    final kept = previous is Map ? previous[_profileTokensKey] : null;
    final proofs = !newLogin
        ? kept
        : kept is Map
        ? {
            for (final entry in kept.entries)
              if (entry.value is Map && entry.value['remember'] == false)
                entry.key: {'remember': false},
          }
        : null;
    accounts[accountId] = {
      'tokens': tokens,
      if (proofs is Map && proofs.isNotEmpty) _profileTokensKey: proofs,
    };
    serverData[_siloAccountsKey] = accounts;
    servers[serverId] = serverData;
    _data['servers'] = servers;
    await _save();
  }

  static const _profileTokensKey = 'profileTokens';

  /// The stored PIN proof of a Silo profile (`{"token": …, "expiresAt": …}`),
  /// or null. It belongs to the account's current login.
  Map<String, dynamic>? getSiloProfileToken(
    String serverId,
    String accountId,
    String profileId,
  ) {
    final record = _siloAccounts(serverId)[accountId];
    if (record is! Map) return null;
    final proofs = record[_profileTokensKey];
    if (proofs is! Map) return null;
    final proof = proofs[profileId];
    return proof is Map ? Map<String, dynamic>.from(proof) : null;
  }

  /// Stores (or, with null, forgets) a Silo profile's PIN proof under its
  /// account. Does nothing when the account has no stored login.
  Future<void> putSiloProfileToken(
    String serverId,
    String accountId,
    String profileId,
    Map<String, dynamic>? proof,
  ) async {
    final servers = Map<String, dynamic>.from(_servers);
    final raw = servers[serverId];
    if (raw is! Map) return;
    final serverData = Map<String, dynamic>.from(raw);
    final accounts = Map<String, dynamic>.from(
      serverData[_siloAccountsKey] as Map? ?? {},
    );
    final record = accounts[accountId];
    if (record is! Map) return;
    final updated = Map<String, dynamic>.from(record);
    final proofs = Map<String, dynamic>.from(
      updated[_profileTokensKey] as Map? ?? {},
    );
    if (proof == null) {
      if (proofs.remove(profileId) == null) return;
    } else {
      proofs[profileId] = proof;
    }
    if (proofs.isEmpty) {
      updated.remove(_profileTokensKey);
    } else {
      updated[_profileTokensKey] = proofs;
    }
    accounts[accountId] = updated;
    serverData[_siloAccountsKey] = accounts;
    servers[serverId] = serverData;
    _data['servers'] = servers;
    await _save();
  }

  /// Forgets a Silo account's tokens (its users stay until removed).
  Future<void> removeSiloAccount(String serverId, String accountId) async {
    final servers = Map<String, dynamic>.from(_servers);
    final raw = servers[serverId];
    if (raw is! Map) return;
    final serverData = Map<String, dynamic>.from(raw);
    final accounts = Map<String, dynamic>.from(
      serverData[_siloAccountsKey] as Map? ?? {},
    );
    if (accounts.remove(accountId) == null) return;
    serverData[_siloAccountsKey] = accounts;
    servers[serverId] = serverData;
    _data['servers'] = servers;
    await _save();
  }
}
