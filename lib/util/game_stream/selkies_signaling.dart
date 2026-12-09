/// Signaling line protocol for the native Selkies stream.
///
/// The server's signaling WebSocket is a plain text line protocol (the web
/// client's `lib/signaling.ts` is the reference implementation):
///
///   client -> `HELLO client {json}`   register (metadata, resume key)
///   server -> `HELLO`                 registered
///   client -> `SESSION server`        request the media peer
///   server -> `SESSION_OK <peer_id>`  peer granted
///   server -> `RESUMED <peer_id>`     a cut socket's session carried on
///   peer   -> `<peer_id> {"sdp": ...}` / `<peer_id> {"ice": ...}`
///   peer   -> `ERROR ...`             server-side failure
///
/// The server always offers; the client answers. A session is resumable:
/// the hello's `resume_key` reclaims a session whose socket cut while its
/// media kept running (the server holds it for a few seconds).
library;

import 'dart:convert';
import 'dart:math';

/// The description types a peer sends.
enum SdpType {
  offer,
  answer,
  pranswer,
  rollback;

  static SdpType? parse(String? value) {
    for (final type in values) {
      if (type.name == value) return type;
    }
    return null;
  }
}

/// Metadata the hello line registers.
///
/// Field names are the server's wire names. `clientToken` and `pageSize`
/// are omitted when null (the web client sends `undefined`, which
/// JSON.stringify drops); `clientSlot` is always present, `null` for "the
/// server picks".
class HelloParams {
  const HelloParams({
    required this.clientType,
    this.clientSlot,
    this.clientStrictViewer = false,
    this.clientToken,
    required this.displayId,
    required this.displayPosition,
    required this.clientTabId,
    required this.resumeKey,
    this.pageSize,
  });

  /// `'controller'` or `'viewer'`.
  final String clientType;

  /// Slot the server assigns per display; null lets it choose.
  final int? clientSlot;

  /// A viewer that may never gain control.
  final bool clientStrictViewer;

  /// Secure-mode session token; the server matches it for read-write
  /// collaboration grants.
  final String? clientToken;

  /// Display driven, `'primary'` for a lone screen.
  final String displayId;

  /// Where a secondary display sits, `'right'` for a lone screen.
  final String displayPosition;

  /// Random id for this client instance, one per app run.
  final String clientTabId;


  /// Reclaims the session after a socket cut; one per logical session.
  final String resumeKey;



  /// The `[width, height]` the client renders at.
  final List<int>? pageSize;

  Map<String, Object?> toJson() {
    final meta = <String, Object?>{
      'client_type': clientType,
      'client_slot': clientSlot,
      'client_strict_viewer': clientStrictViewer,
      'display_id': displayId,
      'display_position': displayPosition,
      'client_tab_id': clientTabId,
      'resume_key': resumeKey,
    };
    if (clientToken != null) meta['client_token'] = clientToken;
    if (pageSize != null) meta['page_size'] = pageSize;
    return meta;
  }
}

/// The registration line: `HELLO client {json}`.
String helloLine(HelloParams params) =>
    'HELLO client ${jsonEncode(params.toJson())}';

/// Asks the server for the media peer: `SESSION server`.
String sessionRequestLine() => 'SESSION server';

/// The JSON body of a role verdict, or an [UnparsableLine] when it is not one.
SignalingLine _verdict(String body, String raw) =>
    parseVerdictBody(body) ?? UnparsableLine(raw);

/// The line a data-channel message carries. The WebRTC transport wraps server
/// lines in a JSON envelope -- `{"type":"system","data":{"action":"..."}}` for
/// a system action like the role verdict, other types for cursor, ping and
/// settings. A plain line passes through; a JSON message that is not a system
/// action yields null.
String? channelAction(String? text) {
  if (text == null || text.isEmpty) return null;
  if (!text.startsWith('{')) return text;
  final Object? decoded;
  try {
    decoded = jsonDecode(text);
  } on FormatException {
    return text;
  }
  if (decoded is Map<String, Object?> && decoded['type'] == 'system') {
    final data = decoded['data'];
    if (data is Map<String, Object?> && data['action'] is String) {
      return data['action'] as String;
    }
  }
  return null;
}

/// A verdict's JSON body, or null when it is not one. The same body arrives as
/// a signaling line on the WebSocket transport and as an `auth_success` /
/// `role_update` data-channel message on the WebRTC one.
RoleVerdict? parseVerdictBody(String body) {
  final Object? decoded;
  try {
    decoded = jsonDecode(body);
  } on FormatException {
    return null;
  }
  if (decoded is! Map<String, Object?>) return null;
  final role = decoded['role'];
  if (role is! String) return null;
  return RoleVerdict(role, slotsOf(decoded['slot']));
}

