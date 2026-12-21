import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../util/disk_free_space.dart';

const bufferAheadWhole = -1;

/// The buffer ahead setting in seconds. 0 leaves the player's own amount and
/// [bufferAheadWhole] means the whole video.
int bufferAheadSeconds(String choice) =>
    choice == 'whole' ? bufferAheadWhole : int.tryParse(choice) ?? 0;

/// The folder [name] in the app's cache for what a video loads ahead, and the
/// storage that's free there. Null when either can't be had.
Future<({String path, int freeBytes})?> bufferAheadStorage(String name) async {
  try {
    final cache = await getApplicationCacheDirectory();
    final path = '${cache.path}${Platform.pathSeparator}$name';
    await Directory(path).create(recursive: true);
    final freeBytes = await availableDiskSpaceBytes(path);
    return freeBytes == null ? null : (path: path, freeBytes: freeBytes);
  } catch (_) {
    return null;
  }
}
