import 'native_controller_player_assignments.dart';

/// Player ports for the controllers Windows and Linux read in Dart.
///
/// Saved player choices mean the same as on Android: a connected pad pinned
/// to a player takes that player, and a disconnect never moves anyone who is
/// still playing. Every other pad joins with its first deliberate input and
/// takes the lowest free port. Nothing joins merely by being listed, because
/// Linux lists whatever joydev exposes as a joystick, including devices that
/// are not gamepads at all (Sunshine's virtual absolute mouse); handing out
/// ports in discovery order let such a device take Player 1. A pad beyond the
/// fourth gets no port; it can still drive the menus.
///
/// Ids are desktop profile ids (`desktopControllerDeviceId`), the same keys
/// the mappings and saved assignments use.
class DesktopGamepadPorts {
  /// Pads the platform reports right now.
  final Set<String> _connected = <String>{};

  /// Unpinned pads that have joined, in the order they joined.
  final List<String> _joined = <String>[];
  final Map<String, int> _portById = <String, int>{};

  /// Session-local reconnect memory for unpinned pads, so a pad that naps and
  /// wakes gets its old port back when nobody took it meanwhile.
  final Map<String, int> _hints = <String, int>{};

  /// Durable user choice: profile id -> port.
  Map<String, int> _pins = const {};

  static const maxPorts = NativeControllerPlayerAssignments.maxPlayers;

  int? portOf(String id) => _portById[id];

  /// The ports a pad holds, lowest first.
  List<int> get usedPorts => _portById.values.toList()..sort();

  /// True while [id] sits in the port the user pinned it to.
  bool isPinned(String id) {
    final port = _portById[id];
    return port != null && _pins[id] == port;
  }

  /// Applies the user's saved assignment and reallocates every pad, as
  /// Android does when an assignment changes mid-session.
  void setAssignments(NativeControllerPlayerAssignments assignments) {
    _pins = {
      for (final entry in assignments.profileIdByPlayer.entries)
        if (entry.key >= 1 && entry.key <= maxPorts) entry.value: entry.key - 1,
    };
    _allocate();
  }

  /// The platform reports [id]. A pinned pad takes its player now if it is
  /// free; any other pad waits until it [join]s.
  void connect(String id) {
    if (!_connected.add(id)) return;
    final pinned = _pins[id];
    if (pinned != null && !_portById.containsValue(pinned)) {
      _portById[id] = pinned;
    }
  }

  /// [id] gave its first deliberate input. It takes its pinned port, then the
  /// port it held earlier this session, then the lowest free one; nobody else
  /// moves. Returns its port, or null when all four are taken.
  int? join(String id) {
    final existing = _portById[id];
    if (existing != null) return existing;
    _connected.add(id);
    if (!_joined.contains(id)) _joined.add(id);
    final port = _freePortFor(id);
    if (port != null) {
      _portById[id] = port;
      if (_pins[id] != port) _hints[id] = port;
    }
    return port;
  }

  /// A pad went away. Its port is not reserved and nobody moves. Returns the
  /// port it held, so the caller can release that player's buttons.
  int? disconnect(String id) {
    _connected.remove(id);
    _joined.remove(id);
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

  /// Connected pinned pads first, then the pads that joined, in join order,
  /// fill the lowest free ports.
  void _allocate() {
    _portById.clear();
    _hints.clear();
    final slots = List<String?>.filled(maxPorts, null);
    for (var port = 0; port < maxPorts; port++) {
      for (final entry in _pins.entries) {
        if (entry.value == port && _connected.contains(entry.key)) {
          slots[port] = entry.key;
          break;
        }
      }
    }
    for (final id in _joined) {
      if (slots.contains(id)) continue;
      final free = slots.indexOf(null);
      if (free < 0) break;
      slots[free] = id;
    }
    for (var port = 0; port < maxPorts; port++) {
      final id = slots[port];
      if (id == null) continue;
      _portById[id] = port;
      if (_pins[id] != port) _hints[id] = port;
    }
  }

  int? _freePortFor(String id) {
    final used = _portById.values.toSet();
    final pinned = _pins[id];
    if (pinned != null && !used.contains(pinned)) return pinned;
    final hint = _hints[id];
    if (hint != null && !used.contains(hint)) return hint;
    for (var port = 0; port < maxPorts; port++) {
      if (!used.contains(port)) return port;
    }
    return null;
  }
}
