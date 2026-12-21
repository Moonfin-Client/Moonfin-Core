import 'dart:async';

import 'queue_service.dart';

class PlayerState {
  final _playingController = StreamController<bool>.broadcast();
  final _positionController = StreamController<Duration>.broadcast();
  final _durationController = StreamController<Duration>.broadcast();
  final _bufferController = StreamController<Duration>.broadcast();
  final _bufferingController = StreamController<bool>.broadcast();
  final _playRequestController = StreamController<bool?>.broadcast();
  final _subtitleLoadingController = StreamController<bool>.broadcast();
  final _repeatModeController = StreamController<RepeatMode>.broadcast();
  final _shuffleController = StreamController<bool>.broadcast();

  bool _isPlaying = false;
  bool _isBuffering = false;
  bool _isSubtitleLoading = false;
  bool? _playWhenReady;
  bool? _pendingPlayRequest;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  Duration _buffer = Duration.zero;
  double _playbackSpeed = 1.0;
  RepeatMode _repeatMode = RepeatMode.none;
  bool _isShuffled = false;

  bool get isPlaying => _isPlaying;
  bool get isBuffering => _isBuffering;
  bool get isSubtitleLoading => _isSubtitleLoading;

  /// Whether the player has been told to play. Null on engines that don't
  /// report their own intent.
  ///
  /// [isPlaying] reads false for a viewer pause, a starved stream and a
  /// transient audio focus loss alike. Only a starved stream leaves this
  /// true, so anything that has to spot a stall wants this, not [isPlaying].
  bool? get playWhenReady => _playWhenReady;

  /// The button follows the last tap while a native report is in flight.
  /// Progress and stall detection still read the actual backend state.
  bool? get bufferedPlayRequest =>
      _isBuffering ? _pendingPlayRequest ?? _playWhenReady : null;

  Stream<bool?> get playRequestStream => _playRequestController.stream;

  void requestWhileBuffering(bool play) {
    if (!_isBuffering) return;
    _pendingPlayRequest = play;
    _playRequestController.add(play);
  }

  /// Whether the viewer paused. Falls back to "not playing" on an engine that
  /// reports no intent, which is what every caller used to assume.
  bool get isPaused => !(_playWhenReady ?? _isPlaying);
  Duration get position => _position;
  Duration get duration => _duration;
  Duration get buffer => _buffer;
  double get playbackSpeed => _playbackSpeed;
  RepeatMode get repeatMode => _repeatMode;
  bool get isShuffled => _isShuffled;

  Stream<bool> get playingStream => _playingController.stream;
  Stream<Duration> get positionStream => _positionController.stream;
  Stream<Duration> get durationStream => _durationController.stream;
  Stream<Duration> get bufferStream => _bufferController.stream;
  Stream<bool> get bufferingStream => _bufferingController.stream;
  Stream<bool> get subtitleLoadingStream => _subtitleLoadingController.stream;
  Stream<RepeatMode> get repeatModeStream => _repeatModeController.stream;
  Stream<bool> get shuffleStream => _shuffleController.stream;

  void setPlaying(bool playing) {
    if (_isPlaying == playing) return;
    _isPlaying = playing;
    _playingController.add(playing);
  }

  void setPlayWhenReady(bool? playWhenReady) {
    // Two taps may produce one acknowledgement equal to the prior value.
    final previous = bufferedPlayRequest;
    _playWhenReady = playWhenReady;
    if (_pendingPlayRequest == playWhenReady) _pendingPlayRequest = null;
    if (previous != bufferedPlayRequest) {
      _playRequestController.add(bufferedPlayRequest);
    }
  }

  void setBuffering(bool buffering) {
    if (_isBuffering == buffering) return;
    _isBuffering = buffering;
    if (!buffering) _pendingPlayRequest = null;
    _bufferingController.add(buffering);
    _playRequestController.add(bufferedPlayRequest);
  }

  void setSubtitleLoading(bool loading) {
    if (_isSubtitleLoading == loading) return;
    _isSubtitleLoading = loading;
    _subtitleLoadingController.add(loading);
  }

  void setPosition(Duration position) {
    if (_position == position) return;
    _position = position;
    _positionController.add(position);
  }

  void setDuration(Duration duration) {
    if (_duration == duration) return;
    _duration = duration;
    _durationController.add(duration);
  }

  void setBuffer(Duration buffer) {
    if (_buffer == buffer) return;
    _buffer = buffer;
    _bufferController.add(buffer);
  }

  void setPlaybackSpeed(double speed) {
    _playbackSpeed = speed;
  }

  void setRepeatMode(RepeatMode mode) {
    if (_repeatMode == mode) return;
    _repeatMode = mode;
    _repeatModeController.add(mode);
  }

  void setShuffled(bool shuffled) {
    if (_isShuffled == shuffled) return;
    _isShuffled = shuffled;
    _shuffleController.add(shuffled);
  }

  void reset() {
    _isPlaying = false;
    _isBuffering = false;
    _isSubtitleLoading = false;
    _playWhenReady = null;
    _pendingPlayRequest = null;
    _playRequestController.add(null);
    _position = Duration.zero;
    _duration = Duration.zero;
    _buffer = Duration.zero;
    _playbackSpeed = 1.0;
    _playingController.add(false);
    _bufferingController.add(false);
    _subtitleLoadingController.add(false);
    _positionController.add(Duration.zero);
    _durationController.add(Duration.zero);
    _bufferController.add(Duration.zero);
  }

  void dispose() {
    _playingController.close();
    _positionController.close();
    _durationController.close();
    _bufferController.close();
    _bufferingController.close();
    _playRequestController.close();
    _subtitleLoadingController.close();
    _repeatModeController.close();
    _shuffleController.close();
  }
}
