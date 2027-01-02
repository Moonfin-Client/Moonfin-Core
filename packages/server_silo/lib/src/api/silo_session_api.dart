import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import '../silo_kept_reads.dart';
import '../silo_session_interceptor.dart';
import 'silo_unsupported.dart';

/// What `GET /admin/sessions/command-capabilities` says this login may send.
class SiloSessionCommandCapabilities {
  const SiloSessionCommandCapabilities({
    required this.available,
    required this.actions,
  });

  factory SiloSessionCommandCapabilities.fromJson(Map<String, dynamic> json) {
    final actions = json['actions'];
    return SiloSessionCommandCapabilities(
      available: json['available'] == true,
      actions: {
        if (actions is List)
          for (final action in actions) ?jsonText(action),
      },
    );
  }

  static const none = SiloSessionCommandCapabilities(
    available: false,
    actions: {},
  );

  /// [none], for a login Silo refused. It isn't kept, so a switch to an
  /// administrator sees their actions straight away. Not const, so it stays
  /// a distinct instance from [none].
  static final _refused = SiloSessionCommandCapabilities(
    available: false,
    actions: const {},
  );

  /// Whether sequenced commands can be dispatched from this server.
  final bool available;

  /// The actions the server takes, by Silo name (`pause`, `resume`, `stop`,
  /// `message`, `terminate`, and newer ones such as `seek` or `set_volume`).
  /// Names Moonfin doesn't know are kept and ignored.
  final Set<String> actions;

  bool has(String action) => actions.contains(action);

  bool get any => actions.isNotEmpty;
}

/// Other devices' playback on Silo, for Moonfin's remote control.
///
/// Silo has no Jellyfin-style Sessions API. An administrator reads live
/// playback from `GET /admin/sessions` and sends sequenced commands to one
/// session through `POST /admin/sessions/{id}/{action}`, the actions
/// `command-capabilities` lists. Sessions come back in Jellyfin's shape with
/// [sessionPlaystateCommandsKey] naming the playstate commands each one takes,
/// so the remote shows only those. A login that isn't an administrator sees
/// no sessions.
///
/// A command's receipt only says Silo handed it to the player's control lane,
/// not that the player did it: a player may refuse one (Silo's Android and
/// Apple players take no volume), so the remote shows what the next listing
/// reports rather than claiming success.
class SiloSessionApi implements SessionApi {
  SiloSessionApi(
    this._dio, {
    required String ownDeviceId,
    DateTime Function()? clock,
    Random? random,
    int Function()? identity,
  }) : _ownDeviceId = siloDeviceId(ownDeviceId),
       _ownDeviceIdRaw = ownDeviceId,
       _clock = clock ?? DateTime.now,
       _identity = identity,
       _random = random ?? Random.secure(),
       _capabilities = SiloKeptReads(
         lifetime: capabilitiesLifetime,
         keep: (answer) =>
             !identical(answer, SiloSessionCommandCapabilities._refused),
         clock: clock,
       );

  final Dio _dio;

  /// This device's id as Silo stores it, and as Moonfin knows it, so this
  /// device's own playback is recognised the same way as on Jellyfin.
  final String? _ownDeviceId;
  final String _ownDeviceIdRaw;

  final DateTime Function() _clock;
  final Random _random;

  /// The login and profile requests go out as ([SiloSession.identity]), so a
  /// command queued for one isn't sent as another.
  final int Function()? _identity;

  /// Bumped by [forget], so a command queued before it isn't sent after.
  var _generation = 0;

  static const _root = '/api/v2/admin/sessions';

  /// How long [commandCapabilities] reuses an answer.
  static const capabilitiesLifetime = Duration(minutes: 5);

  /// The largest sequence Silo accepts (2^53-1).
  static const maxSequence = 9007199254740991;

  /// The header a stale refusal carries the session's latest sequence in.
  static const latestSequenceHeader = 'x-silo-latest-sequence';

  /// How many stale refusals one command allocates past before giving up.
  static const maxStaleRetries = 3;

