import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:playback_core/playback_core.dart';

import 'mpv_letterbox_crop.dart';
import 'pgs_crop.dart';

typedef _Request = ({String url, String sid, LetterboxCropRect crop});
typedef _Track = ({String path, String sid, String original});

/// Only used for single-track PGS playback on Linux. A sidecar is
/// private to this selection and must never become a server track.
class MpvPgsCrop {
  MpvPgsCrop(this.host, this.findTrack, {this.wait = Future<void>.delayed});
  final Future<void> Function(Duration) wait;
  final MpvLetterboxHost host;
  final String? Function(String? tracks, String path) findTrack;
  _Request? _request;
  _Track? _track;
  Duration _attachedAt = Duration.zero;
  _SubtitleFile? _file;
  Future<void> _pending = Future.value();
  Future<void> _cleanup = Future.value();
  int _generation = 0;

  String? get cachedUrl => _file?.url;

  String originalSid(String sid) => _track?.sid == sid ? _track!.original : sid;

  // Share one server download with mpv, preserving the authored coordinates.
  Future<String?> cacheSidecar(String url) async {
    final file = _file ??= _SubtitleFile(url, wait);
    if (file.url != url) return null;
    try {
      final path = await file.original;
      return host.isDisposed || _file != file ? null : path;
    } catch (_) {
      return null;
    }
  }

  Future<void> update(String url, String sid, LetterboxCropRect crop) {
    final request = (url: url, sid: sid, crop: crop);
    if (_request == request) return _pending;
    final cleanup = clear(keepSource: _file?.url == url);
    _request = request;
    return _pending = _prepare(request, _generation, cleanup);
  }

  bool _current(int generation) =>
      !host.isDisposed && generation == _generation;

  Future<void> clear({bool unloading = false, bool keepSource = false}) {
    _generation++;
    _request = null;
    if (!keepSource) {
      _file?.dispose();
      _file = null;
    }
    final old = _track;
    _track = null;
    if (old != null && !unloading) {
      _cleanup = _cleanup.then((_) => _remove(old));
    }
    return _cleanup;
  }

  // On the first seek before a late sub-add, mpv can skip captions up to
  // the attachment time. Reopen the indexed local file at the new position.
  Future<void> afterSeek(Duration position) async {
    final track = _track;
    if (track == null || position >= _attachedAt) return;
    if (await host.getProperty('sid') != track.sid ||
        findTrack(await host.getProperty('track-list'), track.path) !=
            track.sid ||
        _track != track ||
        host.isDisposed) {
      return;
    }
    _attachedAt = position;
    await host.command(['sub-reload', track.sid]);
  }

  Future<void> _remove(_Track track) async {
    if (host.isDisposed) return;
    // mpv can reuse the same numeric id after a file change.
    if (findTrack(await host.getProperty('track-list'), track.path) !=
        track.sid) {
      return;
    }
    if (await host.getProperty('sid') == track.sid) {
      await host.setProperty('sid', track.original);
    }
    if (findTrack(await host.getProperty('track-list'), track.path) ==
        track.sid) {
      await host.command(['sub-remove', track.sid]);
    }
  }

  Future<bool> _eligible(_Request request) async {
    final get = host.getProperty;
    return await get('sid') == request.sid &&
        await get('video-crop') == request.crop.videoCrop &&
        await get('secondary-sid') == 'no' &&
        await get('current-tracks/sub/codec') == 'hdmv_pgs_subtitle' &&
        await get('blend-subtitles') == 'no' &&
        double.tryParse(await get('sub-pos') ?? '') == 100 &&
        double.tryParse(await get('sub-scale') ?? '') == 1 &&
        await get('stretch-image-subs-to-screen') == 'no' &&
        await get('image-subs-video-resolution') == 'no';
  }

  Future<void> _prepare(
    _Request request,
    int generation,
    Future<void> cleanup,
  ) async {
    try {
      await cleanup;
      final crop = request.crop;
      if (crop.x != 0 ||
          crop.y <= 0 ||
          !_current(generation) ||
          !await _eligible(request)) {
        return;
      }
      final width = int.tryParse(await host.getProperty('width') ?? '');
      final height = int.tryParse(await host.getProperty('height') ?? '');
      if (width != crop.w || height == null || crop.y + crop.h >= height) {
        return;
      }
      if (!_current(generation)) return;
      final file = _file ??= _SubtitleFile(request.url, wait);
      final path = await file.prepare(crop, height, generation);
      if (path == null ||
          !_current(generation) ||
          !await _eligible(request) ||
          !_current(generation)) {
        return;
      }
      if (!await host.command(['sub-add', path, 'auto', 'PGS'])) return;
      final sid = findTrack(await host.getProperty('track-list'), path);
      if (sid == null) return;
      final track = (path: path, sid: sid, original: request.sid);
      if (!_current(generation) ||
          !await _eligible(request) ||
          !_current(generation)) {
        await _remove(track);
        return;
      }
      _track = track;
      _attachedAt = host.position;
      await host.setProperty('sid', sid);
      if (_current(generation) && await host.getProperty('sid') != sid) {
        if (_current(generation)) await clear();
      }
    } catch (_) {
      // Extraction, unsupported PGS and unavailable tmpfs are non-fatal.
      // Do not log URLs carrying server credentials.
      if (_current(generation) && _track != null) await clear();
    }
  }
}

