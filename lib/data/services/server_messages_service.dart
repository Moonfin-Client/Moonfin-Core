import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../models/notification_history_item.dart';
import '../models/server_message.dart';
import 'moonbase_endpoint.dart';
import 'storage_path_service.dart';

/// Holds the admin messages for the server the user is signed in to, and which
/// ones this user has already read. Also holds the server's notification
/// history, since both are reached from the same messages button.
/// Messages are cached on disk so the list still opens offline, and so a message
/// posted while the app was closed is there on the next launch. The live event
/// only reaches clients that are running.
class ServerMessagesService extends ChangeNotifier {
  final PreferenceStore _store;
  final Dio _dio;

  List<ServerMessage> _messages = const [];
  Set<String> _readIds = <String>{};
  String? _scopeKey;
  // The server ID the scope was made with, which a refresh without one (a
  // push or a stream event) reuses for the same server.
  String? _scopeServerUrl;
  String? _scopeServerId;
  // Moves on whenever the account changes, so a refresh started for an
  // earlier session drops its result even after a switch back.
  int _generation = 0;
  // Refreshes in the order they started, so an older fetch that answers
  // last doesn't replace a newer list.
  int _started = 0;
  int _applied = 0;
  bool _supported = false;
  bool _notificationsSupported = false;
  List<NotificationHistoryItem> _notifications = const [];
  int _notificationUnread = 0;

  ServerMessagesService(this._store, {@visibleForTesting Dio? dio})
    : _dio = dio ?? Dio() {
    if (dio == null) {
      configureServerDio(_dio);
      _dio.interceptors.add(redirectInterceptor(_dio));
    }
  }

  /// True when the server plugin has the messages endpoints.
  bool get supported => _supported;

  /// Messages to show, in the order the admin arranged them in Moonbase.
  List<ServerMessage> get messages => _messages;

  int get unreadCount =>
      _messages.where((message) => !_readIds.contains(message.id)).length;

  bool isRead(String id) => _readIds.contains(id);

  /// True when at least one message has not been read yet.
  bool get hasUnread => unreadCount > 0;

  /// Unread messages the admin marked as "open the window".
  List<ServerMessage> get pendingPopups => _messages
      .where(
        (message) =>
            message.delivery == ServerMessageDelivery.popup &&
            !_readIds.contains(message.id),
      )
      .toList();

  /// True when the server keeps a notification history for this user.
  bool get notificationsSupported => _notificationsSupported;

  /// The history, newest first.
  List<NotificationHistoryItem> get notifications => _notifications;

  int get notificationUnread => _notificationUnread;

  /// Whether the messages button has anything to open.
  bool get hasAnything => _messages.isNotEmpty || _notifications.isNotEmpty;

  /// What the messages button counts: unread messages and notifications.
  int get badgeCount => unreadCount + _notificationUnread;

  void setSupported(bool value, {bool notifications = false}) {
    if (_supported == value && _notificationsSupported == notifications) {
      return;
    }
    _supported = value;
    _notificationsSupported = notifications;
    if (!notifications) {
      _notifications = const [];
      _notificationUnread = 0;
    }
    notifyListeners();
  }

  /// Adds an alert that just came in live, ahead of the next fetch.
  void noteNotification(NotificationHistoryItem item) {
    if (!_notificationsSupported) return;
    if (_notifications.any((existing) => existing.id == item.id)) return;
    _notifications = [item, ..._notifications];
    _notificationUnread++;
    notifyListeners();
  }

