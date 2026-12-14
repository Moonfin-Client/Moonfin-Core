import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart' show TransportAction;

import '../../models/aggregated_item.dart';
import '../log_service.dart';
import 'cast_provider.dart';
import 'cast_session_reporter.dart';
import 'cast_target.dart';
import 'playback_selection.dart';
import 'cast_transport_controls.dart';
import 'native_airplay_channel.dart';
import 'native_cast_channel.dart';
import 'native_dlna_channel.dart';

class CastService {
  final List<CastProvider> _providers;
  final NativeCastChannel? _nativeCast;
  final NativeDlnaChannel? _nativeDlna;
  void Function(CastTarget)? _discoverySink;
  static final Logger _logger = Logger();
  final List<StreamSubscription<Map<String, dynamic>>> _nativeEventSubscriptions = [];
  final ValueNotifier<CastTargetKind?> activeKindNotifier = ValueNotifier(null);
  final ValueNotifier<CastTarget?> activeTargetNotifier = ValueNotifier(null);
  final ValueNotifier<AggregatedItem?> castItemNotifier = ValueNotifier(null);
  final ValueNotifier<String?> remoteStateNotifier = ValueNotifier(null);
  final ValueNotifier<int> remotePositionNotifier = ValueNotifier(0);
  final ValueNotifier<double?> remoteVolumeNotifier = ValueNotifier(null);
  Timer? _remotePollTimer;
  int _castSessionId = 0;
  int _nextPollSeq = 0;
  int _appliedPollSeq = 0;

  /// Where on the item the receiver's stream starts, for a stream the server
  /// started at the resume point (Silo). The receiver counts from the
  /// stream's start, and this puts its positions back on the item.
  int _streamOffsetTicks = 0;

  /// What the active cast was asked to play, to cast again from an earlier
  /// point than its stream starts.
  PlaybackSelection? _selection;

  bool _castingAgain = false;
  int? _castAgainTicks;

  /// The cast session the running cast-again replaces; seeks for another
  /// cast don't wait on it.
  int? _castAgainSession;

  /// Counts stops and disconnects, so a seek queued behind a cast-again
  /// doesn't revive a cast stopped meanwhile.
  int _stops = 0;

  /// The casts started on each receiver that haven't failed, latest last, so
  /// one discarded after a Stop doesn't stop a newer cast there.
  final Map<String, List<int>> _receiverLoads = {};
  int _loads = 0;

  /// The receiver each kind's provider was last sent to. Providers stop the
  /// receiver they're on, which a newer cast elsewhere has changed.
  final Map<CastTargetKind, String> _kindReceivers = {};

  /// The newest cast that went through, so an older one landing after it
  /// doesn't take its place.
  int _committedLoad = 0;

  /// Reports a cast to its server session where the server needs it (Silo).
  late final CastSessionReporter sessionReporter = CastSessionReporter(
    read: () => (
      active: activeKindNotifier.value != null,
      itemId: castItemNotifier.value?.id,
      state: remoteStateNotifier.value,
      positionTicks: remotePositionNotifier.value,
    ),
  );
  static const _remotePollInterval = Duration(seconds: 5);

  /// Latest receiver-side failure. A load request reports success as soon as
  /// it is issued, so a receiver that cant play the stream has no other way to
  /// say so. The mini player shows the message and clears it.
  final ValueNotifier<String?> remoteErrorNotifier = ValueNotifier(null);

