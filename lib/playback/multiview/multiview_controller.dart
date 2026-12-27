import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../util/platform_detection.dart';
import 'multiview_player.dart';

/// Whether multiview can run here. Apple platforms play through one shared
/// engine and web would need players of its own. Plex and Silo are left out:
/// Silo has no Live TV, and whether Plex frees each tuner of several sessions
/// from one client isn't known.
bool supportsLiveTvMultiview(ServerType serverType) =>
    (PlatformDetection.isAndroid ||
        PlatformDetection.isWindows ||
        PlatformDetection.isLinux) &&
    (serverType == ServerType.jellyfin || serverType == ServerType.emby);

enum MultiviewTileStatus { loading, playing, failed }

/// How multiview opens channels: the server's own resolver and session
/// service, held for as long as the screen is up.
class MultiviewStreams {
  const MultiviewStreams({
    required this.resolver,
    required this.service,
    required this.serverId,
    required this.deviceProfile,
    required this.directPlayEnabled,
    this.autoBitrate,
  });

  final MediaStreamResolver resolver;
  final PlayerService service;
  final String serverId;
  final Map<String, dynamic> Function({required bool forceTranscode})
  deviceProfile;
  final bool Function() directPlayEnabled;

  /// The measured ceiling to send when the viewer set none.
  final Future<int?> Function()? autoBitrate;

  Future<StreamResolutionResult> resolve(
    AggregatedItem item, {
    required bool forceTranscode,
  }) async {
    final directPlay = !forceTranscode && directPlayEnabled();
    final profile = deviceProfile(forceTranscode: forceTranscode);
    var bitrate = profile['MaxStreamingBitrate'] as int?;
    if (bitrate == null) {
      final measured = await autoBitrate?.call();
      if (measured != null && measured > 0) {
        // A measurement never stops a channel from playing directly, as in
        // the normal player.
        final source = directPlay ? _sourceBitrate(item) : 0;
        bitrate = max(measured, source);
        profile['MaxStreamingBitrate'] = bitrate;
      }
    }
    return resolver.resolve(
      item,
      deviceProfile: profile,
      maxStreamingBitrate: bitrate,
      // Tiles show no subtitles, so the server shouldn't burn any in.
      subtitleStreamIndex: -1,
      enableDirectPlay: directPlay,
      enableDirectStream: !forceTranscode,
    );
  }
}

int _sourceBitrate(AggregatedItem item) => item.mediaSources
    .map((source) => source['Bitrate'])
    .whereType<num>()
    .fold(0, (highest, bitrate) => max(highest, bitrate.toInt()));

/// One stream opened on the server, from the resolve that opened it to the
/// single release that gives it back.
class _ServerSession {
  _ServerSession(this._service, this._item, this.resolution);

  static const _reportTimeout = Duration(seconds: 5);

  final PlayerService _service;
  final AggregatedItem _item;
  final StreamResolutionResult resolution;

  Future<void>? _start;
  Future<void>? _progress;
  Future<void>? _release;

  bool get started => _start != null;

  void start() => _start ??= _reportStart();

  Future<void> _reportStart() async {
    try {
      await _service.onPlaybackStart(
        _item,
        resolution,
        positionTicks: 0,
        subtitleStreamIndex: -1,
      );
    } catch (_) {}
    // The player reads the channel's own URL, so the server's copy would only
    // keep a second tuner or connection busy.
    if (_isDirect) await _closeLiveStream();
  }

  bool get _isDirect => resolution.playMethod == StreamPlayMethod.directPlay;

  void reportProgress(Duration position) {
    if (!started || _progress != null || _release != null) return;
    _progress = _service
        .onPlaybackProgress(
          _item,
          resolution,
          position,
          subtitleStreamIndex: -1,
        )
        .catchError((_) {})
        .whenComplete(() => _progress = null);
  }

  /// Safe to call again: only the first call reaches the server.
  Future<void> release(Duration position) => _release ??= _doRelease(position);

  Future<void> _doRelease(Duration position) async {
    if (!started) {
      // The server was never told this played, so no stop report would
      // release it.
      await _quietly(_service.stopTranscoding(resolution));
      await _closeLiveStream();
      return;
    }
    // A report that lands after the stop would list the stream as playing
    // again with nothing left to stop it.
    await _quietly(_start!);
    if (_progress case final progress?) await _quietly(progress);
    await _quietly(
      _service.onPlaybackStop(
        _item,
        resolution,
        position.isNegative ? Duration.zero : position,
        releaseLiveStream: !_isDirect,
      ),
    );
    if (!_isDirect) await _quietly(_service.stopTranscoding(resolution));
  }

