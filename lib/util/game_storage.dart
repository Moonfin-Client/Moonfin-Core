import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'platform_detection.dart';

/// On-disk layout for native game playback.
///
/// ROMs can always be fetched from the server again, so they live in the cache
/// directory the OS is free to reclaim. Saves and BIOS files go to support
/// storage instead, out of reach of a cache clear.
class GameStorage {
  const GameStorage._();

  /// Written next to a cached ROM so the storage screen can name the game
  /// without asking the server, which matters when the TV is offline.
  static const _metaFile = '.game';

  /// Holds downloads still in progress, inside the folder they download into
  /// so the final rename stays on one filesystem. ROM and BIOS files are
  /// always a single name directly in that folder (sanitizeDownloadFileName
  /// rejects separators), so no finished file can ever be in here, and
  /// cleanup never looks anywhere else.
  static const _partialDir = '.moonfin-partial';

  /// Partial downloads this run of the app is still writing.
  static final _activeDownloads = <String>{};

  static final _random = Random.secure();

  /// Downloads [target] into a partial file of its own and moves it into
  /// place only once [download] completes. A download that is cut short, by
  /// a dropped connection or the app being closed, leaves [target] missing,
  /// so the next start fetches it again instead of loading part of a game.
  /// Because every call writes its own file, a second start while an earlier
  /// download is still running can never move the other's unfinished bytes
  /// into place. The partial file's name is short and fixed-length, so long
  /// game names never hit the file-name limit.
  static Future<void> downloadInto(
    File target,
    Future<void> Function(String path) download,
  ) async {
    final folder = target.parent;
    await _clearLeftoverDownloads(folder);
    final staging = Directory(p.join(folder.path, _partialDir));
    await staging.create(recursive: true);
    final partial = File(p.join(staging.path, _randomToken()));
    _activeDownloads.add(partial.path);
    try {
      await download(partial.path);
      await partial.rename(target.path);
    } finally {
      _activeDownloads.remove(partial.path);
      try {
        if (await partial.exists()) await partial.delete();
      } on FileSystemException {
        // The next download into this folder clears it.
      }
    }
  }

