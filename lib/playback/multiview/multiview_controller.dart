import 'dart:async';
import 'dart:math';

import 'package:clock/clock.dart';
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

  /// The measured ceiling to share between the tiles when the viewer set none.
  final Future<int?> Function()? autoBitrate;

  /// Works out how to ask for [item]. The server isn't asked for a stream until
  /// the returned function is called.
  Future<Future<StreamResolutionResult> Function()> prepare(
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
        // A full multiview has to fit through the connection, and a stream
        // keeps its bitrate when more tiles join it. A channel of unknown
        // bitrate would lose direct play to that, so it gets the whole one.
        final share = directPlay && source == 0
            ? measured
            : measured ~/ LiveTvMultiviewController.maxTiles;
        bitrate = max(share, source);
        profile['MaxStreamingBitrate'] = bitrate;
      }
    }
    return () => resolver.resolve(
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

/// Counts the streams multiview holds on the server, and keeps new ones back
/// for a moment after one was released with every tuner in use.
class MultiviewTuners {
  /// A tuner can need 3 seconds to free up, and the server may let go of it a
  /// few seconds after it confirms the release. Asking for a channel sooner,
  /// with all the others busy, can end another tile's stream.
  static const settleTime = Duration(seconds: 6);

  /// How long a tile waits for the server to confirm a release. Past that the
  /// stream still counts as held until the server answers.
  static const _releaseTimeout = Duration(seconds: 15);

  /// One for the whole app, since a multiview opened right after another was
  /// closed needs the same tuners.
  static final shared = MultiviewTuners();

  int _held = 0;
  Stopwatch? _sinceRelease;
  final _crowdedReleases = <Future<void>>{};

  /// Releases asked for, including those still behind a tune in flight.
  final _tracked = <Future<void>, MultiviewTile>{};

  Duration get _remaining => switch (_sinceRelease) {
    final since? => settleTime - since.elapsed,
    null => Duration.zero,
  };

  bool get _isSettling =>
      _crowdedReleases.isNotEmpty || _remaining > Duration.zero;

  bool get _isCrowded =>
      _held >= LiveTvMultiviewController.maxTiles || _isSettling;

  /// A stream counts from the request on, as the server may take the tuner
  /// well before it answers.
  Future<StreamResolutionResult> _hold(
    Future<StreamResolutionResult> Function() open,
  ) async {
    _held++;
    try {
      return await open();
    } catch (_) {
      _held--;
      rethrow;
    }
  }

  /// A [spare] is a second stream of a tile that goes on playing, so the tile
  /// keeps counting as one.
  Future<void> _release(
    Future<void> Function() giveBack, {
    bool spare = false,
  }) async {
    final crowded = _isCrowded;
    final done = Completer<void>();
    if (crowded) _crowdedReleases.add(done.future);
    void settle() {
      // Others may have taken the last tuners in the meantime.
      if (crowded || _isCrowded) _sinceRelease = clock.stopwatch()..start();
    }

    await giveBack()
        .whenComplete(() {
          settle();
          if (!spare) _held--;
        })
        .timeout(_releaseTimeout, onTimeout: settle);
    _crowdedReleases.remove(done.future);
    done.complete();
  }

  /// Has the tiles wait for a [release] of a stream that isn't multiview's.
  /// As with their own, it counts as held until the server answers.
  Future<void> waitFor(Future<void> release) async {
    final done = Completer<void>();
    _crowdedReleases.add(done.future);
    _held++;
    try {
      await release.whenComplete(() => _held--).timeout(_releaseTimeout);
    } catch (_) {}
    _sinceRelease = clock.stopwatch()..start();
    _crowdedReleases.remove(done.future);
    done.complete();
  }

  /// Waits for the releases under way, or else for the time left after the
  /// last one. Check [_isSettling] again afterwards.
  Future<void> _settled({required Future<void> orUntil}) async {
    if (_crowdedReleases.isNotEmpty) {
      await Future.any([Future.wait(_crowdedReleases), orUntil]);
      return;
    }
    await _pause(_remaining, orUntil: orUntil);
  }
}

Future<void> _pause(Duration duration, {required Future<void> orUntil}) async {
  final over = Completer<void>();
  final timer = Timer(duration, over.complete);
  await Future.any([over.future, orUntil]);
  timer.cancel();
}

/// One stream opened on the server, from the resolve that opened it to the
/// single release that gives it back.
class _ServerSession {
  _ServerSession(
    this._tuners,
    this._service,
    this._item,
    this.resolution, {
    required this._log,
  });

  static const _reportTimeout = Duration(seconds: 5);

  /// How long a stop waits for an earlier report. An app on its way out has
  /// little more than this to send every stop.
  static const _pendingReportWait = Duration(seconds: 1);

  final MultiviewTuners _tuners;
  final PlayerService _service;
  final AggregatedItem _item;
  final StreamResolutionResult resolution;
  final void Function(String message)? _log;

  Future<void>? _start;
  Future<void>? _progress;
  Future<void>? _release;
  final _releasing = Completer<void>();
  Duration? _stoppedAt;

  bool get started => _start != null;

  void start() => _start ??= _reportStart();

  Future<void> _reportStart() async {
    final report = _reported(
      _service.onPlaybackStart(
        _item,
        resolution,
        positionTicks: 0,
        subtitleStreamIndex: -1,
      ),
    );
    await _settled(_quietly(report));
    // The player reads the channel's own URL, so the server's copy would only
    // keep a second tuner or connection busy.
    if (_isDirect) await _tuners._release(_closeLiveStream, spare: true);
  }

  /// Waits for a [report], but not for long once the stream is on its way out.
  Future<void> _settled(Future<void> report) async {
    await Future.any([report, _releasing.future]);
    await _pause(_pendingReportWait, orUntil: report);
  }

  /// A report that lands after the stop would list the stream as playing
  /// again, so it's followed by another stop.
  Future<void> _reported(Future<void> report) =>
      report.catchError((_) {}).whenComplete(() {
        if (_stoppedAt case final position?) {
          unawaited(_reportStop(position, releaseLiveStream: false));
        }
      });

  /// Whether the player reads the channel's own URL. The server can also call
  /// it direct play when it passes the channel on itself, and that needs its
  /// live stream for as long as the tile plays.
  bool get _isDirect =>
      resolution.playMethod == StreamPlayMethod.directPlay &&
      !_isOnServer(Uri.tryParse(resolution.streamUrl));

  bool _isOnServer(Uri? url) {
    final server = Uri.tryParse(_item.serverId);
    if (url == null || server == null) return false;
    // Something else can run on the same address, beside the server's path.
    final path = server.path.endsWith('/') ? server.path : '${server.path}/';
    return url.scheme == server.scheme &&
        url.host == server.host &&
        url.port == server.port &&
        url.path.startsWith(path);
  }

  /// Completes once the server has the report, or the one still under way.
  Future<void> reportProgress(Duration position) async {
    if (!started || _release != null) return;
    await (_progress ??= _reported(
      _service.onPlaybackProgress(
        _item,
        resolution,
        position,
        subtitleStreamIndex: -1,
      ),
    ).whenComplete(() => _progress = null));
  }

  /// Safe to call again: only the first call reaches the server. The player
  /// has to be stopped, as one playing directly holds a tuner of its own.
  Future<void> release(Duration position) =>
      _release ??= _tuners._release(() => _doRelease(position));

  Future<void> _doRelease(Duration position) async {
    if (!started) {
      // The server was never told this played, so no stop report would
      // release it. A slow encoder must not keep an app on its way out from
      // giving the stream back.
      await _pause(
        _pendingReportWait,
        orUntil: _quietly(_service.stopTranscoding(resolution)),
      );
      await _closeLiveStream();
      return;
    }
    _releasing.complete();
    final start = _start!;
    await Future.wait([
      _settled(start),
      if (_progress case final progress?) _settled(progress),
    ]);
    final stoppedAt = position.isNegative ? Duration.zero : position;
    _stoppedAt = stoppedAt;
    await _reportStop(stoppedAt, releaseLiveStream: !_isDirect);
    if (!_isDirect) await _quietly(_service.stopTranscoding(resolution));
    // The server's copy of a direct stream may still be closing.
    await start;
  }

  /// Not repeated when it fails. The server may have acted on it all the same,
  /// and releasing a stream twice can cut off another viewer of the channel.
  Future<void> _reportStop(
    Duration position, {
    required bool releaseLiveStream,
  }) async {
    try {
      await _service.onPlaybackStop(
        _item,
        resolution,
        position,
        releaseLiveStream: releaseLiveStream,
      );
    } catch (error) {
      _log?.call(
        'Multiview: stopping channel ${_item.id} failed: ${error.runtimeType}',
      );
    }
  }

  Future<void> _closeLiveStream() async {
    final id = resolution.liveStreamId;
    if (id == null || id.isEmpty) return;
    try {
      await _service.closeLiveStream(id);
    } catch (_) {}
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

  /// A closed tile opens nothing after it, and an app on its way out has to
  /// send every stop within two seconds.
  static const _closedPlayerStopTimeout = Duration(milliseconds: 500);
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

  /// Completes when the current generation is overtaken.
  Completer<void> _overtaken = Completer<void>();

  /// Opening and releasing run one after the other. The old stream is always
  /// given back before the next is asked for, since with every tuner busy the
  /// server has none to spare for both.
  Future<void> _queue = Future<void>.value();

  _ServerSession? _session;

  /// Set while the server is asked for a stream. A release then has to wait
  /// for the answer, which can take minutes.
  bool _resolving = false;

  /// The generation the player was last opened for.
  int? _openedFor;
  final _closing = Completer<void>();
  bool get _closed => _closing.isCompleted;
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
    final generation = _overtake();
    _forcedTranscode = forceTranscode;
    _stopWatching();
    _setStatus(MultiviewTileStatus.loading);
    unawaited(_owner._trackRelease(this, _enqueue(_endSession)));
    // Coming back from the background tunes every tile.
    if (_owner._suspended) return _queue;
    return _enqueue(() => _tune(generation));
  }

  int _overtake() {
    _overtaken.complete();
    _overtaken = Completer<void>();
    return ++_generation;
  }

  Future<void> _tune(int generation) async {
    bool overtaken() => generation != _generation;
    if (overtaken()) return;
    await _owner._audioClaim;
    // Checked before waiting on other tiles: this tile's own release would be
    // queued behind that wait, and two tiles could wait on each other.
    if (overtaken()) return;
    await Future.any([_owner._othersReleased(this), _overtaken.future]);
    if (overtaken()) return;

    final item = AggregatedItem(
      id: _channel.id,
      serverId: _owner._streams.serverId,
      rawData: _channel.rawData,
    );
    try {
      _resolving = true;
      final resolution = await _resolve(
        item,
        overtaken,
      ).whenComplete(() => _resolving = false);
      if (resolution == null) return;
      // Held from here on even when overtaken, so that it gets released.
      _session = _ServerSession(
        _owner._tuners,
        _owner._streams.service,
        item,
        resolution,
        log: _owner._log,
      );
      if (!overtaken()) {
        _openedFor = generation;
        _firstFrameTimer = Timer(
          _firstFrameTimeout,
          () => _onFailure('no picture in time'),
        );
        // An open that hangs must not keep the tile from moving on.
        await Future.any([player.open(resolution), _overtaken.future]);
      }
    } catch (error) {
      if (!overtaken()) _onFailure(error.runtimeType.toString());
      return;
    }
    if (overtaken()) await _endSession();
  }

  Future<StreamResolutionResult?> _resolve(
    AggregatedItem item,
    bool Function() overtaken,
  ) async {
    final watch = clock.stopwatch()..start();
    final tuners = _owner._tuners;
    Future<StreamResolutionResult?> resolve() async {
      final open = await _owner._streams.prepare(
        item,
        forceTranscode: _forcedTranscode,
      );
      // Last thing before asking, so that no release can slip in between.
      while (!overtaken()) {
        if (tuners._isSettling) {
          await tuners._settled(orUntil: _overtaken.future);
        } else if (tuners._isCrowded &&
            _owner._releasesBefore(this).isNotEmpty) {
          // Another tile took the last tuner since this one began.
          await Future.any([_owner._othersReleased(this), _overtaken.future]);
        } else {
          break;
        }
        // The retry window is for the server's answer, not for this wait.
        watch.reset();
      }
      return overtaken() ? null : await tuners._hold(open);
    }

    while (true) {
      try {
        return await resolve();
      } catch (_) {
        if (overtaken()) return null;
        if (watch.elapsed + _resolveRetryDelay > _resolveRetryWindow) rethrow;
      }
      await _pause(_resolveRetryDelay, orUntil: _overtaken.future);
      if (overtaken()) return null;
    }
  }

  void _onPlayerEvent(MultiviewPlayerEvent event) {
    final session = _session;
    // Once overtaken, the stream only waits to be closed.
    if (session == null || _openedFor != _generation) return;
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
    unawaited(_owner._reportProgress(this));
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
      // The server can answer with a direct route even when asked for a
      // transcode, so that is tried only once.
      if (!session.started &&
          !_forcedTranscode &&
          method != StreamPlayMethod.transcode) {
        unawaited(_restart(forceTranscode: true));
        return;
      }
      if (session.started && _recoveries < _maxRecoveries) {
        _recoveries++;
        unawaited(_restart(forceTranscode: _forcedTranscode));
        return;
      }
    }
    _overtake();
    _stopWatching();
    _setStatus(MultiviewTileStatus.failed);
    // A tile showing an error must not hold on to a tuner.
    unawaited(_owner._trackRelease(this, _enqueue(_endSession)));
  }

  /// Gives the stream back and keeps the tile, for an app in the background.
  Future<void> _suspend() {
    _overtake();
    _stopWatching();
    _setStatus(MultiviewTileStatus.loading);
    return _owner._trackRelease(this, _enqueue(_endSession));
  }

  Future<void> _close() {
    if (!_closed) _closing.complete();
    _overtake();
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
    final stopped = Future.sync(player.stop).catchError((_) {});
    await _pause(
      _playerStopTimeout - _closedPlayerStopTimeout,
      orUntil: Future.any([stopped, _closing.future]),
    );
    await _pause(_closedPlayerStopTimeout, orUntil: stopped);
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
    MultiviewTuners? tuners,
  }) : _tuners = tuners ?? MultiviewTuners.shared {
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
  final MultiviewTuners _tuners;
  final void Function(String message)? _log;
  late final Future<void> _audioClaim;

  /// How long whatever takes the sound waits for the tiles to close. One that
  /// is still being tuned can take minutes on a server that doesn't answer.
  static const _takeoverTimeout = Duration(seconds: 5);

  /// Called once something else took the sound and the tiles were closed.
  VoidCallback? onTakenOver;

  final _tiles = <MultiviewTile>[];
  List<MultiviewTile> get tiles => List.unmodifiable(_tiles);
  bool get isClosed => _closing != null;
  bool get isFull => _tiles.length >= maxTiles;

  MultiviewTile? _selected;
  MultiviewTile? get selected => _selected;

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

  /// The tiles share one client session, for which the server shows whatever
  /// was reported last. So the tile with the sound reports again after others.
  Future<void> _reportProgress(MultiviewTile tile) async {
    await tile._session?.reportProgress(tile.player.position);
    final selected = _selected;
    if (selected == null || identical(selected, tile)) return;
    // One already under way may have reached the server first.
    await selected._session?._progress;
    if (!identical(selected, _selected)) return;
    await selected._session?.reportProgress(selected.player.position);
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

  /// Like [closeAll], but also gives the tuners time to free up, for another
  /// player that opens a channel next.
  Future<void> closeAndSettle() async {
    await closeAll();
    final never = Completer<void>().future;
    while (_tuners._isSettling) {
      await _tuners._settled(orUntil: never);
    }
  }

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
      for (final MapEntry(key: release, value: tile)
          in _tuners._tracked.entries)
        if (identical(tile._owner, this)) release,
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
  /// one can have the tuner. Those still behind a tune in flight, or of a
  /// multiview closed just before, only matter when no tuner is free.
  Future<void> _othersReleased(MultiviewTile tile) =>
      Future.wait(_releasesBefore(tile));

  List<Future<void>> _releasesBefore(MultiviewTile tile) {
    final crowded = _tuners._isCrowded;
    return [
      for (final MapEntry(key: release, value: other)
          in _tuners._tracked.entries)
        if (!identical(other, tile) &&
            (crowded || (identical(other._owner, this) && !other._resolving)))
          release,
    ];
  }

  Future<void> _trackRelease(MultiviewTile tile, Future<void> release) {
    _tuners._tracked[release] = tile;
    return release.whenComplete(() => _tuners._tracked.remove(release));
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.multiview;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    // The screen follows the app lifecycle itself.
    if (reason == RevokeReason.background) return;
    await closeAll().timeout(_takeoverTimeout, onTimeout: () {});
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
