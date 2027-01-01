import 'package:jellyfin_preference/jellyfin_preference.dart';

class RecentSearchesStore {
  static const _storageKey = 'recent_searches_v1';
  static const _maxEntries = 12;

  final PreferenceStore _store;

  /// Whose searches these are. Each person has their own list, since the
  /// search page shows it to whoever is signed in. The server counts too, as
  /// one restored from another's backup has the same user ids.
  final String? Function()? _activeServerId;
  final String? Function()? _activeUserId;

  RecentSearchesStore(this._store, {this._activeServerId, this._activeUserId});

  String get _key => [
    _storageKey,
    _activeServerId?.call() ?? '',
    _activeUserId?.call() ?? '',
  ].where((part) => part.isNotEmpty).join('_');

  List<String> get recent {
    final values = _store.getStringList(_key) ?? const <String>[];
    final normalized = <String>[];
    final seen = <String>{};

    for (final value in values) {
      final trimmed = value.trim();
      if (trimmed.isEmpty) continue;
      final key = trimmed.toLowerCase();
      if (seen.add(key)) {
        normalized.add(trimmed);
      }
      if (normalized.length >= _maxEntries) {
        break;
      }
    }

    return normalized;
  }

  /// Puts [query] first. [replacing] is dropped, for the few letters typed on
  /// the way to it.
  Future<void> add(String query, {String? replacing}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final replaced = replacing?.trim().toLowerCase();

    final current = recent;
    final next = <String>[trimmed];
    final seen = <String>{trimmed.toLowerCase()};

    for (final value in current) {
      final key = value.toLowerCase();
      if (key != replaced && seen.add(key)) {
        next.add(value);
      }
      if (next.length >= _maxEntries) {
        break;
      }
    }

    await _store.setStringList(_key, next);
  }

  bool contains(String query) {
    final key = query.trim().toLowerCase();
    return recent.any((value) => value.toLowerCase() == key);
  }

  Future<void> remove(String query) async {
    final key = query.trim().toLowerCase();
    await _store.setStringList(_key, [
      for (final value in recent)
        if (value.toLowerCase() != key) value,
    ]);
  }

  Future<void> clear() async {
    await _store.remove(_key);
  }
}
