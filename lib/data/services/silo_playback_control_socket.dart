import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:playback_silo/playback_silo.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../../auth/services/silo_token_storage.dart';
import 'log_service.dart';

/// Runs one remote command the way the server's own socket would have
/// delivered it (Jellyfin's `Playstate` and `GeneralCommand` messages), and
/// completes once it has been carried out.
typedef SiloControlCommandHandler = Future<void> Function(
  ServerWebSocketMessage message,
);

/// Runs an administrator's terminate of [sessionId]: Silo has already ended
/// the session, so the player stops and says why ([reason] is the admin's
/// text, if any).
typedef SiloTerminateHandler =
    Future<void> Function(String sessionId, String? reason);

/// Runs an administrator's stop of [sessionId] that came with a [reason]:
/// the player stops and shows it.
typedef SiloStopWithReasonHandler =
    Future<void> Function(String sessionId, String reason);

/// Moonfin's stream index for the track Silo numbers [siloIndex] among the
/// [kind] tracks of the session [following] plays, or null when it plays no
/// such track.
typedef SiloStreamIndexResolver =
    int? Function(
      SiloPlaybackLifecycle following,
      SiloTrackKind kind,
      int siloIndex,
    );

/// Thrown by a [SiloControlCommandHandler] for a command it can't carry
/// out, so its result names why ([error], e.g. `invalid_payload`) rather
/// than a generic `failed`.
class SiloCommandRejected implements Exception {
  const SiloCommandRejected(this.error);

  final String error;

  @override
  String toString() => 'SiloCommandRejected($error)';
}

/// One command's answer state: its result goes out once, whichever of the
/// handler and its time limit comes first.
class _Command {
  bool answered = false;
  Timer? timer;
}

/// What the control socket needs from the server a session plays on.
class SiloControlEndpoint {
  const SiloControlEndpoint({
    required this.capabilities,
    required this.ticket,
    required this.uri,
    required this.clientVersion,
    this.accessExpiresAt,
  });

  /// [silo]'s control API, ticket and token.
  factory SiloControlEndpoint.of(SiloMediaServerClient silo) {
    final api = silo.playbackControlApi;
    return SiloControlEndpoint(
      capabilities: api.capabilities,
      ticket: (sessionId, installationId) =>
          api.createTicket(sessionId, installationId: installationId),
      uri: api.socketUri,
      clientVersion: silo.deviceInfo.appVersion,
      // A token Silo gave no lifetime reads as already expiring, which
      // would renew every few seconds: Silo's own close covers it then.
      accessExpiresAt: () {
        final tokens = silo.session.tokens;
        if (tokens == null || tokens.lifetime <= Duration.zero) return null;
        return tokens.expiresAt;
      },
    );
  }

  final Future<SiloPlaybackControlCapabilities> Function() capabilities;

  /// A ticket for a session id and installation id.
  final Future<SiloEventsTicket> Function(String, String) ticket;
  final Uri Function(String) uri;
  final String clientVersion;

  /// When the access token expires. Silo ends a connection then, whatever
  /// the ticket's limit, so the socket is renewed before it.
  final DateTime? Function()? accessExpiresAt;
}

