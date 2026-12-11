/// A RomM room rendered natively: the signaling socket, the WebRTC exchange
/// with the station, and the incoming video and audio.
///
/// The room URL RomM hands the web player carries everything this needs: the
/// station host, its route, and the session token (in the URL fragment, as
/// Selkies' pages carry it, or in the query). Signing in goes over the
/// station's signaling WebSocket [selkies_signaling.dart] describes; the
/// server's `AUTH_SUCCESS`/`ROLE_UPDATE` verdict names the gamepad slots the
/// token holds, and the media then flows over a peer connection this class
/// owns, with the audio on the WebRTC plugin's own audio module. That is the
/// point on the TV boxes this was built for: their system WebView mangles
/// WebRTC audio, and this path has no WebView in it.
library;

import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:gamepads/gamepads.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../platform_detection.dart';
import 'native_stream_diag.dart';
import 'native_stream_input.dart';
import 'native_stream_pointer.dart';
import 'native_stream_room.dart';
import 'selkies_signaling.dart';

/// Whether a browser page refuses the socket [roomUrl] implies, before anything
/// is spent trying to open it.
///
/// A page loaded over https cannot dial the plain socket an `http` room URL
/// means: the `WebSocket` constructor itself throws `SecurityError`, and
/// Chromium's console calls it mixed content. Loopback is the browser's own
/// exception - an https page did reach `ws://localhost` and `ws://127.0.0.1`
/// sockets, which is how a local test server is addressed.
///
/// The room URL's scheme is not the page's: the server resolves the station
/// RomM reports against the RomM address in its own settings, so an https
/// server pointed at an `http://` RomM hands out a room URL a browser will not
/// let this client dial while a native client streams it fine. Naming that
/// beats a socket that never opens. Only the web has the rule, so the caller
/// gates this on [PlatformDetection.isWeb]; [pageScheme] is the page's scheme,
/// read from its own URL unless a caller supplies one.
bool browserCannotOpenRoomUrl(String roomUrl, {String? pageScheme}) {
  if ((pageScheme ?? Uri.base.scheme) != 'https') return false;
  final room = Uri.tryParse(roomUrl);
  if (room == null) return false;
  if (!(room.isScheme('http') || room.isScheme('ws'))) return false;
  const loopback = {'localhost', '127.0.0.1', '::1'};
  return !loopback.contains(room.host);
}

/// Why a session gave up. The host words it for the player; the detail
/// behind it goes to the diagnostic trace.
enum StreamFailure {
  /// Building the peer or answering the offer failed.
  setup,

  /// ICE or DTLS gave up, or the signaling socket kept dropping past its
  /// retries.
  connectionLost,

  /// The station closed the session with its own verdict.
  stationEnded,

  /// A newer connection to the room took the session over.
  superseded,
}

class NativeStreamSession {
  NativeStreamSession(
    this.roomUrl, {
    this.onError,
    this.onFirstFrame,
  });

  /// The room URL, as RomM's stream state reports it.
  final String roomUrl;

  /// A failure that ends the session, for the host to put into words.
  final void Function(StreamFailure failure)? onError;

  /// The first decoded picture, so the host can keep its spinner up until
  /// there is something to see.
  final void Function()? onFirstFrame;

  bool _localInputPaused = false;

  /// Holds the keyboard and mouse back from the game while the host's own menu
  /// is open (pads are gated by the host already).
  void pauseLocalInput(bool paused) {
    _localInputPaused = paused;
    _input?.keysPaused = paused;
    _pointer?.paused = _pointerPaused;
  }

  bool _pointerOverChrome = false;

  /// The mouse is over the host's own controls above the stream: their
  /// clicks belong to them, not to the game.
  void pointerOverChrome(bool over) {
    _pointerOverChrome = over;
    _pointer?.paused = _pointerPaused;
  }

  bool get _pointerPaused => _localInputPaused || _pointerOverChrome;

  /// Where the received video paints; hand it to a video view widget.
  final RTCVideoRenderer renderer = RTCVideoRenderer();