  Future<void> _closeLiveStream() async {
    final id = resolution.liveStreamId;
    if (id != null && id.isNotEmpty) {
      await _quietly(_service.closeLiveStream(id));
    }
  }

  static Future<void> _quietly(Future<void> work) async {
    try {
      await work.timeout(_reportTimeout);
    } catch (_) {}
  }
}

/// One channel on screen, with a player and a server session of its own.
class MultiviewTile extends ChangeNotifier {
  MultiviewTile._(this._owner, this._channel)
    : player = _owner._createPlayer() {
    _events = player.events.listen(_onPlayerEvent);
  }

  static const _firstFrameTimeout = Duration(seconds: 30);
  static const _playerStopTimeout = Duration(seconds: 3);
  static const _tickInterval = Duration(seconds: 5);

  /// Ticks without the picture moving before the stream counts as dead.
  static const _stalledTicks = 3;

  /// Ticks a stream has to play before its next failure is a new one.
  static const _provenTicks = 4;
  static const _maxRecoveries = 2;

  /// A tuner can stay busy for a moment after the server closed its stream.
  static const _resolveRetryDelay = Duration(seconds: 2);
  static const _resolveRetryWindow = Duration(seconds: 10);

  final LiveTvMultiviewController _owner;
  final MultiviewPlayer player;
  late final StreamSubscription<MultiviewPlayerEvent> _events;

  GuideChannel _channel;
  GuideChannel get channel => _channel;

  MultiviewTileStatus _status = MultiviewTileStatus.loading;
  MultiviewTileStatus get status => _status;

  /// Goes up with every tune and close, so work begun for an older one can
  /// tell that it was overtaken.
  int _generation = 0;

  /// Opening and releasing run one after the other. The old stream is always
  /// given back before the next is asked for, since with every tuner busy the
  /// server has none to spare for both.
  Future<void> _queue = Future<void>.value();

  _ServerSession? _session;
  bool _closed = false;
  bool _forcedTranscode = false;
  int _recoveries = 0;
  Timer? _firstFrameTimer;
  Timer? _ticker;
  bool _progressed = false;
  int _ticksSinceProgress = 0;
  int _ticksPlayed = 0;

  Future<void> _tuneTo(GuideChannel channel) {
    _channel = channel;
    _recoveries = 0;
    return _restart(forceTranscode: false);
  }

  Future<void> _restart({required bool forceTranscode}) {
    if (_closed) return Future<void>.value();
    final generation = ++_generation;
    _forcedTranscode = forceTranscode;
    _stopWatching();
    _setStatus(MultiviewTileStatus.loading);
    return _enqueue(() => _tune(generation));
  }

  Future<void> _tune(int generation) async {
    await _endSession();
    bool overtaken() => generation != _generation;
    if (overtaken()) return;
    await _owner._audioClaim;
    // Checked before waiting on other tiles: this tile's own release would be
    // queued behind that wait, and two tiles could wait on each other.
    if (overtaken()) return;
    await _owner._othersReleased(this);
    if (overtaken()) return;

    final item = AggregatedItem(
      id: _channel.id,
      serverId: _owner._streams.serverId,
      rawData: _channel.rawData,
    );
    try {
      final resolution = await _resolve(item, overtaken);
      if (resolution == null) return;
      // Held from here on even when overtaken, so that it gets released.
      _session = _ServerSession(_owner._streams.service, item, resolution);
      if (!overtaken()) await player.open(resolution);
    } catch (error) {
      if (!overtaken()) _onFailure(error.runtimeType.toString());
      return;
    }
    if (overtaken()) {
      await _endSession();
      return;
    }
    // The first frame can arrive before open returns.
    if (_session!.started) return;
    _firstFrameTimer = Timer(
      _firstFrameTimeout,
      () => _onFailure('no picture in time'),
    );
  }