  CastService(
    this._providers, {
    NativeCastChannel? nativeCast,
    NativeDlnaChannel? nativeDlna,
    NativeAirPlayChannel? nativeAirPlay,
  })  : _nativeCast = nativeCast,
        _nativeDlna = nativeDlna {
    if (nativeCast != null) {
      _nativeEventSubscriptions.add(
        nativeCast.googleCastEventStream().listen(
          (e) => _handleNativeEvent(e, 'googleCast', CastTargetKind.googleCast),
          onError: (e, st) =>
              _logger.w('Google Cast event stream error', error: e, stackTrace: st),
        ),
      );
    }
    if (nativeDlna != null) {
      _nativeEventSubscriptions.add(
        nativeDlna.dlnaEventStream().listen(
          (e) => _handleNativeEvent(e, 'dlna', CastTargetKind.dlna),
          onError: (e, st) =>
              _logger.w('DLNA event stream error', error: e, stackTrace: st),
        ),
      );
    }
    if (nativeAirPlay != null) {
      _nativeEventSubscriptions.add(
        nativeAirPlay.airPlayEventStream().listen(
          (e) => _handleNativeEvent(e, 'airPlay', CastTargetKind.airPlay),
          onError: (e, st) =>
              _logger.w('AirPlay event stream error', error: e, stackTrace: st),
        ),
      );
    }
  }

  void _handleNativeEvent(
    Map<String, dynamic> event,
    String expectedKind,
    CastTargetKind castKind,
  ) {
    final kind = event['kind'] as String?;
    if (kind != expectedKind) return;
    final state = event['state'] as String?;
    switch (state) {
      case 'connected':
        activeKindNotifier.value = castKind;
        remoteStateNotifier.value = null;
        if (castKind == CastTargetKind.googleCast || castKind == CastTargetKind.dlna) {
          _refreshVolume(castKind);
        }
      case 'disconnected':
        if (activeKindNotifier.value == castKind) {
          _castSessionId++;
          _appliedPollSeq = 0;
          _streamOffsetTicks = 0;
          _selection = null;
          _stops++;
          activeKindNotifier.value = null;
          activeTargetNotifier.value = null;
          castItemNotifier.value = null;
          remoteStateNotifier.value = null;
          remotePositionNotifier.value = 0;
          remoteVolumeNotifier.value = null;
        }
      case 'playing' || 'paused' || 'buffering' || 'idle':
        remoteStateNotifier.value = state;
        remotePositionNotifier.value = itemPositionTicks(
          event['positionTicks'] as int?,
          castKind,
        );
      case 'error':
        castDiag(
          'receiver error (${castKind.name}): '
          '${event['message'] ?? 'unknown'}',
          level: LogLevel.warning,
        );
        if (activeKindNotifier.value == castKind) {
          remoteErrorNotifier.value =
              event['message'] as String? ?? 'Playback failed on the receiver';
        }
      case 'deviceFound':
        _discoverySink?.call(_targetFromEvent(event, castKind));
    }
  }

  Future<void> _refreshVolume(CastTargetKind kind) async {
    try {
      remoteVolumeNotifier.value = await getVolume(kind);
    } catch (_) {
      remoteVolumeNotifier.value = null;
    }
  }

  /// Keeps the notifiers current for a receiver that reports nothing on its
  /// own. Without this the mini player never learns the receiver is playing,
  /// so its pause button stays a play button and its seek bar stays at zero.
  void _startRemotePolling(CastTargetKind kind) {
    _stopRemotePolling();
    final pollable = _pollableForKind(kind);
    if (pollable == null) return;
    unawaited(_pollRemoteState(kind, pollable));
    _remotePollTimer = Timer.periodic(
      _remotePollInterval,
      (_) => unawaited(_pollRemoteState(kind, pollable)),
    );
  }

  PollableRemoteState? _pollableForKind(CastTargetKind kind) {
    try {
      final Object provider = _controlProviderForKind(kind);
      return provider is PollableRemoteState ? provider : null;
    } on UnsupportedError {
      return null;
    }
  }