  WebSocketChannel? _socket;
  StreamSubscription<Object?>? _socketSub;
  RTCPeerConnection? _pc;
  String? _peerId;
  String _resumeKey = newResumeKey();
  Timer? _reconnectTimer;

  /// The `peer server not found` retry, bound to the socket that asked; kept
  /// apart from [_reconnectTimer] so a pending retry never blocks a reconnect.
  Timer? _sessionRetryTimer;

  /// Signaling lines are handled one at a time, in order: an offer that lands
  /// while the peer is still being created waits for it instead of being lost.
  Future<void> _signaling = Future<void>.value();

  /// Candidates that arrived before the remote description was set.
  final List<RemoteIce> _pendingIce = <RemoteIce>[];

  /// Bumped whenever the peer is discarded, so a creation still in flight
  /// can tell it was superseded.
  int _peerGeneration = 0;
  bool _remoteSet = false;
  bool _disposed = false;

  /// The server-opened channels and the bridges that drive them: the
  /// unlabeled one takes keys and pads, the `pointer` one takes the mouse.
  RTCDataChannel? _inputChannel;
  NativeStreamInput? _input;
  RTCDataChannel? _pointerChannel;
  NativeStreamPointer? _pointer;

  /// The zero-based wire slots this client's token was granted, in the order
  /// its pads take them. Permissive until the server's verdict arrives (it
  /// lands during the handshake, before the input lane opens).
  List<int> _controllerSlots = const [0, 1, 2, 3];

  /// Whether a verdict has named the slots this token holds. Until one has,
  /// [_controllerSlots] is the permissive guess above, and asking the room for
  /// more slots would be premature.
  bool _grantSeen = false;

  /// The pad count the seat was last widened (or is being widened) for, the
  /// room connection asking while an ask is in flight, and when a failed ask
  /// may be made again. The pad sweep repeats the count, so a failure is
  /// retried by a later sweep rather than a timer of its own.
  int _widenedFor = 0;

  /// The slots the seat held when the last widening answered, which can be
  /// fewer than [_widenedFor] when other members hold the rest.
  int _widenGot = 0;
  NativeStreamRoom? _widening;
  DateTime? _widenRetryAt;

  /// Failed signaling attempts since media last connected.
  int _fails = 0;

  /// Consecutive failures after which the session gives up and surfaces.
  static const int _maxFails = 4;

  /// `ws[s]://{host}{route}/api/webrtc/signaling/`, the station's signaling
  /// endpoint for the room's page.
  ///
  /// The room URL RomM provides is the station's SPA entry point (e.g.
  /// `/s1/`), not the room's own sub-path. The WebStation SPA discovers
  /// the actual room (e.g. `/s1/stream/`) over its collaboration socket and
  /// loads the Selkies player there; the signaling lives under that room
  /// path. Until the discovery socket is implemented, the station's default
  /// session sub-path (`stream`) is appended. A recorded port of 0 is the
  /// reverse proxy's default port, not a real one.
  Uri get _signalingUrl =>
      stationSocketUri(roomUrl, '/stream/api/webrtc/signaling/');

  /// The session token the room URL carries.
  String? get _token {
    final uri = Uri.parse(roomUrl);
    final fromFragment = Uri.splitQueryString(uri.fragment)['token'];
    if (fromFragment != null && fromFragment.isNotEmpty) return fromFragment;
    final fromQuery = uri.queryParameters['token'];
    return (fromQuery == null || fromQuery.isEmpty) ? null : fromQuery;
  }

  /// Opens the video surface and begins the session. Fails through
  /// [onError] when the station cannot be reached persistently.
  Future<void> start() async {
    diag('start: $_signalingUrl');
    await renderer.initialize();
    // Native renderers call onFirstFrameRendered; the web renderer never
    // does, but reports the picture's size once it has one. Either counts.
    var firstFrameSeen = false;
    void firstFrame() {
      if (firstFrameSeen || _disposed) return;
      firstFrameSeen = true;
      diag('video: first frame rendered');
      onFirstFrame?.call();
    }

    renderer.onFirstFrameRendered = firstFrame;
    renderer.addListener(() {
      if (renderer.videoWidth > 0 && renderer.videoHeight > 0) firstFrame();
    });
    diag('renderer ready');
    await _connect();
  }

