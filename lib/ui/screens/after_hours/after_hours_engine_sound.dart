import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart' show debugPrint, kIsWeb;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../../../playback/prismatic_backend.dart';

/// Copies [asset] to a file, since the engine can't read one that Android keeps
/// inside the app's package. Null when that fails. The web serves each asset as
/// a file already.
Future<MediaSource?> arcadeSource(String asset) async {
  if (kIsWeb) return HttpMediaSource('assets/$asset');
  try {
    final data = await rootBundle.load(asset);
    final cache = await getApplicationCacheDirectory();
    final folder = Directory('${cache.path}/arcade');
    await folder.create(recursive: true);
    final file = File('${folder.path}/${asset.split('/').last}');
    await file.writeAsBytes(Uint8List.sublistView(data));
    return LocalMediaSource(file.path);
  } catch (e) {
    debugPrint('[AfterHours] sound unavailable: $e');
    return null;
  }
}

/// A sound on the Prismatic Engine, opened ahead and held at its start, so a
/// trigger only has to let it go.
class ArcadeClip {
  ArcadeClip({this.volume = 1, PrismaticController? engine})
    : _engine = PrismaticBackend.loadEngine(engine) {
    _engine.events.listen(_onEvent);
  }

  final double volume;
  final PrismaticController _engine;
  MediaSource? _source;
  bool _held = false;
  bool _failed = false;
  bool _closed = false;

  /// Set while a trigger still waits for the clip to load, or for the engine to
  /// go back to its start. A clip that ends before that plays once more.
  bool _waiting = false;

  Duration get position => _engine.position;

  /// Answers whether the clip is held at its start.
  Future<bool> load(Future<MediaSource?> source) async {
    _source = await source;
    if (_source == null || _closed) return false;
    _hold();
    // It only says so with its sound output open, which takes the longest.
    while (!_engine.isPaused && !_failed) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    return !_closed;
  }

  void _hold() {
    _failed = false;
    _engine.open(_source!);
    _engine.setVolume(volume);
    _engine.pause();
    _held = true;
    if (_waiting) {
      _waiting = false;
      resume();
    }
  }

  void _onEvent(EngineEvent event) {
    switch (event.kind) {
      case EngineEventKind.seekSettled:
        _waiting = false;
      case EngineEventKind.ended:
        // The engine is done with a file at its end.
        _hold();
      case EngineEventKind.failed:
        // Opened again with the next trigger, or a clip that can't play would
        // be tried over and over.
        _failed = true;
      default:
    }
  }

  /// Plays from the start, also when the clip is still playing.
  void play() {
    if (_held || _failed) {
      resume();
    } else {
      _waiting = true;
      if (_engine.isOpen) _engine.seek(Duration.zero);
    }
  }

  void resume() {
    if (_failed) _hold();
    _held = false;
    _engine.play();
  }

  void pause() => _engine.pause();

  void dispose() {
    _closed = true;
    _engine.dispose();
  }
}

/// The menu music. Opening the file again at its end leaves a gap, so two clips
/// take turns, each let go one round after the other. That keeps the beat
/// however long a clip takes to be heard.
class ArcadeMusic {
  ArcadeMusic({List<ArcadeClip>? rounds})
    : _rounds =
          rounds ?? [ArcadeClip(volume: _volume), ArcadeClip(volume: _volume)];

  /// 70 percent on a cubed volume scale.
  static const _volume = .7 * .7 * .7;

  /// Four bars at 112 beats a minute, as long as the file is.
  static const length = Duration(microseconds: 8571429);

  final List<ArcadeClip> _rounds;
  bool _loaded = false;
  Timer? _turn;

  Future<void> load(Future<MediaSource?> source) async {
    final ready = await Future.wait([
      for (final clip in _rounds) clip.load(source),
    ]);
    _loaded = !ready.contains(false);
  }

  void play() {
    if (_turn != null || !_loaded) return;
    _turn = Timer(length - _rounds.first.position, _next);
    _rounds.first.resume();
  }

  void _next() {
    _turn = null;
    _rounds.add(_rounds.removeAt(0));
    play();
  }

  void pause() {
    if (_turn == null) return;
    _turn?.cancel();
    _turn = null;
    _rounds.first.pause();
  }

  void dispose() {
    _turn?.cancel();
    for (final clip in _rounds) {
      clip.dispose();
    }
  }
}