  Future<void> _pollRemoteState(
    CastTargetKind kind,
    PollableRemoteState pollable,
  ) async {
    if (activeKindNotifier.value != kind) return;
    final sessionId = _castSessionId;
    final seq = ++_nextPollSeq;
    try {
      final snapshot = await pollable.fetchRemoteSnapshot(kind);
      // Discard responses from replaced sessions or older polls that
      // arrive after a newer snapshot has already been applied.
      if (snapshot == null ||
          sessionId != _castSessionId ||
          seq <= _appliedPollSeq ||
          activeKindNotifier.value != kind) {
        return;
      }
      _appliedPollSeq = seq;
      if (snapshot.item != null) {
        final current = castItemNotifier.value;
        if (current == null || snapshot.item!.id != current.id) {
          castItemNotifier.value = snapshot.item;
        } else {
          final additions = <String, dynamic>{
            for (final e in snapshot.item!.rawData.entries)
              if (e.value != null && current.rawData[e.key] == null)
                e.key: e.value,
          };
          if (additions.isNotEmpty) {
            castItemNotifier.value = AggregatedItem(
              id: current.id,
              serverId: current.serverId,
              rawData: {...current.rawData, ...additions},
            );
          }
        }
      }
      remoteStateNotifier.value = snapshot.state;
      remotePositionNotifier.value = itemPositionTicks(
        snapshot.positionTicks,
        kind,
      );
      remoteVolumeNotifier.value = snapshot.volume;
    } catch (_) {}
  }

  void _stopRemotePolling() {
    _remotePollTimer?.cancel();
    _remotePollTimer = null;
  }

  CastTargetKind? get activeKind => activeKindNotifier.value;

  void setActiveKind(CastTargetKind? kind) {
    activeKindNotifier.value = kind;
  }

  /// Streams cast targets as they are found, keeping the native scan running
  /// until the listener cancels. A single one-shot scan returns before mDNS
  /// (Cast) and SSDP (DLNA) renderers have answered, so discovery must stay
  /// open: this emits an initial snapshot from every provider, then forwards
  /// `deviceFound` events (via [_handleNativeEvent]) for as long as the picker
  /// is listening.
  Stream<CastTarget> discoverTargetsStreamed(AggregatedItem item) {
    late final StreamController<CastTarget> controller;
    final seen = <String>{};

    void emit(CastTarget target) {
      if (target.id.isEmpty) return;
      final key = '${target.kind.name}:${target.id}';
      if (seen.add(key) && !controller.isClosed) {
        controller.add(target);
      }
    }

    void start() {
      _discoverySink = emit;
      _nativeCast?.startGoogleCastDiscovery().catchError(
            (e, st) => _logger.w('Failed to start Google Cast discovery',
                error: e, stackTrace: st),
          );
      _nativeDlna?.startDlnaDiscovery().catchError(
            (e, st) =>
                _logger.w('Failed to start DLNA discovery', error: e, stackTrace: st),
          );

      for (final provider in _providers) {
        provider.discoverTargets(item).then((targets) {
          targets.forEach(emit);
        }).catchError((e, st) {
          _logger.w('Cast provider snapshot discovery failed',
              error: e, stackTrace: st);
        });
      }
    }

    void stop() {
      if (identical(_discoverySink, emit)) _discoverySink = null;
      _nativeCast?.stopGoogleCastDiscovery().catchError(
            (e, st) => _logger.w('Failed to stop Google Cast discovery',
                error: e, stackTrace: st),
          );
      _nativeDlna?.stopDlnaDiscovery().catchError(
            (e, st) =>
                _logger.w('Failed to stop DLNA discovery', error: e, stackTrace: st),
          );
    }

    controller = StreamController<CastTarget>(onListen: start, onCancel: stop);
    return controller.stream;
  }

  CastTarget _targetFromEvent(Map<String, dynamic> event, CastTargetKind kind) {
    return CastTarget(
      id: event['id']?.toString() ?? '',
      kind: kind,
      title: event['title']?.toString() ?? '',
      subtitle: event['subtitle']?.toString() ?? '',
    );
  }

  Future<void> playToTarget(CastTarget target, PlaybackSelection selection) =>
      _playToTarget(target, selection);