  Future<void> refreshNotifications(MediaServerClient client) async {
    if (!_notificationsSupported) return;
    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return;
      final response = await _dio.get(
        '${ep.base}/Moonfin/Notifications/History',
        queryParameters: {'limit': 50},
        options: Options(headers: ep.headers),
      );
      final data = response.data;
      // A sign out during the fetch already cleared the history.
      if (data is! Map || !_notificationsSupported) return;
      final items = data['items'] ?? data['Items'];
      final unread = data['unreadCount'] ?? data['UnreadCount'];
      _notifications = [
        if (items is List)
          for (final entry in items.whereType<Map>())
            ?NotificationHistoryItem.fromJson(Map<String, dynamic>.from(entry)),
      ];
      _notificationUnread = unread is num ? unread.toInt() : 0;
      notifyListeners();
    } catch (_) {}
  }

  Future<void> markNotificationsRead(MediaServerClient client) async {
    if (_notificationUnread == 0) return;
    _notificationUnread = 0;
    notifyListeners();
    await _sendNotificationsCall(client, 'POST', '/History/Read');
  }

  Future<void> clearNotifications(MediaServerClient client) async {
    _notifications = const [];
    _notificationUnread = 0;
    notifyListeners();
    await _sendNotificationsCall(client, 'DELETE', '/History');
  }

  Future<void> _sendNotificationsCall(
    MediaServerClient client,
    String method,
    String path,
  ) async {
    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return;
      await _dio.request<void>(
        '${ep.base}/Moonfin/Notifications$path',
        options: Options(method: method, headers: ep.headers),
      );
    } catch (_) {}
  }

  /// Loads the cached list, then asks the server for a fresh one.
  Future<void> refresh(MediaServerClient client, {String? serverId}) async {
    final serverUrl = _normalizedUrl(client.baseUrl);
    if ((serverId?.trim().isEmpty ?? true) && _scopeServerUrl == serverUrl) {
      serverId = _scopeServerId;
    }
    final scope = _scopeKeyFor(client, serverId: serverId);
    if (scope != _scopeKey) _generation++;
    final generation = _generation;
    _scopeKey = scope;
    _scopeServerUrl = serverUrl;
    final started = ++_started;
    _scopeServerId = serverId;
    _readIds = _loadReadIds();

    if (_messages.isEmpty) {
      final cached = await _readCache(scope);
      // A sign out or another account's refresh meanwhile owns the list now.
      if (_generation != generation) return;
      // A newer refresh's fetched list stays over this older cache read.
      if (cached.isNotEmpty && _applied < started) {
        _messages = cached;
        notifyListeners();
      }
    }

    unawaited(refreshNotifications(client));

    if (!_supported) {
      // No plugin, or one without the messages endpoints. The cache above is all
      // we can show.
      return;
    }

    final fetched = await _fetch(client);
    if (_generation != generation) return;
    if (fetched == null) {
      // Server unreachable. Keep whatever the cache gave us.
      return;
    }
    if (started < _applied) return;
    _applied = started;

    _messages = fetched;
    _pruneReadIds();
    await _writeCache(scope, fetched);
    notifyListeners();
  }

  Future<void> markRead(String id) async {
    if (_readIds.contains(id)) return;
    _readIds = {..._readIds, id};
    await _saveReadIds();
    notifyListeners();
  }

  /// Marks the "open the window" messages as read in one go. Showing them counts
  /// as reading them, otherwise the window would open again on every refresh.
  Future<void> markPopupsRead() async {
    final ids = pendingPopups.map((message) => message.id).toSet();
    if (ids.isEmpty) return;
    _readIds = {..._readIds, ...ids};
    await _saveReadIds();
    notifyListeners();
  }

  Future<void> markAllRead() async {
    final all = _messages.map((message) => message.id).toSet();
    if (all.difference(_readIds).isEmpty) return;
    _readIds = {..._readIds, ...all};
    await _saveReadIds();
    notifyListeners();
  }

  /// Forgets everything. Called on sign out, so the next user does not inherit
  /// another user's messages.
  void clear() {
    _messages = const [];
    _readIds = <String>{};
    _scopeKey = null;
    _scopeServerUrl = null;
    _scopeServerId = null;
    _generation++;
    _supported = false;
    _notificationsSupported = false;
    _notifications = const [];
    _notificationUnread = 0;
    notifyListeners();
  }

  // Network
  Future<List<ServerMessage>?> _fetch(MediaServerClient client) async {
    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return null;
      final response = await _dio.get(
        '${ep.base}/Moonfin/Messages',
        options: Options(headers: ep.headers),
      );

      return _parse(response.data);
    } catch (_) {
      return null;
    }
  }

  static List<ServerMessage> _parse(dynamic payload) {
    final raw = switch (payload) {
      List() => payload,
      Map() => payload['items'] ?? payload['Items'] ?? const [],
      _ => const [],
    };

    if (raw is! List) return const [];

    final messages = <ServerMessage>[];
    for (final entry in raw) {
      if (entry is! Map) continue;
      final message = ServerMessage.fromJson(Map<String, dynamic>.from(entry));
      if (message != null) messages.add(message);
    }

    return messages;
  }

  // Read state
  /// One key per server and user, so messages read on one server do not look
  /// read on another.
  static String _normalizedUrl(String url) =>
      url.toLowerCase().trim().replaceAll(RegExp(r'[^a-z0-9]+'), '_');

  String _scopeKeyFor(MediaServerClient client, {String? serverId}) {
    final resolvedServer = (serverId?.trim().isNotEmpty ?? false)
        ? serverId!.trim()
        : _normalizedUrl(client.baseUrl);
    final userId = (_store.getString('pref_last_user_id') ?? '').trim();
    return userId.isEmpty ? resolvedServer : '${resolvedServer}_$userId';
  }

  String get _readIdsKey => 'pref_server_messages_read_$_scopeKey';

  Set<String> _loadReadIds() {
    if (_scopeKey == null) return <String>{};
    return (_store.getStringList(_readIdsKey) ?? const <String>[]).toSet();
  }

  Future<void> _saveReadIds() async {
    if (_scopeKey == null) return;
    await _store.setStringList(_readIdsKey, _readIds.toList());
  }

  /// Drops read IDs for messages the server no longer sends, so the list does
  /// not grow forever.
  void _pruneReadIds() {
    final live = _messages.map((message) => message.id).toSet();
    final kept = _readIds.intersection(live);
    if (kept.length == _readIds.length) return;
    _readIds = kept;
    unawaited(_saveReadIds());
  }

  // Disk cache
  Future<File?> _cacheFile(String scope) async {
    try {
      final dir = await GetIt.instance<StoragePathService>()
          .getMessageCacheDir();
      return File('${dir.path}/$scope.json');
    } catch (_) {
      return null;
    }
  }

  Future<List<ServerMessage>> _readCache(String scope) async {
    try {
      final file = await _cacheFile(scope);
      if (file == null || !await file.exists()) return const [];
      return _parse(jsonDecode(await file.readAsString()));
    } catch (_) {
      return const [];
    }
  }

  Future<void> _writeCache(String scope, List<ServerMessage> messages) async {
    try {
      final file = await _cacheFile(scope);
      if (file == null) return;
      await file.writeAsString(
        jsonEncode(messages.map((message) => message.toJson()).toList()),
      );
    } catch (_) {}
  }
}