  Future<StreamResolutionResult?> _resolve(
    AggregatedItem item,
    bool Function() overtaken,
  ) async {
    final watch = Stopwatch()..start();
    Future<StreamResolutionResult> resolve() =>
        _owner._streams.resolve(item, forceTranscode: _forcedTranscode);
    try {
      return await resolve();
    } catch (_) {
      if (overtaken()) return null;
      if (watch.elapsed > _resolveRetryWindow) rethrow;
    }
    await Future<void>.delayed(_resolveRetryDelay);
    return overtaken() ? null : await resolve();
  }

  void _onPlayerEvent(MultiviewPlayerEvent event) {
    final session = _session;
    if (_closed || session == null || _status == MultiviewTileStatus.failed) {
      return;
    }
    if (event == MultiviewPlayerEvent.failed) {
      _onFailure('stream ended');
      return;
    }
    _progressed = true;
    if (session.started) return;
    _firstFrameTimer?.cancel();
    session.start();
    _ticksSinceProgress = 0;
    _ticksPlayed = 0;
    _ticker = Timer.periodic(_tickInterval, (_) => _onTick());
    _setStatus(MultiviewTileStatus.playing);
  }

  void _onTick() {
    if (_progressed) {
      _progressed = false;
      _ticksSinceProgress = 0;
      if (++_ticksPlayed >= _provenTicks) _recoveries = 0;
    } else if (++_ticksSinceProgress >= _stalledTicks) {
      _onFailure('stalled');
      return;
    }
    _session?.reportProgress(player.position);
  }

  void _onFailure(String reason) {
    if (_closed) return;
    final session = _session;
    final method = session?.resolution.playMethod;
    _owner._log?.call(
      'Multiview: channel ${_channel.id} failed'
      '${method == null ? '' : ' (${method.name})'}: $reason',
    );
    if (session != null) {
      if (!session.started && method != StreamPlayMethod.transcode) {
        unawaited(_restart(forceTranscode: true));
        return;
      }
      if (session.started && _recoveries < _maxRecoveries) {
        _recoveries++;
        unawaited(_restart(forceTranscode: _forcedTranscode));
        return;
      }
    }
    _generation++;
    _stopWatching();
    _setStatus(MultiviewTileStatus.failed);
    // A tile showing an error must not hold on to a tuner.
    unawaited(_owner._trackRelease(this, _enqueue(_endSession)));
  }

  /// Gives the stream back and keeps the tile, for an app in the background.
  Future<void> _suspend() {
    _generation++;
    _stopWatching();
    _setStatus(MultiviewTileStatus.loading);
    return _owner._trackRelease(this, _enqueue(_endSession));
  }

  Future<void> _close() {
    _closed = true;
    _generation++;
    _stopWatching();
    unawaited(_events.cancel());
    unawaited(_owner._trackRelease(this, _enqueue(_endSession)));
    return _enqueue(player.dispose);
  }

  Future<void> _endSession() async {
    final session = _session;
    if (session == null) return;
    _session = null;
    final position = player.position;
    try {
      await player.stop().timeout(_playerStopTimeout);
    } catch (_) {}
    await session.release(position);
  }

  void _stopWatching() {
    _firstFrameTimer?.cancel();
    _ticker?.cancel();
    _progressed = false;
  }

  Future<void> _enqueue(Future<void> Function() work) =>
      _queue = _queue.then((_) => work()).catchError((_) {});

  void _setStatus(MultiviewTileStatus status) {
    _status = status;
    if (!_closed) notifyListeners();
  }
}

/// Up to four channels at once, with sound from the selected one only.
///
/// [PlaybackManager] plays a single stream, so the tiles run beside it rather
/// than through it.
class LiveTvMultiviewController extends ChangeNotifier implements AudioOwnable {
  LiveTvMultiviewController({
    required this._streams,
    required this._createPlayer,
    required this._arbiter,
    this._volume = 100,
    this._log,
  }) {
    active = this;
    _arbiter.register(this);
    _audioClaim = _arbiter.acquire(AudioProducer.multiview);
  }

  static const maxTiles = 4;

  /// The multiview on screen, for an app exit to close.
  static LiveTvMultiviewController? active;

  final MultiviewStreams _streams;
  final MultiviewPlayer Function() _createPlayer;
  final PlaybackArbiter _arbiter;
  final double _volume;
  final void Function(String message)? _log;
  late final Future<void> _audioClaim;

  /// Called once something else took the sound and every tile was closed.
  VoidCallback? onTakenOver;