  /// [playToTarget], answering whether this cast went through rather than
  /// being discarded.
  Future<bool> _playToTarget(
    CastTarget target,
    PlaybackSelection selection,
  ) async {
    final item = selection.item;
    final provider = _providers.firstWhere(
      (p) => p.supportedKinds.contains(target.kind),
      orElse: () => throw StateError('No cast provider found for target'),
    );
    castDiag('playToTarget ${target.kind.name} "${target.title}" $selection');
    final stops = _stops;
    final load = ++_loads;
    final receiver = '${target.kind.name}:${target.id}';
    final loads = _receiverLoads.putIfAbsent(receiver, () => <int>[])
      ..add(load);
    // Taken as where the provider is from here on, failed or not: some
    // switch before they fail, and a stop skipped is better than one sent to
    // the wrong device.
    _kindReceivers[target.kind] = receiver;
    try {
      await provider.playToTarget(target, selection);
    } catch (_) {
      // A cast that failed doesn't own the receiver.
      loads.remove(load);
      if (loads.isEmpty) _receiverLoads.remove(receiver);
      rethrow;
    }
    // Older casts there no longer matter to who owns it.
    loads.removeWhere((l) => l < load);
    final playback = provider is CastServerPlaybackSource
        ? (provider as CastServerPlaybackSource).takeServerPlayback()
        : null;
    // A provider that can address each receiver keeps the newest cast, and
    // stops an older one landing after it. One with a single native session
    // ends up on whichever load landed last, so the last one is kept.
    final controls = _controlProviderForKind(target.kind);
    final replaced = controls is CastReceiverStop && _committedLoad > load;
    if (stops != _stops || replaced) {
      // The cast was stopped while this one loaded (cast again for a seek),
      // or a newer cast went through first: it stays stopped. The session
      // ends at zero, which Silo takes as no progress, so the saved resume
      // point stays.
      castDiag('cast stopped or replaced while loading ${item.id}; discarding');
      // A cast started on this receiver since owns it now; it's left alone.
      // A provider that can address a receiver stops this one by name.
      // Otherwise its stop goes to the receiver it's on, so it's sent only
      // when that is still this one.
      if (loads.isNotEmpty && loads.last == load) {
        try {
          if (controls is CastReceiverStop) {
            await (controls as CastReceiverStop).stopReceiver(target, item);
          } else if (_kindReceivers[target.kind] == receiver) {
            await controls.stop(target.kind);
          } else {
            castDiag('no stop for ${target.title}: its provider moved on');
          }
        } catch (_) {}
      }
      if (playback != null) {
        try {
          await playback.service.onPlaybackStop(
            playback.item,
            playback.resolution,
            Duration.zero,
          );
        } catch (_) {}
      }
      return false;
    }

    _committedLoad = load;
    _castSessionId++;
    _appliedPollSeq = 0;
    _selection = selection;
    _streamOffsetTicks =
        playback == null || playback.positionsOnMediaTimeline
        ? 0
        : playback.resolution.timelineOffset.inMicroseconds * 10;
    activeTargetNotifier.value = target;
    castItemNotifier.value = item;
    activeKindNotifier.value = target.kind;
    remoteStateNotifier.value = null;
    remotePositionNotifier.value = selection.startPositionTicks ?? 0;
    remoteVolumeNotifier.value = null;
    remoteErrorNotifier.value = null;
    _startRemotePolling(target.kind);

    if (playback == null) {
      unawaited(sessionReporter.end());
    } else {
      unawaited(
        sessionReporter.begin(
          service: playback.service,
          item: playback.item,
          resolution: playback.resolution,
          currentResolution: playback.currentResolution,
          replacing: playback.replacing,
          // The positions it reads have the offset added already.
          positionsOnMediaTimeline: true,
          startPosition: selection.startPosition,
        ),
      );
    }
    return true;
  }