/// Silo's playback control socket
/// (`/api/v2/playback/sessions/{id}/control/ws`, `silo.playback-control.v2`).
///
/// Silo sends what it has for one playing session on this lane, not on the
/// events socket: an administrator's message, pause, resume, seek, volume,
/// audio and subtitle track and stop, and a restart notice. Without it the
/// dashboard can't send a message at all, and a pause or stop ends the
/// session once its deadline passes.
///
/// The socket is extra, never something playback waits on. It opens after a
/// Silo session starts playing ([SiloPlaybackSessions.lifecycle]), on the
/// server that session is on (not necessarily the signed-in one), closes when
/// the session ends, and a server without it, a refused ticket or a dropped
/// connection only means these commands don't arrive. One socket serves the
/// app, since one session plays at a time.
///
/// Each command is acknowledged at once, run through [SiloControlCommandHandler]
/// (the same handling as a Jellyfin remote), and answered with a result:
/// `completed`, or `rejected` for one Moonfin doesn't run, which also tells
/// Silo not to fall back to ending the session.
class SiloPlaybackControlSocket {
  SiloPlaybackControlSocket({
    required Stream<SiloPlaybackLifecycle> lifecycle,
    SiloPlaybackLifecycle? playingNow,
    required this._endpointFor,
    required this._handle,
    this._terminate,
    this._stopWithReason,
    SiloStreamIndexResolver? streamIndex,
    bool Function(String sessionId)? playedHere,
    WebSocketChannel Function(Uri uri, List<String> protocols)? connect,
    @visibleForTesting this.connectTimeout = const Duration(seconds: 15),
    @visibleForTesting this.renewMargin = const Duration(minutes: 1),
    @visibleForTesting this.closeGrace = const Duration(seconds: 5),
    @visibleForTesting this.stableAfter = const Duration(seconds: 30),
    @visibleForTesting this.commandTimeout = const Duration(seconds: 45),
    @visibleForTesting this.retryDelay,
    @visibleForTesting DateTime Function()? clock,
  }) : _streamIndex = streamIndex ?? _playingStreamIndex,
       _playedHere = playedHere ?? ((_) => true),
       _clock = clock ?? DateTime.now,
       _connect =
           connect ??
           ((uri, protocols) =>
               WebSocketChannel.connect(uri, protocols: protocols)) {
    _lifecycleSub = lifecycle.listen(_onLifecycle);
    // A session already playing when the socket is made (a sign-in
    // mid-movie) doesn't announce itself again.
    if (playingNow != null) _onLifecycle(playingNow);
  }

  /// The app's socket, following Silo sessions on every client. [playedHere]
  /// says whether the app's own player plays a session: one handed to an
  /// external player gets no lane, so Silo keeps ending it on an admin stop
  /// as before.
  factory SiloPlaybackControlSocket.forApp({
    required SiloControlCommandHandler handle,
    required SiloTerminateHandler terminate,
    required SiloStopWithReasonHandler stopWithReason,
    required bool Function(String sessionId) playedHere,
  }) => SiloPlaybackControlSocket(
    lifecycle: SiloPlaybackSessions.lifecycle,
    playingNow: SiloPlaybackSessions.playingNow,
    endpointFor: (change) {
      final silo = siloClientOf(change.client);
      return silo == null ? null : SiloControlEndpoint.of(silo);
    },
    handle: handle,
    terminate: terminate,
    stopWithReason: stopWithReason,
    playedHere: playedHere,
  );

  /// The commands Moonfin runs, announced in the hello.
  static const supportedCommands = [
    'pause',
    'unpause',
    'play_pause',
    'seek',
    'set_volume',
    'set_audio_track',
    'set_subtitle_track',
    'stop',
    'display_message',
    'server_restarting',
    'server_shutting_down',
    'terminate',
  ];

  /// Failed connects in a row before the socket gives up on a session (about
  /// four minutes of backoff). A lane that can't open only means its
  /// commands don't arrive, so it isn't worth asking for tickets all movie.
  static const maxAttempts = 10;

  /// The server a session plays on, or null for a client that isn't Silo's.
  final SiloControlEndpoint? Function(SiloPlaybackLifecycle) _endpointFor;
  final SiloControlCommandHandler _handle;
  final SiloTerminateHandler? _terminate;
  final SiloStopWithReasonHandler? _stopWithReason;
  final SiloStreamIndexResolver _streamIndex;
  final bool Function(String) _playedHere;
  final DateTime Function() _clock;
  final WebSocketChannel Function(Uri, List<String>) _connect;

  /// A server can accept the connection and never answer the upgrade.
  final Duration connectTimeout;

  /// How long before Silo's connection limit the socket is replaced.
  final Duration renewMargin;

  /// How long a connection that is let go waits for a command still running
  /// on it (a stop leaves the player first), so its result reaches Silo.
  final Duration closeGrace;

  /// How long a connection has to stay up before the backoff starts over. A
  /// server that accepts and closes at once still backs off.
  final Duration stableAfter;

