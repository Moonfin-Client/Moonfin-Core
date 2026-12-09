/// The station's collaboration socket, as far as a native player needs it.
///
/// The room page owns the players in a session: it lists who is in the room,
/// which gamepad slots each person holds, and lets the host drag a slot from
/// its tray onto someone (the broker's `webstation_broker/room.py`). A native
/// player has no room page, so this speaks the same socket for it.
///
/// Today the stream uses one piece of that surface: a controller seat starts
/// with a single gamepad slot, so a client with two pads widens its own seat
/// with `assign_slot`, the frame the room page sends for a drag. The roster
/// and [NativeStreamRoom.assign] / [NativeStreamRoom.release] are the rest of
/// it, for the start+select menu to show the room and hand pads out later.
///
/// The wire, from the broker's room handler: the socket is
/// `ws[s]://{host}{route}/ws/room?token=…`; a `state_update` frame carries
/// `viewers`, each with `publicId`, `username`, `permission`, `slot` and
/// `online`; only the controller may send `assign_slot`
/// (`viewer_public_id`, one-based `slot`) or `release_slot` (`slot`). Slots
/// can only be held by one member, so assigning a held slot moves it.
library;

import 'dart:async';
import 'dart:convert';

import 'package:web_socket_channel/web_socket_channel.dart';

import 'native_stream_diag.dart';
import 'selkies_signaling.dart';

/// The gamepad slots the station presents; a member's `slot` names some of
/// them, one-based.
const int roomGamepadSlots = 4;

/// One member of the room, as the station's `state_update` reports it.
class RoomMember {
  const RoomMember({
    required this.publicId,
    this.username,
    this.permission = 'participant',
    this.slots = const [],
    this.online = true,
  });

  /// The non-sensitive id other members name this seat by. A seat's token is
  /// a credential and is never broadcast.
  final String publicId;

  final String? username;

  /// `controller`, `participant` or `readonly`.
  final String permission;

  /// The one-based gamepad slots this member holds, in slot order.
  final List<int> slots;

  /// Whether the member's own socket is connected right now.
  final bool online;

  /// The host, the one member who can manage the room.
  bool get isController => permission == 'controller';

  /// Whether this member can be handed a gamepad; a read-only spectator's
  /// seat drives nothing.
  bool get takesPads => permission != 'readonly';

  /// The name the room UI shows.
  String get label => username ?? (isController ? 'Controller' : 'Viewer');
}

/// The room's membership and the gamepad slots in play.
class RoomRoster {
  const RoomRoster(this.members);

  final List<RoomMember> members;

  /// The host's seat, or null when the state names none.
  RoomMember? get controller {
    for (final member in members) {
      if (member.isController) return member;
    }
    return null;
  }

  /// The member with [publicId], or null when it is not in the room.
  RoomMember? member(String publicId) {
    for (final member in members) {
      if (member.publicId == publicId) return member;
    }
    return null;
  }

  /// Every slot someone holds, whoever it is.
  Set<int> get heldSlots => {
        for (final member in members) ...member.slots,
      };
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
  final StreamController<RoomRoster> _updates =
      StreamController<RoomRoster>.broadcast();
  RoomRoster? _roster;
  final Set<Completer<RoomRoster?>> _pending = {};

  /// `ws[s]://{host}{route}/ws/room?token=…`, the room's collaboration
  /// socket.
  Uri get socketUrl {
    final uri = Uri.parse(roomUrl);
    final scheme = uri.scheme == 'https' ? 'wss' : 'ws';
    final path = uri.path.replaceFirst(RegExp(r'/+$'), '');
    final host = uri.port == 0 ? uri.host : uri.authority;
    return Uri.parse('$scheme://$host$path/ws/room')
        .replace(queryParameters: {'token': token});
  }

  /// Whether [open] has run and [close] has not.
  bool get isOpen => _channel != null;

  /// The latest room state, empty until the station sends one.
  RoomRoster get roster => _roster ?? const RoomRoster([]);

