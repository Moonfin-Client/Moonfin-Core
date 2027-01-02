import 'dart:async';

import 'package:playback_core/playback_core.dart';

/// The captions a live channel or a film carries inside its video, and the one
/// that's on. The choice lives here because they have no stream index the
/// manager could hold.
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

  StreamSubscription<PlayerBackend>? _backendSub;
  StreamSubscription<PlaybackBringupState>? _bringupSub;
  StreamSubscription<void>? _tracksSub;

  List<EmbeddedCaptionTrack> get tracks =>
      _manager.backend?.embeddedCaptionTracks ?? const [];

  /// Whether there's anything to pick, from the server or inside the video.
  bool get hasChoices =>
      tracks.isNotEmpty ||
      (_manager.currentResolution?.mediaStreams ?? const []).any(
        (s) => s['Type'] == 'Subtitle',
      );

  /// Keeps the selection on through new streams and other backends, and calls
  /// [onChanged], in place of an earlier one, each time the tracks change.
  void listen(void Function() onChanged) {
    _stopListening();
    void follow(PlayerBackend? backend) {
      _tracksSub?.cancel();
      _tracksSub = backend?.tracksChangedStream.listen((_) {
        _onTracksChanged();
        onChanged();
      });
    }

    _backendSub = _manager.backendChangedStream.listen(follow);
    follow(_manager.backend);
    _bringupSub = _manager.bringupStateStream.listen((state) {
      if (state.phase == PlaybackBringupPhase.opening) _applied = false;
    });
  }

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
    _onTracksChanged();
  }

  /// Makes room for a subtitle from the server.
  void release() {
    _picked = false;
    activeId = null;
    _applied = false;
  }

  void _onTracksChanged() {
    final tracks = this.tracks;
    if (!_picked) {
      activeId = (_manager.subtitleStreamIndex ?? -1) >= 0
          ? null
          : tracks.where((track) => track.isDefault).firstOrNull?.id;
    }
    if (tracks.isEmpty) {
      _applied = false;
    } else if (!_applied &&
        (_manager.subtitleStreamIndex ?? -1) < 0 &&
        tracks.any((track) => track.id == activeId)) {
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

  void _stopListening() {
    _backendSub?.cancel();
    _bringupSub?.cancel();
    _tracksSub?.cancel();
  }

  void dispose() {
    _stopListening();
    unawaited(pick(null));
  }
}
