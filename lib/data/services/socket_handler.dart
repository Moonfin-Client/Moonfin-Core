import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart' show DioException;
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:server_audiobookshelf/server_audiobookshelf.dart';
import 'package:server_silo/server_silo.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:server_core/server_core.dart';

import '../../auth/services/silo_token_storage.dart';
import '../offline/connectivity_aware_media_server_client.dart';
import '../../preview/preview_mode.dart';
import 'log_service.dart';
import 'websocket_message_parser.dart';

part 'silo_events_socket_client.dart';

abstract class ServerWebSocketClient {
  Stream<ServerWebSocketMessage> get messages;

  /// Fires every time the socket opens, the first time and on each reconnect.
  Stream<void> get connections;
  Future<void> connect();
  Future<void> disconnect();

  /// Reconnects straight away instead of waiting out the backoff, for when
  /// the app or the network comes back.
  void retryNow();

  /// Sends one message to the server, dropped unless the socket is open.
  void send(String messageType, [Object? data]);
  void dispose();

  factory ServerWebSocketClient.forServer(MediaServerClient client) {
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinWebSocketClient(client),
      ServerType.emby => EmbyWebSocketClient(client),
      ServerType.plex => PlexWebSocketClient(client),
      ServerType.silo => SiloEventsSocketClient(client),
      ServerType.audiobookshelf => AbsSocketClient(client),
    };
  }
}

/// The reconnect, keep alive and logging machinery every server type shares.
/// Only the handshake and what counts as a keep alive differ between them.
abstract class _ReconnectingWebSocketClient implements ServerWebSocketClient {
  _ReconnectingWebSocketClient(
    this.client,
    this.label, {
    Duration? connectTimeout,
  }) : _connectTimeout = connectTimeout ?? _defaultConnectTimeout;

  /// A connect attempt has no timeout of its own, and a server can accept the
  /// connection and then never answer the upgrade. An attempt left waiting on
  /// that holds the connecting flag, which blocks every later attempt and
  /// every immediate retry until the app restarts.
  static const _defaultConnectTimeout = Duration(seconds: 15);

  static const _closeTimeout = Duration(seconds: 5);

  final Duration _connectTimeout;

  final MediaServerClient client;

  /// Names the server type in the log, since a report only shows the text.
  final String label;

  final _logger = Logger();

  WebSocketChannel? channel;
  StreamSubscription? _subscription;
  Timer? keepAliveTimer;
  Timer? _reconnectTimer;
  int _reconnectAttempt = 0;
  bool _disposed = false;
  bool _connecting = false;

  /// Counts [disconnect] calls, so a connect that was still opening can tell
  /// it was called off.
  int _disconnects = 0;

  final _messageController =
      StreamController<ServerWebSocketMessage>.broadcast();
  final _connectionController = StreamController<void>.broadcast();

  @override
  Stream<ServerWebSocketMessage> get messages => _messageController.stream;

  @override
  Stream<void> get connections => _connectionController.stream;

  /// The url to open, or null when the client has nothing to connect with.
  Uri? buildUri();

  /// Opens the socket, or answers null when there is nothing to connect with.
  /// Jellyfin and Emby open [buildUri]. Silo first asks for a ticket.
  Future<WebSocketChannel?> openChannel() async {
    final uri = buildUri();
    return uri == null ? null : WebSocketChannel.connect(uri);
  }

  /// What to do with each frame the server sends.
  void handleMessage(dynamic data);

  /// Called once the socket is open, for the types that start their keep alive
  /// straight away rather than waiting to be told an interval.
  void onConnected() {}

  /// Called when the server closes the socket, with its close code. True
  /// reconnects at once instead of after the backoff (Silo's access change).
  bool onServerClosed(int? closeCode) => false;

  @override
  Future<void> connect() async {
    if (_connecting) return;
    _connecting = true;
    try {
      await disconnect();
      if (_disposed) return;

      final opening = _disconnects;
      final socket = await openChannel();
      if (socket == null) return;
      // Opening can take a request first (Silo's ticket). A disconnect or a
      // dispose meanwhile wins, rather than this socket coming up after it.
      if (_disposed || opening != _disconnects) {
        unawaited(_closeQuietly(socket));
        return;
      }
      channel = socket;
      await socket.ready.timeout(_connectTimeout);
      _reconnectAttempt = 0;
      onConnected();
      logLifecycle('$label WebSocket connected');
      _connectionController.add(null);

      _subscription = socket.stream.listen(
        handleMessage,
        onError: (error) {
          logFailure('$label WebSocket error, reconnecting', error);
          _dropAndReconnect();
        },
        onDone: () {
          final atOnce = onServerClosed(socket.closeCode);
          logLifecycle('$label WebSocket closed, reconnecting');
          _dropAndReconnect(atOnce: atOnce);
        },
      );
    } catch (e) {
      logFailure('$label WebSocket connection failed, retrying', e);
      _dropAndReconnect();
    } finally {
      _connecting = false;
    }
  }