  /// How long a command whose outcome is unknown keeps its identity for a
  /// retry of the same intent, counted from when that outcome became unknown.
  static const unsettledLifetime = Duration(minutes: 2);

  /// How close a listed position has to be to a kept seek's target for the
  /// listing to show that seek happened.
  static const seekLandedWithin = 5.0;

  /// How long a command waits for Silo's receipt. Well inside
  /// [unsettledLifetime], so a retry after it times out reuses the identity.
  static const commandTimeout = Duration(seconds: 30);

  static const _pageSize = 100;

  /// The most pages [getSessions] reads, so a server that never says it's
  /// done can't keep the remote loading.
  static const maxPages = 50;

  final SiloKeptReads<String, SiloSessionCommandCapabilities> _capabilities;
  final _lastSequence = <String, int>{};

  /// Per session, each intent whose last send left its outcome unknown.
  final _unsettled = <String, Map<String, _CommandIdentity>>{};

  /// Per session, the play state the last listing showed.
  final _lastState = <String, _ListedState>{};

  /// Per session, the send in flight, so commands reach Silo in the order
  /// their sequences were allocated.
  final _sending = <String, Future<void>>{};

  /// Forgets what the previous login or profile was told: its actions, and
  /// the command identities it kept. Commands still queued for it fail with
  /// [SiloLoginChanged] instead of going out as whoever comes next.
  void forget() {
    _generation++;
    _capabilities.forget();
    _lastSequence.clear();
    _unsettled.clear();
    _lastState.clear();
  }

  /// `GET /admin/sessions/command-capabilities`. A login that isn't an
  /// administrator (403) and a server without it (404) have none.
  Future<SiloSessionCommandCapabilities> commandCapabilities({
    bool refresh = false,
  }) => _capabilities.get('commands', () async {
    try {
      final response = await _dio.get<dynamic>('$_root/command-capabilities');
      final json = asJsonMap(response.data);
      return json == null
          ? SiloSessionCommandCapabilities.none
          : SiloSessionCommandCapabilities.fromJson(json);
    } on DioException catch (error) {
      if (_isRefusal(error)) return SiloSessionCommandCapabilities._refused;
      rethrow;
    }
  }, refresh: refresh);

  /// Moonfin reports what it can do over Silo's playback control socket
  /// instead, so there is nothing to send.
  @override
  Future<void> reportCapabilities(Map<String, dynamic> capabilities) async {}

  /// Every live session, read page by page until Silo says there are no
  /// more. Only an administrator gets any, and an administrator controls
  /// every session, so [controllableByUserId] leaves none out.
  /// [activeWithinSeconds] keeps the sessions Silo updated that recently.
  @override
  Future<List<Map<String, dynamic>>> getSessions({
    String? controllableByUserId,
    int? activeWithinSeconds,
  }) async {
    final capabilities = await commandCapabilities();
    if (!capabilities.available || !capabilities.any) return const [];
    final rows = <Map<String, dynamic>>[];
    final seenCursors = <String>{};
    String? cursor;
    try {
      for (var page = 0; page < maxPages; page++) {
        final response = await _dio.get<dynamic>(
          _root,
          queryParameters: {'limit': _pageSize, 'cursor': ?cursor},
        );
        final json = asJsonMap(response.data);
        for (final raw in json?['items'] as List? ?? const []) {
          if (asJsonMap(raw) case final row?) rows.add(row);
        }
        final pageInfo = asJsonMap(json?['page']);
        cursor = jsonText(pageInfo?['next_cursor']);
        final hasMore = pageInfo?['has_more'] != false;
        if (!hasMore || cursor == null || !seenCursors.add(cursor)) break;
      }
    } on DioException catch (error) {
      if (_isRefusal(error)) return const [];
      rethrow;
    }
    final now = _clock();
    final activeSince = activeWithinSeconds == null
        ? null
        : now.subtract(Duration(seconds: activeWithinSeconds));
    final sessions = <Map<String, dynamic>>[];
    for (final row in rows) {
      if (activeSince != null) {
        final updated = DateTime.tryParse(jsonText(row['updated_at']) ?? '');
        if (updated != null && updated.isBefore(activeSince)) continue;
      }
      final session = sessionFromSilo(row, capabilities, now: now);
      if (session == null) continue;
      _noteState(
        session['Id'] as String,
        _ListedState(
          isPaused: row['is_paused'] == true,
          position: row['position_seconds'],
          positionAt: jsonText(row['position_updated_at']),
        ),
      );
      sessions.add(session);
    }
    return sessions;
  }