  /// Casts [selection] again from [positionTicks]. One runs at a time: seeks
  /// meanwhile keep only the latest, which runs (as a seek or another cast)
  /// once this one is in, unless the cast was stopped in between.
  Future<void> _castAgainFrom(
    CastTargetKind kind,
    CastTarget target,
    PlaybackSelection selection,
    int positionTicks,
  ) async {
    if (_castingAgain && _castAgainSession == _castSessionId) {
      remotePositionNotifier.value = positionTicks;
      _castAgainTicks = positionTicks;
      return;
    }
    // A cast-again still running for an older cast keeps to itself; this
    // one runs alongside it and takes the queue.
    // The position shown before this cast-again, which a failed one puts back.
    final shownTicks = remotePositionNotifier.value;
    remotePositionNotifier.value = positionTicks;
    _castingAgain = true;
    _castAgainTicks = null;
    final stops = _stops;
    final sessionId = _castSessionId;
    _castAgainSession = sessionId;
    final bool committed;
    try {
      committed = await _playToTarget(
        target,
        selection.withStart(positionTicks),
      );
    } catch (_) {
      // A seek queued behind a failed cast-again isn't replayed later, and
      // the old cast, still playing, shows where it was, unless a poll has
      // read its position since.
      final ownsQueue = _castAgainSession == sessionId;
      final requested = ownsQueue
          ? _castAgainTicks ?? positionTicks
          : positionTicks;
      if (ownsQueue) _castAgainTicks = null;
      if (sessionId == _castSessionId &&
          activeKindNotifier.value == kind &&
          remotePositionNotifier.value == requested) {
        remotePositionNotifier.value = shownTicks;
      }
      rethrow;
    } finally {
      if (_castAgainSession == sessionId) _castingAgain = false;
    }
    // A newer cast's cast-again has the queue now.
    if (_castAgainSession != sessionId) return;
    final next = _castAgainTicks;
    _castAgainTicks = null;
    // Replayed only on the cast this one made, not on one started after it.
    if (next != null &&
        committed &&
        stops == _stops &&
        activeKindNotifier.value == kind &&
        _castSessionId == sessionId + 1) {
      await seek(kind, positionTicks: next);
    }
  }

  /// The offset belongs to the active cast; another kind's late event or
  /// seek gets none.
  int _offsetFor(CastTargetKind kind) =>
      activeKindNotifier.value == kind ? _streamOffsetTicks : 0;

  /// A receiver's position in its stream ([streamTicks]) on the item's own
  /// timeline, for whoever reads the receiver's events.
  int itemPositionTicks(int? streamTicks, CastTargetKind kind) =>
      streamTicks == null ? 0 : streamTicks + _offsetFor(kind);

  Future<void> play(CastTargetKind kind) async {
    final sessionId = _castSessionId;
    final provider = _controlProviderForKind(kind);
    await provider.play(kind);
    if (sessionId == _castSessionId && activeKindNotifier.value == kind) {
      _appliedPollSeq = _nextPollSeq;
      remoteStateNotifier.value = 'playing';
    }
  }