  /// The longest a command runs before its result says it timed out, when
  /// Silo gave it no sooner deadline. Long enough for a seek Silo has to
  /// re-anchor a remux for.
  final Duration commandTimeout;

  /// How far ahead of a command's `deadline_ms` a `timeout` result is sent,
  /// so it reaches Silo in time.
  static const _deadlineMargin = Duration(milliseconds: 500);

  /// Overrides the backoff, in tests.
  final Duration Function(int attempt)? retryDelay;

  final _logger = Logger();
  late final StreamSubscription<SiloPlaybackLifecycle> _lifecycleSub;

  /// The session the socket follows, and the server it is on.
  SiloPlaybackLifecycle? _following;
  SiloControlEndpoint? _endpoint;
  String? get _sessionId => _following?.sessionId;

  /// Bumped whenever the session changes or the socket is closed, so work
  /// started for an earlier one stops when it comes back.
  int _generation = 0;
  WebSocketChannel? _channel;
  StreamSubscription? _channelSub;
  Timer? _stableTimer;
  Timer? _retryTimer;
  Timer? _renewTimer;
  int _attempt = 0;
  bool _renewing = false;

  /// Set once [maxAttempts] connects failed. The session's next replan gives
  /// the lane another try.
  bool _gaveUp = false;

  /// Set when Silo refused the session's lane for good. Unlike [_gaveUp], a
  /// replan doesn't ask again; the next session does.
  bool _refused = false;
  bool _disposed = false;
  final _running = <WebSocketChannel, Set<Future<void>>>{};
  Future<void> _commands = Future.value();

  /// The largest tick count a seek may name: 2^53 - 1, exact everywhere.
  static const _maxTicks = 9007199254740991;

  /// The session the socket follows, in tests.
  @visibleForTesting
  String? get sessionId => _sessionId;

  /// Whether a connection is open, in tests.
  @visibleForTesting
  bool get connected => _channel != null;

  void _onLifecycle(SiloPlaybackLifecycle change) {
    if (_disposed) return;
    final following = _following;
    final same = following != null && following.isSameSession(change);
    if (change.playing) {
      // A replan of the session playing now keeps its lane.
      if (same) {
        if (_gaveUp) {
          _gaveUp = false;
          _attempt = 0;
          if (_channel != null) {
            _renew(_generation);
          } else {
            unawaited(_open(_generation));
          }
        }
        return;
      }
      // A session handed to an external player leaves the lane alone.
      if (!_playedHere(change.sessionId)) return;
      final endpoint = _endpointFor(change);
      _close();
      if (endpoint == null) return;
      _following = change;
      _endpoint = endpoint;
      _attempt = 0;
      unawaited(_open(_generation));
    } else if (same) {
      _close();
    }
  }