  /// Drops the kept identities a change since the last listing shows were
  /// overtaken: a pause or resume once the paused state flipped, a seek once
  /// the reported position moved to near its target (ordinary progress
  /// elsewhere doesn't say it landed). A retry of those is a new intent.
  /// Others (a message, say) leave no trace in the listing, so they're kept
  /// until they expire or another command goes out.
  void _noteState(String sessionId, _ListedState state) {
    final previous = _lastState[sessionId];
    _lastState[sessionId] = state;
    final kept = _unsettled[sessionId];
    if (previous == null || kept == null) return;
    final paused = previous.isPaused != state.isPaused;
    final moved =
        previous.position != state.position ||
        previous.positionAt != state.positionAt;
    kept.removeWhere(
      (_, identity) => switch (identity.action) {
        _pause || _resume => paused,
        _seek => moved && _landed(identity.target, state.position),
        _ => false,
      },
    );
    if (kept.isEmpty) _unsettled.remove(sessionId);
  }

  static bool _landed(double? target, Object? position) =>
      target == null ||
      position is! num ||
      (position - target).abs() <= seekLandedWithin;

  /// [row] from `GET /admin/sessions` in the shape Moonfin's remote reads, or
  /// null without a session id. Visible for tests.
  Map<String, dynamic>? sessionFromSilo(
    Map<String, dynamic> row,
    SiloSessionCommandCapabilities capabilities, {
    required DateTime now,
  }) {
    final id = jsonText(row['session_id']);
    if (id == null) return null;
    final lane = row['has_playback_control'] == true;
    final isPaused = row['is_paused'] == true;

    // Everything but stop goes to the player's control lane; stop also works
    // without one (the server ends the session).
    final playstate = <String>[
      if (lane && capabilities.has(_pause)) 'Pause',
      if (lane && capabilities.has(_resume)) 'Unpause',
      if (lane && capabilities.has(_seek)) 'Seek',
      if (capabilities.has(_stop)) 'Stop',
    ];
    final commands = <String>[
      if (lane && capabilities.has(_message)) 'DisplayMessage',
      if (lane && capabilities.has(_setVolume)) 'SetVolume',
    ];
    final canTerminate = capabilities.has(_terminate);

    final deviceId = jsonText(row['device_id']);
    final client =
        jsonText(row['client_label']) ?? jsonText(row['client_name']);
    final runtime = row['file_duration'];
    final position = _positionSeconds(row, now: now, isPaused: isPaused);
    final itemId = jsonText(row['media_item_id']);
    final title = jsonText(row['media_title']);
    final poster = _onServer(jsonText(row['poster_url']));
    final hasMedia = itemId != null || title != null;

    return {
      'Id': id,
      // The server's address: Silo's sessions name no server id, and the
      // admin sheet only checks one is there.
      'ServerId': _dio.options.baseUrl,
      // This device's own playback, as Moonfin knows its id, so the remote
      // leaves it out as it does on Jellyfin.
      'DeviceId': deviceId != null && deviceId == _ownDeviceId
          ? _ownDeviceIdRaw
          : deviceId,
      'UserName':
          jsonText(row['profile_name']) ?? jsonText(row['username']) ?? '',
      'Client': ?client,
      'DeviceName':
          jsonText(row['device_platform']) ??
          jsonText(row['client_name']) ??
          client,
      'ApplicationVersion': ?jsonText(row['client_version']),
      'SupportsRemoteControl':
          playstate.isNotEmpty || commands.isNotEmpty || canTerminate,
      // Silo can't start playback on another device, so these sessions are
      // no cast target.
      'SupportsMediaControl': false,
      'SupportedCommands': commands,
      sessionPlaystateCommandsKey: playstate,
      sessionCanTerminateKey: canTerminate,
      if (hasMedia)
        'NowPlayingItem': {
          'Id': ?itemId,
          'Name': title ?? '',
          'SeriesName': ?jsonText(row['series_title']),
          'ParentIndexNumber': ?_int(row['season_number']),
          'IndexNumber': ?_int(row['episode_number']),
          if (runtime is num && runtime > 0)
            'RunTimeTicks': (runtime * _ticksPerSecond).round(),
          sessionNowPlayingImageUrlKey: ?poster,
        },
      'PlayState': {
        'IsPaused': isPaused,
        'CanSeek': lane && capabilities.has(_seek),
        // Silo's listing carries no volume, so a level shown would be a guess.
        sessionReportsVolumeKey: false,
        if (position != null)
          'PositionTicks': (position * _ticksPerSecond).round(),
      },
    };
  }

