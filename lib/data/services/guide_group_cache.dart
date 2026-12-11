import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

typedef GuideGroupAccount = (String, String?);
typedef GuideGroupMemberships = Map<String, Set<String>>;

/// Only group labels by channel ID. The server still supplies the viewer's
/// current channel list and favourites on every load.
class GuideGroupCache {
  GuideGroupCache({this.directory = getApplicationCacheDirectory});

  static final shared = GuideGroupCache();
  final Future<Directory> Function() directory;
  GuideGroupAccount? _account;
  int _revision = 0;
  GuideGroupMemberships _recent = const {};
  final _pending = <GuideGroupAccount, ({GuideGroupMemberships groups, Object token})>{};
  Future<void> _lastWrite = Future.value();

  Future<File> _file(GuideGroupAccount account) async {
    final key = sha256.convert(
      utf8.encode(jsonEncode([account.$1, account.$2])),
    );
    return File('${(await directory()).path}/guide_groups_v1_$key.json');
  }

  Future<GuideGroupMemberships> read(GuideGroupAccount account) async {
    final pending = _pending[account];
    if (pending != null) return pending.groups;
    if (account == _account) return _recent;
    if (account.$1.isEmpty || (account.$2 ?? '').isEmpty) return const {};
    try {
      // Each write replaces the saved file atomically.
      final raw = await (await _file(account)).readAsString();
      return await compute(_decode, raw);
    } catch (_) {
      // A missing, corrupt or evicted cache must never block the guide.
      return const {};
    }
  }

  Future<void> write(
    GuideGroupAccount account,
    GuideGroupMemberships groups, {
    required int revision,
  }) {
    if (account.$1.isEmpty || (account.$2 ?? '').isEmpty) return Future.value();
    // The full guide and player can have overlapping reads for this viewer.
    if (_account == account && revision < _revision) return Future.value();
    _revision = revision;
    _account = account;
    _recent = groups;
    final pending = (groups: groups, token: Object());
    _pending[account] = pending;
    // Serialize writes so an older, larger lineup cannot overwrite a newer one.
    return _lastWrite = _lastWrite.then((_) async {
      try {
        final file = await _file(account);
        if (groups.isEmpty) {
          if (await file.exists()) await file.delete();
          return;
        }
        final raw = await compute(_encode, groups);
        final temp = await File('${file.path}.tmp').writeAsString(raw);
        await temp.rename(file.path);
      } catch (_) {
        // The in-memory copy still works when storage is unavailable.
      } finally {
        // An older write must not drop a newer queued snapshot.
        if (_pending[account]?.token == pending.token) _pending.remove(account);
      }
    });
  }

  static String _encode(GuideGroupMemberships groups) =>
      jsonEncode(groups.map((id, labels) => MapEntry(id, labels.toList())));

  static GuideGroupMemberships _decode(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    return data.map(
      (id, labels) => MapEntry(id, (labels as List).cast<String>().toSet()),
    );
  }
}