  Future<void> pause(CastTargetKind kind) async {
    final sessionId = _castSessionId;
    final provider = _controlProviderForKind(kind);
    await provider.pause(kind);
    if (sessionId == _castSessionId && activeKindNotifier.value == kind) {
      _appliedPollSeq = _nextPollSeq;
      remoteStateNotifier.value = 'paused';
    }
  }

  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (_castingAgain &&
        _castAgainSession == _castSessionId &&
        activeKindNotifier.value == kind) {
      // The stream is being replaced; the latest seek runs on the new one.
      _castAgainTicks = positionTicks;
      remotePositionNotifier.value = positionTicks;
      return;
    }
    final sessionId = _castSessionId;
    final provider = _controlProviderForKind(kind);
    final offset = _offsetFor(kind);
    final target = activeTargetNotifier.value;
    final selection = _selection;
    if (positionTicks < offset && target != null && selection != null) {
      // The stream starts later than that (the server started it at the
      // resume point), so it's cast again from there.
      await _castAgainFrom(kind, target, selection, positionTicks);
      return;
    }
    final streamTicks = positionTicks - offset;
    await provider.seek(kind, positionTicks: streamTicks < 0 ? 0 : streamTicks);
    if (sessionId == _castSessionId && activeKindNotifier.value == kind) {
      // Only a seek the receiver took, on the cast it was meant for.
      sessionReporter.seeked();
      _appliedPollSeq = _nextPollSeq;
      remotePositionNotifier.value = positionTicks;
    }
  }

  Future<void> nextTrack(CastTargetKind kind) async {
    final provider = _trackSkipProviderForKind(kind);
    if (provider == null) return;
    await provider.nextTrack(kind);
    final pollable = _pollableForKind(kind);
    if (pollable != null) unawaited(_pollRemoteState(kind, pollable));
  }

  Future<void> previousTrack(CastTargetKind kind) async {
    final provider = _trackSkipProviderForKind(kind);
    if (provider == null) return;
    await provider.previousTrack(kind);
    final pollable = _pollableForKind(kind);
    if (pollable != null) unawaited(_pollRemoteState(kind, pollable));
  }

  Future<void> stop(CastTargetKind kind) async {
    final provider = _controlProviderForKind(kind);
    await provider.stop(kind);
    if (activeKindNotifier.value == kind) {
      _castSessionId++;
      _appliedPollSeq = 0;
      _streamOffsetTicks = 0;
      _selection = null;
      _stops++;
      unawaited(sessionReporter.end());
      _stopRemotePolling();
      activeKindNotifier.value = null;
      activeTargetNotifier.value = null;
      castItemNotifier.value = null;
      remoteStateNotifier.value = null;
      remotePositionNotifier.value = 0;
      remoteVolumeNotifier.value = null;
    }
  }

  Future<double?> getVolume(CastTargetKind kind) async {
    final provider = _controlProviderForKind(kind);
    return provider.getVolume(kind);
  }

  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    final provider = _controlProviderForKind(kind);
    await provider.setVolume(kind, volume: volume);
  }

  CastTrackSkipControls? _trackSkipProviderForKind(CastTargetKind kind) {
    try {
      final Object provider = _controlProviderForKind(kind);
      return provider is CastTrackSkipControls ? provider : null;
    } on UnsupportedError {
      return null;
    }
  }

  CastTransportControls _controlProviderForKind(CastTargetKind kind) {
    final provider = _providers.whereType<CastTransportControls>().firstWhere(
      (p) => p.controllableKinds.contains(kind),
      orElse: () => throw UnsupportedError('No transport controls for cast kind: $kind'),
    );

    return provider;
  }

  Future<void> dispose() async {
    await sessionReporter.end();
    _stopRemotePolling();
    for (final subscription in _nativeEventSubscriptions) {
      await subscription.cancel();
    }
    _nativeEventSubscriptions.clear();
    activeKindNotifier.dispose();
    activeTargetNotifier.dispose();
    castItemNotifier.dispose();
    remoteStateNotifier.dispose();
    remotePositionNotifier.dispose();
    remoteVolumeNotifier.dispose();
    remoteErrorNotifier.dispose();
  }
}

/// Whether [cast]'s receiver reports playing, buffering included.
bool castReportsPlaying(CastService cast) =>
    switch (cast.remoteStateNotifier.value) {
      'playing' || 'buffering' => true,
      _ => false,
    };

/// Sends a player's transport [action] to [cast]'s receiver through [run],
/// which reports a failed command. Stop isn't handled here, so the player
/// stops and ends the cast itself.
Future<bool> runCastTransport(
  CastService cast,
  TransportAction action,
  Future<void> Function(Future<void> Function(CastTargetKind kind)) run, {
  Duration? position,
}) async {
  switch (action) {
    case TransportAction.resume:
      await run(cast.play);
    case TransportAction.pause:
      await run(cast.pause);
    case TransportAction.seek:
      await run(
        (k) => cast.seek(k, positionTicks: position!.inMicroseconds * 10),
      );
    case TransportAction.next || TransportAction.nextAsFinished:
      await run(cast.nextTrack);
    case TransportAction.previous:
      await run(cast.previousTrack);
    case TransportAction.stop:
      return false;
  }
  return true;
}
