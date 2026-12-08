/// Spots a live stream whose position has stopped moving while the viewer
/// still wants it to play.
///
/// It reads only the position, never the buffering flag: Media3 can flip
/// between ready and buffering several times a second while nothing plays,
/// and each flip would otherwise restart a buffering-based timer.
class LiveProgressWatch {
  LiveProgressWatch({this.windowMs = 12000});

  /// How long the position may stand still before it counts as frozen.
  final int windowMs;

  int? _lastPositionMs;
  int? _sinceMs;
  bool _reported = false;

  /// Forgets the current window, e.g. for a new source.
  void reset() {
    _lastPositionMs = null;
    _sinceMs = null;
    _reported = false;
  }

  /// Returns true once per freeze, the first time the position has stood
  /// still for longer than [windowMs].
  bool observe({
    required int nowMs,
    required int positionMs,
    required bool? playWhenReady,
    required bool sawFirstFrame,
  }) {
    final moved = positionMs != _lastPositionMs;
    _lastPositionMs = positionMs;
    // A pause, a startup or a position that moved all restart the window.
    if (playWhenReady != true || !sawFirstFrame || moved || _sinceMs == null) {
      _sinceMs = nowMs;
      _reported = false;
      return false;
    }
    if (_reported || nowMs - _sinceMs! <= windowMs) return false;
    _reported = true;
    return true;
  }
}