  Future<void> _open(int generation) async {
    final following = _following;
    final endpoint = _endpoint;
    WebSocketChannel? opened;
    try {
      if (following == null || endpoint == null) return;
      final sessionId = following.sessionId;
      final capabilities = await endpoint.capabilities();
      if (generation != _generation) return;
      if (!capabilities.usable) {
        // An older server, or one with the lane off: nothing to open, and
        // playback goes on as before.
        return;
      }

      final ticket = await endpoint.ticket(
        sessionId,
        following.installationId,
      );
      if (generation != _generation) return;

      final channel = opened = _connect(
        endpoint.uri(sessionId),
        ticket.offeredProtocols,
      );
      await channel.ready.timeout(connectTimeout);
      if (generation != _generation) {
        unawaited(_closeChannel(channel));
        return;
      }
      channel.sink.add(
        jsonEncode({
          'type': 'hello',
          'session_id': sessionId,
          'client': {'name': 'Moonfin', 'version': endpoint.clientVersion},
          'capabilities': {'commands': supportedCommands},
        }),
      );

      // A renewal opens the new connection before letting the old one go,
      // so the lane is never empty; Silo hands it to the newest, and answers
      // to commands still running go there.
      final previous = _channel;
      final previousSub = _channelSub;
      // A renewal every token lifetime would fill the network log.
      if (previous == null) _log('Silo playback control connected');
      _channel = channel;
      _stableTimer?.cancel();
      _stableTimer = Timer(stableAfter, () {
        if (identical(channel, _channel)) _attempt = 0;
      });
      _channelSub = channel.stream.listen(
        (data) => _onFrame(data, channel, sessionId, generation),
        onError: (Object error) => _dropped(generation, channel, error),
        onDone: () => _dropped(generation, channel),
      );
      if (previous != null) _retire(previous, previousSub);
      _scheduleRenewal(generation, ticket.maxConnection);
    } catch (error) {
      unawaited(_closeChannel(opened));
      if (generation != _generation) return;
      if (SiloPlaybackControlApi.isSessionGone(error)) {
        // The session is over or isn't this installation's lane: no later
        // ticket would be granted, not on a replan either. A renewal's
        // refusal leaves the old connection up until it closes; that close
        // mustn't ask for another ticket.
        _log('Silo playback control not opened', error);
        _refused = true;
        return;
      }
      if (SiloPlaybackControlApi.isFinalRefusal(error)) {
        // Refused for the token (401/403): a renewal gets a fresh ticket once
        // the old connection closes (now, if it already has); a first open
        // tries again on the session's replan.
        _log('Silo playback control refused', error);
        if (!_renewing) {
          _gaveUp = true;
        } else if (_channel == null) {
          _scheduleRetry(generation);
        }
        return;
      }
      _log('Silo playback control failed, retrying', error);
      // A failed renewal tries again while the old connection still holds.
      _scheduleRetry(generation, renew: _channel != null);
    } finally {
      if (generation == _generation) _renewing = false;
    }
  }

  void _scheduleRenewal(int generation, Duration maxConnection) {
    _renewTimer?.cancel();
    _renewTimer = Timer(
      renewalDelay(
        maxConnection: maxConnection,
        accessExpiresAt: _endpoint?.accessExpiresAt?.call(),
        now: _clock(),
        margin: renewMargin,
      ),
      () => _renew(generation),
    );
  }

  /// When a connection opened [now] is renewed: [margin] before the ticket's
  /// limit or the access token's expiry, whichever comes first, and not
  /// sooner than five seconds.
  @visibleForTesting
  static Duration renewalDelay({
    required Duration maxConnection,
    required DateTime? accessExpiresAt,
    required DateTime now,
    required Duration margin,
  }) {
    var delay = maxConnection - margin;
    if (accessExpiresAt != null) {
      final untilExpiry = accessExpiresAt.difference(now) - margin;
      if (untilExpiry < delay) delay = untilExpiry;
    }
    const floor = Duration(seconds: 5);
    return delay < floor ? floor : delay;
  }

  /// Renews the connection now, in tests.
  @visibleForTesting
  void renewNow() {
    _renewTimer?.cancel();
    _renew(_generation);
  }

  void _dropped(int generation, WebSocketChannel channel, [Object? error]) {
    if (generation != _generation || !identical(channel, _channel)) return;
    _channel = null;
    _channelSub = null;
    _renewTimer?.cancel();
    _renewTimer = null;
    _stableTimer?.cancel();
    _stableTimer = null;
    _retire(channel, null);
    // A renewal on its way brings the next connection, or retries itself.
    if (_renewing || _refused) return;
    _log('Silo playback control closed, reconnecting', error);
    _scheduleRetry(generation);
  }

  /// Replaces the connection before Silo's limit ends it, keeping the old one
  /// until the new one is up.
  void _renew(int generation) {
    _renewTimer = null;
    if (generation != _generation || _renewing) return;
    _renewing = true;
    unawaited(_open(generation));
  }

  void _scheduleRetry(int generation, {bool renew = false}) {
    if (_disposed || generation != _generation || _gaveUp || _refused) {
      return;
    }
    if (_attempt >= maxAttempts) {
      _gaveUp = true;
      _log('Silo playback control given up for this session');
      return;
    }
    final delay =
        retryDelay?.call(_attempt) ??
        Duration(
          milliseconds:
              min(30000, 1000 * (1 << min(_attempt, 5))) +
              Random().nextInt(500),
        );
    _attempt++;
    _retryTimer?.cancel();
    _retryTimer = Timer(
      delay,
      renew ? () => _renew(generation) : () => unawaited(_open(generation)),
    );
  }

