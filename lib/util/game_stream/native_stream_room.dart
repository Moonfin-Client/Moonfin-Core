/// The station's collaboration socket, as far as a native player needs it.
///
/// The room page owns the players in a session: it lists who is in the room,
/// which gamepad slots each person holds, and lets the host drag a slot from
/// its tray onto someone (the broker's `webstation_broker/room.py`). A native
/// player has no room page, so this speaks the same socket for the one thing
/// the stream needs: a controller seat starts with a single gamepad slot, so a
/// client with two pads widens its own seat with `assign_slot`, the frame the
/// room page sends for a drag.
///
/// The wire, from the broker's room handler: the socket is
/// `ws[s]://{host}{route}/ws/room?token=…`; a `state_update` frame carries
/// `viewers`, each with `publicId`, `permission` and `slot`; only the
/// controller may send `assign_slot` (`viewer_public_id`, one-based `slot`).
library;

import 'dart:async';
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

import 'native_stream_diag.dart';
import 'selkies_signaling.dart';

/// The gamepad slots the station presents; a member's `slot` names some of
/// them, one-based.
const int roomGamepadSlots = 4;

/// A socket under the station page [roomUrl] names: `ws[s]://{host}{route}`
/// followed by [path]. A recorded port of 0 is the reverse proxy's default
/// port, not a real one.
Uri stationSocketUri(String roomUrl, String path) {
  final uri = Uri.parse(roomUrl);
  final scheme = uri.scheme == 'https' ? 'wss' : 'ws';
  final route = uri.path.replaceFirst(RegExp(r'/+$'), '');
  final host = uri.port == 0 ? uri.host : uri.authority;
  return Uri.parse('$scheme://$host$route$path');
}

/// One member of the room, as the station's `state_update` reports it.
class RoomMember {
  const RoomMember({
    required this.publicId,
    this.permission = 'participant',
    this.slots = const [],
  });

  /// The non-sensitive id other members name this seat by. A seat's token is
  /// a credential and is never broadcast.
  final String publicId;

  /// `controller`, `participant` or `readonly`.
  final String permission;

  /// The one-based gamepad slots this member holds, in slot order.
  final List<int> slots;

  bool get isController => permission == 'controller';
}

/// The room's membership and the gamepad slots in play.
class RoomRoster {
  const RoomRoster(this.members);

  final List<RoomMember> members;

  /// The controller's seat, or null when the state names none. The stream
  /// always joins as the controller (its HELLO's `client_type`), so this is
  /// the stream's own seat.
  RoomMember? get controller {
    for (final member in members) {
      if (member.isController) return member;
    }
    return null;
  }
}

/// One connection to the room's collaboration socket.
///
/// A connection is opened for what it has to do and closed again: while it is
/// open this client is the controller's room presence, and a browser tab
/// holding the same seat stops receiving the room's broadcasts, so the stream
/// does not keep one alive when it has nothing to ask.
class NativeStreamRoom {
  NativeStreamRoom(
    this.roomUrl,
    this.token, {
    this.timeout = const Duration(seconds: 8),
  });

  /// The room URL, as RomM's stream state reports it (the station's SPA entry
  /// point, e.g. `/s1/`); the room's own path is derived from it.
  final String roomUrl;

  /// The session token the room URL carries; the socket authenticates with it.
  final String? token;

  /// How long a call waits for the station to answer.
  final Duration timeout;

  WebSocketChannel? _channel;
  StreamSubscription<Object?>? _sub;
  final StreamController<RoomRoster> _states =
      StreamController<RoomRoster>.broadcast();
  RoomRoster? _roster;
  final Set<Completer<RoomRoster?>> _pending = {};

  /// `ws[s]://{host}{route}/ws/room?token=…`, the room's collaboration
  /// socket.
  Uri get socketUrl => stationSocketUri(roomUrl, '/ws/room')
      .replace(queryParameters: {'token': token});

