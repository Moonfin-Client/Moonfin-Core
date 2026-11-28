import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../util/platform_detection.dart';

const _appFolder = 'Moonfin';

const _databasePath = 'DB/offline.db';

const _databaseName = 'offline.db';

/// The offline database file, with its folder created.
///
/// Other native builds keep it under Documents. Linux keeps it in its own data
/// folder under $XDG_DATA_HOME, like the rest of its files. Documents there is
/// whatever xdg-user-dir answers, which is $HOME itself when no Documents
/// folder is set up, and in a Flatpak without home access that $HOME is a
/// tmpfs wiped on exit.
///
/// `MOONFIN_DB_DIR` puts the database at `$MOONFIN_DB_DIR/offline.db`
/// instead. It must be an absolute path; anything else keeps the default
/// above.
///
/// It's picked once per launch, so a later call can't take the old database
/// over while the open connection still writes to it. [env] replaces the
/// process environment, for tests.
Future<File> offlineDatabaseFile({Map<String, String>? env}) =>
    _databaseFile ??= _pickDatabaseFile(env ?? Platform.environment);

Future<File>? _databaseFile;

@visibleForTesting
void resetOfflineDatabaseFile() => _databaseFile = null;

Future<File> _pickDatabaseFile(Map<String, String> env) async {
  final override = _databaseDirOverride(env);
  if (override != null) return _fileUnder(override, _databaseName);

  if (PlatformDetection.isAppleTV) {
    return _fileUnder(
      await _appFolderUnder(getApplicationCacheDirectory),
      _databasePath,
    );
  }
  if (!PlatformDetection.isLinux) {
    return _fileUnder(
      await _appFolderUnder(getApplicationDocumentsDirectory),
      _databasePath,
    );
  }

  final file = await _fileUnder(
    await _appFolderUnder(getApplicationSupportDirectory),
    _databasePath,
  );
  if (await file.exists()) return file;
  return await _copyFromDocuments(file) ?? file;
}

String? _databaseDirOverride(Map<String, String> env) {
  final raw = env['MOONFIN_DB_DIR']?.trim();
  if (raw == null || raw.isEmpty) return null;
  if (!p.isAbsolute(raw)) return null;
  return p.normalize(raw);
}

Future<String> _appFolderUnder(Future<Directory> Function() base) async =>
    p.join((await base()).path, _appFolder);

Future<File> _fileUnder(String dir, String relative) async {
  final file = File(p.join(dir, relative));
  await file.parent.create(recursive: true);
  return file;
}

// Earlier Linux builds kept the database under Documents. When the app can
// still read that copy, take it over once so existing downloads survive. It's
// copied rather than moved because an older build may still use it.
//
// Returns the old file when it can't be copied cleanly yet, so this launch
// opens it where it is and a later launch tries again. A journal left by a
// crash holds changes SQLite still has to undo, and a copy without it can be
// corrupt. Opening the old file lets SQLite finish that recovery first.
Future<File?> _copyFromDocuments(File target) async {
  final File source;
  try {
    final docs = await getApplicationDocumentsDirectory();
    source = File(p.join(docs.path, _appFolder, _databasePath));
    if (!await source.exists()) return null;
  } on Exception {
    // Nothing readable to copy, so start empty like a fresh install.
    return null;
  }
  if ((await File('${source.path}-journal').stat()).size > 0) return source;
  try {
    // A temporary name keeps an interrupted copy from passing as a finished
    // database on the next launch.
    final partial = await source.copy('${target.path}.part');
    await partial.rename(target.path);
    return null;
  } on Exception {
    return source;
  }
}