  final _tiles = <MultiviewTile>[];
  List<MultiviewTile> get tiles => List.unmodifiable(_tiles);
  bool get isClosed => _closing != null;
  bool get isFull => _tiles.length >= maxTiles;

  MultiviewTile? _selected;
  MultiviewTile? get selected => _selected;

  final _releases = <Future<void>, MultiviewTile>{};
  Future<void> _audioQueue = Future<void>.value();
  MultiviewPlayer? _audible;
  bool _suspended = false;
  Future<void>? _closing;
  bool _disposed = false;

  bool shows(String channelId) =>
      _tiles.any((tile) => tile.channel.id == channelId);

  void add(GuideChannel channel) {
    if (_closing != null || isFull || shows(channel.id)) return;
    final tile = MultiviewTile._(this, channel);
    _tiles.add(tile);
    _selected ??= tile;
    unawaited(_syncAudio());
    notifyListeners();
    unawaited(tile._tuneTo(channel));
  }

  void select(MultiviewTile tile) {
    if (identical(tile, _selected) || !_tiles.contains(tile)) return;
    _selected = tile;
    unawaited(_syncAudio());
    notifyListeners();
  }

  void change(MultiviewTile tile, GuideChannel channel) {
    if (!_tiles.contains(tile) || shows(channel.id)) return;
    unawaited(tile._tuneTo(channel));
    notifyListeners();
  }

  void retry(MultiviewTile tile) {
    if (_tiles.contains(tile)) unawaited(tile._tuneTo(tile.channel));
  }

  void remove(MultiviewTile tile) {
    final index = _tiles.indexOf(tile);
    if (index < 0) return;
    _tiles.removeAt(index);
    if (identical(tile, _selected)) {
      _selected = _tiles.isEmpty
          ? null
          : _tiles[index.clamp(0, _tiles.length - 1)];
    }
    unawaited(_syncAudio());
    unawaited(tile._close());
    notifyListeners();
  }

  /// Gives every stream back while the app is in the background.
  Future<void> suspend() async {
    if (_suspended || _closing != null) return;
    _suspended = true;
    unawaited(_syncAudio());
    await Future.wait([for (final tile in _tiles) tile._suspend()]);
  }

  void resume() {
    if (!_suspended || _closing != null) return;
    _suspended = false;
    unawaited(_syncAudio());
    for (final tile in _tiles) {
      unawaited(tile._tuneTo(tile.channel));
    }
  }

  /// Completes once the server has every stream back.
  Future<void> closeAll() => _closing ??= _closeAll();

  Future<void> _closeAll() async {
    _arbiter.unregister(this);
    // Runs once [_closing] is set, which is what listeners read.
    scheduleMicrotask(() {
      if (!_disposed) notifyListeners();
    });
    unawaited(_syncAudio());
    // Tiles removed a moment ago can still be on their way out.
    await Future.wait([
      for (final tile in _tiles) tile._close(),
      ..._releases.keys,
    ]);
    if (identical(active, this)) active = null;
  }

  /// At most one player is ever audible: the old one goes quiet before the
  /// new one is raised.
  Future<void> _syncAudio() => _audioQueue = _audioQueue.then((_) async {
    final target = _suspended || _closing != null ? null : _selected?.player;
    final audible = _audible;
    if (identical(target, audible)) return;
    _audible = null;
    try {
      await audible?.setVolume(0);
    } catch (_) {}
    if (target == null) return;
    _audible = target;
    try {
      await target.setVolume(_volume);
    } catch (_) {}
  });

  /// Waits until other tiles' streams on their way out are closed, so a new
  /// one can have the tuner.
  Future<void> _othersReleased(MultiviewTile tile) => Future.wait([
    for (final MapEntry(key: release, value: owner) in _releases.entries)
      if (!identical(owner, tile)) release,
  ]);

  Future<void> _trackRelease(MultiviewTile tile, Future<void> release) {
    _releases[release] = tile;
    return release.whenComplete(() => _releases.remove(release));
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.multiview;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    // The screen follows the app lifecycle itself.
    if (reason == RevokeReason.background) return;
    await closeAll();
    onTakenOver?.call();
  }

  @override
  void dispose() {
    _disposed = true;
    onTakenOver = null;
    unawaited(closeAll());
    super.dispose();
  }
}
