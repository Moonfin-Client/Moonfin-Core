import 'dart:async';

import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/services/media_server_client_factory.dart';
import '../util/audio_artwork_url.dart';
import 'native_apple_player_backend.dart';
import 'prismatic_backend.dart';

/// Keeps the tvOS system Now Playing card (and Siri Remote / Control Center
/// transport) fed for music, and for everything the Prismatic Engine plays.
///
/// Video host screens push their own `setUiMetadata`, but audio-only playback on
/// tvOS presents no native view controller and the full audio screen is popped
/// while browsing, so nothing else feeds the card for music. The engine plays
/// outside the native player, so its video needs this too. This listens to the
/// PlaybackManager and pushes the current item's metadata to the native
/// NowPlayingController (via the backend's setUiMetadata channel, or
/// setEngineNowPlaying when the engine plays it) whenever the item or play
/// state changes.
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

  /// Where the card was last told the engine was, so a seek or a new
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

  bool get _onEngine => _manager.backend is PrismaticBackend;

  /// What the card is filled with from here. The native player's own video
  /// screens feed theirs.
  AggregatedItem? get _currentItem {
    final raw = _manager.queueService.currentItem;
    return raw is AggregatedItem && (raw.isAudioLike || _onEngine) ? raw : null;
  }

  // Presses during video go to the native player's screen when it's up. Nothing
  // else takes them, so the rest are handled here.
  void _handleCommand(Map<String, dynamic> command) {
    final item = _currentItem;
    if (item == null) return;
    if (!item.isAudioLike && _backend.hosts(_manager.backend)) return;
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
    final raw = _currentItem;
    final onEngine = raw != null && _onEngine;
    if (_engineCardShown && !onEngine) {
      _engineCardShown = false;
      unawaited(_backend.clearEngineNowPlaying());
    }
    if (raw == null) return;

    final artist = raw.artists.isNotEmpty
        ? raw.artists.join(', ')
        : (raw.albumArtist ?? raw.album ?? raw.seriesName ?? '');
    final artworkUrl = _artUrl(raw) ?? '';

    if (onEngine) {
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
        audio: raw.isAudioLike,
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
