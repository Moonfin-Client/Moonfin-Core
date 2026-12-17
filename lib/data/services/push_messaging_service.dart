import 'dart:async';

import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/session_epoch.dart';
import '../../firebase_options.dart';
import '../../ui/navigation/app_router.dart';
import '../../ui/navigation/deep_link_navigator.dart';
import '../../ui/widgets/server_messages_dialog.dart';
import '../../util/platform_detection.dart';
import 'plugin_sync_service.dart';
import 'seerr_notification_service.dart';
import 'server_messages_service.dart';

/// Every push carries a notification block, so the OS draws background and
/// terminated notifications. Nothing to do here.
@pragma('vm:entry-point')
Future<void> pushBackgroundHandler(RemoteMessage message) async {}

/// Client side of the push notification path. The plugin sends FCM messages
/// carrying both a notification block (title/body) and a data route, so the OS
/// renders background/terminated notifications and this service only handles
/// token registration and taps. Foreground messages go to the in-app alerts,
/// which drop them when the SSE settings stream already showed the same one.
///
/// Firebase stays untouched until a signed-in server's plugin can deliver
/// push, so a phone that never meets one never contacts Google.
class PushMessagingService extends ChangeNotifier {
  Future<void>? _startFuture;
  String? _lastRegisteredToken;
  bool _listenerAttached = false;

  /// True when this device holds a registered push token with the active server.
  bool get isRegistered => _lastRegisteredToken != null;

  void _setRegisteredToken(String? token) {
    if (token == _lastRegisteredToken) return;
    _lastRegisteredToken = token;
    notifyListeners();
  }

  /// Set when a registration attempt was skipped or failed because the plugin
  /// wasn't reachable or couldn't push yet, so the availability listener can
  /// retry it.
  bool _pendingRegistration = false;

  /// Repeated and concurrent callers share one start. A failed start clears
  /// itself so a later call can retry.
  Future<void> _start() => _startFuture ??= _doStart();