  /// Clearing the channel is what lets an immediate retry through, since a
  /// stale one left in place reads as a live connection.
  void _dropAndReconnect({bool atOnce = false}) {
    keepAliveTimer?.cancel();
    keepAliveTimer = null;
    final stale = channel;
    channel = null;
    unawaited(_closeQuietly(stale));
    if (atOnce && !_disposed) {
      _reconnectAttempt = 0;
      _reconnectTimer?.cancel();
      _reconnectTimer = Timer(Duration.zero, () => connect());
      return;
    }
    scheduleReconnect();
  }

  /// Closes without letting the close itself hang, which it can when the
  /// other end never answered.
  Future<void> _closeQuietly(WebSocketChannel? socket) async {
    if (socket == null) return;
    try {
      await socket.sink.close().timeout(_closeTimeout);
    } catch (_) {}
  }

  /// Keeps trying for as long as the session lasts. A server can be down far
  /// longer than any fixed run of attempts, and giving up leaves the client
  /// unreachable until it is signed in again.
  void scheduleReconnect() {
    if (_disposed) return;

    final baseDelay = min(30000, 1000 * (1 << min(_reconnectAttempt, 5)));
    final jitter = Random().nextInt(baseDelay ~/ 2 + 1);
    _reconnectAttempt++;

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(
      Duration(milliseconds: baseDelay + jitter),
      () => connect(),
    );
  }

  @override
  void retryNow() {
    if (_disposed || _connecting || channel != null) return;
    _reconnectAttempt = 0;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    unawaited(connect());
  }

  void logLifecycle(String message) {
    _logger.i(message);
    _record(message, LogLevel.info);
  }

  /// Without this a report shows the socket closing and then nothing at all,
  /// whether the retries are running or not.
  void logFailure(String message, Object error) {
    _logger.e(message, error: error);
    _record(message, LogLevel.warning, error);
  }

  void _record(String message, LogLevel level, [Object? error]) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().network(message, level: level, error: error);
  }

  void warn(String message, Object error) =>
      _logger.w(message, error: error);

  void emit(ServerWebSocketMessage message) => _messageController.add(message);

  void sendKeepAlive() => send('KeepAlive');

  @override
  void send(String messageType, [Object? data]) {
    // Held feeds are asked for again once the socket opens, so anything sent
    // while it's still opening would reach the server twice.
    if (_connecting) return;
    channel?.sink.add(jsonEncode({'MessageType': messageType, 'Data': ?data}));
  }

  @override
  Future<void> disconnect() async {
    _disconnects++;
    keepAliveTimer?.cancel();
    keepAliveTimer = null;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;

    // Cleared before the waiting below, so a teardown that drags leaves the
    // client looking disconnected rather than half connected.
    final subscription = _subscription;
    final open = channel;
    _subscription = null;
    channel = null;

    try {
      await subscription?.cancel().timeout(_closeTimeout);
    } catch (_) {}
    await _closeQuietly(open);
  }

  @override
  void dispose() {
    _disposed = true;
    disconnect();
    _messageController.close();
    _connectionController.close();
  }

  /// Asks again for the user data of [ids], and of their seasons and shows
  /// for the unwatched counts, and passes it on as a user data change. For
  /// servers whose socket doesn't send it in the app's shape.
  Future<void> refreshUserData(Set<String> ids) async {
    try {
      final items = await _withUserData(ids);
      final parents = {
        for (final item in items)
          for (final key in const ['SeasonId', 'SeriesId'])
            if (item[key] case final String id) id,
      }..removeAll(ids);
      if (parents.isNotEmpty) items.addAll(await _withUserData(parents));
      if (_disposed) return;
      emit(
        UserDataChangedMessage(
          userId: client.userId ?? '',
          userDataList: [
            for (final item in items)
              if (item['UserData'] case final Map userData)
                {
                  // A server can drop the percentage once an item is finished,
                  // and a missing key would leave the old progress bar up.
                  'PlayedPercentage': null,
                  ...userData.cast<String, dynamic>(),
                  'ItemId': item['Id'],
                },
          ],
        ),
      );
    } catch (e) {
      warn("$label watch state couldn't be refreshed", e);
    }
  }

  Future<List<Map>> _withUserData(Set<String> ids) async {
    final result = await client.itemsApi.getItems(
      ids: ids.toList(),
      fields: 'UserData',
      limit: ids.length,
      enableTotalRecordCount: false,
    );
    return [
      for (final item in result['Items'] as List? ?? const [])
        if (item is Map) item,
    ];
  }
}