/// Sends a description: `<peer_id> {"sdp": {"type": ..., "sdp": ...}}`.
String sdpLine(String peerId, SdpType type, String sdp) =>
    '$peerId ${jsonEncode(<String, Object?>{'sdp': <String, Object?>{'type': type.name, 'sdp': sdp}})}';

/// Sends a candidate:
/// `<peer_id> {"ice": {"candidate": ..., "sdpMid": ...}}`.
String iceLine(
  String peerId,
  String candidate,
  String sdpMid, [
  int? sdpMLineIndex,
  String? usernameFragment,
]) {
  final ice = <String, Object?>{'candidate': candidate, 'sdpMid': sdpMid};
  if (sdpMLineIndex != null) ice['sdpMLineIndex'] = sdpMLineIndex;
  if (usernameFragment != null) ice['usernameFragment'] = usernameFragment;
  return '$peerId ${jsonEncode(<String, Object?>{'ice': ice})}';
}

// ---------------------------------------------------------------------------
// Inbound lines
// ---------------------------------------------------------------------------

/// One server line, decoded.
sealed class SignalingLine {
  const SignalingLine();
}

/// The bare `HELLO`: registration accepted; request the session.
final class ServerRegistered extends SignalingLine {
  const ServerRegistered();
}

/// `SESSION_OK <peer_id>`: the media peer is granted.
final class SessionGranted extends SignalingLine {
  const SessionGranted(this.peerId);

  final String peerId;

  @override
  bool operator ==(Object other) =>
      other is SessionGranted && other.peerId == peerId;

  @override
  int get hashCode => peerId.hashCode;
}

/// `RESUMED <peer_id>`: a cut socket's session carries on; the peer
/// connection is untouched.
final class SessionResumed extends SignalingLine {
  const SessionResumed(this.peerId);

  final String peerId;

  @override
  bool operator ==(Object other) =>
      other is SessionResumed && other.peerId == peerId;

  @override
  int get hashCode => peerId.hashCode;
}

/// A peer SDP: `<peer_id> {"sdp": {"type": ..., "sdp": ...}}`.
final class RemoteSdp extends SignalingLine {
  const RemoteSdp(this.peerId, this.type, this.sdp);

  final String peerId;
  final SdpType type;
  final String sdp;

  @override
  bool operator ==(Object other) =>
      other is RemoteSdp &&
      other.peerId == peerId &&
      other.type == type &&
      other.sdp == sdp;

  @override
  int get hashCode => Object.hash(peerId, type, sdp);
}

/// A peer ICE candidate: `<peer_id> {"ice": {...}}`.
final class RemoteIce extends SignalingLine {
  const RemoteIce(
    this.peerId,
    this.candidate,
    this.sdpMid,
    this.sdpMLineIndex,
    this.usernameFragment,
  );

  final String peerId;
  final String candidate;
  final String sdpMid;
  final int? sdpMLineIndex;
  final String? usernameFragment;

  @override
  bool operator ==(Object other) =>
      other is RemoteIce &&
      other.peerId == peerId &&
      other.candidate == candidate &&
      other.sdpMid == sdpMid &&
      other.sdpMLineIndex == sdpMLineIndex &&
      other.usernameFragment == usernameFragment;

  @override
  int get hashCode => Object.hash(peerId, candidate, sdpMid, sdpMLineIndex,
      usernameFragment);
}

/// `ERROR ...`: a server-side failure; the text is the reason.
final class SignalError extends SignalingLine {
  const SignalError(this.text);

  final String text;

  @override
  bool operator ==(Object other) => other is SignalError && other.text == text;

  @override
  int get hashCode => text.hashCode;
}

/// `AUTH_SUCCESS {json}` / `ROLE_UPDATE {json}`: the server's verdict on this
/// client -- its role, and the gamepad slot or slots its token holds, the
/// grant the web client's `slotList` reads (one-based, in the order the
/// client's pads take them).
final class RoleVerdict extends SignalingLine {
  const RoleVerdict(this.role, this.slots);

  final String role;

  /// One-based slot numbers; empty where the verdict names none.
  final List<int> slots;

  @override
  bool operator ==(Object other) =>
      other is RoleVerdict &&
      other.role == role &&
      other.slots.length == slots.length &&
      Iterable<int>.generate(slots.length)
          .every((i) => other.slots[i] == slots[i]);

  @override
  int get hashCode => Object.hash(role, Object.hashAll(slots));
}

/// Reads a `slot` as the station writes it: one number, a list of them, or
/// none, each one-based (numeric strings name the same slot). The same shape
/// arrives in a verdict and in a room member's `state_update` entry.
List<int> slotsOf(Object? slot) {
  final named = slot is List ? slot : (slot == null ? const [] : [slot]);
  final slots = <int>[];
  for (final value in named) {
    final parsed = value is num ? value.toInt() : int.tryParse('$value');
    if (parsed != null && parsed >= 1) slots.add(parsed);
  }
  return slots;
}