/// Cache one download and the latest crop in a private tmpfs directory
/// for the lifetime of the selection.
class _SubtitleFile {
  _SubtitleFile(this.url, this.wait);
  final Future<void> Function(Duration) wait;
  final String url;
  final _client = HttpClient();
  late final Future<File> source = _download();
  late final Future<String?> original = source.then(
    (file) => _index(file.path),
  );

  static Future<String?> _index(String path) => Isolate.run(() {
    final sup = File(path).readAsBytesSync();
    if (sup.length < 13 || sup[0] != 0x50 || sup[1] != 0x47) return null;
    final indexed = indexedPgsTrack(sup);
    // Let mpv read the original format for unsupported PGS layouts.
    if (indexed == null) return path;
    final output = '${File(path).parent.path}/original.mks';
    File(output).writeAsBytesSync(indexed);
    return output;
  });

  Directory? _directory;
  bool _disposed = false;
  ({LetterboxCropRect crop, int height})? _geometry;
  Future<String?>? _prepared;

  Future<String?> prepare(LetterboxCropRect crop, int height, int id) {
    final key = (crop: crop, height: height);
    if (_geometry == key) return _prepared!;
    _geometry = key;
    return _prepared = _prepare(crop, height, id, _prepared);
  }

  Future<String?> _prepare(
    LetterboxCropRect crop,
    int height,
    int id,
    Future<String?>? old,
  ) async {
    final input = await source;
    final previous = await old;
    if (_disposed) return null;
    if (previous != null) await File(previous).delete();
    final output = '${input.parent.path}/crop-$id.mks';
    final ready = await _convert(input.path, output, crop, height);
    return ready ? output : null;
  }

  static Future<bool> _convert(
    String input,
    String output,
    LetterboxCropRect crop,
    int height,
  ) => Isolate.run(() {
    final track = croppedPgsTrack(
      File(input).readAsBytesSync(),
      sourceHeight: height,
      top: crop.y,
      height: crop.h,
    );
    if (track == null) return false;
    File(output).writeAsBytesSync(track);
    return true;
  });

  void dispose() {
    _disposed = true;
    _client.close(force: true);
    unawaited(_delete());
  }

  Future<void> _delete() async {
    try {
      await _directory?.delete(recursive: true);
    } on FileSystemException {
      // The directory may already have been removed.
    }
  }

  Future<File> _download() async {
    try {
      final uri = Uri.parse(url);
      if (uri.scheme != 'https' && uri.scheme != 'http') {
        throw const FormatException();
      }
      final dir = _directory = await Directory('/dev/shm')
          .createTemp('moonfin-pgs-');
      if (_disposed) throw const FormatException();
      final permissions = await Process.run('chmod', ['700', dir.path]);
      if (permissions.exitCode != 0 || _disposed) throw const FormatException();
      final file = File('${dir.path}/source.sup');
      // Leave room for three typical 60-second gateway timeouts.
      await _fetch(uri, file).timeout(const Duration(minutes: 4));
      return file;
    } catch (_) {
      await _delete();
      rethrow;
    } finally {
      _client.close(force: true);
    }
  }

  Future<HttpClientResponse> _get(Uri uri) async {
    final request = await _client.getUrl(uri);
    request.followRedirects = false;
    return request.close();
  }

  Future<void> _fetch(Uri uri, File source) async {
    const limit = 64 * 1024 * 1024;
    var response = await _get(uri);
    // Extraction may continue on the server after a gateway timeout.
    // Only retry this status, keeping the original track selected.
    for (final seconds in const [2, 4]) {
      if (response.statusCode != HttpStatus.gatewayTimeout) break;
      await response.drain<void>();
      await wait(Duration(seconds: seconds));
      if (_disposed) return;
      response = await _get(uri);
    }
    if (response.statusCode != HttpStatus.ok ||
        response.contentLength > limit) {
      throw const FormatException();
    }
    var received = 0;
    await response
        .map((chunk) {
          received += chunk.length;
          if (received > limit) throw const FormatException();
          return chunk;
        })
        .pipe(source.openWrite());
  }
}
