/// Spots a live stream whose position has stopped moving while the viewer
/// still wants it to play.
///
/// Only the position decides. Media3 can flip between ready and buffering
/// several times a second while nothing plays, so a flip never restarts the
/// window. Repeated flips shorten it: a weak signal buffers steadily and
/// usually recovers, while a flickering player hasn't been seen to.
class LiveProgressWatch {
  LiveProgressWatch({this.windowMs = 12000, this.flickerWindowMs = 3500});

  /// How long the position may stand still before it counts as frozen.
  final int windowMs;

  /// The same while the player flickers. Checked every 2 seconds, so a freeze
  /// is caught after about 5.
  final int flickerWindowMs;

  int? _lastPositionMs;
  int? _sinceMs;
  bool _buffering = false;
  int _flips = 0;

  /// How long the position had stood still at the last report.
  int stuckMs = 0;

  /// Counts the player's changes between ready and buffering.
  void noteBuffering(bool buffering) {
    if (buffering != _buffering) _flips++;
    _buffering = buffering;
  }

  /// Forgets the current window, e.g. for a new source.
  void reset() {
    _lastPositionMs = null;
    _sinceMs = null;
    _flips = 0;
  }

  /// Returns true each time the position has stood still for longer than
  /// its window. It repeats because a retry the manager is holding can be
  /// dropped by the next flip to ready.
  bool observe({
    required int nowMs,
    required int positionMs,
    required bool? playWhenReady,
    required bool sawFirstFrame,
  }) {
    // Only forward counts: a sliding playlist lowers the position of a player
    // that is standing still.
    final last = _lastPositionMs;
    final moved = last == null || positionMs > last;
    _lastPositionMs = positionMs;
    // A pause, a startup or a position that moved all restart the window.
    if (playWhenReady != true || !sawFirstFrame || moved || _sinceMs == null) {
      _sinceMs = nowMs;
      _flips = 0;
      return false;
    }
    stuckMs = nowMs - _sinceMs!;
    // More than one flip a second, which an ordinary rebuffer or a display
    // mode switch doesn't reach.
    final flickering = _flips * 1000 > stuckMs;
    if (stuckMs <= (flickering ? flickerWindowMs : windowMs)) return false;
    _sinceMs = nowMs;
    _flips = 0;
    return true;
  }
}
