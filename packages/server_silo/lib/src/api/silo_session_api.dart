import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import '../silo_kept_reads.dart';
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
  }) : _ownDeviceId = siloDeviceId(ownDeviceId),
       _ownDeviceIdRaw = ownDeviceId,
       _clock = clock ?? DateTime.now,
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
  /// retry of the same intent.
  static const unsettledLifetime = Duration(minutes: 2);

  static const _pageSize = 100;

  final SiloKeptReads<String, SiloSessionCommandCapabilities> _capabilities;
  final _lastSequence = <String, int>{};

  /// Per session, each intent whose last send left its outcome unknown.
  final _unsettled = <String, Map<String, _CommandIdentity>>{};

  /// Per session, whether the last listing showed it paused.
  final _lastPaused = <String, bool>{};

  /// Per session, the send in flight, so commands reach Silo in the order
  /// their sequences were allocated.
  final _sending = <String, Future<void>>{};

  /// Forgets what the previous login or profile was told: its actions, and
  /// the command identities it kept.
  void forget() {
    _capabilities.forget();
    _lastSequence.clear();
    _unsettled.clear();
    _lastPaused.clear();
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
      while (true) {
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
      _noteState(session['Id'] as String, row['is_paused'] == true);
      sessions.add(session);
    }
    return sessions;
  }

  /// A session whose play state changed since the last listing took a
  /// command, so its kept identities can't be retries any more.
  void _noteState(String sessionId, bool isPaused) {
    final previous = _lastPaused[sessionId];
    _lastPaused[sessionId] = isPaused;
    if (previous != null && previous != isPaused) _unsettled.remove(sessionId);
  }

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

    final deviceId = jsonText(row['device_id']);
    final client =
        jsonText(row['client_label']) ?? jsonText(row['client_name']);
    final runtime = row['file_duration'];
    final position = _positionSeconds(row, now: now, isPaused: isPaused);
    final itemId = jsonText(row['media_item_id']);
    final title = jsonText(row['media_title']);
    final poster = jsonText(row['poster_url']);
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
      'SupportsRemoteControl': playstate.isNotEmpty || commands.isNotEmpty,
      // Silo can't start playback on another device, so these sessions are
      // no cast target.
      'SupportsMediaControl': false,
      'SupportedCommands': commands,
      sessionPlaystateCommandsKey: playstate,
      if (hasMedia)
        'NowPlayingItem': {
          'Id': ?itemId,
          'Name': title ?? '',
          'SeriesName': ?jsonText(row['series_title']),
          'ParentIndexNumber': ?_int(row['season_number']),
          'IndexNumber': ?_int(row['episode_number']),
          if (runtime is num && runtime > 0)
            'RunTimeTicks': (runtime * _ticksPerSecond).round(),
          if (poster != null) sessionNowPlayingImageUrlKey: _absolute(poster),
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
  /// playback, when `command-capabilities` lists `terminate`. Unlike the
  /// other actions it isn't sequenced: its body is only the reason, and
  /// repeating it converges on the same revoked session.
  Future<void> terminate(String sessionId, {String? reason}) async {
    final capabilities = await commandCapabilities();
    if (!capabilities.has(_terminate)) {
      throw UnsupportedError('Silo does not take $_terminate here');
    }
    await _dio.post<dynamic>(
      '$_root/${Uri.encodeComponent(sessionId)}/$_terminate',
      data: {if (reason != null && reason.isNotEmpty) 'reason': reason},
    );
  }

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
  ]) {
    final previous = _sending[sessionId] ?? Future<void>.value();
    final send = previous
        .catchError((Object _) {})
        .then((_) => _sendNow(sessionId, action, body));
    final settled = send.catchError((Object _) {});
    _sending[sessionId] = settled;
    settled.then((_) {
      if (identical(_sending[sessionId], settled)) _sending.remove(sessionId);
    });
    return send;
  }

  Future<void> _sendNow(
    String sessionId,
    String action,
    Map<String, Object> body,
  ) async {
    final capabilities = await commandCapabilities();
    if (!capabilities.has(action)) {
      throw UnsupportedError('Silo does not take $action here');
    }
    final intent = '$action ${jsonEncode(body)}';
    final kept = _unsettled[sessionId]?.remove(intent);
    var identity =
        kept != null && _clock().difference(kept.at) < unsettledLifetime
        ? kept
        : _allocate(sessionId);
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
        );
      } on DioException catch (error) {
        final status = error.response?.statusCode;
        if (status == null || status >= 500) {
          (_unsettled[sessionId] ??= {})[intent] = identity;
          rethrow;
        }
        final latest = _latestSequenceOf(error);
        if (status != 409 || latest == null || stale >= maxStaleRetries) {
          rethrow;
        }
        _observe(sessionId, latest);
        identity = _allocate(sessionId);
        continue;
      }
      final receipt = asJsonMap(response.data);
      if (jsonText(receipt?['delivery']) == 'rejected') {
        throw SiloCommandRejected(action);
      }
      return;
    }
  }

  _CommandIdentity _allocate(String sessionId) {
    final previous = _lastSequence[sessionId] ?? 0;
    final now = _clock();
    final sequence = max(previous + 1, now.millisecondsSinceEpoch);
    if (sequence > maxSequence) {
      throw StateError("The session's command sequence is exhausted");
    }
    _lastSequence[sessionId] = sequence;
    return _CommandIdentity(_uuid(), sequence, now);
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

  String _absolute(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    final base = _dio.options.baseUrl;
    final trimmed = base.endsWith('/')
        ? base.substring(0, base.length - 1)
        : base;
    return path.startsWith('/') ? '$trimmed$path' : '$trimmed/$path';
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

class _CommandIdentity {
  _CommandIdentity(this.commandId, this.sequence, this.at);

  final String commandId;
  final int sequence;

  /// When it was allocated.
  final DateTime at;
}

/// Silo delivered a command, and the player answered that it won't do it (a
/// player without volume control, say).
class SiloCommandRejected implements Exception {
  SiloCommandRejected(this.action);

  final String action;

  @override
  String toString() => 'The player refused $action';
}
