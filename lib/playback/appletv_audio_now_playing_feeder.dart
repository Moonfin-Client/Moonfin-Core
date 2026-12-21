import 'dart:async';

import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/services/media_server_client_factory.dart';
import '../util/audio_artwork_url.dart';
import 'native_apple_player_backend.dart';
import 'prismatic_backend.dart';

/// Keeps the tvOS system Now Playing card (and Siri Remote / Control Center
/// transport) fed for MUSIC.
///
/// Video host screens push their own `setUiMetadata`, but audio-only playback on
/// tvOS presents no native view controller and the full audio screen is popped
/// while browsing, so nothing else feeds the card for music. This listens to the
/// PlaybackManager and pushes the current audio track's metadata to the native
/// NowPlayingController (via the backend's setUiMetadata channel, or
/// setEngineNowPlaying when the Prismatic Engine plays it) whenever the track
/// or play state changes.
class AppleTvAudioNowPlayingFeeder {
  AppleTvAudioNowPlayingFeeder({
    required PlaybackManager manager,
    required MediaServerClientFactory clientFactory,
    required NativeApplePlayerBackend backend,
  })  : _manager = manager,
        _clientFactory = clientFactory,
        _backend = backend;

  final PlaybackManager _manager;
  final MediaServerClientFactory _clientFactory;
  final NativeApplePlayerBackend _backend;
  final _subs = <StreamSubscription>[];

  /// Where the card was last told the engine's music was, so a seek or a new
  /// speed can be told apart from playing on.
  bool _engineCardShown = false;
  Duration _cardPosition = Duration.zero;
  double _cardRate = 0;
  final _sinceCard = Stopwatch();

  void start() {
    final s = _manager.state;
    _subs.addAll([
      s.playingStream.listen((_) => _push()),
      s.durationStream.listen((_) => _push()),
      s.positionStream.listen(_followPosition),
      _manager.queueService.queueChangedStream.listen((_) => _push()),
      _backend.uiActionStream.listen(_handleCommand),
    ]);
  }

  void dispose() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
  }

  AggregatedItem? get _currentMusic {
    final raw = _manager.queueService.currentItem;
    return raw is AggregatedItem && raw.isAudioLike ? raw : null;
  }

  // Video presses go to its player screen, but music has no screen of its own
  // to take them, so they're handled here.
  void _handleCommand(Map<String, dynamic> command) {
    if (_currentMusic == null) return;
    switch (command['event']) {
      case 'play':
        unawaited(_manager.resume());
      case 'pause':
        unawaited(_manager.pause());
      case 'seek':
        final positionMs = (command['positionMs'] as num?)?.toInt();
        if (positionMs != null) {
          unawaited(_manager.seekTo(Duration(milliseconds: positionMs)));
        }
      case 'next':
        unawaited(_manager.next());
      case 'previous':
        unawaited(_manager.previous());
    }
  }

  void _push() {
    final raw = _currentMusic;
    final onEngine = raw != null && _manager.backend is PrismaticBackend;
    if (_engineCardShown && !onEngine) {
      _engineCardShown = false;
      unawaited(_backend.clearEngineNowPlaying());
    }
    // Video host screens feed their own Now Playing metadata; only handle audio.
    if (raw == null) return;

    final artist = raw.artists.isNotEmpty
        ? raw.artists.join(', ')
        : (raw.albumArtist ?? raw.album ?? '');
    final artworkUrl = _artUrl(raw) ?? '';

    if (onEngine) {
      // The engine plays outside the native player, so the card's position
      // comes from here.
      final state = _manager.state;
      _engineCardShown = true;
      _cardPosition = state.position;
      _cardRate = state.isPlaying ? state.playbackSpeed : 0;
      _sinceCard
        ..reset()
        ..start();
      unawaited(_backend.setEngineNowPlaying(
        title: raw.name,
        artist: artist,
        artworkUrl: artworkUrl,
        hasNext: _manager.queueService.hasNext,
        isPlaying: state.isPlaying,
        position: state.position,
        duration: state.duration,
        rate: state.playbackSpeed,
      ));
      return;
    }

    unawaited(_backend.setUiMetadata(
      topTitle: raw.name,
      topSubtitle: artist,
      chapters: const [],
      hasPrevious: true,
      hasNext: _manager.queueService.hasNext,
      skipForwardMs: 0,
      skipBackMs: 0,
      audioTracks: const [],
      subtitleTracks: const [],
      artworkUrl: artworkUrl,
    ));
  }

  /// The card moves on by itself while playing, so it's only told again when
  /// the engine lands somewhere else.
  void _followPosition(Duration position) {
    if (!_engineCardShown) return;
    final expected = _cardPosition + _sinceCard.elapsed * _cardRate;
    if ((position - expected).abs() > const Duration(seconds: 2)) _push();
  }

  String? _artUrl(AggregatedItem item) => audioArtUrl(
        item,
        clientFactory: _clientFactory,
        maxHeight: 600,
      );
}