  /// States that follow the one [open] returned, for a menu that stays open
  /// while people come and go.
  Stream<RoomRoster> get updates => _updates.stream;

  /// Connects and resolves with the room's first state, or null when the
  /// station does not answer. The connection stays open for [assign] and
  /// [release], and keeps [updates] current, until [close].
  Future<RoomRoster?> open() async {
    final token = this.token;
    if (token == null || token.isEmpty) return null;
    if (isOpen) return _until((_) => true);
    diag('room: $socketUrl');
    final channel = WebSocketChannel.connect(socketUrl);
    _channel = channel;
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
    return _until((_) => true);
  }

  /// Widens this client's own seat until it holds [pads] gamepad slots and
  /// returns the slots it holds afterwards, or null when the room did not
  /// answer. Slots another member holds are left alone; the host can move
  /// those from the room menu instead.
  Future<List<int>?> widenTo(int pads) async {
    final wanted = pads.clamp(0, roomGamepadSlots);
    if (!isOpen && await open() == null) return null;
    final first = await _until((state) => state.controller != null);
    final me = first?.controller;
    if (me == null) return null;
    if (me.slots.length >= wanted) return me.slots;
    final others = {
      for (final member in first!.members)
        if (member.publicId != me.publicId) ...member.slots,
    };
    final mine = me.slots.toSet();
    final missing = <int>[];
    var short = wanted - mine.length;
    for (var slot = 1; slot <= roomGamepadSlots && short > 0; slot++) {
      if (mine.contains(slot) || others.contains(slot)) continue;
      missing.add(slot);
      short--;
    }
    for (final slot in missing) {
      assign(me.publicId, slot);
    }
    final after = await _until(
      (state) => (state.controller?.slots.length ?? 0) >= wanted,
    );
    if (after == null) return null;
    return after.controller?.slots ?? me.slots;
  }

  /// Gives [publicId]'s seat [slot] beside the ones it holds: the broker's
  /// `assign_slot`, what a drag from the room's tray sends. A slot held by
  /// someone else moves to the new seat.
  void assign(String publicId, int slot) {
    _send({
      'action': 'assign_slot',
      'viewer_public_id': publicId,
      'slot': slot,
    });
  }

  /// Returns [slot] to the room's tray, whoever holds it.
  void release(int slot) {
    _send({'action': 'release_slot', 'slot': slot});
  }

  /// Ends the connection. The room notices this client's presence go back to
  /// how they were.
  Future<void> close() async {
    final sub = _sub;
    _sub = null;
    final channel = _channel;
    _channel = null;
    await sub?.cancel();
    await channel?.sink.close();
    _end();
    await _updates.close();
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
    if (!isOpen) return null;
    final answer = Completer<RoomRoster?>();
    _pending.add(answer);
    final timer = Timer(timeout, () {
      if (!answer.isCompleted) answer.complete(null);
    });
    final sub = _updates.stream.listen((state) {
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
        '${member.label}[${member.slots.join(',')}]',
    ].join(' ')}');
    if (!_updates.isClosed) _updates.add(state);
  }

  RoomMember _member(Map<String, Object?> viewer) {
    final id = viewer['publicId'];
    final permission = viewer['permission'];
    final name = viewer['username'];
    return RoomMember(
      publicId: id is String ? id : '',
      username: name is String ? name : null,
      permission: permission is String ? permission : 'participant',
      slots: slotsOf(viewer['slot']),
      online: viewer['online'] != false,
    );
  }

  /// Ends every wait still in flight, so a socket that closed answers at once
  /// instead of leaving its caller to its timeout.
  void _end() {
    // The connection is gone, and its roster with it: the next open() connects
    // afresh and waits for the station's current state.
    _channel = null;
    _sub = null;
    _roster = null;
    for (final pending in _pending.toList()) {
      if (!pending.isCompleted) pending.complete(null);
    }
    _pending.clear();
  }
}