  /// Ends the session: peer connection, socket, and the video surface.
  Future<void> dispose() async {
    if (_disposed) {
      diag('dispose: already disposed');
      return;
    }
    diag('dispose: begin');
    _disposed = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _sessionRetryTimer?.cancel();
    _sessionRetryTimer = null;
    // A seat claim in flight ends here too: it holds the controller's room
    // presence until its socket closes.
    final room = _widening;
    _widening = null;
    await room?.close();
    await _discardPeer();
    try {
      _socket?.sink.close();
    } catch (_) {
      // Already gone.
    }
    _socketSub?.cancel();
    _socketSub = null;
    _socket = null;
    try {
      await renderer.dispose();
    } catch (_) {
      // Never started.
    }
    diag('dispose: done');
  }

  Future<void> _connect() async {
    if (_disposed) return;
    final socket = WebSocketChannel.connect(_signalingUrl);
    _socket = socket;
    // A failed connect also fails `ready`. The stream's close reports it, so
    // observe this one; unobserved it reaches the zone as an uncaught error.
    unawaited(socket.ready.catchError((Object _) {}));
    // The socket is open as soon as it delivers: register.
    _send(socket, helloLine(HelloParams(
      clientType: 'controller',
      clientSlot: 1,
      clientToken: _token,
      displayId: 'primary',
      displayPosition: 'right',
      clientTabId: newTabId(),
      resumeKey: _resumeKey,
    )));
    _socketSub = socket.stream.listen(
      (Object? data) {
        if (data is! String) return;
        _signaling = _signaling
            .then((_) => _onLine(socket, data))
            .catchError((Object e) {
          diag('signaling line failed: $e');
          // A failed setup (peer creation, say) on the live socket leaves
          // nothing to play: end it rather than spin under a heartbeat.
          if (!_disposed && _socket == socket) {
            _giveUp(StreamFailure.setup, '$e');
          }
        });
      },
      onDone: () async {
        _sessionRetryTimer?.cancel();
        _sessionRetryTimer = null;
        _socketSub?.cancel();
        _socketSub = null;
        if (_socket == socket) _socket = null;
        if (_disposed) return;
        _handleClose(socket.closeCode ?? 1006, socket.closeReason ?? '');
      },
      onError: (Object _) {
        // The close event carries the verdict.
      },
    );
  }

  Future<void> _onLine(WebSocketChannel socket, String line) async {
    if (_disposed || _socket != socket) return;
    final msg = parseLine(line);
    if (msg is ServerRegistered) {
      // The reconnect budget resets when media connects, not here: a station
      // that answers HELLO and then drops would otherwise retry forever.
      _send(socket, sessionRequestLine());
      return;
    }
    if (msg is SessionGranted) {
      _peerId = msg.peerId;
      await _makePeer();
      return;
    }
    if (msg is RemoteSdp) {
      await _onSdp(msg);
      return;
    }
    if (msg is RemoteIce) {
      if (_pc == null || !_remoteSet) {
        _pendingIce.add(msg);
        return;
      }
      await _addCandidate(msg);
      return;
    }
    if (msg is RoleVerdict) {
      _applyVerdict(msg);
      return;
    }
    if (msg is SignalError) {
      diag('Server: ${msg.text}');
      // The web client's answer to a not-found peer: ask again after a beat.
      if (msg.text == 'peer server not found') {
        _sessionRetryTimer ??= Timer(const Duration(seconds: 1), () {
          _sessionRetryTimer = null;
          if (_socket == socket && !_disposed) {
            _send(socket, sessionRequestLine());
          }
        });
      }
      return;
    }
  }

