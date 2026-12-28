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

  /// Partial downloads this run of the app is still writing.
  static final _activeDownloads = <String>{};

  static final _random = Random.secure();

  /// Downloads [target] into a partial file of its own and moves it into
  /// place only once [download] completes. A download that is cut short, by
  /// a dropped connection or the app being closed, leaves [target] missing,
  /// so the next start fetches it again instead of loading part of a game.
  /// Because every call writes its own file, a second start while an earlier
  /// download is still running can never move the other's unfinished bytes
  /// into place.
  ///
  /// Partial files live in `games/partial`, beside the app's own `cache`,
  /// `system` and `saves` folders and on the same filesystem as [target], so
  /// they never share a folder with files the server names and the final
  /// rename stays atomic. Their names are short and fixed-length.
  static Future<void> downloadInto(
    File target,
    Future<void> Function(String path) download,
  ) async {
    final staging = await _partialDirFor(target);
    await _clearLeftoverDownloads(staging);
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
        // The next download clears it.
      }
    }
  }

  /// `games/partial` under the same root as [target]: the cache root for
  /// ROMs, durable storage for BIOS files.
  static Future<Directory> _partialDirFor(File target) async {
    final cacheGames = (await romsRoot()).parent;
    if (p.isWithin(cacheGames.path, target.path)) {
      return _dir(cacheGames, 'partial');
    }
    return _dir(await _durableRoot(), 'games/partial');
  }

  static String _randomToken() => List.generate(
    8,
    (_) => _random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();

  /// Deletes partial downloads no running download owns, left behind when an
  /// earlier run of the app was closed mid-download.
  static Future<void> _clearLeftoverDownloads(Directory staging) async {
    try {
      await for (final entry in staging.list(followLinks: false)) {
        if (entry is! File || _activeDownloads.contains(entry.path)) continue;
        try {
          await entry.delete();
        } on FileSystemException {
          // Tried again on the next download.
        }
      }
    } on FileSystemException {
      // Leftovers only cost space; never block a download over them.
    }
  }

  /// Clears ROM partial downloads no running download owns, so Downloaded
  /// Games and its Remove actions give back the space an interrupted download
  /// left behind. Partial files hold no game of their own, so any that no
  /// download is writing are leftovers.
  static Future<void> _clearLeftoverRomDownloads() async {
    final staging = Directory(
      p.join((await romsRoot()).parent.path, 'partial'),
    );
    if (await staging.exists()) await _clearLeftoverDownloads(staging);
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

  /// Every cached game, largest first.
  static Future<List<CachedGame>> list() async {
    await _clearLeftoverRomDownloads();
    final root = await romsRoot();
    final games = <CachedGame>[];
    await for (final library in root.list()) {
      if (library is! Directory) continue;
      await for (final game in library.list()) {
        if (game is! Directory) continue;
        final gameId = p.basename(game.path);
        final meta = await _readMeta(game);
        games.add(CachedGame(
          directory: game,
          bytes: await _sizeOf(game),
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
    await _clearLeftoverRomDownloads();
  }

  static Future<void> deleteAll() async {
    final root = await romsRoot();
    if (await root.exists()) await root.delete(recursive: true);
    await _clearLeftoverRomDownloads();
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

  static Future<int> _sizeOf(Directory dir) async {
    var total = 0;
    try {
      await for (final entry in dir.list(recursive: true, followLinks: false)) {
        if (entry is File) total += await entry.length();
      }
    } on FileSystemException {
      // Report what was counted before the walk gave up.
    }
    return total;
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
