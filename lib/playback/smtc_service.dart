import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/services/media_server_client_factory.dart';
import 'desktop_media_session.dart';

/// Shows the running player in the Windows System Media Transport Controls,
/// so media keys and headset buttons reach it while another window has focus
/// and the media flyout names what is playing.
class SmtcService {
  SmtcService(this._manager, this._clientFactory);

  static const _channel = MethodChannel('moonfin/media_controls');

  final PlaybackManager _manager;
  final MediaServerClientFactory _clientFactory;
  late final _baseline = PositionBaseline(_manager);

  // What the flyout last showed, or null while nothing is playing.
  Map<String, Object?>? _metadata;

  void start() {
    _channel.setMethodCallHandler(_onCommand);
    final s = _manager.state;
    s.playingStream.listen((_) => _push());
    s.durationStream.listen((_) => _push());
    _manager.queueService.queueChangedStream.listen((_) => _push());
    s.positionStream.listen((_) {
      if (_baseline.jumped) _push();
    });
  }

  void _push() {
    final item = _manager.queueService.currentItem;
    if (item is! AggregatedItem) {
      if (_metadata != null) {
        _metadata = null;
        unawaited(_channel.invokeMethod<void>('clear'));
      }
      return;
    }
    // A new thumbnail makes the flyout load its art again, so the metadata
    // only goes out when it changed.
    final metadata = <String, Object?>{
      'title': item.name,
      'artist': mediaSessionArtists(item).join(', '),
      'album': item.album ?? '',
      'artUrl': mediaSessionArtUrl(item, _clientFactory) ?? '',
      'audio': item.isAudioLike,
    };
    if (!mapEquals(metadata, _metadata)) {
      _metadata = metadata;
      unawaited(_channel.invokeMethod<void>('setMetadata', metadata));
    }
    _baseline.sync();
    final s = _manager.state;
    unawaited(
      _channel.invokeMethod<void>('setPlayback', {
        'playing': s.isPlaying,
        'positionMs': s.position.inMilliseconds,
        'durationMs': s.duration.inMilliseconds,
        'canGoNext': _manager.queueService.hasNext,
      }),
    );
  }

  Future<void> _onCommand(MethodCall call) async {
    switch (call.method) {
      case 'play':
        await _manager.resume();
      case 'pause':
        await _manager.pause();
      case 'stop':
        await _manager.stop(userInitiated: false);
      case 'next':
        await _manager.next();
      case 'previous':
        await _manager.previous();
      case 'seek':
        final position = Duration(milliseconds: call.arguments as int);
        final duration = _manager.state.duration;
        if (position < Duration.zero) return;
        if (duration > Duration.zero && position > duration) return;
        await _manager.seekTo(position);
    }
  }
}