  void _onFrame(
    dynamic data,
    WebSocketChannel channel,
    String sessionId,
    int generation,
  ) {
    if (data is! String) return;
    final Object? decoded;
    try {
      decoded = jsonDecode(data);
    } catch (_) {
      return;
    }
    if (decoded is! Map) return;
    // A command for a session that is over (its connection still closing)
    // must not reach whatever plays now. One on the old connection of a
    // renewal is still this session's.
    if (generation != _generation) return;
    if (decoded['type'] != 'command') return;
    final commandId = decoded['command_id'];
    if (commandId is! String || commandId.isEmpty) return;
    if (decoded['session_id'] != sessionId) return;
    final name = decoded['name'] is String ? decoded['name'] as String : '';
    final payload = decoded['payload'] is Map
        ? decoded['payload'] as Map
        : const {};
    final rawReason = decoded['reason'];
    final reason = rawReason is String && rawReason.trim().isNotEmpty
        ? rawReason.trim()
        : null;
    final deadline = decoded['deadline_ms'];
    final command = _Command();

    void reply(String type, String status, [String? error]) {
      if (type == 'result') {
        if (command.answered) return;
        command.answered = true;
        command.timer?.cancel();
      }
      // Silo takes answers only from the connection holding the lane, which
      // after a renewal is the new one.
      final current = _channel;
      final target = current != null && generation == _generation
          ? current
          : channel;
      try {
        target.sink.add(
          jsonEncode({
            'type': type,
            'command_id': commandId,
            'session_id': sessionId,
            'status': status,
            'error': ?error,
          }),
        );
      } catch (_) {}
    }

    // The viewer moved on (Next) before this session's stop closed the
    // lane: its command must not reach what plays now.
    if (!_playedHere(sessionId)) {
      reply('result', 'rejected', 'not_playing');
      return;
    }
    final terminate = _terminate;
    final stopWithReason = _stopWithReason;
    // A stop without a reason goes the Jellyfin remote's way; one with a
    // reason must show it, which a Jellyfin Stop can't carry.
    final Future<void> Function() action;
    if (name == 'terminate' && terminate != null) {
      action = () => terminate(sessionId, reason);
    } else if (name == 'stop' && reason != null && stopWithReason != null) {
      action = () => stopWithReason(sessionId, reason);
    } else {
      ServerWebSocketMessage? resolve() {
        final following = _following;
        return commandMessage(
          name,
          payload,
          streamIndex: following == null
              ? null
              : (kind, index) => _streamIndex(following, kind, index),
        );
      }

      final message = resolve();
      if (message == null) {
        // A command Moonfin runs whose payload names nothing it can act on
        // (no position, a track the session doesn't play) says so, apart
        // from one it doesn't run at all.
        reply(
          'result',
          'rejected',
          supportedCommands.contains(name) ? 'invalid_payload' : 'unsupported',
        );
        return;
      }
      // A track is numbered against the source playing when the command
      // runs: a replan while it waited can swap in another version.
      action = () async {
        final current = resolve();
        if (current == null) throw SiloCommandRejected('invalid_payload');
        await _handle(current);
      };
    }
    // Acknowledged on arrival, whatever runs ahead of it.
    reply('ack', 'accepted');

    // Silo ends the session when a command with a deadline gets no result
    // in time, while a rejected one leaves it playing. A command that can't
    // finish by then (stuck behind a slow seek, say) is answered `timeout`
    // first, and the commands after it don't wait for it any longer.
    var limit = commandTimeout;
    if (deadline is int && deadline > 0) {
      final ms = max(deadline - _deadlineMargin.inMilliseconds, deadline ~/ 2);
      if (Duration(milliseconds: ms) < limit) {
        limit = Duration(milliseconds: ms);
      }
    }
    final timedOut = Completer<void>();
    command.timer = Timer(limit, () {
      if (command.answered) return;
      _log('Silo playback command $name timed out');
      reply('result', 'rejected', 'timeout');
      timedOut.complete();
    });

    Future<void> execute() async {
      // Answered already: run nothing Silo was told didn't happen.
      if (command.answered) return;
      if (!_playedHere(sessionId)) {
        reply('result', 'rejected', 'not_playing');
        return;
      }
      try {
        await action();
        reply('result', 'completed');
      } on SiloCommandRejected catch (rejection) {
        _log('Silo playback command $name rejected: ${rejection.error}');
        reply('result', 'rejected', rejection.error);
      } catch (error) {
        _log('Silo playback command $name failed', error);
        reply('result', 'rejected', 'failed');
      }
    }

    final Future<void> run;
    if (name == 'stop' || name == 'terminate') {
      // Ending playback doesn't queue behind a seek or a track change still
      // working, and has nothing to keep in order with them.
      run = execute();
    } else {
      // The rest run one at a time in the order Silo sent them, so a pause
      // then a resume can't land the other way round.
      // A command that times out frees the ones after it only once the one
      // ahead of it is done or timed out too.
      final previous = _commands;
      run = previous.then((_) => execute());
      _commands = previous
          .then((_) => Future.any([run, timedOut.future]))
          .catchError((_) {});
    }
    (_running[channel] ??= {}).add(run);
    unawaited(
      run.catchError((_) {}).whenComplete(() {
        command.timer?.cancel();
        final running = _running[channel];
        running?.remove(run);
        if (running != null && running.isEmpty) {
          _running.remove(channel);
        }
      }),
    );
  }

