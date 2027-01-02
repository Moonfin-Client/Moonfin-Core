import 'dart:async';

import 'package:clock/clock.dart';
import 'package:dio/dio.dart';
import 'package:playback_core/playback_core.dart';

import '../data/repositories/offline_repository.dart';

/// Decorates the server play-session service so local-file playback keeps the
/// downloads DB position current (the source of truth for offline resume) and
/// only talks to the server when it's reachable.
///
/// The manager fires these callbacks unawaited, so server failures while
/// offline must be swallowed here. The sync service flushes the locally
/// recorded progress on reconnect.
class LocalAwarePlayerService implements PlayerService {
  final PlayerService _inner;
  final OfflineRepository _offlineRepo;
  final bool Function() _canReachServer;

  /// Told which item stopped, how it played and where, once its stop has been
  /// reported, so whatever reacts to a finished episode reads the server's
  /// played state after it.
  final void Function(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position,
  )?
  _onStopped;

  /// The account on the server that reports go out under.
  final String? Function() _userId;

  LocalAwarePlayerService(
    this._inner,
    this._offlineRepo, {
    required bool Function() canReachServer,
    required String? Function() userId,
    void Function(
      dynamic mediaItem,
      StreamResolutionResult resolution,
      Duration position,
    )?
    onStopped,
  }) : _canReachServer = canReachServer,
       _userId = userId,
       _onStopped = onStopped;

  static const _resendEvery = Duration(seconds: 10);

  /// By then someone may have gone on watching on another device, and the old
  /// position would replace theirs.
  static const _resendFor = Duration(minutes: 10);

  /// The stop report the server didn't get. Without it the server counts on
  /// by itself and keeps a resume point nobody reached.
  ({
    String itemId,
    String? userId,
    Future<void> Function() send,
    DateTime until,
  })?
  _unsentStop;
  Timer? _resend;

  /// A server that's down or starting up can also cut the connection or have
  /// the proxy in front of it answer with a 5xx.
  static bool _neverArrived(Object error) =>
      error is DioException && (error.response?.statusCode ?? 500) >= 500;

  void _keepStop(String itemId, String? userId, Future<void> Function() send) {
    _unsentStop = (
      itemId: itemId,
      userId: userId,
      send: send,
      until: clock.now().add(_resendFor),
    );
    _resendLater();
  }

  void _resendLater() {
    _resend?.cancel();
    _resend = Timer(_resendEvery, _sendKeptStop);
  }

  Future<void> _sendKeptStop() async {
    _resend?.cancel();
    final stop = _unsentStop;
    if (stop == null) return;
    // Once someone else is signed in it would change their resume point.
    if (stop.userId == _userId() && clock.now().isBefore(stop.until)) {
      try {
        await stop.send();
      } catch (error) {
        if (!identical(_unsentStop, stop)) return;
        if (_neverArrived(error)) return _resendLater();
      }
    }
    if (identical(_unsentStop, stop)) _unsentStop = null;
  }

  /// Skips a zero position, which would overwrite the row's resume point.
  Future<void> _recordLocal(dynamic mediaItem, int positionTicks) async {
    if (positionTicks <= 0) return;
    try {
      final itemId = MediaStreamResolver.extractItemId(mediaItem);
      await _offlineRepo.updatePlaybackPosition(itemId, positionTicks);
    } catch (_) {}
  }

  Future<void> _forward(Future<void> Function() report) async {
    if (!_canReachServer()) return;
    try {
      await report();
    } catch (_) {}
  }

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    // The same item says where it is from here on. Another one would make the
    // server forget that the last stop is still missing.
    final unsent = _unsentStop;
    if (unsent != null) {
      if (unsent.itemId == MediaStreamResolver.extractItemId(mediaItem)) {
        _unsentStop = null;
      }
      await _sendKeptStop();
    }
    if (!resolution.isLocalMedia) {
      return _inner.onPlaybackStart(
        mediaItem,
        resolution,
        positionTicks: positionTicks,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      );
    }
    await _forward(
      () => _inner.onPlaybackStart(
        mediaItem,
        resolution,
        positionTicks: positionTicks,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
      ),
    );
  }

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {
    if (!resolution.isLocalMedia) {
      return _inner.onPlaybackProgress(
        mediaItem,
        resolution,
        position,
        isPaused: isPaused,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        volumeLevel: volumeLevel,
        isMuted: isMuted,
      );
    }
    await _recordLocal(mediaItem, position.inMicroseconds * 10);
    await _forward(
      () => _inner.onPlaybackProgress(
        mediaItem,
        resolution,
        position,
        isPaused: isPaused,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        volumeLevel: volumeLevel,
        isMuted: isMuted,
      ),
    );
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    try {
      if (!resolution.isLocalMedia) {
        final userId = _userId();
        Future<void> send({required bool releaseLiveStream}) =>
            _inner.onPlaybackStop(
              mediaItem,
              resolution,
              position,
              releaseLiveStream: releaseLiveStream,
            );
        try {
          return await send(releaseLiveStream: releaseLiveStream);
        } catch (error) {
          if (_neverArrived(error)) {
            _keepStop(
              MediaStreamResolver.extractItemId(mediaItem),
              userId,
              () => send(releaseLiveStream: false),
            );
          }
          rethrow;
        }
      }
      await _recordLocal(mediaItem, position.inMicroseconds * 10);
      await _forward(
        () => _inner.onPlaybackStop(
          mediaItem,
          resolution,
          position,
          releaseLiveStream: releaseLiveStream,
        ),
      );
    } finally {
      _onStopped?.call(mediaItem, resolution, position);
    }
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) =>
      _inner.closeLiveStream(liveStreamId);

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    if (resolution.isLocalMedia) return;
    return _inner.stopTranscoding(resolution);
  }

  @override
  void dispose() {
    _resend?.cancel();
    _inner.dispose();
  }
}