  static String _randomToken() => List.generate(
    8,
    (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  /// Deletes partial downloads in [folder] that no running download owns,
  /// left behind when an earlier run of the app was closed mid-download.
  static Future<void> _clearLeftoverDownloads(Directory folder) async {
    final staging = Directory(p.join(folder.path, _partialDir));
    if (!await staging.exists()) return;
    try {
      await for (final entry in staging.list(followLinks: false)) {
        if (entry is! File || _activeDownloads.contains(entry.path)) continue;
        try {
          await entry.delete();
        } on FileSystemException {
          // Tried again on the next download into this folder.
        }
      }
    } on FileSystemException {
      // Leftovers only cost space; never block a download over them.
    }
  }

  static Future<Directory> _dir(Directory parent, String name) async {
    final dir = Directory('${parent.path}/$name');
    await dir.create(recursive: true);
    return dir;
  }

  /// Support storage, or the cache directory on tvOS, which refuses to create
  /// Application Support at all. Files there are reclaimable with everything
  /// else, which save states survive because the player pushes them to the
  /// server on exit, and BIOS files download again on demand.
  static Future<Directory> _durableRoot() => PlatformDetection.isAppleTV
      ? getApplicationCacheDirectory()
      : getApplicationSupportDirectory();

  /// Holds one folder per cached game, keyed by library and a fixed-length
  /// digest of the game id. Keeping this component bounded avoids exceeding
  /// path-length limits in libretro cores.
  static Future<Directory> romsRoot() async =>
      _dir(await getApplicationCacheDirectory(), 'games/cache');

  static Future<Directory> romDir(String libraryId, String gameId) async =>
      _dir(await romsRoot(), '$libraryId/${_gameDirectoryKey(gameId)}');

  static String _gameDirectoryKey(String gameId) =>
      sha256.convert(utf8.encode(gameId)).toString();

  static Future<Directory> systemDir() async =>
      _dir(await _durableRoot(), 'games/system');

  static Future<Directory> saveDir() async =>
      _dir(await _durableRoot(), 'games/saves');

  /// Moves saves and BIOS files off the cache directory, where earlier builds
  /// put them. Costs two directory checks once everything has moved.
  static Future<void> migrateOffCache() async {
    final cacheRoot = await getApplicationCacheDirectory();
    if (p.equals(cacheRoot.path, (await _durableRoot()).path)) return;
    for (final name in ['saves', 'system']) {
      final legacy = Directory('${cacheRoot.path}/games/$name');
      if (!await legacy.exists()) continue;
      final target = name == 'saves' ? await saveDir() : await systemDir();
      try {
        await for (final entry in legacy.list()) {
          if (entry is! File) continue;
          final moved = File('${target.path}/${p.basename(entry.path)}');
          if (await moved.exists()) continue;
          await entry.copy(moved.path);
        }
        await legacy.delete(recursive: true);
      } on FileSystemException {
        // Leave the old copy alone so the next launch can try again.
      }
    }
  }

  static Future<void> writeMeta(
      Directory romDir, String title, String system) async {
    try {
      await File('${romDir.path}/$_metaFile')
          .writeAsString(jsonEncode({'title': title, 'system': system}));
    } on FileSystemException {
      // The name is only cosmetic, so a failure here is not worth surfacing.
    }
  }

  /// Every cached game, largest first. Partial downloads don't count, and a
  /// folder holding nothing else isn't a downloaded game.
  static Future<List<CachedGame>> list() async {
    final root = await romsRoot();
    final games = <CachedGame>[];
    await for (final library in root.list()) {
      if (library is! Directory) continue;
      await for (final game in library.list()) {
        if (game is! Directory) continue;
        await _clearLeftoverDownloads(game);
        final bytes = await _sizeOf(game);
        if (bytes == null) continue;
        final gameId = p.basename(game.path);
        final meta = await _readMeta(game);
        games.add(CachedGame(
          directory: game,
          bytes: bytes,
          title: meta?.title ?? gameId,
          system: meta?.system,
        ));
      }
    }
    games.sort((a, b) => b.bytes.compareTo(a.bytes));
    return games;
  }

  static Future<void> delete(CachedGame game) async {
    if (await game.directory.exists()) {
      await game.directory.delete(recursive: true);
    }
  }

  static Future<void> deleteAll() async {
    final root = await romsRoot();
    if (await root.exists()) await root.delete(recursive: true);
  }

  static Future<({String? title, String? system})?> _readMeta(
      Directory dir) async {
    final file = File('${dir.path}/$_metaFile');
    if (!await file.exists()) return null;
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map<String, dynamic>) return null;
      return (
        title: _nonEmpty(decoded['title']),
        system: _nonEmpty(decoded['system']),
      );
    } on Exception {
      return null;
    }
  }

  static String? _nonEmpty(Object? value) {
    final text = value is String ? value.trim() : '';
    return text.isEmpty ? null : text;
  }

  /// The folder's size, or null when it holds no game files: only the name
  /// file and downloads still in progress.
  static Future<int?> _sizeOf(Directory dir) async {
    var total = 0;
    var hasGameFiles = false;
    try {
      await for (final entry in dir.list(recursive: true, followLinks: false)) {
        if (entry is! File) continue;
        if (p.split(p.relative(entry.path, from: dir.path)).first ==
            _partialDir) {
          continue;
        }
        total += await entry.length();
        if (p.basename(entry.path) != _metaFile) hasGameFiles = true;
      }
    } on FileSystemException {
      // Report what was counted before the walk gave up.
    }
    return hasGameFiles ? total : null;
  }
}

/// One game whose ROM is sitting on this device.
class CachedGame {
  const CachedGame({
    required this.directory,
    required this.bytes,
    required this.title,
    this.system,
  });

  final Directory directory;
  final int bytes;

  /// Falls back to the game id for anything cached before titles were kept.
  final String title;
  final String? system;

  String get sizeLabel => formatBytes(bytes);
}

String formatBytes(int bytes) {
  if (bytes >= 1024 * 1024 * 1024) {
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }
  if (bytes >= 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).round()} MB';
  }
  if (bytes >= 1024) return '${(bytes / 1024).round()} KB';
  return '$bytes B';
}