  /// The remote message [name] stands for, as Jellyfin's socket would send
  /// it, or null for a command Moonfin doesn't run or whose payload it can't
  /// act on. [streamIndex] turns a track in Silo's numbering into Moonfin's
  /// stream index; without it no track command runs.
  ///
  /// Silo's issuers spell a payload more than one way, so each key the web
  /// and Android players read is taken: a seek's `position_seconds`,
  /// `position` or `seconds`, a volume's `volume` or `level` (0 to 1), and a
  /// track's `audio_track_index` / `subtitle_track_index` or `index`, which
  /// count as Silo does (an audio track's place in the version's audio
  /// tracks, a subtitle's combined index; -1 turns subtitles off). Only
  /// JSON numbers count: a quoted one is a malformed payload, not a value.
  @visibleForTesting
  static ServerWebSocketMessage? commandMessage(
    String name,
    Map payload, {
    int? Function(SiloTrackKind kind, int siloIndex)? streamIndex,
  }) {
    String? text(String key) {
      final value = payload[key];
      return value is String && value.trim().isNotEmpty ? value.trim() : null;
    }

    double? number(List<String> keys) {
      for (final key in keys) {
        final value = payload[key];
        if (value is num && value.isFinite) return value.toDouble();
      }
      return null;
    }

    int? whole(List<String> keys) {
      for (final key in keys) {
        final value = payload[key];
        if (value is int) return value;
        if (value is double && value.isFinite && value == value.truncate()) {
          return value.toInt();
        }
      }
      return null;
    }

    switch (name) {
      case 'pause':
        return const PlaystateMessage(command: 'Pause');
      case 'unpause':
        return const PlaystateMessage(command: 'Unpause');
      case 'play_pause':
        return const PlaystateMessage(command: 'PlayPause');
      case 'stop':
        return const PlaystateMessage(command: 'Stop');
      case 'seek':
        final seconds = number(const [
          'position_seconds',
          'position',
          'seconds',
        ]);
        if (seconds == null || seconds < 0) return null;
        final ticks = seconds * 10000000;
        // Past what a tick count holds exactly (and what round() can take on
        // the web) is no position at all.
        if (!ticks.isFinite || ticks > _maxTicks) return null;
        return PlaystateMessage(
          command: 'Seek',
          seekPositionTicks: ticks.round(),
        );
      case 'set_volume':
        final level = number(const ['volume', 'level']);
        if (level == null) return null;
        // Jellyfin's SetVolume is a percentage, and Moonfin reads a value
        // under 1 as a fraction of one, so a whole percent is sent.
        final percent = (level.clamp(0, 1) * 100).round();
        return GeneralCommandMessage(
          name: 'SetVolume',
          arguments: {'Volume': '$percent'},
        );
      case 'set_audio_track':
        final index = whole(const ['audio_track_index', 'index']);
        if (index == null || index < 0) return null;
        final stream = streamIndex?.call(SiloTrackKind.audio, index);
        if (stream == null) return null;
        return GeneralCommandMessage(
          name: 'SetAudioStreamIndex',
          arguments: {'Index': '$stream'},
        );
      case 'set_subtitle_track':
        final index = whole(const ['subtitle_track_index', 'index']);
        if (index == null || index < -1) return null;
        final stream = index == -1
            ? -1
            : streamIndex?.call(SiloTrackKind.subtitle, index);
        if (stream == null) return null;
        return GeneralCommandMessage(
          name: 'SetSubtitleStreamIndex',
          arguments: {'Index': '$stream'},
        );
      case 'display_message' || 'server_restarting' || 'server_shutting_down':
        final body = text('message') ?? text('title');
        if (body == null) return null;
        final title = text('message') == null ? null : text('title');
        return GeneralCommandMessage(
          name: 'DisplayMessage',
          arguments: {'Text': body, 'Header': ?title},
        );
      default:
        return null;
    }
  }