  @override
  Future<void> sendPlayStateCommand(
    String sessionId,
    String command, {
    int? seekPositionTicks,
  }) async {
    switch (command) {
      case 'Pause':
        return _send(sessionId, _pause);
      case 'Unpause':
        return _send(sessionId, _resume);
      case 'Stop':
        return _send(sessionId, _stop);
      case 'Seek':
        final ticks = seekPositionTicks;
        if (ticks == null || ticks < 0) {
          throw ArgumentError.value(
            seekPositionTicks,
            'seekPositionTicks',
            'A seek needs a position',
          );
        }
        return _send(sessionId, _seek, {
          'position_seconds': ticks / _ticksPerSecond,
        });
    }
    throw UnsupportedError(
      'SessionApi.sendPlayStateCommand($command) is not supported on Silo',
    );
  }

  @override
  Future<void> sendMessage(
    String sessionId,
    String text, {
    String? header,
    int? timeoutMs,
  }) => _send(sessionId, _message, {
    'message': text,
    if (header != null && header.trim().isNotEmpty) 'title': header.trim(),
  });

  @override
  Future<void> sendGeneralCommand(
    String sessionId,
    String commandName, {
    Map<String, String>? arguments,
  }) async {
    switch (commandName) {
      case 'DisplayMessage':
        final text = arguments?['Text'] ?? '';
        return sendMessage(sessionId, text, header: arguments?['Header']);
      case 'SetVolume':
        final level = num.tryParse(arguments?['Volume'] ?? '');
        if (level == null) {
          throw ArgumentError.value(arguments, 'arguments', 'No Volume');
        }
        return _send(sessionId, _setVolume, {
          'volume': (level / 100).clamp(0.0, 1.0),
        });
    }
    throw UnsupportedError(
      'SessionApi.sendGeneralCommand($commandName) is not supported on Silo',
    );
  }