class JellyfinWebSocketClient extends _ReconnectingWebSocketClient {
  JellyfinWebSocketClient(MediaServerClient client, {Duration? connectTimeout})
    : super(client, 'Jellyfin', connectTimeout: connectTimeout);

  static const _keepAliveIntervalSeconds = 30;

  @override
  Uri? buildUri() {
    final wsUrl = client.baseUrl.replaceFirst('http', 'ws');
    final token = client.accessToken ?? '';
    return Uri.parse('$wsUrl/socket?ApiKey=$token');
  }

  @override
  void onConnected() {
    keepAliveTimer?.cancel();
    keepAliveTimer = Timer.periodic(
      const Duration(seconds: _keepAliveIntervalSeconds),
      (_) => sendKeepAlive(),
    );
  }

  @override
  void handleMessage(dynamic data) {
    try {
      final msg = WebSocketMessageParser.parse(data.toString());
      if (msg != null) emit(msg);
    } catch (e) {
      warn('Jellyfin WebSocket message could not be parsed', e);
    }
  }
}

class EmbyWebSocketClient extends _ReconnectingWebSocketClient {
  EmbyWebSocketClient(MediaServerClient client, {Duration? connectTimeout})
    : super(client, 'Emby', connectTimeout: connectTimeout);

  @override
  Uri? buildUri() {
    final token = client.accessToken;
    if (token == null) return null;
    final wsUrl = client.baseUrl.replaceFirst('http', 'ws');
    final deviceId = Uri.encodeComponent(client.deviceInfo.id);
    return Uri.parse('$wsUrl/embywebsocket?api_key=$token&deviceId=$deviceId');
  }

  @override
  void handleMessage(dynamic data) {
    try {
      final json = jsonDecode(data.toString()) as Map<String, dynamic>;
      final messageType = json['MessageType'] as String?;

      // Emby names the interval it wants rather than taking a fixed one.
      if (messageType == 'ForceKeepAlive') {
        final intervalSeconds = (json['Data'] as num?)?.toInt() ?? 60;
        keepAliveTimer?.cancel();
        keepAliveTimer = Timer.periodic(
          Duration(seconds: intervalSeconds ~/ 2),
          (_) => sendKeepAlive(),
        );
        return;
      }

      final msg = WebSocketMessageParser.parseJson(json);
      if (msg != null) emit(msg);
    } catch (e) {
      warn('Emby WebSocket message could not be parsed', e);
    }
  }
}

/// Plex's socket announces playback on every device but never a watched
/// toggle, so when a session pauses or stops, the item's user data is asked
/// for again, along with its season and show for their unwatched counts.
class PlexWebSocketClient extends _ReconnectingWebSocketClient {
  PlexWebSocketClient(MediaServerClient client, {Duration? connectTimeout})
    : super(client, 'Plex', connectTimeout: connectTimeout);

  /// The last state each playback session reported. A paused player repeats
  /// itself every few seconds, and only the change is worth a refresh.
  final _sessionStates = <String, String>{};

  @override
  Uri? buildUri() {
    final token = client.accessToken;
    if (token == null) return null;
    final wsUrl = client.baseUrl.replaceFirst('http', 'ws');
    return Uri.parse(
      '$wsUrl/:/websockets/notifications?filters=playing'
      '&X-Plex-Token=${Uri.encodeQueryComponent(token)}',
    );
  }

  /// Plex's socket only talks one way.
  @override
  void send(String messageType, [Object? data]) {}

  @override
  void handleMessage(dynamic data) {
    try {
      final json = jsonDecode(data.toString()) as Map<String, dynamic>;
      final container = json['NotificationContainer'] as Map?;
      final sessions =
          container?['PlaySessionStateNotification'] as List? ?? const [];
      final changed = <String>{};
      for (final session in sessions) {
        if (session is! Map) continue;
        final key = '${session['sessionKey']}';
        final state = session['state']?.toString();
        final previous = _sessionStates[key];
        if (state == 'stopped' || state == null) {
          _sessionStates.remove(key);
        } else {
          _sessionStates[key] = state;
        }
        if (state != previous &&
            (state == 'paused' || state == 'stopped') &&
            session['ratingKey'] != null) {
          changed.add('${session['ratingKey']}');
        }
      }
      if (changed.isNotEmpty) unawaited(refreshUserData(changed));
    } catch (e) {
      warn('Plex WebSocket message could not be parsed', e);
    }
  }
}

