import 'native_controller_player_assignments.dart';

/// Player ports for the controllers Windows and Linux read in Dart.
///
/// A pad joins with its first deliberate input and takes the lowest free
/// port. A disconnect never moves anyone who is still playing, and a pad that
/// comes back gets its old port if nobody took it meanwhile. Nothing joins
/// merely by being listed, because Linux lists whatever joydev exposes as a
/// joystick, including devices that are not gamepads at all (Sunshine's
/// virtual absolute mouse); handing out ports in discovery order let such a
/// device take Player 1. A pad beyond the fourth gets no port; it can still
/// drive the menus.
///
/// Saved player assignments are deliberately not applied here. A desktop
/// pad's id is not a stable identity: it is the joystick node on Linux, which
/// follows connection order, and the gamepads package does not promise the
/// same id after a reconnect on any platform. A pin would follow whichever
/// controller got that id, not the controller the user chose.
///
/// Ids are desktop profile ids (`desktopControllerDeviceId`).
class DesktopGamepadPorts {
  /// Pads the platform reports right now.
  final Set<String> _connected = <String>{};
  final Map<String, int> _portById = <String, int>{};

  /// The port each pad last held this session, so one that naps and wakes
  /// gets it back when it is still free.
  final Map<String, int> _lastPort = <String, int>{};

  static const maxPorts = NativeControllerPlayerAssignments.maxPlayers;

  int? portOf(String id) => _portById[id];

  /// The ports a pad holds, lowest first.
  List<int> get usedPorts => _portById.values.toList()..sort();

  /// The platform reports [id]. It plays once it [join]s.
  void connect(String id) => _connected.add(id);

  /// [id] gave its first deliberate input. It takes the port it held earlier
  /// this session if that is free, else the lowest free one; nobody else
  /// moves. Returns its port, or null when all four are taken.
  int? join(String id) {
    final existing = _portById[id];
    if (existing != null) return existing;
    _connected.add(id);
    final used = _portById.values.toSet();
    final last = _lastPort[id];
    int? port = last != null && !used.contains(last) ? last : null;
    for (var free = 0; port == null && free < maxPorts; free++) {
      if (!used.contains(free)) port = free;
    }
    if (port != null) _portById[id] = _lastPort[id] = port;
    return port;
  }

  /// A pad went away. Its port is not reserved and nobody moves. Returns the
  /// port it held, so the caller can release that player's buttons.
  int? disconnect(String id) {
    _connected.remove(id);
    return _portById.remove(id);
  }

  /// Makes [ids] the connected set: pads not in it disconnect and new ones
  /// connect. Returns the ports the departed pads held.
  List<int> sync(Iterable<String> ids) {
    final next = ids.toSet();
    final freed = <int>[];
    for (final id in List<String>.of(_connected)) {
      if (next.contains(id)) continue;
      final port = disconnect(id);
      if (port != null) freed.add(port);
    }
    next.forEach(connect);
    return freed;
  }
}
