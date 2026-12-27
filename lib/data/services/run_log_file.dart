import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// Keeps the newest log entries on disk, so the next run can report what this
/// one was doing when it was killed. Errors are left alone, since the app does
/// fine without it.
class RunLogFile {
  RunLogFile(this._file);

  /// How much of the log is worth keeping. The file is cut back to it at twice
  /// as many entries.
  static const _keep = 300;

  final File _file;
  final _newest = Queue<String>();
  final _unwritten = <String>[];
  int _onDisk = 0;
  bool _cleared = false;
  bool _writing = false;

  /// The last lines of the run before this one, which are then gone from disk.
  Future<List<String>> takeLastRun() async {
    try {
      // A write cut short can leave half a character at the end.
      final text = utf8.decode(await _file.readAsBytes(), allowMalformed: true);
      await _file.delete();
      final lines = const LineSplitter().convert(text);
      return lines.sublist(max(0, lines.length - _keep));
    } on FileSystemException {
      return const [];
    }
  }

  void add(String entry) {
    _newest.addLast(entry);
    if (_newest.length > _keep) _newest.removeFirst();
    _unwritten.add(entry);
    if (!_writing) _write();
  }

  void clear() {
    _newest.clear();
    _unwritten.clear();
    _cleared = true;
    if (!_writing) _write();
  }

  /// Entries that come in during a write go out together in the next one.
  Future<void> _write() async {
    _writing = true;
    try {
      while (_cleared || _unwritten.isNotEmpty) {
        final startOver = _cleared || _onDisk + _unwritten.length > 2 * _keep;
        final entries = [...(startOver ? _newest : _unwritten)];
        _cleared = false;
        _unwritten.clear();
        await _file.writeAsString(
          entries.map((entry) => '$entry\n').join(),
          mode: startOver ? FileMode.write : FileMode.append,
        );
        _onDisk = startOver ? entries.length : _onDisk + entries.length;
      }
    } on FileSystemException {
      // The next entry tries again.
    } finally {
      _writing = false;
    }
  }
}
