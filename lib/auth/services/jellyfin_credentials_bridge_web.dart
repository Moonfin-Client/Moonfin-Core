import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:web/web.dart' as web;

import '../../util/server_url.dart';
import 'jellyfin_credentials_bridge_model.dart';

const _bootstrapStorageKey = 'moonfin_bootstrap_credentials';
const _maxBootstrapAgeMs = 6 * 60 * 60 * 1000;
const _signedOutStorageKey = 'moonfin_signed_out';
const _tabLockStorageKey = 'moonfin_tab_lock';
const _tabLockMs = 10 * 1000;

Future<JellyfinBootstrapCredentials?> loadJellyfinBootstrapCredentials({
  String? preferredServerAddress,
}) async {
  try {
    final normalizedPreferred = normalizeServerBaseUrl(
      preferredServerAddress?.trim() ?? '',
    ).toLowerCase();

    final candidates = <JellyfinBootstrapCredentials>[];

    final bootstrapRaw =
        web.window.sessionStorage.getItem(_bootstrapStorageKey) ??
        web.window.localStorage.getItem(_bootstrapStorageKey);
    if (bootstrapRaw != null && bootstrapRaw.trim().isNotEmpty) {
      final decodedBootstrap = _decodeJson(bootstrapRaw);
      if (decodedBootstrap is Map<String, dynamic>) {
        if (_isFreshBootstrap(decodedBootstrap)) {
          candidates.addAll(_extractCandidates(decodedBootstrap));
        }
      }

      // Treat this as one-shot launch context so stale entries do not linger.
      _clearBootstrap();
    }

    if (candidates.isNotEmpty) {
      web.window.localStorage.removeItem(_signedOutStorageKey);
    } else if (web.window.localStorage.getItem(_signedOutStorageKey) != null) {
      return null;
    }

    candidates.addAll(readJellyfinWebLogins());

    if (candidates.isEmpty) {
      return null;
    }

    JellyfinBootstrapCredentials? firstValid;
    final seen = <String>{};

    for (final candidate in candidates) {
      final dedupeKey =
          '${candidate.serverAddress.toLowerCase()}|${candidate.userId.toLowerCase()}|${candidate.accessToken}';
      if (!seen.add(dedupeKey)) {
        continue;
      }

      firstValid ??= candidate;
      if (normalizedPreferred.isNotEmpty &&
          candidate.serverAddress.toLowerCase() == normalizedPreferred) {
        return candidate;
      }
    }

    return firstValid;
  } catch (_) {
    return null;
  }
}

void _clearBootstrap() {
  web.window.sessionStorage.removeItem(_bootstrapStorageKey);
  web.window.localStorage.removeItem(_bootstrapStorageKey);
}

List<JellyfinBootstrapCredentials> readJellyfinWebLogins() {
  const legacyRawKeys = <String>{
    'jellyfin_credentials',
    'jellyfin-credentials',
    'jellyfin_credentials_v2',
    'jellyfin_credentials_v3',
    'emby_credentials',
  };
  final logins = <JellyfinBootstrapCredentials>[];
  try {
    for (final storage in [
      web.window.localStorage,
      web.window.sessionStorage,
    ]) {
      for (final key in legacyRawKeys) {
        final raw = storage.getItem(key);
        if (raw == null || raw.trim().isEmpty) {
          continue;
        }
        final decoded = _decodeJson(raw);
        if (decoded == null) {
          continue;
        }
        logins.addAll(_extractCandidates(decoded));
      }
    }
  } catch (_) {}
  return logins;
}

void rememberMoonfinSignOut() {
  try {
    // One left from opening Moonfin would sign it back in.
    _clearBootstrap();
    web.window.localStorage.setItem(_signedOutStorageKey, 'true');
  } catch (_) {}
}

/// The browser's own locks need https, and plenty of servers are on http.
Future<T> runInOneTab<T>(Future<T> Function() action) async {
  final storage = web.window.localStorage;
  final id = Random().nextInt(0x7fffffff);
  int now() => DateTime.now().millisecondsSinceEpoch;
  bool held() =>
      storage.getItem(_tabLockStorageKey)?.startsWith('$id|') ?? false;
  void claim() =>
      storage.setItem(_tabLockStorageKey, '$id|${now() + _tabLockMs}');

  Timer? renewal;
  try {
    while (!held()) {
      // Browsers slow a hidden tab down so much that its claim could run out.
      if (web.document.hidden) {
        await web.document.onVisibilityChange.first;
        continue;
      }
      final until = int.tryParse(
        storage.getItem(_tabLockStorageKey)?.split('|').last ?? '',
      );
      if (until != null && until > now() && until <= now() + _tabLockMs) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        continue;
      }
      claim();
      // Another tab may have claimed it in the same moment, and the last wins.
      await Future<void>.delayed(const Duration(milliseconds: 50));
    }
    renewal = Timer.periodic(const Duration(seconds: 3), (_) {
      if (held()) claim();
    });
  } catch (_) {}
  try {
    return await action();
  } finally {
    renewal?.cancel();
    try {
      if (held()) storage.removeItem(_tabLockStorageKey);
    } catch (_) {}
  }
}