  Future<void> _makePeer() async {
    final generation = _peerGeneration;
    final pc = await createPeerConnection(const <String, dynamic>{
      'iceServers': <Map<String, dynamic>>[],
    });
    // Disposed, or the peer this was creating was discarded: close it rather
    // than overwrite (and leak) whatever is current.
    if (_disposed || generation != _peerGeneration) {
      await _closePeer(pc);
      return;
    }
    _pc = pc;
    _remoteSet = false;
    pc.onIceCandidate = (candidate) {
      final pid = _peerId;
      final text = candidate.candidate;
      final mid = candidate.sdpMid;
      if (pid == null || text == null || mid == null) return;
      _send(_socket, iceLine(
        pid,
        text,
        mid,
        candidate.sdpMLineIndex,
        candidate.usernameFragment,
      ));
    };
    pc.onTrack = (event) {
      diag('track: ${event.track.kind}');
      if (event.track.kind == 'audio') {
        _keepOutputOnDevice();
        return;
      }
      if (event.track.kind != 'video' || event.streams.isEmpty) return;
      unawaited(_bindVideo(event.streams.first, event.track));
    };
    pc.onConnectionState = (state) {
      diag('connection: $state');
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateConnected) {
        if (_pc == pc) _fails = 0;
        // The station's audio module starts with the connection; asking here
        // as well covers the track arriving before it does.
        _keepOutputOnDevice();
      } else if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed &&
          _pc == pc &&
          !_disposed) {
        // ICE or DTLS gave up: the picture has stopped for good. (A transient
        // Disconnected can still recover on its own and is left alone.)
        _giveUp(StreamFailure.connectionLost, 'peer connection failed');
      }
    };
    pc.onDataChannel = _onDataChannel;
    diag('Peer connection ready, awaiting the offer');
  }

  /// Puts the remote video track on the renderer by its own id.
  ///
  /// Naming only the stream lets the plugin pick the first video track out of
  /// its own copy of the stream, which can still be empty when the track event
  /// arrives. The picture then stays black while the audio plays perfectly, and
  /// nothing reports an error; a track id resolves straight to the receiver's
  /// track instead, which the plugin registers before it reports the track.
  Future<void> _bindVideo(MediaStream stream, MediaStreamTrack track) async {
    try {
      await renderer.setSrcObject(stream: stream, trackId: track.id);
      diag('video bound: ${track.id}');
    } catch (e) {
      diag('video bind failed: $e');
    }
  }

  /// Keeps the stream's sound on this device's own output. The station's audio
  /// arrives as voice-communication audio, which Android hands to a connected
  /// headset by default; the game belongs on the TV (or the phone's own
  /// speaker). The plugin's speakerphone selection names that device
  /// explicitly, and leaves headsets available for the room's voice chat.
  void _keepOutputOnDevice() {
    if (!PlatformDetection.isAndroid) return;
    diag('audio: keeping output on this device');
    unawaited(
      Helper.setSpeakerphoneOn(true).catchError((Object e) {
        diag('audio output selection failed: $e');
      }),
    );
  }

  /// A normalized pad event, the route every host feeds.
  void padNormalized(NormalizedGamepadEvent event) =>
      _input?.padNormalized(event);

  /// Returns every pad control to rest, for an overlay that takes the
  /// controller mid-game.
  void releasePads() => _input?.releasePads();

  /// The server's grant: which gamepad slots this client may drive, as a
  /// signaling line or (over WebRTC) a data-channel message. The station
  /// drops input for any slot the grant does not name.
  void _applyVerdict(RoleVerdict verdict) {
    _grantSeen = true;
    _controllerSlots = [for (final slot in verdict.slots) slot - 1];
    diag('grants: role=${verdict.role} slots=$_controllerSlots');
    _input?.setSlots(_controllerSlots);
    // A grant smaller than what a finished widening got means the seat lost
    // slots (a reconnect, the host moving them): ask again rather than trust
    // it. A seat that got fewer than it asked for, because other members
    // hold the rest, isn't asked again for the same pads.
    if (_widening == null && _controllerSlots.length < _widenGot) {
      _widenedFor = 0;
      _widenGot = 0;
    }
    _widenSeat(_input?.padsPresent ?? 0);
  }

  /// Gives this client's seat a gamepad slot for each pad the player has.
  ///
  /// A controller seat starts with one slot, and the station drops input for
  /// any other (`token_slots`/`slot_denied` in Selkies' gamepad module), so a
  /// second pad would drive nothing. The room page widens a seat by dragging
  /// icons onto it; this sends the same `assign_slot` frames, and the
  /// station's `ROLE_UPDATE` then re-maps the lanes.
  void _widenSeat(int pads) {
    if (_disposed || !_grantSeen || _widening != null) return;
    final want = pads.clamp(0, roomGamepadSlots);
    if (want <= _controllerSlots.length || want <= _widenedFor) return;
    final retry = _widenRetryAt;
    if (retry != null && DateTime.now().isBefore(retry)) return;
    _widenedFor = want;
    unawaited(_widen(want));
  }

  Future<void> _widen(int pads) async {
    final room = _widening = NativeStreamRoom(roomUrl, _token);
    try {
      final held = await room.widenTo(pads);
      if (held != null) {
        _widenGot = held.length;
        diag('room: seat holds $held for $pads pads');
      } else {
        _widenFailed('no answer for a seat holding $pads pads');
      }
    } catch (e) {
      _widenFailed('widening the seat failed: $e');
    } finally {
      if (identical(_widening, room)) _widening = null;
      await room.close();
    }
  }

  /// Forgets a widening that did not take and holds off the next ask.
  void _widenFailed(String why) {
    _widenedFor = 0;
    _widenRetryAt = DateTime.now().add(const Duration(seconds: 15));
    diag('room: $why');
  }

  /// The server opens the data channels: it labels the input lane `input`
  /// (`webrtc_engine.py` creates it with that label) and the mouse's `pointer`;
  /// the web client adopts every non-`pointer` channel as the input lane, and
  /// so do we.
  void _onDataChannel(RTCDataChannel channel) {
    final label = channel.label ?? '';
    diag('data channel: "$label"');
    channel.onMessage = (msg) {
      // A binary message has no text to read.
      if (msg.isBinary) return;
      diag('dc in ("$label"): ${msg.text}');
      final verdict = channelVerdict(msg.text);
      if (verdict != null) _applyVerdict(verdict);
    };
    if (label == 'pointer') {
      _pointerChannel = channel;
      _startWhenOpen(channel, () => _pointerChannel == channel, (send) {
        final pointer = _pointer = NativeStreamPointer(send);
        pointer.paused = _pointerPaused;
        pointer.start();
      });
    } else {
      _inputChannel = channel;
      _startWhenOpen(channel, () => _inputChannel == channel, (send) {
        final input =
            _input = NativeStreamInput(send, onPadsPresent: _widenSeat);
        input.keysPaused = _localInputPaused;
        input.setSlots(_controllerSlots);
        input.start();
      });
    }
  }

  /// Starts a lane on [channel] once it is open, handing it the channel's
  /// writer. A channel can already be open when it is announced, in which case
  /// no Open event follows: the lane starts once, from whichever comes first,
  /// and only while [current] says the channel is still this session's.
  void _startWhenOpen(
    RTCDataChannel channel,
    bool Function() current,
    void Function(void Function(String line) send) start,
  ) {
    final label = channel.label ?? '';
    var started = false;
    void onState(RTCDataChannelState state) {
      diag('dc ("$label"): $state');
      if (state != RTCDataChannelState.RTCDataChannelOpen ||
          _disposed ||
          started ||
          !current()) {
        return;
      }
      started = true;
      start((line) {
        if (channel.state == RTCDataChannelState.RTCDataChannelOpen) {
          diag('dc out ("$label"): $line');
          unawaited(channel.send(RTCDataChannelMessage(line)));
        }
      });
      diag('lane open: "$label"');
    }

    channel.onDataChannelState = onState;
    if (channel.state == RTCDataChannelState.RTCDataChannelOpen) {
      onState(RTCDataChannelState.RTCDataChannelOpen);
    }
  }

  Future<void> _onSdp(RemoteSdp offer) async {
    final pc = _pc;
    final pid = _peerId;
    if (pc == null || pid == null || _disposed) return;
    try {
      await pc.setRemoteDescription(
        RTCSessionDescription(offer.sdp, offer.type.name),
      );
      _remoteSet = true;
      final early = List<RemoteIce>.of(_pendingIce);
      _pendingIce.clear();
      for (final ice in early) {
        await _addCandidate(ice);
      }
      final answer = await pc.createAnswer();
      await pc.setLocalDescription(answer);
      final answerSdp = answer.sdp;
      if (answerSdp == null) throw StateError('no answer sdp');
      // The peer was replaced while this was negotiating: the answer belongs
      // to nobody now.
      if (_pc != pc || _disposed) return;
      _send(_socket, sdpLine(pid, SdpType.answer, answerSdp));
      diag('Answer sent, exchanging candidates');
    } catch (e) {
      if (_pc != pc || _disposed) return;
      _giveUp(StreamFailure.setup, '$e');
    }
  }

  /// The signaling socket closed under a live session. The station's own
  /// verdicts end the stream; any other close is a drop worth reconnecting
  /// after. The media path outliving the socket is not pursued: every
  /// recovery starts the session over from a fresh socket.
  void _handleClose(int code, String reason) {
    final detail = reason.isEmpty ? '$code' : reason;
    switch (code) {
      case closeCodeVerdict:
        _giveUp(StreamFailure.stationEnded, detail);
      case closeCodeSuperseded:
        _giveUp(StreamFailure.superseded, detail);
      default:
        _scheduleReconnect(detail);
    }
  }

  /// Reconnects after a backoff that doubles from 400 ms, under a new session
  /// key, until [_maxFails] attempts in a row have failed.
  void _scheduleReconnect(String detail) {
    if (_disposed) return;
    if (++_fails > _maxFails) {
      _giveUp(StreamFailure.connectionLost, 'socket lost, last: $detail');
      return;
    }
    final delay = Duration(milliseconds: 400 << (_fails - 1));
    diag('socket closed ($detail), reconnecting in ${delay.inMilliseconds} ms');
    _reconnectTimer ??= Timer(delay, () async {
      _reconnectTimer = null;
      if (_disposed) return;
      await _discardPeer();
      _peerId = null;
      _resumeKey = newResumeKey();
      try {
        await _connect();
      } catch (e) {
        _scheduleReconnect('$e');
      }
    });
  }

  Future<void> _addCandidate(RemoteIce msg) async {
    try {
      await _pc?.addCandidate(RTCIceCandidate(
        msg.candidate,
        msg.sdpMid,
        msg.sdpMLineIndex,
        usernameFragment: msg.usernameFragment,
      ));
    } catch (e) {
      diag('candidate rejected: $e');
    }
  }

  /// Closes and disposes a peer: disposal also releases the data-channel
  /// wrappers, the event subscription and Android's native observer.
  Future<void> _closePeer(RTCPeerConnection pc) async {
    try {
      await pc.close();
    } catch (_) {
      // Already gone.
    } finally {
      try {
        await pc.dispose();
      } catch (_) {
        // Already released.
      }
    }
  }

  Future<void> _discardPeer() async {
    _peerGeneration++;
    final pc = _pc;
    _pc = null;
    _remoteSet = false;
    _pendingIce.clear();
    _inputChannel = null;
    final input = _input;
    _input = null;
    await input?.dispose();
    _pointerChannel = null;
    final pointer = _pointer;
    _pointer = null;
    await pointer?.dispose();
    if (pc == null) return;
    await _closePeer(pc);
  }

  void _send(WebSocketChannel? socket, String line) {
    socket?.sink.add(line);
  }

  void _giveUp(StreamFailure failure, String detail) {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _sessionRetryTimer?.cancel();
    _sessionRetryTimer = null;
    diag('giving up: ${failure.name} ($detail)');
    onError?.call(failure);
  }
}