  @override
  Future<void> sendPlayCommand(
    String sessionId, {
    required String playCommand,
    required List<String> itemIds,
    int? startPositionTicks,
    String? mediaSourceId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startIndex,
  }) async => siloUnsupported(
    'SessionApi',
    Invocation.method(#sendPlayCommand, [sessionId]),
  );

  /// `POST /admin/sessions/{id}/terminate`: ends the session and revokes its
  /// playback, when `command-capabilities` lists `terminate`. It waits for
  /// any command still on its way to the session, but unlike them it isn't
  /// sequenced: its body is only the reason, and repeating it converges on
  /// the same revoked session.
  @override
  Future<void> terminateSession(String sessionId, {String? reason}) =>
      _enqueue(sessionId, (stamp) async {
        await _requireAction(_terminate, stamp);
        await _dio.post<dynamic>(
          '$_root/${Uri.encodeComponent(sessionId)}/$_terminate',
          data: {if (reason != null && reason.isNotEmpty) 'reason': reason},
          options: _commandOptions(stamp),
        );
      });

  /// Sends one sequenced [action], after any command still on its way to
  /// the same session. Repeating a command whose answer left the outcome
  /// unknown (a 5xx or no answer) sends the same identity, so Silo replays
  /// its receipt instead of applying it twice. A stale refusal raises the
  /// session's floor to the latest sequence and allocates above it, up to
  /// [maxStaleRetries] times. A receipt saying the player refused it throws
  /// [SiloCommandRejected].
  Future<void> _send(
    String sessionId,
    String action, [
    Map<String, Object> body = const {},
  ]) => _enqueue(sessionId, (stamp) => _sendNow(sessionId, action, body, stamp));

  /// Runs [run] once everything queued before it for [sessionId] settles,
  /// failing with [SiloLoginChanged] instead if the login or profile it was
  /// queued under is gone by then.
  Future<void> _enqueue(
    String sessionId,
    Future<void> Function(_Stamp stamp) run,
  ) {
    final stamp = _stampNow();
    final previous = _sending[sessionId] ?? Future<void>.value();
    final send = previous.catchError((Object _) {}).then((_) {
      _checkCurrent(stamp);
      return run(stamp);
    });
    final settled = send.catchError((Object _) {});
    _sending[sessionId] = settled;
    settled.then((_) {
      if (identical(_sending[sessionId], settled)) _sending.remove(sessionId);
    });
    return send;
  }

  _Stamp _stampNow() => (generation: _generation, identity: _identity?.call());

  bool _isCurrent(_Stamp stamp) =>
      stamp.generation == _generation && stamp.identity == _identity?.call();

  void _checkCurrent(_Stamp stamp) {
    if (!_isCurrent(stamp)) throw SiloLoginChanged();
  }

  /// Holds the request to the identity it was queued under, and gives up on
  /// a receipt well before a kept identity would expire.
  Options _commandOptions(_Stamp stamp) => Options(
    receiveTimeout: commandTimeout,
    extra: {if (stamp.identity != null) siloIdentityExtra: stamp.identity},
  );

  Future<void> _requireAction(String action, _Stamp stamp) async {
    final capabilities = await commandCapabilities();
    _checkCurrent(stamp);
    if (!capabilities.has(action)) {
      throw UnsupportedError('Silo does not take $action here');
    }
  }

  Future<void> _sendNow(
    String sessionId,
    String action,
    Map<String, Object> body,
    _Stamp stamp,
  ) async {
    await _requireAction(action, stamp);
    final intent = '$action ${jsonEncode(body)}';
    // Any other command (another action, or the same one with a different
    // body) overtakes whatever was meant before, as Silo's web client does,
    // so an earlier unknown outcome can't be retried any more: only the
    // same command, sent again with nothing in between, reuses its identity.
    final kept = _unsettled.remove(sessionId)?[intent];
    var identity =
        kept != null && _clock().difference(kept.at) < unsettledLifetime
        ? kept
        : _allocate(sessionId, action);
    for (var stale = 0; ; stale++) {
      final Response<dynamic> response;
      try {
        response = await _dio.post<dynamic>(
          '$_root/${Uri.encodeComponent(sessionId)}/$action',
          data: {
            'command_id': identity.commandId,
            'sequence': identity.sequence,
            ...body,
          },
          options: _commandOptions(stamp),
        );
      } on DioException catch (error) {
        // Whatever happened belongs to a login that's gone: keep nothing.
        if (!_isCurrent(stamp)) rethrow;
        final status = error.response?.statusCode;
        if (status == null || status >= 500) {
          (_unsettled[sessionId] ??= {})[intent] = identity.unsettledAt(
            _clock(),
            target: (body['position_seconds'] as num?)?.toDouble(),
          );
          rethrow;
        }
        final latest = _latestSequenceOf(error);
        if (status != 409 || latest == null || stale >= maxStaleRetries) {
          rethrow;
        }
        _observe(sessionId, latest);
        identity = _allocate(sessionId, action);
        continue;
      }
      final receipt = asJsonMap(response.data);
      if (jsonText(receipt?['delivery']) == 'rejected') {
        throw SiloCommandRejected(action);
      }
      return;
    }
  }

  _CommandIdentity _allocate(String sessionId, String action) {
    final previous = _lastSequence[sessionId] ?? 0;
    final now = _clock();
    final sequence = max(previous + 1, now.millisecondsSinceEpoch);
    if (sequence > maxSequence) {
      throw StateError("The session's command sequence is exhausted");
    }
    _lastSequence[sessionId] = sequence;
    return _CommandIdentity(action, _uuid(), sequence, now);
  }

  void _observe(String sessionId, int latest) {
    if (latest > (_lastSequence[sessionId] ?? 0)) {
      _lastSequence[sessionId] = latest;
    }
  }

  static int? _latestSequenceOf(DioException error) {
    final raw = error.response?.headers.value(latestSequenceHeader);
    final latest = int.tryParse(raw?.trim() ?? '');
    return latest != null && latest > 0 && latest <= maxSequence
        ? latest
        : null;
  }

  /// A random (version 4) UUID.
  String _uuid() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  /// Where the player is now: the reported position, advanced by the time
  /// since it was observed while the session plays.
  static double? _positionSeconds(
    Map<String, dynamic> row, {
    required DateTime now,
    required bool isPaused,
  }) {
    final position = row['position_seconds'];
    if (position is! num) return null;
    var seconds = position.toDouble();
    final observed = DateTime.tryParse(
      jsonText(row['position_updated_at']) ?? '',
    );
    if (!isPaused && observed != null) {
      final elapsed = now.difference(observed);
      if (elapsed > Duration.zero) {
        seconds += elapsed.inMilliseconds / 1000;
      }
    }
    final duration = row['file_duration'];
    if (duration is num && duration > 0) {
      seconds = min(seconds, duration.toDouble());
    }
    return seconds;
  }

  /// [path] as an absolute URL on this server, or null when it names
  /// another origin: a session's poster is only loaded from the server it
  /// came from.
  String? _onServer(String? path) {
    if (path == null) return null;
    final base = Uri.tryParse(_dio.options.baseUrl);
    final url = Uri.tryParse(path);
    if (base == null || url == null) return null;
    if (!url.hasScheme && !url.hasAuthority) {
      final trimmed = _dio.options.baseUrl.endsWith('/')
          ? _dio.options.baseUrl.substring(0, _dio.options.baseUrl.length - 1)
          : _dio.options.baseUrl;
      return path.startsWith('/') ? '$trimmed$path' : '$trimmed/$path';
    }
    final sameOrigin =
        url.scheme == base.scheme &&
        url.host.toLowerCase() == base.host.toLowerCase() &&
        url.port == base.port;
    return sameOrigin ? path : null;
  }

  static int? _int(Object? value) => value is num ? value.toInt() : null;

  static bool _isRefusal(DioException error) {
    final status = error.response?.statusCode;
    return status == 403 || status == 404;
  }

  static const _ticksPerSecond = 10000000;

  static const _pause = 'pause';
  static const _resume = 'resume';
  static const _stop = 'stop';
  static const _message = 'message';
  static const _seek = 'seek';
  static const _setVolume = 'set_volume';
  static const _terminate = 'terminate';
}

typedef _Stamp = ({int generation, int? identity});

class _ListedState {
  const _ListedState({
    required this.isPaused,
    required this.position,
    required this.positionAt,
  });

  final bool isPaused;
  final Object? position;
  final String? positionAt;
}

class _CommandIdentity {
  _CommandIdentity(
    this.action,
    this.commandId,
    this.sequence,
    this.at, [
    this.target,
  ]);

  final String action;
  final String commandId;
  final int sequence;

  /// When it was allocated, or when its outcome became unknown.
  final DateTime at;

  /// Where a seek was going, in seconds.
  final double? target;

  _CommandIdentity unsettledAt(DateTime at, {double? target}) =>
      _CommandIdentity(action, commandId, sequence, at, target);
}

/// The login or profile changed while a command waited to go out, so it
/// wasn't sent.
class SiloLoginChanged implements Exception {
  @override
  String toString() => 'The Silo login changed before the command was sent';
}

/// Silo delivered a command, and the player answered that it won't do it (a
/// player without volume control, say).
class SiloCommandRejected implements Exception {
  SiloCommandRejected(this.action);

  final String action;

  @override
  String toString() => 'The player refused $action';
}