/// A line that parsed as neither; kept for logging.
final class UnparsableLine extends SignalingLine {
  const UnparsableLine(this.raw);

  final String raw;

  @override
  bool operator ==(Object other) => other is UnparsableLine && other.raw == raw;

  @override
  int get hashCode => raw.hashCode;
}

SignalingLine parseLine(String line) {
  if (line == 'HELLO') return const ServerRegistered();
  if (line.startsWith('RESUMED ') || line.startsWith('SESSION_OK')) {
    // A command without its argument is a broken line, not a crash.
    final parts = line.split(' ');
    if (parts.length < 2 || parts[1].isEmpty) return UnparsableLine(line);
    return line.startsWith('RESUMED ')
        ? SessionResumed(parts[1])
        : SessionGranted(parts[1]);
  }
  if (line.startsWith('ERROR')) {
    return SignalError(line.substring(5).trim());
  }
  if (line.startsWith('AUTH_SUCCESS,')) {
    return _verdict(line.substring(13), line);
  }
  if (line.startsWith('ROLE_UPDATE,')) {
    return _verdict(line.substring(12), line);
  }

  final space = line.indexOf(' ');
  final peerId = space == -1 ? '' : line.substring(0, space);
  final rest = space == -1 ? line : line.substring(space + 1);
  final Object? decoded;
  try {
    decoded = jsonDecode(rest);
  } on FormatException {
    return UnparsableLine(line);
  }
  if (decoded is! Map<String, Object?>) return UnparsableLine(line);

  final sdp = decoded['sdp'];
  if (sdp is Map<String, Object?>) {
    final rawType = sdp['type'];
    final type = SdpType.parse(rawType is String ? rawType : null);
    final text = sdp['sdp'];
    if (type != null && text is String) {
      return RemoteSdp(peerId, type, text);
    }
  }
  final ice = decoded['ice'];
  if (ice is Map<String, Object?>) {
    final candidate = ice['candidate'];
    final mid = ice['sdpMid'];
    if (candidate is String && mid is String) {
      final index = ice['sdpMLineIndex'];
      final fragment = ice['usernameFragment'];
      return RemoteIce(
        peerId,
        candidate,
        mid,
        index is int ? index : null,
        fragment is String ? fragment : null,
      );
    }
  }
  return UnparsableLine(line);
}

// ---------------------------------------------------------------------------
// Close codes and recovery
// ---------------------------------------------------------------------------

/// The server's verdict on this client (the close reason is surfaced).
const int closeCodeVerdict = 4000;

/// Another live connection superseded this session; reconnecting would
/// make the two evict each other, so this one stays down.
const int closeCodeSuperseded = 4001;

/// What a signaling close means for recovery.
enum CloseDisposition {
  /// 4000: surface the server's reason, stay down.
  verdictAlert,

  /// 4001: superseded; tell the user, stay down.
  superseded,

  /// A close this client asked for (1000/1001): nothing to do.
  clean,

  /// The media path outlived the socket; reopen at once and resume under
  /// the same resume key.
  resume,

  /// A server-side drop; reconnect as after a fresh start, under a new
  /// resume key.
  reconnect,
}

CloseDisposition classifyClose(
  int code, {
  required bool intentional,
  required bool resumable,
}) {
  if (code == closeCodeVerdict) return CloseDisposition.verdictAlert;
  if (code == closeCodeSuperseded) return CloseDisposition.superseded;
  if ((code == 1000 || code == 1001) && intentional) return CloseDisposition.clean;
  if (resumable) return CloseDisposition.resume;
  return CloseDisposition.reconnect;
}

// ---------------------------------------------------------------------------
// Ids
// ---------------------------------------------------------------------------

/// A resume key, 32 hex digits (the web client's 16 random bytes).
String newResumeKey([Random? rng]) {
  final r = rng ?? Random.secure();
  final sb = StringBuffer();
  for (var i = 0; i < 16; i++) {
    sb.write(r.nextInt(256).toRadixString(16).padLeft(2, '0'));
  }
  return sb.toString();
}

/// A tab id in the web client's `crypto.randomUUID` shape.
String newTabId([Random? rng]) {
  final r = rng ?? Random.secure();
  String digits(int n) =>
      List.generate(n, (_) => r.nextInt(16).toRadixString(16)).join();
  return '${digits(8)}-${digits(4)}-4${digits(3)}-'
      '${(8 + r.nextInt(4)).toRadixString(16)}${digits(3)}-${digits(12)}';
}
