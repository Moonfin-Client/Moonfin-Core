import 'dart:async';

import 'package:playback_core/playback_core.dart';

/// The captions a live channel carries inside its video, and the one that is
/// on. The choice lives here because they have no stream index the manager
/// could hold.
class LiveCaptions {
  LiveCaptions(this._manager);

  final PlaybackManager _manager;

  /// The caption that is on, as the backend numbers them.
  int? activeId;
  bool _applied = false;

  /// Whether the viewer chose a caption or turned them off. The next channel
  /// then has to start without a subtitle from the server.
  bool get picked => _picked;
  bool _picked = false;

  List<EmbeddedCaptionTrack> get tracks =>
      _manager.backend?.embeddedCaptionTracks ?? const [];

  /// Turns on caption [id], or leaves them all off.
  Future<void> pick(int? id) async {
    _picked = true;
    activeId = id;
    _applied = false;
    if (id == null) return;
    // The server may be drawing its own subtitle into the video.
    if ((_manager.subtitleStreamIndex ?? -1) >= 0) {
      await _manager.disableSubtitles();
    }
    onTracksChanged();
  }

  /// Makes room for a subtitle from the server.
  void release() {
    _picked = false;
    activeId = null;
    _applied = false;
  }

  /// A new stream drops the selection, so [onTracksChanged] has to put it back.
  void onNewStream() => _applied = false;

  void onTracksChanged() {
    final tracks = this.tracks;
    if (!_picked) {
      activeId = (_manager.subtitleStreamIndex ?? -1) >= 0
          ? null
          : tracks.where((track) => track.isDefault).firstOrNull?.id;
    }
    if (tracks.isEmpty) {
      _applied = false;
    } else if (!_applied && tracks.any((track) => track.id == activeId)) {
      _applied = true;
      unawaited(_apply(activeId!));
    }
  }

  /// The manager turns subtitles off as a stream starts, so this waits for
  /// that to pass.
  Future<void> _apply(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (_applied && activeId == id) {
      await _manager.backend?.setEmbeddedCaptionTrack(id);
    }
  }

  void dispose() => unawaited(pick(null));
}