/// Audiobookshelf talks socket.io (Engine.IO 4) over the websocket: the
/// server opens with `0`, pings with `2` for a `3` back, and sends events as
/// `42["name",data]`. The socket only joins the user's room once it has sent
/// the token in an `auth` event.
class AbsSocketClient extends _ReconnectingWebSocketClient {
  AbsSocketClient(MediaServerClient client, {Duration? connectTimeout})
    : super(client, 'Audiobookshelf', connectTimeout: connectTimeout);

  @override
  Uri? buildUri() {
    if (client.accessToken == null) return null;
    final wsUrl = client.baseUrl.replaceFirst('http', 'ws');
    return Uri.parse('$wsUrl/socket.io/?EIO=4&transport=websocket');
  }

  /// Nothing the app sends means anything to this socket.
  @override
  void send(String messageType, [Object? data]) {}

  @override
  void handleMessage(dynamic data) {
    final frame = data.toString();
    try {
      if (frame == '2') {
        channel?.sink.add('3');
      } else if (frame.startsWith('0')) {
        channel?.sink.add('40');
      } else if (frame.startsWith('40')) {
        channel?.sink.add('42${jsonEncode(['auth', client.accessToken])}');
      } else if (frame.startsWith('42')) {
        final event = jsonDecode(frame.substring(2));
        if (event is! List || event.isEmpty || event.first is! String) return;
        final name = event.first as String;
        if (name == 'invalid_token') {
          logFailure('$label socket refused the token', name);
          return;
        }
        final abs = onlineClientOf(client);
        if (abs is! AbsMediaServerClient) return;
        final ids = abs.applySocketEvent(name, event.length > 1 ? event[1] : null);
        if (ids.isNotEmpty) unawaited(refreshUserData(ids));
      }
    } catch (e) {
      warn("$label socket message couldn't be parsed", e);
    }
  }
}

class SocketHandler {
  /// How a client is built for a server. Overridden in tests, where there is
  /// no server to open a socket against.
  final ServerWebSocketClient Function(MediaServerClient) _clientFactory;

  SocketHandler({
    ServerWebSocketClient Function(MediaServerClient)? clientFactory,
  }) : _clientFactory = clientFactory ?? ServerWebSocketClient.forServer;

  ServerWebSocketClient? _wsClient;
  final _eventController =
      StreamController<ServerWebSocketMessage>.broadcast();
  final _connectionController = StreamController<void>.broadcast();
  StreamSubscription? _forwardSub;
  StreamSubscription? _connectionSub;

  Stream<ServerWebSocketMessage> get events => _eventController.stream;

  Stream<void> get connections => _connectionController.stream;

  /// How many listeners hold each feed, e.g. `Sessions` or `ScheduledTasksInfo`.
  final _feeds = <String, int>{};

  /// Starts a periodic server feed (`<feed>Start` with `0,1000`). Counted, so
  /// the feed stops only when its last holder lets go.
  void subscribe(String feed) {
    final count = _feeds[feed] ?? 0;
    _feeds[feed] = count + 1;
    if (count == 0) _wsClient?.send('${feed}Start', '0,1000');
  }

  void unsubscribe(String feed) {
    final count = _feeds[feed] ?? 0;
    if (count <= 1) {
      if (_feeds.remove(feed) != null) _wsClient?.send('${feed}Stop');
    } else {
      _feeds[feed] = count - 1;
    }
  }

  void connectTo(MediaServerClient client) {
    disconnect();
    // The server would list the theme preview as a session it can control.
    if (PreviewMode.active) return;
    _wsClient = _clientFactory(client);
    _forwardSub = _wsClient!.messages.listen(_eventController.add);
    _connectionSub = _wsClient!.connections.listen((_) {
      // A new socket starts with no feeds, so the held ones are asked for again.
      for (final feed in _feeds.keys) {
        _wsClient?.send('${feed}Start', '0,1000');
      }
      _connectionController.add(null);
    });
    _wsClient!.connect();
  }

  void retryNow() => _wsClient?.retryNow();

  void disconnect() {
    _forwardSub?.cancel();
    _forwardSub = null;
    _connectionSub?.cancel();
    _connectionSub = null;
    _wsClient?.dispose();
    _wsClient = null;
  }

  void dispose() {
    disconnect();
    _eventController.close();
    _connectionController.close();
  }
}