  Future<void> _doStart() async {
    try {
      await Firebase.initializeApp(
        options: PlatformDetection.isAndroid
            ? null
            : DefaultFirebaseOptions.currentPlatform,
      );
    } on FirebaseException catch (e) {
      // A duplicate-app error means Firebase was already initialized, which is
      // fine. Anything else stops push setup.
      if (e.code != 'duplicate-app') {
        _startFuture = null;
        return;
      }
    } catch (_) {
      _startFuture = null;
      return;
    }

    final messaging = FirebaseMessaging.instance;

    try {
      await messaging.requestPermission();
    } catch (_) {}

    messaging.onTokenRefresh.listen((token) {
      _registerToken(token, SessionEpoch.shared.capture());
    });

    FirebaseMessaging.onMessage.listen(_showForegroundMessage);

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _navigateFromMessage(message);
    });

    try {
      final initial = await messaging.getInitialMessage();
      if (initial != null) {
        _navigateFromMessage(initial);
      }
    } catch (_) {}
  }

  /// Registers the current FCM token after login, starting Firebase first if
  /// the plugin can deliver push. Otherwise it waits for the availability
  /// listener, which retries once a server can.
  ///
  /// [session] is the account change the registration is for. A registration
  /// that finishes after another switch leaves the bookkeeping to the new
  /// account's own, which would otherwise take the token as already sent.
  Future<void> registerWithCurrentToken({SessionToken? session}) async {
    if (!PlatformDetection.isMobile) return;
    final current = session ?? SessionEpoch.shared.capture();
    if (current.isStale) return;
    // A server switch reuses the same FCM token, so drop the last server's
    // registration first and let this one get its own.
    _setRegisteredToken(null);
    _attachAvailabilityListener();
    final sync = GetIt.instance.isRegistered<PluginSyncService>()
        ? GetIt.instance<PluginSyncService>()
        : null;
    if (sync == null || !sync.pushSupported) {
      _pendingRegistration = true;
      return;
    }
    try {
      await _start();
      // A sign-out meanwhile turned auto-init off and dropped the token, and
      // turning it back on here would make a new one.
      if (current.isStale) return;
      // Someone who turned notifications down never gets a token from Google.
      final settings =
          await FirebaseMessaging.instance.getNotificationSettings();
      if (current.isStale) return;
      if (settings.authorizationStatus == AuthorizationStatus.denied) return;
      // Info.plist turns auto-init off, and the iOS plugin won't ask for an
      // APNs token until it's back on. getToken fails until that token lands.
      if (PlatformDetection.isIOS) {
        await FirebaseMessaging.instance.setAutoInitEnabled(true);
        for (var i = 0; i < 10; i++) {
          if (await FirebaseMessaging.instance.getAPNSToken() != null) break;
          await Future.delayed(const Duration(milliseconds: 300));
        }
      }
      if (current.isStale) return;
      final token = await FirebaseMessaging.instance.getToken();
      if (current.isStale) return;
      if (token == null) {
        debugPrint('PushMessagingService: getToken returned null');
      }
      await _registerToken(token, current);
    } catch (e) {
      debugPrint('PushMessagingService: register failed: $e');
      if (current.isCurrent) _pendingRegistration = true;
    }
  }

  /// Retries enrollment once the plugin can deliver push, covering
  /// registrations that were skipped while its availability check was still
  /// in flight.
  void _attachAvailabilityListener() {
    if (_listenerAttached) return;
    if (!GetIt.instance.isRegistered<PluginSyncService>()) return;
    _listenerAttached = true;
    final sync = GetIt.instance<PluginSyncService>();
    sync.addListener(() {
      if (sync.pushSupported && _pendingRegistration) {
        _pendingRegistration = false;
        unawaited(registerWithCurrentToken());
      }
    });
  }

  Future<void> _registerToken(String? token, SessionToken session) async {
    if (!PlatformDetection.isMobile) return;
    if (token == null || token.isEmpty) {
      debugPrint('PushMessagingService: skip register, no FCM token');
      return;
    }
    if (token == _lastRegisteredToken) return;

    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client == null ||
        client.accessToken == null ||
        client.accessToken!.isEmpty) {
      debugPrint('PushMessagingService: skip register, no active session');
      _pendingRegistration = true;
      return;
    }

    if (!GetIt.instance.isRegistered<PluginSyncService>()) {
      debugPrint('PushMessagingService: skip register, plugin sync unavailable');
      _pendingRegistration = true;
      return;
    }
    final sync = GetIt.instance<PluginSyncService>();

    final sent = await sync.registerPushDevice(
      client,
      token: token,
      platform: PlatformDetection.isIOS ? 'ios' : 'android',
      deviceId: _deviceId(token),
    );
    if (session.isStale) return;
    if (!sent) {
      _pendingRegistration = true;
      return;
    }
    _pendingRegistration = false;
    _setRegisteredToken(token);
  }

  /// Unregister this device with the plugin, e.g. on logout. With
  /// [deleteToken] the FCM token and the Firebase installation ID go too, so
  /// it's only passed when no other signed-in server still sends to it.
  Future<void> unregister({bool deleteToken = false}) async {
    if (!PlatformDetection.isMobile) return;

    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null && GetIt.instance.isRegistered<PluginSyncService>()) {
      await GetIt.instance<PluginSyncService>().unregisterPushDevice(
        client,
        deviceId: _deviceId(_lastRegisteredToken),
      );
    }
    _setRegisteredToken(null);

    final started = _startFuture;
    if (deleteToken && started != null) {
      try {
        await started;
        // iOS keeps this flag across launches, so turn it off before Firebase
        // can make a new token by itself.
        if (PlatformDetection.isIOS) {
          await FirebaseMessaging.instance.setAutoInitEnabled(false);
        }
        await FirebaseMessaging.instance.deleteToken();
        // Firebase keeps the installation ID until the app deletes it.
        await FirebaseInstallations.instance.delete();
      } catch (e) {
        debugPrint('PushMessagingService: Firebase cleanup failed: $e');
      }
    }
  }

  /// Reuses the app's Jellyfin device id so the plugin can tie the push
  /// registration to the same session; falls back to the token hash if the id
  /// is unavailable.
  String _deviceId(String? token) {
    if (GetIt.instance.isRegistered<DeviceInfo>()) {
      final id = GetIt.instance<DeviceInfo>().id.trim();
      if (id.isNotEmpty) return id;
    }
    return (token ?? '').hashCode.toString();
  }

  void _navigateFromMessage(RemoteMessage message) {
    final route = message.data['route'];
    if (route is! String) return;

    final trimmed = route.trim();
    if (trimmed.isEmpty) return;

    // Messages open a window over whatever is on screen, so there is no page to
    // go to.
    if (trimmed == serverMessagesPushRoute) {
      openServerMessagesFromNotification();
      return;
    }

    unawaited(openLinkedRoute(appRouter, trimmed));
  }

  static void _showForegroundMessage(RemoteMessage message) {
    final getIt = GetIt.instance;
    final rawRoute = message.data['route'];
    final route = rawRoute is String ? rawRoute.trim() : '';
    if (route == serverMessagesPushRoute) {
      // The refresh only opens the window for messages the stream hasn't
      // already opened it for.
      if (getIt.isRegistered<ServerMessagesService>() &&
          getIt.isRegistered<MediaServerClient>()) {
        unawaited(
          getIt<ServerMessagesService>().refresh(getIt<MediaServerClient>()),
        );
      }
      return;
    }

    if (!getIt.isRegistered<SeerrNotificationService>()) return;
    final requestId = message.data['requestId'];
    final category = message.data['category'];
    unawaited(
      getIt<SeerrNotificationService>().showPush(
        message.notification?.title ?? '',
        message.notification?.body ?? '',
        route,
        requestId: requestId is String ? requestId : null,
        isRequest: message.data['kind'] == 'request',
        category: category is String ? category : null,
      ),
    );
  }
}