  /// The stream index of a track of the session [following] plays, read
  /// from the plan and source Moonfin keeps for it.
  static int? _playingStreamIndex(
    SiloPlaybackLifecycle following,
    SiloTrackKind kind,
    int siloIndex,
  ) {
    final session = SiloPlaybackSessions.of(
      following.client,
    )[following.sessionId];
    if (session == null) return null;
    return siloPlayerStreamIndex(session, kind, siloIndex);
  }

  /// Stops following the current session.
  void _close() {
    _generation++;
    // A command still running for the session that ended doesn't hold up
    // the next session's.
    _commands = Future.value();
    _following = null;
    _endpoint = null;
    _renewing = false;
    _gaveUp = false;
    _refused = false;
    _stableTimer?.cancel();
    _stableTimer = null;
    _retryTimer?.cancel();
    _retryTimer = null;
    _renewTimer?.cancel();
    _renewTimer = null;
    final channel = _channel;
    final sub = _channelSub;
    _channel = null;
    _channelSub = null;
    if (channel != null) _retire(channel, sub);
  }

  /// Closes [channel] once the commands still running on it have sent their
  /// result, or after [closeGrace].
  void _retire(WebSocketChannel channel, StreamSubscription? sub) {
    final running = List.of(_running.remove(channel) ?? const <Future<void>>{});
    unawaited(() async {
      if (running.isNotEmpty) {
        try {
          await Future.wait(running).timeout(closeGrace);
        } catch (_) {}
      }
      // Closed before the listener goes, so a frame already on its way is
      // still read.
      await _closeChannel(channel);
      await sub?.cancel();
    }());
  }

  Future<void> _closeChannel(WebSocketChannel? channel) async {
    if (channel == null) return;
    try {
      await channel.sink.close().timeout(const Duration(seconds: 5));
    } catch (_) {}
  }

  void _log(String message, [Object? error]) {
    if (error == null) {
      _logger.i(message);
    } else {
      _logger.w(message, error: error);
    }
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().network(
      message,
      level: error == null ? LogLevel.info : LogLevel.warning,
      error: error,
    );
  }

  /// Lets go of a session on [client]'s server (its login signed out). A
  /// session on another server keeps its lane.
  void forget(MediaServerClient client) {
    final following = _following;
    if (following == null) return;
    // Either may be the offline-aware wrapper around the Silo client.
    final silo = siloClientOf(client);
    if (identical(client, following.client) ||
        (silo != null && identical(silo, siloClientOf(following.client)))) {
      _close();
    }
  }

  void dispose() {
    if (_disposed) return;
    _close();
    _disposed = true;
    unawaited(_lifecycleSub.cancel());
  }
}