  /// Widens the stream's own seat until it holds [pads] gamepad slots and
  /// returns the slots it holds afterwards, or null when the room did not
  /// answer. Slots another member holds are left alone; the host can move
  /// those from the room page instead.
  Future<List<int>?> widenTo(int pads) async {
    final wanted = pads.clamp(0, roomGamepadSlots);
    if (!_open()) return null;
    final first = await _until((state) => state.controller != null);
    final me = first?.controller;
    if (me == null) return null;
    if (me.slots.length >= wanted) return me.slots;
    final held = {for (final member in first!.members) ...member.slots};
    var asked = 0;
    for (var slot = 1;
        slot <= roomGamepadSlots && me.slots.length + asked < wanted;
        slot++) {
      if (held.contains(slot)) continue;
      _send({
        'action': 'assign_slot',
        'viewer_public_id': me.publicId,
        'slot': slot,
      });
      asked++;
    }
    // Every other slot is someone else's: there is nothing to wait for, and
    // the seat keeps what it has. The host can free one from the room page.
    if (asked == 0) return me.slots;
    // The seat gets what was free, which may be fewer slots than pads.
    final target = me.slots.length + asked;
    final after = await _until(
      (state) => (state.controller?.slots.length ?? 0) >= target,
    );
    return after?.controller?.slots;
  }

  /// Ends the connection. The room notices this client's presence go.
  Future<void> close() async {
    final sub = _sub;
    final channel = _channel;
    _end();
    await sub?.cancel();
    await channel?.sink.close();
    await _states.close();
  }

  /// Connects, unless already connected. False when the URL has no token to
  /// authenticate with.
  bool _open() {
    final token = this.token;
    if (token == null || token.isEmpty) return false;
    if (_channel != null) return true;
    diag('room: $socketUrl');
    final channel = _channel = WebSocketChannel.connect(socketUrl);
    // A failed connect is reported on ready as well as on the stream; the
    // stream's onError cleans up, so ready's copy is only observed here, or
    // Dart would report it as unhandled.
    unawaited(channel.ready.catchError((Object _) {}));
    _sub = channel.stream.listen(
      _onFrame,
      onError: (Object e) {
        diag('room: connection failed: $e');
        _end();
      },
      onDone: _end,
    );
    return true;
  }

  void _send(Map<String, Object?> frame) {
    final channel = _channel;
    if (channel == null) return;
    diag('room out: $frame');
    channel.sink.add(jsonEncode(frame));
  }

  /// The first roster, now or later, that [accept] takes, or null when the
  /// station goes quiet. A state that already satisfies [accept] answers
  /// without waiting, so a frame that lands before the call is not missed.
  Future<RoomRoster?> _until(bool Function(RoomRoster) accept) async {
    final now = _roster;
    if (now != null && accept(now)) return now;
    if (_channel == null) return null;
    final answer = Completer<RoomRoster?>();
    _pending.add(answer);
    final timer = Timer(timeout, () {
      if (!answer.isCompleted) answer.complete(null);
    });
    final sub = _states.stream.listen((state) {
      if (accept(state) && !answer.isCompleted) answer.complete(state);
    });
    try {
      return await answer.future;
    } finally {
      timer.cancel();
      _pending.remove(answer);
      await sub.cancel();
    }
  }

  void _onFrame(Object? frame) {
    if (frame is! String) return;
    final Object? decoded;
    try {
      decoded = jsonDecode(frame);
    } on FormatException {
      return;
    }
    if (decoded is! Map<String, Object?>) return;
    if (decoded['type'] != 'state_update') return;
    final viewers = decoded['viewers'];
    if (viewers is! List) return;
    final state = RoomRoster([
      for (final viewer in viewers)
        if (viewer is Map) _member(viewer.cast<String, Object?>()),
    ]);
    _roster = state;
    diag('room: ${[
      for (final member in state.members)
        '${member.publicId}[${member.slots.join(',')}]',
    ].join(' ')}');
    if (!_states.isClosed) _states.add(state);
  }

  RoomMember _member(Map<String, Object?> viewer) {
    final id = viewer['publicId'];
    final permission = viewer['permission'];
    return RoomMember(
      publicId: id is String ? id : '',
      permission: permission is String ? permission : 'participant',
      slots: slotsOf(viewer['slot']),
    );
  }

  /// Drops the connection and its roster, and ends every wait still in
  /// flight, so a socket that closed answers at once instead of leaving its
  /// caller to its timeout.
  void _end() {
    _channel = null;
    _sub = null;
    _roster = null;
    for (final pending in _pending.toList()) {
      if (!pending.isCompleted) pending.complete(null);
    }
    _pending.clear();
  }
}