Object? _decodeJson(String raw) {
  try {
    return jsonDecode(raw);
  } catch (_) {
    return null;
  }
}

bool _isFreshBootstrap(Map<String, dynamic> map) {
  final timestamp = _readInt(map, const ['timestamp', 'Timestamp']);
  if (timestamp == null || timestamp <= 0) {
    return true;
  }

  final age = DateTime.now().millisecondsSinceEpoch - timestamp;
  return age >= 0 && age <= _maxBootstrapAgeMs;
}

List<JellyfinBootstrapCredentials> _extractCandidates(Object decoded) {
  final candidates = <JellyfinBootstrapCredentials>[];

  if (decoded is List) {
    for (final entry in decoded) {
      if (entry is! Map) {
        continue;
      }
      final map = _normalizeMap(entry);
      final direct = _candidateFromMap(map);
      if (direct != null) {
        candidates.add(direct);
      }
    }
    return candidates;
  }

  if (decoded is! Map) {
    return candidates;
  }

  final map = _normalizeMap(decoded);

  final direct = _candidateFromMap(map);
  if (direct != null) {
    candidates.add(direct);
  }

  for (final nestedKey in const ['credential', 'credentials', 'current']) {
    final nested = map[nestedKey];
    if (nested is! Map) {
      continue;
    }
    final nestedCandidate = _candidateFromMap(_normalizeMap(nested));
    if (nestedCandidate != null) {
      candidates.add(nestedCandidate);
    }
  }

  final servers =
      map['Servers'] ??
      map['servers'] ??
      map['ServerConnections'] ??
      map['serverConnections'];

  if (servers is List) {
    for (final entry in servers) {
      if (entry is! Map) {
        continue;
      }
      final serverCandidate = _candidateFromMap(_normalizeMap(entry));
      if (serverCandidate != null) {
        candidates.add(serverCandidate);
      }
    }
  } else if (servers is Map) {
    for (final entry in servers.values) {
      if (entry is! Map) {
        continue;
      }
      final serverCandidate = _candidateFromMap(_normalizeMap(entry));
      if (serverCandidate != null) {
        candidates.add(serverCandidate);
      }
    }
  }

  return candidates;
}

Map<String, dynamic> _normalizeMap(Map source) {
  return source.map((key, value) => MapEntry(key.toString(), value));
}

JellyfinBootstrapCredentials? _candidateFromMap(Map<String, dynamic> map) {
  final serverAddress = normalizeServerBaseUrl(
    _readString(
      map,
      const [
        'serverAddress',
        'ServerAddress',
        'ManualAddress',
        'manualAddress',
        'Address',
        'address',
        'Url',
        'url',
        'BaseUrl',
        'baseUrl',
        'LocalAddress',
        'localAddress',
        'RemoteAddress',
        'remoteAddress',
      ],
    ),
  );
  final accessToken = _readString(
    map,
    const ['AccessToken', 'accessToken', 'Token', 'token'],
  );

  var userId = _readString(
    map,
    const ['UserId', 'userId', 'CurrentUserId', 'currentUserId'],
  );

  if (userId.isEmpty) {
    final nestedUser = map['User'] ?? map['user'];
    if (nestedUser is Map) {
      userId = _readString(
        _normalizeMap(nestedUser),
        const ['Id', 'id', 'UserId', 'userId'],
      );
    }
  }

  if (serverAddress.isEmpty || accessToken.isEmpty || userId.isEmpty) {
    return null;
  }

  return JellyfinBootstrapCredentials(
    serverAddress: serverAddress,
    accessToken: accessToken,
    userId: userId,
  );
}

String _readString(Map<String, dynamic> source, List<String> keys) {
  for (final key in keys) {
    final value = source[key];
    if (value == null) {
      continue;
    }

    final text = value.toString().trim();
    if (text.isNotEmpty) {
      return text;
    }
  }

  return '';
}

int? _readInt(Map<String, dynamic> source, List<String> keys) {
  for (final key in keys) {
    final value = source[key];
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      final parsed = int.tryParse(value.trim());
      if (parsed != null) {
        return parsed;
      }
    }
  }

  return null;
}
