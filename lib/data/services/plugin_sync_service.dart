import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';
import 'package:server_plex/server_plex.dart' show plexItemToJellyfin;
import 'package:server_silo/server_silo.dart';

import '../../auth/services/silo_token_storage.dart';
import '../../auth/store/authentication_store.dart';
import '../../data/repositories/seerr_repository.dart';
import '../models/notification_history_item.dart';
import 'seerr/seerr_discover_sliders.dart';
import 'incomplete_recordings_service.dart';
import 'leaving_soon.dart';
import 'recording_owners_service.dart';
import 'moonbase_endpoint.dart';
import 'server_messages_service.dart';
import 'settings_stream_transport.dart';
import 'storage_path_service.dart';
import 'synced_fields.dart';
import 'theme_store_service.dart';
import '../../ui/widgets/navigation_layout.dart';
import '../../preview/preview_mode.dart';
import '../../preference/home_rows.dart';
import '../../preference/home_section_config.dart';
import '../../l10n/current_app_localizations.dart';
import '../../preference/preference_constants.dart' as prefs;
import '../../preference/seerr_preferences.dart';
import '../../preference/seerr_row_config.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import '../../util/signed_in_server_features.dart';

enum _PluginAvailabilityStatus { available, unavailable, unknown }

/// Bounds for the plugin's own requests.
///
/// Without them the socket falls back to whatever the system allows, which is
/// minutes on a link that drops connection attempts. Sign-in waits on the
/// themes call before it reads the profile that decides which home rows exist,
/// so a request left hanging there holds the whole profile back. The
/// incomplete recordings service shares them.
BaseOptions pluginRequestOptions() => BaseOptions(
  connectTimeout: const Duration(seconds: 8),
  receiveTimeout: const Duration(seconds: 30),
);

class PluginSyncService extends ChangeNotifier {
  static const List<String> supportedProfiles = <String>[
    'global',
    'desktop',
    'mobile',
    'tv',
  ];

  final UserPreferences _prefs;
  final PreferenceStore _store;
  final Dio _dio;

  SeerrPreferences get _seerrPrefs => GetIt.instance<SeerrPreferences>();

  /// Not seerrBlockNsfw. Older versions of this app store false under that
  /// name whatever the viewer picked, and reading it would turn the filter off.
  static const _seerrHideNsfwKey = 'seerrHideNsfw';

  /// Null when the app has not registered it yet, which is the case in tests
  /// that only exercise settings sync.
  ServerMessagesService? get _messages =>
      GetIt.instance.isRegistered<ServerMessagesService>()
      ? GetIt.instance<ServerMessagesService>()
      : null;

  IncompleteRecordingsService? get _incompleteRecordings =>
      GetIt.instance.isRegistered<IncompleteRecordingsService>()
      ? GetIt.instance<IncompleteRecordingsService>()
      : null;

  RecordingOwnersService? get _recordingOwners =>
      GetIt.instance.isRegistered<RecordingOwnersService>()
      ? GetIt.instance<RecordingOwnersService>()
      : null;

  bool _pluginAvailable = false;
  bool get pluginAvailable => _pluginAvailable;

  String? _pluginVersion;
  String? get pluginVersion => _pluginVersion;

  int _syncRetryCount = 0;
  Timer? _syncRetryTimer;
  bool _lastPingNotFound = false;

  String? _seerrUrl;
  String? get seerrUrl => _seerrUrl;
  bool _seerrEnabled = false;
  bool get seerrEnabled => _seerrEnabled;
  bool get seerrAvailable =>
      (_siloRequestsAvailable || (_pluginAvailable && _seerrEnabled)) &&
      _prefs.get(UserPreferences.seerrEnabled);

  /// Silo's own requests, which the request screens use there in place of
  /// Seerr. Set by [configureSeerr], and not tied to the plugin.
  bool _siloRequestsAvailable = false;

  /// Silo with requests off but issues on, where the Seerr entry opens the
  /// Issues tab alone.
  bool get seerrIssuesOnly =>
      _siloIssuesOnly && _prefs.get(UserPreferences.seerrEnabled);
  bool _siloIssuesOnly = false;

  /// Whether the nav shows the Seerr entry: requests, or Silo's issues alone.
  bool get seerrEntryAvailable => seerrAvailable || seerrIssuesOnly;
  bool _seerrInfoAvailable = false;
  bool get seerrInfoAvailable => _seerrInfoAvailable;

  bool _mdblistAvailable = false;
  bool get mdblistAvailable => _mdblistAvailable;
  bool _tmdbAvailable = false;
  bool get tmdbAvailable => _tmdbAvailable;

  /// Whether the plugin can hand out the titled TMDB thumb for a title the
  /// server doesn't have. An older plugin, or one without a TMDB key, can't.
  bool _tmdbThumbsSupported = false;
  bool get tmdbThumbsAvailable =>
      _pluginAvailable && _tmdbAvailable && _tmdbThumbsSupported;

  /// Whether the plugin can look up a person's social accounts on TMDB. It
  /// uses the user's own TMDB key before the server's, so the admin key alone
  /// doesn't decide it.
  bool _tmdbPersonLinksSupported = false;
  bool get tmdbPersonLinksAvailable =>
      _pluginAvailable && _tmdbPersonLinksSupported;
  bool _tmdbReviewsSupported = false;
  bool get tmdbReviewsAvailable => _pluginAvailable && _tmdbReviewsSupported;

  /// Whether the plugin can fill in a title the server doesn't have with its
  /// TMDB overview, score, logo and trailer.
  bool _tmdbDetailsSupported = false;
  bool get tmdbDetailsAvailable => _pluginAvailable && _tmdbDetailsSupported;

  /// Whether the plugin serves the JustWatch and TMDB discover chart rows.
  bool _discoverChartsSupported = false;

  /// Whether the admin turned on Moonbase's Leaving Soon countdown. Older
  /// plugins leave it out.
  bool _leavingSoonSupported = false;
  bool get leavingSoonSupported => _pluginAvailable && _leavingSoonSupported;

  /// Whether the admin lets viewers ask for a title to be removed.
  bool _leavingSoonRequestsSupported = false;
  bool get leavingSoonRequestsSupported =>
      _pluginAvailable && _leavingSoonRequestsSupported;
  bool _recommendationsSupported = false;
  bool get recommendationsSupported =>
      _pluginAvailable && _recommendationsSupported;
  bool _smartSearchEnabled = false;
  bool get smartSearchEnabled => _pluginAvailable && _smartSearchEnabled;

  /// Whether this user can open the arr calendar. Off when no Sonarr or Radarr
  /// is linked, or the admin kept the calendar to admins.
  bool _calendarAvailable = false;
  bool get calendarAvailable => _pluginAvailable && _calendarAvailable;

  /// Whether the server can fill the external row [type] (IMDb, TMDB, MDBList
  /// Watching Now, seasonal, Leaving Soon and the calendars), which decides
  /// both whether the row picker offers it and whether Home draws it. Null for
  /// every other row.
  /// [serverBuildsSeasonal] says whether the server makes its own seasonal row
  /// (Silo), and it's only asked when the plugin can't fill that row.
  bool? externalRowAvailable(
    prefs.HomeSectionType type, {
    bool Function()? serverBuildsSeasonal,
  }) {
    if (prefs.imdbChartSections.contains(type)) return _pluginAvailable;
    if (prefs.externalCharts[type] case final chart?) {
      if (!_pluginAvailable ||
          (chart.needsDiscoverCharts && !_discoverChartsSupported)) {
        return false;
      }
      return chart.usesMdblist
          ? _mdblistAvailable ||
                _prefs.get(UserPreferences.mdblistApiKey).trim().isNotEmpty
          : _tmdbAvailable ||
                _prefs.get(UserPreferences.tmdbApiKey).trim().isNotEmpty;
    }
    if (UserPreferences.isTmdbSectionType(type)) {
      return _pluginAvailable &&
          (_tmdbAvailable ||
              _prefs.get(UserPreferences.tmdbApiKey).trim().isNotEmpty);
    }
    return switch (type) {
      prefs.HomeSectionType.mdblistWatchingNow =>
        _pluginAvailable &&
            (_mdblistAvailable ||
                _prefs.get(UserPreferences.mdblistApiKey).trim().isNotEmpty),
      prefs.HomeSectionType.seasonal =>
        _pluginAvailable || (serverBuildsSeasonal?.call() ?? false),
      prefs.HomeSectionType.leavingSoon => leavingSoonSupported,
      prefs.HomeSectionType.radarrCalendar ||
      prefs.HomeSectionType.sonarrCalendar => calendarAvailable,
      _ => null,
    };
  }
  int _calendarDaysBack = 14;
  int get calendarDaysBack => _calendarDaysBack;
  int _calendarDaysAhead = 90;
  int get calendarDaysAhead => _calendarDaysAhead;
  bool _calendarReminders = false;
  bool get calendarRemindersAvailable => _pluginAvailable && _calendarReminders;

  /// Whether the plugin can read a title's Radarr/Sonarr queue, which says why
  /// a download is stuck. Older plugins, and ones without Seerr set up, leave
  /// it out.
  bool _arrQueueAvailable = false;
  bool get arrQueueAvailable => _pluginAvailable && _arrQueueAvailable;

  /// Whether the server will take an uploaded diagnostic report. An older
  /// plugin, or none at all, leaves it false.
  bool _clientLogSupported = false;
  bool get clientLogSupported => _pluginAvailable && _clientLogSupported;

  /// Whether the plugin can deliver push, which is what starts Firebase on a
  /// phone. Older plugins leave the flag out and all of them could push.
  bool _pushSupported = false;
  bool get pushSupported => _pluginAvailable && _pushSupported;

  /// Whether the plugin keeps the newer notification choices, quiet hours and
  /// a notification history. Older plugins and Silo don't.
  bool _notificationCenter = false;
  bool get notificationCenter => _pluginAvailable && _notificationCenter;

  /// Whether Moonbase serves the avatar pack at `/Moonfin/Avatars`. Older
  /// plugins and Moonbase for Plex leave the flag out.
  bool _avatarsSupported = false;
  bool get avatarsSupported => _pluginAvailable && _avatarsSupported;

  /// Whether the Notifications screen does anything here. Older Jellyfin and
  /// Emby plugins still take the original switches, but on Plex and Silo only
  /// a Moonbase with the notification center does.
  bool get notificationsOffered =>
      notificationCenter ||
      (_pluginAvailable &&
          activeServerSupports((f) => f.supportsFullMoonfinPlugin));
  String? _activeThemeCacheServerId;

  final _seerrNotifications =
      StreamController<SeerrNotificationEvent>.broadcast();

  /// Seerr notifications the plugin pushed. Each listener holds its own
  /// subscription, so one going away never silences another.
  Stream<SeerrNotificationEvent> get seerrNotifications =>
      _seerrNotifications.stream;

  /// The server writes a heartbeat after 30 seconds without events, so a
  /// stream quiet for this long has missed more than one and counts as dead.
  static const Duration _settingsStreamIdleTimeout = Duration(seconds: 75);
  CancelToken? _settingsStreamCancelToken;
  StreamSubscription<String>? _settingsStreamSubscription;
  bool _settingsStreamReconnectPending = false;
  int _settingsStreamReconnectAttempt = 0;

  bool _isSyncingFromServer = false;
  final ThemeStoreService? _injectedThemeStore;
  Timer? _pushDebounceTimer;
  static const _pushDebounce = Duration(milliseconds: 1000);

  /// Profile JSON as last pushed to, or applied from, each server and profile.
  /// A push whose payload matches its entry is skipped, which is what stops an
  /// applied profile from echoing back up to the server.
  final Map<String, String> _lastSyncedProfileJson = {};

  /// Set while sign-in is still working out what the server holds.
  bool _readingProfileOnSignIn = false;

  PluginSyncService(
    this._prefs,
    this._store, {
    @visibleForTesting Dio? dio,
    @visibleForTesting ThemeStoreService? themeStore,
  }) : _dio = dio ?? Dio(pluginRequestOptions()),
       _injectedThemeStore = themeStore {
    // An injected Dio brings its own adapter, so only the one built here needs
    // the server interceptors.
    if (dio == null) {
      configureServerDio(_dio);
      _dio.interceptors.add(redirectInterceptor(_dio));
      _dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            ServerLog.network('→ ${options.method} ${options.uri}');
            handler.next(options);
          },
          onResponse: (response, handler) {
            ServerLog.network(
              '← ${response.statusCode} ${response.requestOptions.method} '
              '${response.requestOptions.uri}',
            );
            handler.next(response);
          },
          onError: (error, handler) {
            ServerLog.network(
              '✗ ${error.requestOptions.method} ${error.requestOptions.uri} '
              '(${error.response?.statusCode ?? error.type.name})',
              level: ServerLogLevel.error,
              error: error.message ?? error.toString(),
            );
            handler.next(error);
          },
        ),
      );
    }
    _prefs.addListener(_onPrefsChanged);
  }

  String _serverSyncKey(MediaServerClient client, {String? serverId}) {
    if (serverId != null && serverId.trim().isNotEmpty) {
      return serverId.trim();
    }
    final normalized = client.baseUrl.toLowerCase().trim();
    return normalized.replaceAll(RegExp(r'[^a-z0-9]+'), '_');
  }

  String _snapshotKey(MediaServerClient client, String profile) =>
      '${_serverSyncKey(client)}/$profile';

  dynamic _readValue(Map<String, dynamic> data, String key) {
    if (data.containsKey(key)) {
      return data[key];
    }

    if (key.isNotEmpty) {
      final pascal = '${key[0].toUpperCase()}${key.substring(1)}';
      if (data.containsKey(pascal)) {
        return data[pascal];
      }
    }

    return null;
  }

  bool? _readBool(Map<String, dynamic> data, String key) {
    final value = _readValue(data, key);
    return value is bool ? value : null;
  }

  String? _readString(Map<String, dynamic> data, String key) {
    final value = _readValue(data, key);
    return value is String ? value : null;
  }

  int? _readCount(Map<String, dynamic> data, String key) {
    final value = _readValue(data, key);
    return value is num && value >= 0 ? value.toInt() : null;
  }

  void resetState({
    bool notify = true,
    bool stopStream = true,
    bool keepIncompleteRecordings = false,
  }) {
    _syncRetryTimer?.cancel();
    _signInSettingsRead.clear();
    if (stopStream) {
      _stopSettingsStream();
    }
    // A snapshot describes the server state of the session being torn down, so
    // keeping it could wrongly suppress the next user's first push.
    _lastSyncedProfileJson.clear();
    _pluginAvailable = false;
    _pluginVersion = null;
    _seerrUrl = null;
    _seerrEnabled = false;
    _seerrInfoAvailable = false;
    _mdblistAvailable = false;
    _tmdbAvailable = false;
    _tmdbThumbsSupported = false;
    _tmdbPersonLinksSupported = false;
    _tmdbReviewsSupported = false;
    _tmdbDetailsSupported = false;
    _discoverChartsSupported = false;
    _leavingSoonSupported = false;
    _leavingSoonRequestsSupported = false;
    _recommendationsSupported = false;
    _smartSearchEnabled = false;
    _calendarAvailable = false;
    _calendarDaysBack = 14;
    _calendarDaysAhead = 90;
    _calendarReminders = false;
    _arrQueueAvailable = false;
    _clientLogSupported = false;
    _pushSupported = false;
    _notificationCenter = false;
    _avatarsSupported = false;
    if (!keepIncompleteRecordings) _incompleteRecordings?.setSupported(false);
    if (!keepIncompleteRecordings) _recordingOwners?.setSupported(false);
    _activeThemeCacheServerId = null;
    if (notify) {
      _siloRequestsAvailable = false;
      _siloIssuesOnly = false;
      _setLocalSeerrEnabled(false);
    }
    if (notify) {
      notifyListeners();
    }
  }

  /// The plugin's word on Seerr, which doesn't apply to Silo, whose requests
  /// don't go through the plugin.
  void _setPluginSeerrEnabled(MediaServerClient client, bool enabled) {
    if (client.serverType == ServerType.silo) return;
    _setLocalSeerrEnabled(enabled);
  }

  void _setLocalSeerrEnabled(bool enabled) {
    _seerrPrefs.setEnabled(enabled);
    if (_prefs.get(UserPreferences.seerrEnabled) == enabled) {
      return;
    }
    _store.set(
      _prefs.getEffectivePreference(UserPreferences.seerrEnabled),
      enabled,
    );
    _prefs.notifyPreferenceChanged();
  }

  Future<_PluginAvailabilityStatus> _refreshAvailabilityStatus(
    MediaServerClient client,
  ) async {
    // A re-ping of the same session keeps the incomplete recordings it has
    // unless the answer says the plugin no longer offers them.
    resetState(
      notify: false,
      stopStream: false,
      keepIncompleteRecordings: true,
    );

    // A server that can't have the plugin has nothing to ping. Every caller
    // then takes the path it takes for a server without the plugin: default
    // home rows, no Seerr proxy, no plugin push enrollment. The messages flag
    // is cleared too, since only a ping would otherwise reset it after a
    // session on a server that had the plugin.
    if (!client.features.supportsMoonfinPlugin) {
      _stopSettingsStream();
      _messages?.setSupported(false);
      _recordingOwners?.setSupported(false);
      _setPluginSeerrEnabled(client, false);
      notifyListeners();
      return _PluginAvailabilityStatus.unavailable;
    }

    try {
      final pingResult = await _ping(client);
      if (pingResult == null && moonbaseKnownMissing(client)) {
        _incompleteRecordings?.setSupported(false);
        _recordingOwners?.setSupported(false);
        _stopSettingsStream();
        _messages?.setSupported(false);
        _setPluginSeerrEnabled(client, false);
        notifyListeners();
        return _PluginAvailabilityStatus.unavailable;
      }
      if (pingResult == null) {
        _incompleteRecordings?.setSupported(false);
        _recordingOwners?.setSupported(false);
        _stopSettingsStream();
        notifyListeners();
        return _PluginAvailabilityStatus.unknown;
      }

      final installed = _readBool(pingResult, 'installed');
      if (installed != null && !installed) {
        _incompleteRecordings?.setSupported(false);
        _recordingOwners?.setSupported(false);
        _stopSettingsStream();
        _setPluginSeerrEnabled(client, false);
        notifyListeners();
        return _PluginAvailabilityStatus.unavailable;
      }

      final syncEnabled = _readBool(pingResult, 'settingsSyncEnabled');
      if (syncEnabled != null && !syncEnabled) {
        _incompleteRecordings?.setSupported(false);
        _recordingOwners?.setSupported(false);
        _stopSettingsStream();
        _setPluginSeerrEnabled(client, false);
        notifyListeners();
        return _PluginAvailabilityStatus.unavailable;
      }

      _pluginAvailable = true;
      _pluginVersion = _readString(pingResult, 'version');
      _seerrUrl = _readString(pingResult, 'seerrUrl');
      _seerrEnabled = _readBool(pingResult, 'seerrEnabled') ?? false;
      _mdblistAvailable = _readBool(pingResult, 'mdblistAvailable') ?? false;
      _tmdbAvailable = _readBool(pingResult, 'tmdbAvailable') ?? false;
      _tmdbThumbsSupported =
          _readBool(pingResult, 'tmdbThumbsSupported') ?? false;
      _tmdbPersonLinksSupported =
          _readBool(pingResult, 'tmdbPersonLinksSupported') ?? false;
      _tmdbReviewsSupported =
          _readBool(pingResult, 'tmdbReviewsSupported') ?? false;
      _tmdbDetailsSupported =
          _readBool(pingResult, 'tmdbDetailsSupported') ?? false;
      _discoverChartsSupported =
          _readBool(pingResult, 'discoverChartsSupported') ?? false;
      _leavingSoonSupported =
          _readBool(pingResult, 'leavingSoonSupported') ?? false;
      _leavingSoonRequestsSupported =
          _readBool(pingResult, 'leavingSoonRequestsSupported') ?? false;
      _recommendationsSupported =
          _readBool(pingResult, 'recommendationsSupported') ?? false;
      _smartSearchEnabled =
          _readBool(pingResult, 'smartSearchEnabled') ?? false;
      _calendarAvailable = _readBool(pingResult, 'calendarAvailable') ?? false;
      _calendarDaysBack = _readCount(pingResult, 'calendarDaysBack') ?? 14;
      _calendarDaysAhead = _readCount(pingResult, 'calendarDaysAhead') ?? 90;
      _calendarReminders = _readBool(pingResult, 'calendarReminders') ?? false;
      _arrQueueAvailable = _readBool(pingResult, 'arrQueueAvailable') ?? false;
      _clientLogSupported = _readBool(pingResult, 'clientLogSupported') ?? false;
      _pushSupported = _readBool(pingResult, 'pushSupported') ?? true;
      _notificationCenter =
          _readBool(pingResult, 'notificationCenter') ?? false;
      _avatarsSupported = _readBool(pingResult, 'avatarsSupported') ?? false;
      // Older plugins leave this out, which reads as false and hides the button.
      _messages?.setSupported(
        _readBool(pingResult, 'messagesSupported') ?? false,
        notifications: _notificationCenter,
      );
      // The Emby port and older plugins leave this out, which hides the feature.
      _incompleteRecordings?.setSupported(
        _readBool(pingResult, 'incompleteRecordingsSupported') ?? false,
        extended: _readBool(pingResult, 'extendedCompleteShowingsSupported') ?? false,
      );
      _recordingOwners?.setSupported(
        _readBool(pingResult, 'recordingOwnersSupported') ?? false,
      );

      // On Silo, requests are Silo's own (see configureSeerr), and Moonbase
      // for Silo always reports its Seerr proxy off.
      final seerrConfig = client.serverType == ServerType.silo
          ? null
          : await _fetchSeerrConfig(client);
      if (seerrConfig != null) {
        _seerrInfoAvailable = true;
        _seerrUrl = _readString(seerrConfig, 'url') ?? _seerrUrl;

        final enabled = _readBool(seerrConfig, 'enabled');
        final userEnabled = _readBool(seerrConfig, 'userEnabled');
        _seerrEnabled = enabled ?? _seerrEnabled;

        if (userEnabled != null) {
          _setPluginSeerrEnabled(client, userEnabled);
        }

        final variant = _readString(seerrConfig, 'variant');
        if (variant != null && variant.trim().isNotEmpty) {
          await _seerrPrefs.setMoonfinVariant(variant);
        }

        final displayName = _readString(seerrConfig, 'displayName');
        if (displayName != null && displayName.trim().isNotEmpty) {
          await _seerrPrefs.setMoonfinDisplayName(displayName);
        }
      } else {
        _setPluginSeerrEnabled(client, _seerrEnabled);
      }

      notifyListeners();
      return _PluginAvailabilityStatus.available;
    } catch (_) {
      resetState(notify: false);
      return _PluginAvailabilityStatus.unknown;
    }
  }

  Future<bool> refreshAvailability(MediaServerClient client) async {
    final status = await _refreshAvailabilityStatus(client);
    return status == _PluginAvailabilityStatus.available;
  }

  String get _profileName => PlatformDetection.formFactor;

  String get currentDeviceProfile => _profileName;

  /// The profile this device pulls from and pushes to. A picked profile stays
  /// until the user picks again.
  String get syncProfile {
    final saved = _prefs.get(UserPreferences.pluginSyncProfile);
    return supportedProfiles.contains(saved) ? saved : _profileName;
  }

  /// Server and user pairs whose settings this launch has finished reading
  /// at sign-in, or found there was nothing to read. Kept per user because
  /// the initialized flag is per server: a second profile signing in on a
  /// device that already synced the first one has its settings still on the
  /// way.
  final Set<String> _signInSettingsRead = {};

  String _userSyncKey(MediaServerClient client, {String? serverId}) =>
      '${_serverSyncKey(client, serverId: serverId)}/${client.userId ?? ''}';

  /// Whether this sign-in's settings for [client]'s user have been read.
  bool hasReadSignInSettings(MediaServerClient client, {String? serverId}) =>
      _signInSettingsRead.contains(_userSyncKey(client, serverId: serverId));

  bool isSyncInitializedForServer(
    MediaServerClient client, {
    String? serverId,
  }) {
    final syncInitializedPref = UserPreferences.pluginSyncInitializedForServer(
      _serverSyncKey(client, serverId: serverId),
    );
    return _prefs.get(syncInitializedPref);
  }

  /// Whether the server answered its last plugin ping with 404, so sign-in has
  /// no first sync worth holding Home for. The first sync itself still runs
  /// whenever the plugin turns up.
  bool isPluginKnownMissingForServer(
    MediaServerClient client, {
    String? serverId,
  }) => _prefs.get(
    UserPreferences.pluginMissingOnServer(
      _serverSyncKey(client, serverId: serverId),
    ),
  );

  /// A ping that got no answer at all says nothing either way, so it leaves
  /// the mark as it was.
  Future<void> _notePluginMissing(
    MediaServerClient client,
    String? serverId,
    _PluginAvailabilityStatus availability,
  ) async {
    final pref = UserPreferences.pluginMissingOnServer(
      _serverSyncKey(client, serverId: serverId),
    );
    if (availability == _PluginAvailabilityStatus.available) {
      if (_prefs.get(pref)) await _prefs.set(pref, false);
    } else if (_lastPingNotFound && !_prefs.get(pref)) {
      await _prefs.set(pref, true);
    }
  }

  /// Picking the device's own profile goes back to following it.
  Future<void> setSyncProfile(String profile) async {
    if (!supportedProfiles.contains(profile)) return;
    if (profile == syncProfile) return;
    // Picking only changes where sync points. Without a snapshot the next
    // preference write of any kind would push this device's settings over the
    // picked profile, so only a real settings edit sends anything.
    if (GetIt.instance.isRegistered<MediaServerClient>()) {
      final client = GetIt.instance<MediaServerClient>();
      _lastSyncedProfileJson[_snapshotKey(client, profile)] = jsonEncode(
        _buildProfileFromLocal(),
      );
    }
    if (profile == _profileName) {
      await _prefs.removePreference(UserPreferences.pluginSyncProfile);
    } else {
      await _prefs.set(UserPreferences.pluginSyncProfile, profile);
    }
    notifyListeners();
  }

  // Retries the plugin check a few times after login so a slow cellular link has
  // time to come up.
  /// False once the retries are used up.
  bool _scheduleSyncRetry(MediaServerClient client, {String? serverId}) {
    if (_syncRetryCount >= 3) return false;
    _syncRetryCount++;
    _syncRetryTimer?.cancel();
    _syncRetryTimer = Timer(const Duration(seconds: 5), () {
      syncOnLogin(client, serverId: serverId);
    });
    return true;
  }

  Future<void> syncOnLogin(MediaServerClient client, {String? serverId}) async {
    _readingProfileOnSignIn = true;
    final userKey = _userSyncKey(client, serverId: serverId);
    _signInSettingsRead.remove(userKey);
    var retrying = false;
    try {
      _activeThemeCacheServerId = serverId;
      await _hydrateCachedThemes(client, serverId: serverId);

      final availability = await _refreshAvailabilityStatus(client);
      if (availability == _PluginAvailabilityStatus.available) {
        _syncRetryCount = 0;
      }
      await _notePluginMissing(client, serverId, availability);

      // Reads the cache first, so messages are there even with no connection.
      await _messages?.refresh(client, serverId: serverId);

      final syncInitializedPref =
          UserPreferences.pluginSyncInitializedForServer(
            _serverSyncKey(client, serverId: serverId),
          );
      if (_prefs.get(syncInitializedPref)) {
        final syncEnabled = _prefs.get(UserPreferences.pluginSyncEnabled);
        if (availability == _PluginAvailabilityStatus.available) {
          // Themes and the stream run with sync off too. Only the settings
          // wait on the sync switch.
          await _refreshCustomThemes(client, serverId: serverId);

          if (syncEnabled) {
            final profile = syncProfile;
            final resolved = await _fetchResolvedProfile(client, profile);
            if (resolved != null) {
              await _applyServerSettings(client, profile, resolved);
            }
          }

          unawaited(_startSettingsStream(client));
        }
        if (!syncEnabled ||
            availability == _PluginAvailabilityStatus.unavailable) {
          await _carryTvDownloadOptIn(client);
        }

        if (availability == _PluginAvailabilityStatus.unknown) {
          retrying = _scheduleSyncRetry(client, serverId: serverId);
        }
        return;
      }

      if (availability == _PluginAvailabilityStatus.unknown) {
        retrying = _scheduleSyncRetry(client, serverId: serverId);
        return;
      }

      if (availability != _PluginAvailabilityStatus.available) {
        await _prefs.set(syncInitializedPref, true);
        await _applyFallbackHomeRows();
        await _carryTvDownloadOptIn(client);
        return;
      }

      await _refreshCustomThemes(client, serverId: serverId);

      final profile = syncProfile;
      final resolved = await _fetchResolvedProfile(client, profile);
      if (resolved == null) {
        return;
      }

      await _prefs.set(UserPreferences.pluginSyncEnabled, true);

      await _applyServerSettings(client, profile, resolved);
      await _prefs.set(syncInitializedPref, true);
      unawaited(_startSettingsStream(client));
    } catch (_) {
      resetState();
    } finally {
      _readingProfileOnSignIn = false;
      // A retry reads them later, so the wait isn't over yet.
      if (!retrying) _signInSettingsRead.add(userKey);
    }
  }

  void _stopSettingsStream() {
    _settingsStreamReconnectPending = false;
    _settingsStreamReconnectAttempt = 0;

    final cancelToken = _settingsStreamCancelToken;
    _settingsStreamCancelToken = null;
    cancelToken?.cancel('settings stream stopped');

    final subscription = _settingsStreamSubscription;
    _settingsStreamSubscription = null;
    if (subscription != null) {
      unawaited(subscription.cancel());
    }
  }

  void _scheduleSettingsStreamReconnect(MediaServerClient client) {
    if (_settingsStreamReconnectPending) {
      return;
    }

    final exponent = _settingsStreamReconnectAttempt < 6
        ? _settingsStreamReconnectAttempt
        : 6;
    var delayMs = 1000 * (1 << exponent);
    if (delayMs > 30000) {
      delayMs = 30000;
    }
    if (_settingsStreamReconnectAttempt < 6) {
      _settingsStreamReconnectAttempt += 1;
    }

    _settingsStreamReconnectPending = true;
    unawaited(
      Future<void>.delayed(Duration(milliseconds: delayMs), () async {
        _settingsStreamReconnectPending = false;

        final cancelToken = _settingsStreamCancelToken;
        if (cancelToken == null || cancelToken.isCancelled) {
          return;
        }

        if (!_pluginAvailable) {
          return;
        }

        await _startSettingsStream(client);
      }),
    );
  }

  Future<void> _handleSettingsStreamEvent(
    MediaServerClient client,
    String payload,
  ) async {
    try {
      final parsed = jsonDecode(payload);
      if (parsed is! Map<String, dynamic>) {
        return;
      }
      await _dispatchServerEvent(client, parsed);
    } catch (_) {}
  }

  // Entry point for plugin events delivered over the session websocket
  // (Emby servers, where the SSE stream is unavailable).
  Future<void> handleServerEvent(
    MediaServerClient client,
    Map<String, dynamic> payload,
  ) async {
    try {
      await _dispatchServerEvent(client, payload);
    } catch (_) {}
  }

  // Reads a key tolerating PascalCase, since the websocket path may
  // re-serialize the payload with capitalized keys.
  static dynamic _eventValue(Map<String, dynamic> map, String key) =>
      map[key] ?? map[key[0].toUpperCase() + key.substring(1)];

  Future<void> _dispatchServerEvent(
    MediaServerClient client,
    Map<String, dynamic> parsed,
  ) async {
    final type = _eventValue(parsed, 'type');

    if (type == 'adminMessage') {
      // Broadcasts are saved as messages now, so refreshing is enough: the
      // stored copy is set to open the window, which the messages service does.
      await _messages?.refresh(client);
      return;
    }

    if (type == 'messagesChanged') {
      await _messages?.refresh(client);
      return;
    }

    if (type == 'seerrNotification') {
      final title = _eventValue(parsed, 'title');
      final body = _eventValue(parsed, 'body');
      final route = _eventValue(parsed, 'route');
      final kind = _eventValue(parsed, 'kind');
      final requestIdRaw = _eventValue(parsed, 'requestId');
      final category = _eventValue(parsed, 'category');
      final id = _eventValue(parsed, 'id');
      final event = SeerrNotificationEvent(
        title: title is String ? title : '',
        body: body is String ? body : '',
        // A summary of several library additions has no single page to open,
        // so an empty route still comes through.
        route: route is String ? route.trim() : '',
        requestId: requestIdRaw is String ? requestIdRaw : null,
        isRequest: kind == 'request',
        category: category is String ? category : null,
      );
      // Only a plugin that keeps a history gives the alert an id.
      if (id is String && id.isNotEmpty) {
        _messages?.noteNotification(
          NotificationHistoryItem(
            id: id,
            category: event.category ?? '',
            title: event.title,
            body: event.body,
            route: event.route,
            createdAt: DateTime.now(),
          ),
        );
      }
      _seerrNotifications.add(event);
      return;
    }

    if (type == 'themesChanged') {
      await _refreshCustomThemes(client);
      notifyListeners();
      return;
    }

    if (type == 'settingsUpdated') await pullLatestSettings(client);
  }

  /// Sign-in leaves this running rather than waiting on it. The server can
  /// hold the first reply back until its heartbeat, and the stream reconnects
  /// on its own.
  Future<void> _startSettingsStream(MediaServerClient client) async {
    // Emby servers have no SSE endpoint, so plugin events arrive over the
    // session websocket instead. Moonbase for Silo can't stream, so settings
    // arrive at sign-in and on a manual sync. Don't loop on 501 reconnects
    // here.
    if (!client.features.supportsPluginSettingsStream) return;
    if (PreviewMode.active) return;

    // This runs with sync off too, since the stream also carries theme
    // changes. The dispatcher skips settings while sync is off.
    if (!_pluginAvailable) {
      return;
    }

    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) {
      return;
    }
    final headers = ep.headers;

    _stopSettingsStream();

    final cancelToken = CancelToken();
    _settingsStreamCancelToken = cancelToken;

    try {
      final body = await openSettingsStream(
        _dio,
        '${ep.base}/Moonfin/Settings/Stream',
        headers: headers,
        cancelToken: cancelToken,
      ).timeout(_settingsStreamIdleTimeout);
      if (body == null) {
        if (!cancelToken.isCancelled) {
          _scheduleSettingsStreamReconnect(client);
        }
        return;
      }

      _settingsStreamReconnectAttempt = 0;

      // A timeout arrives as an error, which reconnects straight away rather
      // than waiting on a dead connection to finish closing.
      _settingsStreamSubscription = body
          .timeout(_settingsStreamIdleTimeout)
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
            (line) {
              if (!line.startsWith('data:')) {
                return;
              }

              final payload = line.substring(5).trim();
              if (payload.isEmpty) {
                return;
              }

              unawaited(_handleSettingsStreamEvent(client, payload));
            },
            onError: (_) {
              if (!cancelToken.isCancelled) {
                _scheduleSettingsStreamReconnect(client);
              }
            },
            onDone: () {
              if (!cancelToken.isCancelled) {
                _scheduleSettingsStreamReconnect(client);
              }
            },
            cancelOnError: false,
          );
    } catch (_) {
      if (!cancelToken.isCancelled) {
        _scheduleSettingsStreamReconnect(client);
      }
    }
  }

  /// Signs this user in to Seerr through the plugin, and returns whether that
  /// brought Seerr up, which is when the home has to load its rows again.
  Future<bool> configureSeerr(
    MediaServerClient client, {
    String? username,
    String? password,
  }) async {
    final token = client.accessToken;
    if (token == null || token.isEmpty) return false;

    final seerrRepo = await GetIt.instance.getAsync<SeerrRepository>();

    // Silo's requests need no plugin and no Seerr sign-in: the Silo session
    // is enough.
    if (client.serverType == ServerType.silo) {
      final wasAvailable = _siloRequestsAvailable;
      await seerrRepo.ensureInitialized(force: true);
      _siloRequestsAvailable = seerrRepo.isAvailable;
      _siloIssuesOnly = seerrRepo.siloIssuesOnly;
      if (_siloRequestsAvailable || _siloIssuesOnly) {
        // These are Silo's own requests, so the screens call them that
        // rather than Seerr.
        await _seerrPrefs.setMoonfinDisplayName(
          currentAppLocalizations().seerrRequestsTitle,
        );
        await _enableSeerrOnceSignedIn(client);
      }
      notifyListeners();
      return _siloRequestsAvailable && !wasAvailable;
    }
    _siloRequestsAvailable = false;
    _siloIssuesOnly = false;

    // A session the plugin kept from an earlier sign in is already live, and
    // the home loads its rows with it. Signing in again would swap the Seerr
    // client under those loads and reload the home for nothing.
    if (_pluginAvailable) {
      await seerrRepo.ensureInitialized();
      if (seerrRepo.isAvailable) {
        await _enableSeerrOnceSignedIn(client);
        return false;
      }
    }

    // A cold start can reach this before the server answers the plugin ping, or
    // before the plugin's Seerr session comes up after the restored token is
    // applied. Retry across that window so Seerr recovers on its own instead of
    // staying unavailable until the user opens its settings screen.
    const attemptDelays = [
      Duration.zero,
      Duration(seconds: 3),
      Duration(seconds: 6),
      Duration(seconds: 10),
    ];
    for (final delay in attemptDelays) {
      if (delay > Duration.zero) await Future<void>.delayed(delay);

      if (!_pluginAvailable) {
        final status = await _refreshAvailabilityStatus(client);
        if (status == _PluginAvailabilityStatus.unavailable) return false;
        if (!_pluginAvailable) continue;
      }

      try {
        await seerrRepo.bootstrapMoonfinSso(
          jellyfinBaseUrl: client.baseUrl,
          jellyfinToken: token,
          username: username,
          password: password,
        );
        if (seerrRepo.isAvailable) await _enableSeerrOnceSignedIn(client);
        await _refreshAvailabilityStatus(client);
      } catch (_) {
        continue;
      }

      if (seerrRepo.isAvailable) return true;
    }

    return seerrRepo.isAvailable;
  }

  Future<void> _enableSeerrOnceSignedIn(MediaServerClient client) async {
    if (_prefs.get(UserPreferences.seerrEnabled)) return;
    _setLocalSeerrEnabled(true);
    await pushSettings(client);
  }

  Future<void> pushSettings(
    MediaServerClient client, {
    bool force = false,
  }) async {
    await pushSettingsForProfile(
      client,
      profile: syncProfile,
      force: force,
    );
  }

  /// [force] skips the identity check, since an explicit push means overwrite
  /// whatever the server holds. The snapshot only proves what this device sent
  /// last, not what another device has written since.
  Future<void> pushSettingsForProfile(
    MediaServerClient client, {
    required String profile,
    bool force = false,
  }) async {
    if (PreviewMode.active) return;
    if (!_pluginAvailable) return;
    if (!_prefs.get(UserPreferences.pluginSyncEnabled)) return;

    if (!supportedProfiles.contains(profile)) return;

    try {
      final payloadProfile = _buildProfileFromLocal();
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return;
      final headers = ep.headers;

      // Pushing a payload the server already has makes the plugin broadcast a
      // settingsUpdated event straight back at this device, and the resulting
      // apply and push echo never converges on its own.
      final snapshotKey = _snapshotKey(client, profile);
      final payloadJson = jsonEncode(payloadProfile);
      if (!force && _lastSyncedProfileJson[snapshotKey] == payloadJson) {
        return;
      }

      await _dio.post(
        '${ep.base}/Moonfin/Settings/Profile/$profile',
        data: {'profile': payloadProfile, 'clientId': 'moonfin-flutter'},
        options: Options(
          headers: {...headers, 'Content-Type': 'application/json'},
        ),
      );
      // Only after the POST lands, so a failed push retries on the next change.
      _lastSyncedProfileJson[snapshotKey] = payloadJson;
    } catch (_) {}
  }

  /// Sends the notification choices named in [changed], plus any earlier
  /// change that never reached the server.
  Future<void> pushNotificationPrefs(
    MediaServerClient client, {
    Set<String> changed = const {},
  }) async {
    if (PreviewMode.active) return;
    // Cleared once the server has them, so a change that never got there goes
    // up at the next sign-in instead of being replaced by the server's copy.
    final dirty = {..._seerrPrefs.dirtyNotificationPrefs, ...changed};
    await _seerrPrefs.setDirtyNotificationPrefs(dirty);
    if (!_pluginAvailable ||
        !(serverHasMoonfinPlugin(client) || notificationCenter)) {
      debugPrint('PluginSync: skip pushNotificationPrefs, plugin unavailable');
      return;
    }

    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) {
        debugPrint('PluginSync: skip pushNotificationPrefs, no auth headers');
        return;
      }
      final headers = ep.headers;

      await _dio.post(
        '${ep.base}/Moonfin/Notifications/Prefs',
        data: notificationPrefsPayload(
          _seerrPrefs,
          _prefs,
          dirty,
          notificationCenter: notificationCenter,
        ),
        options: Options(
          headers: {...headers, 'Content-Type': 'application/json'},
        ),
      );
      await _seerrPrefs.setDirtyNotificationPrefs(
        _seerrPrefs.dirtyNotificationPrefs.difference(dirty),
      );
    } catch (_) {}
  }

  /// The body for a prefs POST. A plugin without [notificationCenter] reads a
  /// missing choice as off, so it always gets the original four. A newer one
  /// gets only [dirty], plus the clock offset its quiet hours need.
  @visibleForTesting
  static Map<String, dynamic> notificationPrefsPayload(
    SeerrPreferences seerr,
    UserPreferences prefs,
    Set<String> dirty, {
    required bool notificationCenter,
  }) {
    final all = <String, Object>{
      'notifyOnNewRequests': seerr.notifyOnNewRequests,
      'notifyOnLibraryAdded': seerr.notifyOnLibraryAdded,
      'notifyOnIssues': seerr.notifyOnIssues,
      'notifyOnNewMedia': seerr.notifyOnNewMedia,
    };
    if (!notificationCenter) return all;
    all.addAll({
      'notifyOnRecordings': prefs.get(seerr.notifyOnRecordingsPref),
      'newMediaScope': prefs.get(seerr.newMediaScopePref).name,
      'newMediaLibraryIds': prefs
          .get(seerr.newMediaLibraryIdsPref)
          .split(',')
          .where((id) => id.isNotEmpty)
          .toList(),
      'quietHoursEnabled': prefs.get(seerr.quietHoursEnabledPref),
      'quietHoursStart': prefs.get(seerr.quietHoursStartPref),
      'quietHoursEnd': prefs.get(seerr.quietHoursEndPref),
    });
    return {
      for (final key in dirty)
        if (all.containsKey(key)) key: all[key]!,
      // The offset is read when it's sent, so quiet hours can run an hour off
      // after a daylight saving change until the app next signs in.
      'utcOffsetMinutes': DateTime.now().timeZoneOffset.inMinutes,
    };
  }

  /// Takes the notification choices the server keeps for this user, so a new
  /// install shows them instead of pushing its defaults over them.
  Future<void> syncNotificationPrefs(MediaServerClient client) async {
    if (_seerrPrefs.dirtyNotificationPrefs.isNotEmpty) {
      return pushNotificationPrefs(client);
    }
    if (!_pluginAvailable ||
        !(serverHasMoonfinPlugin(client) || notificationCenter)) {
      return;
    }

    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return;
      final response = await _dio.get(
        '${ep.base}/Moonfin/Notifications/Prefs',
        options: Options(headers: ep.headers),
      );
      final data = response.data;
      if (data is! Map<String, dynamic>) return;
      for (final (key, save) in <(String, Future<void> Function(bool))>[
        ('notifyOnNewRequests', _seerrPrefs.setNotifyOnNewRequests),
        ('notifyOnLibraryAdded', _seerrPrefs.setNotifyOnLibraryAdded),
        ('notifyOnIssues', _seerrPrefs.setNotifyOnIssues),
        ('notifyOnNewMedia', _seerrPrefs.setNotifyOnNewMedia),
      ]) {
        final value = _readBool(data, key);
        if (value != null) await save(value);
      }
      if (!notificationCenter) return;
      final recordings = _readBool(data, 'notifyOnRecordings');
      if (recordings != null) {
        await _prefs.set(_seerrPrefs.notifyOnRecordingsPref, recordings);
      }
      final scope = _readString(data, 'newMediaScope');
      final scopes = NewMediaScope.values.where((v) => v.name == scope);
      if (scopes.isNotEmpty) {
        await _prefs.set(_seerrPrefs.newMediaScopePref, scopes.first);
      }
      final libraries = _readValue(data, 'newMediaLibraryIds');
      if (libraries is List) {
        await _prefs.set(
          _seerrPrefs.newMediaLibraryIdsPref,
          libraries.whereType<String>().join(','),
        );
      }
      final quiet = _readBool(data, 'quietHoursEnabled');
      if (quiet != null) {
        await _prefs.set(_seerrPrefs.quietHoursEnabledPref, quiet);
      }
      for (final (key, pref) in [
        ('quietHoursStart', _seerrPrefs.quietHoursStartPref),
        ('quietHoursEnd', _seerrPrefs.quietHoursEndPref),
      ]) {
        final value = _readString(data, key);
        if (value != null && value.isNotEmpty) await _prefs.set(pref, value);
      }
      // Sends nothing but the clock offset, so quiet hours follow this device.
      await pushNotificationPrefs(client);
    } catch (_) {}
  }

  /// Returns true when the registration POST succeeded and false when it was
  /// skipped or failed, so the caller can queue a retry instead of assuming
  /// the device is enrolled.
  Future<bool> registerPushDevice(
    MediaServerClient client, {
    required String token,
    required String platform,
    required String deviceId,
  }) async {
    if (!_pluginAvailable || !client.features.supportsPushNotifications) {
      debugPrint('PluginSync: skip registerPushDevice, plugin unavailable');
      return false;
    }

    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) {
        debugPrint('PluginSync: skip registerPushDevice, no auth headers');
        return false;
      }
      final headers = ep.headers;

      await _dio.post(
        '${ep.base}/Moonfin/Notifications/Register',
        data: {
          'token': token,
          'platform': platform,
          'deviceId': deviceId,
        },
        options: Options(
          headers: {...headers, 'Content-Type': 'application/json'},
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> unregisterPushDevice(
    MediaServerClient client, {
    required String deviceId,
  }) async {
    if (!_pluginAvailable || !client.features.supportsPushNotifications) {
      return;
    }

    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return;
      final headers = ep.headers;

      await _dio.delete(
        '${ep.base}/Moonfin/Notifications/Register',
        data: {'deviceId': deviceId},
        options: Options(
          headers: {...headers, 'Content-Type': 'application/json'},
        ),
      );
    } catch (_) {}
  }

  /// Asks the plugin to send the signed-in user a test notification, in-app and
  /// as a push.
  Future<
    ({
      bool success,
      bool pushEnabled,
      int devicesCount,
      List<({bool ok, bool dead})>? devices,
    })?
  >
  sendTestNotification(MediaServerClient client) async {
    if (!_pluginAvailable || !client.features.supportsPushNotifications) {
      return null;
    }

    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return null;
      final response = await _dio.post(
        '${ep.base}/Moonfin/Notifications/Test',
        options: Options(headers: ep.headers),
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return (
          success: data['success'] == true,
          pushEnabled: data['pushEnabled'] == true,
          devicesCount: data['devicesCount'] is int
              ? data['devicesCount'] as int
              : 0,
          // Older plugins don't wait for delivery, so they send no results.
          devices: data['devices'] is List
              ? [
                  for (final d in (data['devices'] as List).whereType<Map>())
                    (ok: d['ok'] == true, dead: d['dead'] == true),
                ]
              : null,
        );
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Whether a collection's custom order can be read and saved for
  /// [client]'s server: through the plugin, or on Silo through its own
  /// personal collection order.
  bool collectionOrderSupported(MediaServerClient client) =>
      _pluginAvailable || siloClientOf(client) != null;

  /// Pass `requireAvailable: false` from callers that run before the plugin
  /// ping has resolved, such as the home rows. The request is then attempted
  /// regardless and a missing plugin simply comes back null.
  Future<List<String>?> fetchCustomCollectionOrder(
    MediaServerClient client,
    String collectionId, {
    bool requireAvailable = true,
  }) async {
    final silo = siloClientOf(client);
    if (silo != null) return _siloCollectionOrder(silo, collectionId);
    if (requireAvailable && !_pluginAvailable) return null;
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Collections/$collectionId/Order',
        options: Options(headers: headers),
      );
      if (response.statusCode == 200 && response.data is List) {
        return List<String>.from(response.data as List);
      }
    } catch (_) {}
    return null;
  }

  /// A Silo personal collection's own manual order. Silo keeps it, so it
  /// needs no plugin. Null for a collection Silo doesn't let this profile
  /// order (a library collection, or another profile's).
  Future<List<String>?> _siloCollectionOrder(
    SiloMediaServerClient silo,
    String collectionId,
  ) async {
    try {
      final response = await silo.dio.get<dynamic>(
        '/api/v2/collections/${Uri.encodeComponent(collectionId)}/items/order',
      );
      final ids = (response.data as Map?)?['ordered_ids'];
      return ids is List ? [for (final id in ids) '$id'] : null;
    } catch (_) {
      return null;
    }
  }

  /// Replaces a Silo personal collection's manual order. Silo takes it only
  /// against the order's current ETag, so that is read first.
  Future<bool> _saveSiloCollectionOrder(
    SiloMediaServerClient silo,
    String collectionId,
    List<String> itemIds,
  ) async {
    final path =
        '/api/v2/collections/${Uri.encodeComponent(collectionId)}/items/order';
    try {
      final current = await silo.dio.get<dynamic>(path);
      final etag = current.headers.value('etag');
      if (etag == null) return false;
      await silo.dio.put<dynamic>(
        path,
        data: {'ordered_ids': itemIds},
        options: Options(headers: {'If-Match': etag}),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> saveCustomCollectionOrder(
    MediaServerClient client,
    String collectionId,
    List<String> itemIds,
  ) async {
    final silo = siloClientOf(client);
    if (silo != null) return _saveSiloCollectionOrder(silo, collectionId, itemIds);
    if (!_pluginAvailable) return false;
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return false;
    final headers = ep.headers;

    try {
      final response = await _dio.post(
        '${ep.base}/Moonfin/Collections/$collectionId/Order',
        data: itemIds,
        options: Options(
          headers: {...headers, 'Content-Type': 'application/json'},
        ),
      );
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (_) {}
    return false;
  }

  /// Takes in what other devices changed. A change that never reached the
  /// server goes out first, and while it can't, nothing is pulled over it.
  Future<void> pullLatestSettings(MediaServerClient client) async {
    if (PreviewMode.active || _readingProfileOnSignIn || !_pluginAvailable) {
      return;
    }
    if (!_prefs.get(UserPreferences.pluginSyncEnabled)) return;

    final profile = syncProfile;
    if (_hasUnsentSettings(client, profile)) {
      _pushDebounceTimer?.cancel();
      await pushSettings(client);
    }
    final resolved = await _fetchResolvedProfile(client, profile);
    // Checked after the read, so a change made while it ran is kept too.
    if (resolved == null || _hasUnsentSettings(client, profile)) return;
    await _applyServerSettings(client, profile, resolved);
    notifyListeners();
  }

  bool _hasUnsentSettings(MediaServerClient client, String profile) {
    final synced = _lastSyncedProfileJson[_snapshotKey(client, profile)];
    return synced != null && synced != jsonEncode(_buildProfileFromLocal());
  }

  Future<bool> pullSettingsForProfile(
    MediaServerClient client, {
    required String profile,
  }) async {
    try {
      if (!supportedProfiles.contains(profile)) return false;
      if (!_pluginAvailable) return false;

      await _refreshCustomThemes(client);

      final resolved = await _fetchResolvedProfile(client, profile);
      if (resolved == null) {
        return false;
      }
      await _applyServerSettings(client, profile, resolved);

      return true;
    } catch (_) {
      return false;
    }
  }

  /// Deletes the stored copy of [profile] on the server and puts every synced
  /// setting on this device back to its default.
  ///
  /// Global takes the whole settings file with it, because the plugin has no
  /// way to clear the base layer while device profiles still sit on top of it.
  Future<bool> resetProfileToDefaults(
    MediaServerClient client, {
    required String profile,
  }) async {
    if (!_pluginAvailable) return false;
    if (!_prefs.get(UserPreferences.pluginSyncEnabled)) return false;
    if (!supportedProfiles.contains(profile)) return false;

    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return false;
    final headers = ep.headers;

    // A push queued by an earlier edit would put the old settings back moments
    // after the delete, so drop it before anything is removed.
    _pushDebounceTimer?.cancel();

    try {
      await _dio.delete(
        profile == 'global'
            ? '${ep.base}/Moonfin/Settings'
            : '${ep.base}/Moonfin/Settings/Profile/$profile',
        options: Options(headers: headers),
      );
    } catch (_) {
      return false;
    }

    // Nothing this device sent still stands, so a later push must not be
    // skipped for matching a snapshot the server no longer holds.
    if (profile == 'global') {
      _lastSyncedProfileJson.clear();
    } else {
      _lastSyncedProfileJson.remove(_snapshotKey(client, profile));
    }

    await _restoreLocalDefaults();

    // Admin defaults, plus the global profile when this was a device one, are
    // what the profile resolves to from here on.
    await pullSettingsForProfile(client, profile: profile);

    return true;
  }

  /// Drops the stored value of every setting a profile carries so each one
  /// reads its built-in default again.
  ///
  /// Guarded and batched the way the apply path is, because these writes must
  /// not read back as a local edit and push themselves straight to the server
  /// that was just cleared.
  Future<void> _restoreLocalDefaults() async {
    _isSyncingFromServer = true;
    try {
      await _prefs.batchNotifications(_restoreLocalDefaultsUnbatched);
    } finally {
      _isSyncingFromServer = false;
    }
  }

  Future<void> _restoreLocalDefaultsUnbatched() async {
    // removePreference rather than a plain store delete, because reads fall
    // back to the unscoped key when the scoped one is gone, and a value from
    // before per-server scoping would resurface instead of the default.
    for (final field in syncedFields) {
      // The API keys come from the server rather than from anything the user
      // typed here, so wiping them would stop ratings loading with nothing the
      // user could do about it.
      if (field.receiveOnly) continue;
      await _prefs.removePreference(field.pref);
    }

    // The settings the field table can't describe, cleared by hand.
    for (final pref in <Preference<dynamic>>[
      UserPreferences.sinceYouWatchedNumRows,
      UserPreferences.mediaBarMode,
      UserPreferences.mediaBarEnabled,
      UserPreferences.mediaBarContentType,
      UserPreferences.enabledRatings,
      UserPreferences.homeRowsEnabledRatings,
      UserPreferences.mediaBarEnabledRatings,
      UserPreferences.homeSectionsJson,
    ]) {
      await _prefs.removePreference(pref);
    }

    await _seerrPrefs.setRowsConfig(SeerrRowConfig.defaults());
    await _seerrPrefs.setBlockNsfw(true);

    // The nav chrome takes its position from this notifier rather than from
    // the store, so it would sit in the old spot until the next launch.
    final navbarPos = _prefs.get(UserPreferences.navbarPosition);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      NavigationLayout.positionNotifier.value = navbarPos;
    });
  }

  Future<Map<String, dynamic>?> _ping(MediaServerClient client) async {
    _lastPingNotFound = false;
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Ping',
        options: Options(headers: headers),
      );
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
    } on DioException catch (e) {
      // On Silo a 404 can mean Moonbase was removed or reinstalled under a
      // new installation id, so look it up again next time.
      if (e.response?.statusCode == 404) {
        forgetMoonbaseEndpoint(client);
        _lastPingNotFound = client.serverType == ServerType.jellyfin ||
            client.serverType == ServerType.emby;
      }
    } catch (_) {}
    return null;
  }

  Future<Map<String, dynamic>?> _fetchSeerrConfig(
    MediaServerClient client,
  ) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Seerr/Config',
        options: Options(headers: headers),
      );
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
    } catch (_) {}
    return null;
  }

  Future<Map<String, dynamic>?> _fetchResolvedProfile(
    MediaServerClient client,
    String profile,
  ) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Settings/Resolved/$profile',
        options: Options(headers: headers),
      );
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
    } catch (_) {}
    return null;
  }

  Future<Map<String, dynamic>?> fetchSimilarItems(
    MediaServerClient client,
    String itemId, {
    int limit = 100,
  }) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      // Moonbase needs the user to work out which libraries the caller may see, and it
      // answers with nothing at all when it can't resolve one.
      final userId = client.userId;
      final response = await _dio.get(
        '${ep.base}/Moonfin/Items/$itemId/Similar',
        queryParameters: {
          'limit': limit,
          if (userId != null && userId.isNotEmpty) 'userId': userId,
        },
        options: Options(headers: headers),
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        if (client.serverType != ServerType.plex) return data;
        // Moonbase for Plex answers with Plex's own metadata.
        return {
          ...data,
          'Items': [
            for (final raw
                in (data['Items'] as List? ?? const []).whereType<Map>())
              plexItemToJellyfin(raw.cast<String, dynamic>()),
          ],
        };
      }
    } catch (e) {
      debugPrint('[PluginSyncService] fetchSimilarItems failed: $e');
    }
    return null;
  }

  /// Moonbase's natural-language search. Null when the admin has it off or
  /// the plugin is older, both of which answer 404.
  Future<Map<String, dynamic>?> fetchSmartSearch(
    MediaServerClient client,
    String query, {
    int limit = 20,
  }) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/SmartSearch',
        queryParameters: {'query': query, 'limit': limit},
        options: Options(headers: ep.headers),
      );
      if (response.data is Map<String, dynamic>) {
        return response.data as Map<String, dynamic>;
      }
    } catch (e) {
      debugPrint('[PluginSyncService] fetchSmartSearch failed: $e');
    }
    return null;
  }

  /// The seasonal Home row Moonbase built for this user. [country] is the
  /// viewer's two letter code, ZZ for "other", or null to let the server fall
  /// back to its own. [allYear] asks for a row outside the holiday dates too.
  Future<Map<String, dynamic>?> fetchSeasonalRow(
    MediaServerClient client, {
    String? country,
    bool allYear = false,
  }) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Seasonal/Row',
        queryParameters: {'country': ?country, if (allYear) 'allYear': true},
        options: Options(headers: headers),
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        if (client.serverType != ServerType.plex) return data;
        // Moonbase for Plex answers with Plex's own metadata.
        return {
          ...data,
          'items': [
            for (final raw
                in (data['items'] as List? ?? const []).whereType<Map>())
              plexItemToJellyfin(raw.cast<String, dynamic>()),
          ],
        };
      }
    } catch (e) {
      debugPrint('[PluginSyncService] fetchSeasonalRow failed: $e');
    }
    return null;
  }

  /// The Leaving Soon Home row Moonbase built for this user.
  Future<Map<String, dynamic>?> fetchLeavingSoonRow(
    MediaServerClient client,
  ) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/LeavingSoon/Row',
        options: Options(headers: ep.headers),
      );
      final data = response.data;
      if (data is Map<String, dynamic>) return data;
    } catch (e) {
      debugPrint('[PluginSyncService] fetchLeavingSoonRow failed: $e');
    }
    return null;
  }

  /// Whether one title is leaving, and whether this user may keep it. Null
  /// when Moonbase couldn't be asked. A 403 or 404 means there is nothing
  /// here for this user to act on, so it reads as not leaving.
  Future<LeavingSoonStatus?> fetchLeavingSoonItem(
    MediaServerClient client,
    String itemId,
  ) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/LeavingSoon/Item/$itemId',
        options: Options(headers: ep.headers),
      );
      final data = response.data;
      if (data is Map<String, dynamic>) return LeavingSoonStatus.fromJson(data);
    } on DioException catch (e) {
      final reply = LeavingSoonKeepResult.fromReply(
        e.response?.statusCode,
        e.response?.data,
      );
      debugPrint(
        '[PluginSyncService] fetchLeavingSoonItem failed: '
        '${reply.statusCode} ${reply.error ?? e.message}',
      );
      if (reply.staleStatus) return const LeavingSoonStatus();
    } catch (e) {
      debugPrint('[PluginSyncService] fetchLeavingSoonItem failed: $e');
    }
    return null;
  }

  /// Keeps a leaving title, which starts its countdown over. The result keeps
  /// the HTTP status and Moonbase's own message for the caller to show.
  Future<LeavingSoonKeepResult> keepLeavingSoonItem(
    MediaServerClient client,
    String itemId,
  ) async {
    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return const LeavingSoonKeepResult(success: false);
      final response = await _dio.post(
        '${ep.base}/Moonfin/LeavingSoon/Keep/$itemId',
        options: Options(headers: ep.headers),
      );
      return LeavingSoonKeepResult.fromReply(
        response.statusCode,
        response.data,
      );
    } on DioException catch (e) {
      final reply = LeavingSoonKeepResult.fromReply(
        e.response?.statusCode,
        e.response?.data,
      );
      debugPrint(
        '[PluginSyncService] LeavingSoon/Keep failed: '
        '${reply.statusCode} ${reply.error ?? e.message}',
      );
      return reply;
    } catch (e) {
      debugPrint('[PluginSyncService] LeavingSoon/Keep failed: $e');
      return const LeavingSoonKeepResult(success: false);
    }
  }

  /// Asks for a title to be removed from the library, with the viewer's
  /// [reason]. The result keeps the HTTP status, Moonbase's own message and
  /// the request as it stands for the caller to show.
  Future<LeavingSoonRequestResult> requestLeavingSoonDeletion(
    MediaServerClient client,
    String itemId,
    String reason,
  ) async {
    try {
      final ep = await moonbaseEndpoint(client, _dio);
      if (ep == null) return const LeavingSoonRequestResult(success: false);
      final response = await _dio.post(
        '${ep.base}/Moonfin/LeavingSoon/RequestDelete/$itemId',
        data: {'reason': clampLeavingSoonReason(reason)},
        options: Options(headers: ep.headers),
      );
      return LeavingSoonRequestResult.fromReply(
        response.statusCode,
        response.data,
      );
    } on DioException catch (e) {
      final reply = LeavingSoonRequestResult.fromReply(
        e.response?.statusCode,
        e.response?.data,
      );
      debugPrint(
        '[PluginSyncService] LeavingSoon/RequestDelete failed: '
        '${reply.statusCode} ${reply.error ?? e.message}',
      );
      return reply;
    } catch (e) {
      debugPrint('[PluginSyncService] LeavingSoon/RequestDelete failed: $e');
      return const LeavingSoonRequestResult(success: false);
    }
  }

  Future<dynamic> _fetchThemesPayload(MediaServerClient client) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    final headers = ep.headers;

    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Themes',
        queryParameters: const {'schemaVersion': 2},
        options: Options(headers: headers),
      );
      return response.data;
    } catch (_) {
      return null;
    }
  }

  Iterable<dynamic> _extractThemeObjects(dynamic payload) {
    if (payload is List) {
      return payload;
    }
    if (payload is Map) {
      final map = payload.cast<String, dynamic>();
      final themes = map['themes'];
      if (themes is List) {
        return themes;
      }
      final items = map['items'];
      if (items is List) {
        return items;
      }
      final values = map.values.whereType<Map>().toList();
      if (values.isNotEmpty) {
        return values;
      }
    }
    return const [];
  }

  String _sanitizeThemeCacheFileNameStem(String id) {
    final trimmed = id.trim().toLowerCase();
    final sanitized = trimmed.replaceAll(RegExp(r'[^a-z0-9_-]+'), '_');
    return sanitized.isEmpty ? 'theme' : sanitized;
  }

  Future<Directory?> _getThemeCacheDirectory(
    MediaServerClient client, {
    String? serverId,
  }) async {
    try {
      final baseDirectory = await GetIt.instance<StoragePathService>()
          .getThemeCacheDir();
      final effectiveServerId = serverId ?? _activeThemeCacheServerId;
      final scopedDirectory = Directory(
        '${baseDirectory.path}/${_serverSyncKey(client, serverId: effectiveServerId)}',
      );
      if (!await scopedDirectory.exists()) {
        await scopedDirectory.create(recursive: true);
      }
      return scopedDirectory;
    } catch (_) {
      return null;
    }
  }

  /// Registers the cached custom themes of [serverId] before the first frame,
  /// so a server custom theme draws from launch instead of the built-in theme
  /// until the sign-in sync reads the same cache. The sync replaces them with
  /// the server's current list as before.
  static Future<void> hydrateCachedThemesForStartup(String serverId) async {
    final id = serverId.trim();
    if (id.isEmpty) return;
    try {
      final baseDirectory = await GetIt.instance<StoragePathService>()
          .getThemeCacheDir();
      final specs = await _loadCachedCustomThemes(
        Directory('${baseDirectory.path}/$id'),
      );
      if (specs.isNotEmpty) ThemeRegistry.replaceCustomThemes(specs);
    } catch (_) {}
  }

  static Future<List<ThemeSpec>> _loadCachedCustomThemes(
    Directory cacheDirectory,
  ) async {
    final specs = <ThemeSpec>[];
    if (!await cacheDirectory.exists()) {
      return specs;
    }

    final files =
        cacheDirectory
            .listSync()
            .whereType<File>()
            .where((file) => file.path.toLowerCase().endsWith('.json'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));

    for (final file in files) {
      try {
        final raw = await file.readAsString();
        final decoded = jsonDecode(raw);
        if (decoded is! Map) {
          continue;
        }

        specs.add(ThemeSpec.fromJson(Map<String, dynamic>.from(decoded)));
      } catch (_) {}
    }

    return specs;
  }

  Future<void> _writeCachedCustomThemes(
    Directory cacheDirectory,
    List<ThemeSpec> specs,
  ) async {
    if (!await cacheDirectory.exists()) {
      await cacheDirectory.create(recursive: true);
    }

    final desiredFileNames = <String>{};
    const encoder = JsonEncoder.withIndent('  ');

    for (final spec in specs) {
      final fileName = '${_sanitizeThemeCacheFileNameStem(spec.id)}.json';
      desiredFileNames.add(fileName);

      final file = File('${cacheDirectory.path}/$fileName');
      final json = encoder.convert(spec.toStoredJson());
      await file.writeAsString(json);
    }

    final existingFiles = cacheDirectory.listSync().whereType<File>().where(
      (file) => file.path.toLowerCase().endsWith('.json'),
    );

    for (final file in existingFiles) {
      final fileName = file.uri.pathSegments.isNotEmpty
          ? file.uri.pathSegments.last
          : '';
      if (!desiredFileNames.contains(fileName)) {
        try {
          await file.delete();
        } catch (_) {}
      }
    }
  }

  /// Ids already looked up in the catalog this session.
  final Set<String> _catalogThemeLookups = {};

  /// A picked theme this device doesn't have, such as a store theme saved on
  /// another device, is looked up in the catalog by id. The choice itself is
  /// never cleared, so the built-in [UserPreferences.visualTheme] draws until
  /// the theme turns up.
  void _findMissingCustomTheme() {
    final id = _prefs.get(UserPreferences.customThemeId);
    if (id.isEmpty ||
        ThemeRegistry.builtInIds.contains(id) ||
        ThemeRegistry.availableThemes.containsKey(id) ||
        !_catalogThemeLookups.add(id)) {
      return;
    }
    unawaited(() async {
      try {
        await (_injectedThemeStore ??
                ThemeStoreService(GetIt.instance<StoragePathService>()))
            .saveCatalogTheme(id);
      } catch (_) {
        // Offline or no catalog yet, so a later sync tries again.
        _catalogThemeLookups.remove(id);
      }
    }());
  }

  Future<Directory?> _hydrateCachedThemes(
    MediaServerClient client, {
    String? serverId,
  }) async {
    final cacheDirectory = await _getThemeCacheDirectory(
      client,
      serverId: serverId,
    );

    if (cacheDirectory == null) {
      return null;
    }

    final cachedSpecs = await _loadCachedCustomThemes(cacheDirectory);
    ThemeRegistry.replaceCustomThemes(cachedSpecs);
    return cacheDirectory;
  }

  Future<void> _refreshCustomThemes(
    MediaServerClient client, {
    String? serverId,
  }) async {
    final cacheDirectory = await _hydrateCachedThemes(
      client,
      serverId: serverId,
    );

    final payload = await _fetchThemesPayload(client);
    if (payload == null) {
      _findMissingCustomTheme();
      return;
    }

    final objects = _extractThemeObjects(payload);
    final specs = <ThemeSpec>[];

    for (final entry in objects) {
      if (entry is! Map) continue;
      try {
        specs.add(ThemeSpec.fromJson(Map<String, dynamic>.from(entry)));
      } catch (_) {}
    }

    ThemeRegistry.replaceCustomThemes(specs);

    if (cacheDirectory != null) {
      try {
        await _writeCachedCustomThemes(cacheDirectory, specs);
      } catch (_) {}
    }

    _findMissingCustomTheme();
  }

  void _preserveLocalKeyWhenServerEmpty(
    Map<String, dynamic> resolved,
    String serverKey,
    Preference<String> pref,
  ) {
    final serverVal = resolved[serverKey] as String?;
    if (serverVal == null || serverVal.isEmpty || serverVal == 'null') {
      final localVal = _store.get(_prefs.getEffectivePreference(pref));
      if (localVal.isNotEmpty && localVal != 'null') {
        resolved[serverKey] = localVal;
      }
    }
  }

  Future<void> _applyServerSettings(
    MediaServerClient client,
    String profile,
    Map<String, dynamic> resolved,
  ) async {
    // Batched so the dozens of pref writes below collapse into one listener
    // notification instead of one per key. Every notification makes the nav
    // chrome reload its libraries from the server.
    //
    // The guard has to span the whole batch call, because batchNotifications
    // flushes its one deferred notification in its own finally. A guard
    // cleared inside the action would already be down when that flush lands,
    // and the sync listener would read the apply as a local edit.
    _isSyncingFromServer = true;
    try {
      await _prefs.batchNotifications(
        () => _applyServerSettingsUnbatched(resolved),
      );
    } finally {
      _isSyncingFromServer = false;
    }
    _findMissingCustomTheme();

    // Local now matches the server for every synced field, so a later push of
    // this same payload is the echo of this apply and gets skipped.
    try {
      _lastSyncedProfileJson[_snapshotKey(client, profile)] = jsonEncode(
        _buildProfileFromLocal(),
      );
    } catch (_) {}
    await _carryTvDownloadOptIn(client);
  }

  /// Runs [UserPreferences.carryTvDownloadOptIn] for the active account once
  /// its settings are in, or known never to come, and sends the list back.
  /// Forced, since the server may hold no list at all while the snapshot
  /// already counts the default.
  Future<void> _carryTvDownloadOptIn(MediaServerClient client) async {
    final auth = GetIt.instance.isRegistered<AuthenticationStore>()
        ? GetIt.instance<AuthenticationStore>()
        : null;
    final scopes = [
      if (auth != null)
        for (final server in auth.getServers())
          for (final user in auth.getUsers(server.id)) '${server.id}_${user.id}',
    ];
    if (await _prefs.carryTvDownloadOptIn(scopes)) {
      await pushSettings(client, force: true);
    }
  }

  Future<void> _applyServerSettingsUnbatched(
    Map<String, dynamic> resolved,
  ) async {
    final serverId = (_store.getString('pref_last_server_id') ?? '').trim();
    if (serverId.isNotEmpty) {
      // When the server profile carries no API key, keep the locally stored
      // one. Both fallbacks must run before the field table is applied,
      // otherwise _applySyncedField has already wiped the local value.
      _preserveLocalKeyWhenServerEmpty(resolved, 'tmdbApiKey', UserPreferences.tmdbApiKey);
      _preserveLocalKeyWhenServerEmpty(resolved, 'mdblistApiKey', UserPreferences.mdblistApiKey);

      // Everything describable as a key, preference and codec comes from one table, so
      // the send and receive directions can't drift apart. The settings that need
      // real logic follow below.
      for (final field in syncedFields) {
        _applySyncedField(resolved, field);
      }
      // An admin clearing a list sends no key at all, and the device never
      // pushes its own, so a missing key has to clear the copy here.
      for (final (key, pref) in [
        ('kidsModeShowIds', UserPreferences.kidsModeShowIds),
        ('kidsModeMovieIds', UserPreferences.kidsModeMovieIds),
        ('kidsModeGameIds', UserPreferences.kidsModeGameIds),
      ]) {
        if (resolved[key] is! List) _storeSynced(pref, '');
      }
      final grownUps = resolved['kidsModeGrownUps'];
      _storeSynced(
        UserPreferences.kidsModeGrownUps,
        grownUps is List && grownUps.isNotEmpty ? jsonEncode(grownUps) : '',
      );
    }

    _applySinceYouWatchedNumRows(resolved);
    _applyMediaBarMode(resolved);
    _applyMediaBarContentType(resolved);
    _applyHomeRowImageTypes(resolved);
    await _applyHomeRows(resolved);
    _applyRatingSources(
      resolved,
      'mdblistRatingSources',
      UserPreferences.enabledRatings,
      emptyKeepsLocal: false,
    );
    _applyRatingSources(
      resolved,
      'homeRowsMdblistRatingSources',
      UserPreferences.homeRowsEnabledRatings,
    );
    _applyRatingSources(
      resolved,
      'mediaBarMdblistRatingSources',
      UserPreferences.mediaBarEnabledRatings,
    );

    // Prefer the full homeSections layout when present which unlike homeRowOrder it
    // carries dynamic and disabled rows. home_sections_config is per-server
    // scoped, so the payload is applied as-is.
    final homeSectionsRaw = resolved['homeSections'];
    var appliedHomeSections = false;

    if (homeSectionsRaw is List) {
      final parsed = <HomeSectionConfig>[
        for (final e in homeSectionsRaw)
          if (e is Map && HomeSectionConfig.isSupportedJson(Map<String, dynamic>.from(e)))
            HomeSectionConfig.fromJson(Map<String, dynamic>.from(e)),
      ];
      if (parsed.isNotEmpty) {
        parsed.sort((a, b) => a.order.compareTo(b.order));
        final sections = <HomeSectionConfig>[];
        var order = 0;
        for (final c in parsed) {
          sections.add(c.copyWith(order: order++));
          // External list and calendar rows are also gated by their own toggle, so
          // flip it to match the layout moonbase pushed or the row stays hidden.
          // Awaited so its notification lands inside the batch rather than
          // after the sync guard has dropped.
          final toggle = _rowEnabledPreference(c.type);
          if (toggle != null) {
            await _prefs.set(toggle, c.enabled);
          }
        }
        // Custom rows the profile doesn't mention haven't been pushed from here yet, so
        // keep them instead of letting the incoming layout drop them. Matching is on
        // pluginSection because an edit changes stableId and would leave a stale copy.
        final incomingCustom = sections
            .where((s) => s.isPluginDynamic && s.pluginSource == HomeSectionPluginSource.custom)
            .map((s) => s.pluginSection)
            .toSet();
        final existingCustom = _prefs.homeSectionsConfig.where(
          (c) =>
              c.isPluginDynamic &&
              c.pluginSource == HomeSectionPluginSource.custom &&
              !incomingCustom.contains(c.pluginSection),
        );
        for (final custom in existingCustom) {
          sections.add(custom.copyWith(order: order++));
        }
        // Seerr slider rows go missing when a client from before them saves
        // the layout, since it drops sections it can't read. They can't be
        // removed by hand, so a missing one was lost rather than deleted.
        final incomingSliders = sections
            .where(isSeerrSliderSection)
            .map((s) => s.stableId)
            .toSet();
        for (final slider in _prefs.homeSectionsConfig.where(
          (c) => isSeerrSliderSection(c) && !incomingSliders.contains(c.stableId),
        )) {
          sections.add(slider.copyWith(order: order++));
        }
        _appendDisabledBuiltinSections(sections, order);
        await _raiseSinceYouWatchedRowCount(sections);
        await _prefs.setHomeSectionsConfig(sections);
        await _syncSeerrHomeRowsWithSections(sections);
        appliedHomeSections = true;
      }
    }

    if (!appliedHomeSections && resolved['homeRowOrder'] is List) {
      final serverOrder = (resolved['homeRowOrder'] as List).cast<String>();
      // Preserve any plugin-discovered dynamic sections so they survive a
      // server-driven preference sync.
      final pluginEntries = _prefs.homeSectionsConfig
          .where((c) => c.isPluginDynamic)
          .toList(growable: false);
      if (serverOrder.isEmpty) {
        await _applyFallbackHomeRows(preserve: pluginEntries);
      } else {
        final sections = <HomeSectionConfig>[];
        var order = 0;
        for (final name in serverOrder) {
          final type = prefs.HomeSectionType.fromSerialized(name);
          if (type == prefs.HomeSectionType.none) continue;
          sections.add(
            HomeSectionConfig(type: type, enabled: true, order: order++),
          );
        }
        if (sections.isEmpty) {
          await _applyFallbackHomeRows(preserve: pluginEntries);
        } else {
          final enabledTypes = sections.map((s) => s.type).toSet();
          for (final type in prefs.HomeSectionType.values) {
            if (type == prefs.HomeSectionType.none) continue;
            if (_isTmdbSectionType(type)) {
              final localEnabled = _prefs.get(_tmdbPrefForType(type));
              final idx = sections.indexWhere((s) => s.type == type);
              if (idx >= 0) {
                sections[idx] = sections[idx].copyWith(enabled: localEnabled);
              } else {
                sections.add(
                  HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
                );
              }
              continue;
            }
            // These rows follow their own synced switch, not the row order.
            final toggle = switch (type) {
              prefs.HomeSectionType.radarrCalendar =>
                UserPreferences.enableRadarrCalendar,
              prefs.HomeSectionType.sonarrCalendar =>
                UserPreferences.enableSonarrCalendar,
              prefs.HomeSectionType.mdblistWatchingNow =>
                UserPreferences.mdblistWatchingNowEnabled,
              _ => null,
            };
            if (toggle != null) {
              final localEnabled = _prefs.get(toggle);
              final idx = sections.indexWhere((s) => s.type == type);
              if (idx >= 0) {
                sections[idx] = sections[idx].copyWith(enabled: localEnabled);
              } else {
                sections.add(
                  HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
                );
              }
              continue;
            }
            if (!enabledTypes.contains(type)) {
              sections.add(
                HomeSectionConfig(type: type, enabled: false, order: order++),
              );
            }
          }
          for (final entry in pluginEntries) {
            sections.add(entry.copyWith(order: order++));
          }
          await _prefs.setHomeSectionsConfig(sections);
          await _syncSeerrHomeRowsWithSections(sections);
        }
      }
    }

    final hideNsfw = _readBool(resolved, _seerrHideNsfwKey);
    if (hideNsfw != null) await _seerrPrefs.setBlockNsfw(hideNsfw);

    if (resolved['seerrRows'] is Map<String, dynamic>) {
      final rowsData = resolved['seerrRows'] as Map<String, dynamic>;
      if (rowsData['rowOrder'] is List) {
        final serverOrder = (rowsData['rowOrder'] as List).cast<String>();
        if (serverOrder.isNotEmpty) {
          final configs = <SeerrRowConfig>[];
          var order = 0;
          for (final name in serverOrder) {
            final type = prefs.SeerrRowType.fromSerialized(name);
            configs.add(
              SeerrRowConfig(type: type, enabled: true, order: order++),
            );
          }
          final enabledTypes = configs.map((c) => c.type).toSet();
          for (final type in prefs.SeerrRowType.values) {
            if (!enabledTypes.contains(type)) {
              configs.add(
                SeerrRowConfig(type: type, enabled: false, order: order++),
              );
            }
          }
          await _seerrPrefs.setRowsConfig(configs);
        }
      }
    }

    // A profile written by an app that only knows the preview switch can
    // carry a mode that disagrees with it.
    await _prefs.reconcileMediaPreviewMode();
    _prefs.notifyPreferenceChanged();

    final currentNavbarPos = _prefs.get(UserPreferences.navbarPosition);
    final navbarPos = NavigationLayout.sanitizeNavbarPosition(
      currentNavbarPos,
    );
    if (currentNavbarPos != navbarPos) {
      await _prefs.set(UserPreferences.navbarPosition, navbarPos);
    }
    SchedulerBinding.instance.addPostFrameCallback((_) {
      NavigationLayout.positionNotifier.value = navbarPos;
    });
  }

  Future<void> _applyFallbackHomeRows({
    List<HomeSectionConfig> preserve = const [],
  }) async {
    const fallbackEnabled = <prefs.HomeSectionType>[
      prefs.HomeSectionType.resume,
      prefs.HomeSectionType.nextUp,
      prefs.HomeSectionType.latestMedia,
    ];

    final sections = <HomeSectionConfig>[];
    var order = 0;

    for (final type in fallbackEnabled) {
      sections.add(
        HomeSectionConfig(type: type, enabled: true, order: order++),
      );
    }

    for (final type in prefs.HomeSectionType.values) {
      if (type == prefs.HomeSectionType.none ||
          fallbackEnabled.contains(type)) {
        continue;
      }
      if (_isTmdbSectionType(type)) {
        final localEnabled = _prefs.get(_tmdbPrefForType(type));
        sections.add(
          HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
        );
        continue;
      }
      if (type == prefs.HomeSectionType.radarrCalendar) {
        final localEnabled = _prefs.get(UserPreferences.enableRadarrCalendar);
        sections.add(
          HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
        );
        continue;
      }
      if (type == prefs.HomeSectionType.sonarrCalendar) {
        final localEnabled = _prefs.get(UserPreferences.enableSonarrCalendar);
        sections.add(
          HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
        );
        continue;
      }
      if (type == prefs.HomeSectionType.seasonal) {
        final localEnabled = _prefs.get(UserPreferences.seasonalRowEnabled);
        sections.add(
          HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
        );
        continue;
      }
      if (type == prefs.HomeSectionType.mdblistWatchingNow) {
        final localEnabled = _prefs.get(UserPreferences.mdblistWatchingNowEnabled);
        sections.add(
          HomeSectionConfig(type: type, enabled: localEnabled, order: order++),
        );
        continue;
      }
      sections.add(
        HomeSectionConfig(type: type, enabled: false, order: order++),
      );
    }

    for (final entry in preserve) {
      sections.add(entry.copyWith(order: order++));
    }

    await _prefs.setHomeSectionsConfig(sections);
    await _syncSeerrHomeRowsWithSections(sections);
  }

  /// Appends a disabled entry for every built-in HomeSectionType not already in
  /// [sections] so the settings UI shows every toggle. Returns the next order.
  ///
  /// A section the profile doesn't mention carries no opinion, so it lands
  /// disabled rather than being re-derived from a toggle preference that
  /// defaults to on. The preferences stay untouched because the profile's own
  /// synced fields already set them, and writing false would push that back.
  /// The seasonal row is the exception: a layout that leaves it out still
  /// travels with its synced toggle, so the toggle decides. Leaving Soon keeps
  /// its local state, since apps from before it drop it from the layouts they
  /// save.
  int _appendDisabledBuiltinSections(
    List<HomeSectionConfig> sections,
    int order,
  ) {
    final present = sections.map((s) => s.type).toSet();
    for (final type in prefs.HomeSectionType.values) {
      if (type == prefs.HomeSectionType.none || present.contains(type)) {
        continue;
      }
      final enabled = (type == prefs.HomeSectionType.seasonal &&
              _prefs.get(UserPreferences.seasonalRowEnabled)) ||
          (type == prefs.HomeSectionType.mdblistWatchingNow &&
              _prefs.get(UserPreferences.mdblistWatchingNowEnabled)) ||
          (type == prefs.HomeSectionType.leavingSoon &&
              _prefs.homeSectionsConfig.any(
                (c) => c.isBuiltin && c.type == type && c.enabled,
              ));
      sections.add(
        HomeSectionConfig(type: type, enabled: enabled, order: order++),
      );
    }
    return order;
  }

  /// Seerr home rows keep their own copy of the enabled state that the settings
  /// screens write alongside the section layout, so mirror it here too. Without
  /// this the home view gates Seerr rows on stale values after a sync.
  Future<void> _syncSeerrHomeRowsWithSections(
    List<HomeSectionConfig> sections,
  ) async {
    final enabledByType = {
      for (final section in sections) section.type: section.enabled,
    };
    final updated = _seerrPrefs.homeRowsConfig
        .map(
          (row) => row.copyWith(
            enabled: enabledByType[row.type.homeSectionType] ?? false,
          ),
        )
        .toList();
    await _seerrPrefs.setHomeRowsConfig(updated);
  }

  /// Applies one table-driven field from an incoming profile.
  void _applySyncedField(Map<String, dynamic> data, SyncedField field) {
    switch (field.codec) {
      case SyncCodec.boolean:
        _applyBool(data, field.serverKey, field.pref as Preference<bool>);
      case SyncCodec.integer:
      case SyncCodec.textAsInt:
        _applyInt(data, field.serverKey, field.pref);
      case SyncCodec.text:
        _applyString(data, field.serverKey, field.pref,
            normalize: field.normalize);
      case SyncCodec.enumName:
        _applyString(data, field.serverKey, field.pref,
            enumValues: field.enumValues, normalize: field.normalize);
      case SyncCodec.intAsText:
        _applyString(data, field.serverKey, field.pref, intFromString: true);
      case SyncCodec.decimal:
        _applyDouble(data, field.serverKey, field.pref as Preference<double>);
      case SyncCodec.colorAsText:
        _applyColor(data, field.serverKey, field.pref as Preference<int>);
      case SyncCodec.csvList:
        _applyStringList(
            data, field.serverKey, field.pref as Preference<String>);
    }
  }

  /// Set while a theme layout is read. The synced field readers put their
  /// values here instead of storing them.
  Map<Preference<dynamic>, Object>? _layoutValues;

  void _storeSynced<T>(Preference<T> pref, T value) {
    final layoutValues = _layoutValues;
    if (layoutValues != null) {
      layoutValues[pref] = value as Object;
    } else {
      _store.set(_prefs.getEffectivePreference(pref), value);
    }
  }

  /// SCHEMA.md's layout keys. Anything else in a theme's layout is ignored.
  static const themeLayoutKeys = {
    'navbarPosition',
    'topNavbarStyle',
    'sidebarStyle',
    'bottomNavbarStyle',
    'detailScreenStyle',
    'homeRowsStyle',
    'libraryStyle',
    'musicLibraryStyle',
    'bookLibraryStyle',
    'calendarStyle',
    'mediaBarMode',
    'mediaBarRowPeek',
    'homeBackdropStyle',
    'detailsBackdropEnabled',
    'detailsScreenBlur',
    'browsingBlur',
    'detailExpandedTabs',
    'posterSize',
  };

  /// The local values [wire] stands for, read the way a server pull reads
  /// them, without storing anything.
  Map<Preference<dynamic>, Object> _readLayout(Map<String, dynamic> wire) {
    final values = <Preference<dynamic>, Object>{};
    _layoutValues = values;
    try {
      for (final field in syncedFields) {
        if (wire.containsKey(field.serverKey)) _applySyncedField(wire, field);
      }
      if (wire.containsKey('mediaBarMode')) _applyMediaBarMode(wire);
    } finally {
      _layoutValues = null;
    }
    // Home's backdrop switch follows the style, as the style picker writes them.
    final backdrop = values[UserPreferences.homeBackdropStyle];
    if (backdrop != null && !wire.containsKey('homeBackdropEnabled')) {
      values[UserPreferences.homeBackdropEnabled] =
          backdrop != UserPreferences.homeBackdropOff;
    }
    return values;
  }

  /// False for a value the readers would coerce instead of skipping, and for
  /// a setting this device doesn't offer.
  static bool _layoutValueSupported(String key, Object value) => switch (key) {
    'mediaBarMode' => UserPreferences.mediaBarModeValues.contains(value),
    'homeBackdropStyle' => const {
      UserPreferences.homeBackdropOff,
      UserPreferences.homeBackdropFullScreen,
      UserPreferences.homeBackdropCorner,
      UserPreferences.homeBackdropTop,
    }.contains(value),
    'bottomNavbarStyle' => NavigationLayout.allowBottomNavbar,
    _ => true,
  };

  /// What a theme's [layout] sets on this device, as wire values by synced
  /// key: `global`, then this device's own scope. A key or value this app
  /// doesn't support is left out.
  Map<String, Object> themeLayoutValues(Map<String, dynamic>? layout) {
    Map<String, dynamic> scope(String name) {
      final block = layout?[name];
      return block is Map ? Map<String, dynamic>.from(block) : const {};
    }

    final merged = {...scope('global'), ...scope(currentDeviceProfile)};
    final values = <String, Object>{};
    for (final MapEntry(:key, :value) in merged.entries) {
      if (!themeLayoutKeys.contains(key) || value == null) continue;
      // A blur may come as a number, and this app carries it as text. A whole
      // number goes out as '12', since the text reader drops '12.0'.
      final Object wire = value is num
          ? (value == value.roundToDouble() ? '${value.toInt()}' : '$value')
          : value;
      if (!_layoutValueSupported(key, wire)) continue;
      if (_readLayout({key: wire}).isEmpty) continue;
      values[key] = wire;
    }
    return values;
  }

  /// What a theme's [layout] would change on this device, as
  /// [themeLayoutValues] has it. Empty when nothing would change.
  Map<String, Object> themeLayoutChanges(Map<String, dynamic>? layout) => {
    for (final MapEntry(:key, :value) in themeLayoutValues(layout).entries)
      if (_readLayout({
        key: value,
      }).entries.any((e) => _prefs.get(e.key) != e.value))
        key: value,
  };

  /// This device's wire values for [keys], as a push would send them.
  Map<String, Object?> localSyncedValues(Iterable<String> keys) {
    final local = _buildProfileFromLocal();
    return {for (final key in keys) key: local[key]};
  }

  /// Writes synced [wire] values the way a server pull reads them.
  Future<void> writeSyncedValues(Map<String, dynamic> wire) =>
      _prefs.batchNotifications(() => _writeLayout(wire));

  bool get hasThemeLayoutSnapshot =>
      _prefs.get(UserPreferences.themeLayoutSnapshot).isNotEmpty;

  /// Keeps the values [changes] replace for [restoreThemeLayout], then writes
  /// [changes] like a manual change, in one batch so they push once. With
  /// [screens] it also turns on the theme's own screen layouts, and with
  /// [mediaBar] its media bar layout. Both stay on this device.
  Future<void> applyThemeLayout(
    Map<String, Object> changes, {
    bool screens = false,
    bool mediaBar = false,
  }) async {
    final local = _buildProfileFromLocal();
    final before = {
      if (screens)
        _screenLayoutsKey: _prefs.get(UserPreferences.themeScreenLayouts),
      // A screens-only snapshot used to mean one switch controlled both.
      if (screens || mediaBar)
        _mediaBarLayoutKey: _prefs.get(UserPreferences.themeMediaBarLayout),
      for (final key in changes.keys) key: local[key],
      if (changes.containsKey('homeBackdropStyle'))
        'homeBackdropEnabled': local['homeBackdropEnabled'],
      // The style alone can't bring back each row's own choices.
      if (changes.containsKey('homeRowsStyle')) 'homeRowTypes': local['homeRowTypes'],
    };
    await _prefs.batchNotifications(() async {
      await _prefs.set(UserPreferences.themeLayoutSnapshot, jsonEncode(before));
      if (screens) await _prefs.set(UserPreferences.themeScreenLayouts, true);
      if (mediaBar) await _prefs.set(UserPreferences.themeMediaBarLayout, true);
      await _writeLayout(changes);
    });
  }

  // Not synced keys, so the snapshot's readers skip them.
  static const _screenLayoutsKey = 'localThemeScreenLayouts';
  static const _mediaBarLayoutKey = 'localThemeMediaBarLayout';

  /// Writes back what the last theme layout replaced, and forgets it.
  Future<void> restoreThemeLayout() async {
    final raw = _prefs.get(UserPreferences.themeLayoutSnapshot);
    if (raw.isEmpty) return;
    Object? before;
    try {
      before = jsonDecode(raw);
    } catch (_) {}
    final snapshot = before is Map ? before.cast<String, dynamic>() : null;
    await _prefs.batchNotifications(() async {
      await _prefs.set(UserPreferences.themeLayoutSnapshot, '');
      if (snapshot == null) return;
      if (snapshot[_screenLayoutsKey] case final bool screens) {
        await _prefs.set(UserPreferences.themeScreenLayouts, screens);
        // A snapshot from before the media bar had its own switch holds one
        // value for both, so the bar follows the screens value back.
        if (!snapshot.containsKey(_mediaBarLayoutKey)) {
          await _prefs.set(UserPreferences.themeMediaBarLayout, screens);
        }
      }
      if (snapshot[_mediaBarLayoutKey] case final bool mediaBar) {
        await _prefs.set(UserPreferences.themeMediaBarLayout, mediaBar);
      }
      await _writeLayout(snapshot);
    });
  }

  /// Turns off the tree switches a Keep mine answer declines. A layout already
  /// saved for [restoreThemeLayout] stays as it is, so Restore still brings
  /// back what the user had before it. With none saved, both switches are
  /// saved, so Restore never takes it for an older one-switch snapshot.
  Future<void> declineThemeLayout({
    bool screens = false,
    bool mediaBar = false,
  }) async {
    if (!screens && !mediaBar) return;
    final before = {
      _screenLayoutsKey: _prefs.get(UserPreferences.themeScreenLayouts),
      _mediaBarLayoutKey: _prefs.get(UserPreferences.themeMediaBarLayout),
    };
    await _prefs.batchNotifications(() async {
      if (!hasThemeLayoutSnapshot) {
        await _prefs.set(
          UserPreferences.themeLayoutSnapshot,
          jsonEncode(before),
        );
      }
      if (screens) await _prefs.set(UserPreferences.themeScreenLayouts, false);
      if (mediaBar) await _prefs.set(UserPreferences.themeMediaBarLayout, false);
    });
  }

  Future<void> _writeLayout(Map<String, dynamic> wire) async {
    for (final MapEntry(:key, :value) in _readLayout(wire).entries) {
      await _prefs.set(key, value);
    }
    if (wire.containsKey('navbarPosition')) {
      // The nav chrome follows this notifier rather than the preference.
      NavigationLayout.positionNotifier.value =
          NavigationLayout.sanitizeNavbarPosition(
            _prefs.get(UserPreferences.navbarPosition),
          );
    }
  }

  /// An unset Movie or Episode toggle still follows the old single switch, so
  /// sending its default would turn that off on the other devices.
  bool _shouldExportSyncedField(SyncedField field) {
    if (field.pref == UserPreferences.hideDetailsMediaDescriptionMovie ||
        field.pref == UserPreferences.hideDetailsMediaDescriptionEpisode ||
        // Not moved over yet. The old fields stand for it until then.
        field.pref == UserPreferences.homeRows) {
      return _prefs.containsPreference(field.pref);
    }
    return true;
  }

  /// Serializes one table-driven field for the outgoing profile.
  dynamic _encodeSyncedField(SyncedField field) {
    switch (field.codec) {
      case SyncCodec.boolean:
      case SyncCodec.integer:
      case SyncCodec.text:
      case SyncCodec.decimal:
        return _prefs.get(field.pref);
      case SyncCodec.enumName:
        return enumToWire(_prefs.get(field.pref) as Enum);
      case SyncCodec.intAsText:
        return _prefs.get(field.pref).toString();
      case SyncCodec.textAsInt:
        return int.tryParse(_prefs.get(field.pref) as String) ??
            field.fallbackInt ??
            0;
      case SyncCodec.colorAsText:
        return _formatArgb(_prefs.get(field.pref) as int);
      case SyncCodec.csvList:
        return _csvToList(field.pref as Preference<String>);
    }
  }

  void _applyDouble(
    Map<String, dynamic> data,
    String serverKey,
    Preference<double> pref,
  ) {
    // JSON hands back an int when the value has no fractional part.
    final value = data[serverKey];
    if (value is num) {
      _storeSynced(pref, value.toDouble());
    }
  }

  void _applyColor(
    Map<String, dynamic> data,
    String serverKey,
    Preference<int> pref,
  ) {
    final value = data[serverKey];
    if (value is! String) return;

    final parsed = _parseArgb(value);
    if (parsed == null) return;
    _storeSynced(pref, parsed);
  }

  /// Reads a #AARRGGBB or #RRGGBB colour, returning null for anything else.
  static int? _parseArgb(String value) {
    var hex = value.trim();
    if (hex.startsWith('#')) hex = hex.substring(1);
    if (hex.length == 6) hex = 'FF$hex';
    if (hex.length != 8) return null;
    return int.tryParse(hex, radix: 16);
  }

  static String _formatArgb(int value) =>
      '#${value.toRadixString(16).padLeft(8, '0').toUpperCase()}';

  // Reads the media bar item types, ignoring anything outside the known set.
  //
  // This used to arrive under mediaBarSourceType, which the other clients use to say where
  // the media bar draws from rather than which item types it shows. Their "library" landed
  // here as an item type and stuck, leaving the picker displaying a value it never offered.
  void _applyMediaBarContentType(Map<String, dynamic> data) {
    final value = _readString(data, 'mediaBarContentType');
    if (value == null) return;

    _store.set(
      _prefs.getEffectivePreference(UserPreferences.mediaBarContentType),
      UserPreferences.normalizeMediaBarContentType(value),
    );
  }

  // Rows the list leaves out keep their local value, since it only names rows someone
  // picked a type for.
  void _applyHomeRowImageTypes(Map<String, dynamic> data) {
    final value = _readString(data, 'homeRowImageTypes');
    if (value == null) return;

    decodeHomeRowImageTypes(value).forEach((type, imageType) {
      _store.set(
        _prefs.getEffectivePreference(UserPreferences.homeRowImageType(type)),
        imageType,
      );
    });
  }

  // The server's homeRowTypes when it has them, else this device's. An older
  // app only changes the old fields, so where they no longer say what
  // homeRowTypes works out to, that change goes on top. A server that drops
  // homeRowTypes hands back the old fields this device sent, which change
  // nothing, so it can't undo a row's own choices.
  Future<void> _applyHomeRows(Map<String, dynamic> data) async {
    // A profile that saved nothing about Home rows leaves them, and the old
    // style, unset, so the setup wizard still asks.
    const fields = [
      'homeRowTypes',
      'homeRowsStyle',
      'homeRowInfoOverlay',
      'modernCardsOnMyMediaRow',
      'homeRowImageTypes',
      'homeRowsImageTypeOverride',
    ];
    if (fields.every((key) => _readValue(data, key) == null)) return;
    final value = _readString(data, 'homeRowTypes');
    final synced = value == null ? null : HomeRowsSettings.decode(value);
    final HomeRowsSettings rows;
    if (synced == null) {
      // The old fields from the server are stored by now.
      rows = _prefs.homeRowsSettings.withLegacyChanges(
        _prefs.legacyHomeRowValues(),
      );
    } else {
      // Only the old fields sent with these row types can disagree with them.
      final local = _prefs.legacyHomeRowValues();
      final style = _readString(data, 'homeRowsStyle');
      final overlay = _readValue(data, 'homeRowInfoOverlay');
      final myMedia = _readValue(data, 'modernCardsOnMyMediaRow');
      final imageTypes = _readString(data, 'homeRowImageTypes');
      rows = synced.withLegacyChanges((
        style:
            prefs.HomeRowsStyle.values.asNameMap()[style] ?? synced.legacyStyle,
        overlay: overlay is bool
            ? overlay
            : (synced.allType == HomeRowKind.classic
                  ? synced.allDetails
                  : local.overlay),
        modernCardsOnMyMedia: myMedia is bool
            ? myMedia
            : synced.legacyModernCardsOnMyMedia,
        universalImageType: _readValue(data, 'homeRowsImageTypeOverride') == true
            ? local.universalImageType
            : null,
        rowImageTypes: imageTypes == null
            ? const {}
            : decodeHomeRowImageTypes(imageTypes),
      ));
    }
    await _prefs.setHomeRows(rows);
  }

  void _applyBool(
    Map<String, dynamic> data,
    String serverKey,
    Preference<bool> pref,
  ) {
    final value = data[serverKey];
    if (value is bool) {
      _storeSynced(pref, value);
      if (pref == UserPreferences.seerrEnabled) {
        _seerrPrefs.setEnabled(value);
      }
    }
  }

  void _applyInt(
    Map<String, dynamic> data,
    String serverKey,
    Preference<dynamic> pref,
  ) {
    final value = data[serverKey];
    if (value is int) {
      if (pref.defaultValue is String) {
        _storeSynced(pref as Preference<String>, value.toString());
      } else {
        _storeSynced(pref as Preference<int>, value);
      }
    }
  }

  /// A layout carries which Since You Watched rows are on but not how many of
  /// them render, which is a separate count, so three of those rows arrive
  /// against a count of one and only the first appears.
  ///
  /// Raised, never lowered. A row the layout left off is already hidden by its
  /// own toggle, so lowering would gain nothing and would undo a count set
  /// higher on purpose.
  Future<void> _raiseSinceYouWatchedRowCount(
    List<HomeSectionConfig> sections,
  ) async {
    var highest = 0;
    for (final section in sections) {
      if (!section.enabled) continue;
      final row = section.type.sinceYouWatchedRow;
      if (row > highest) highest = row;
    }
    if (highest <= _prefs.get(UserPreferences.sinceYouWatchedNumRows).value) {
      return;
    }
    for (final option in prefs.SinceYouWatchedNumRows.values) {
      if (option.value != highest) continue;
      await _prefs.set(UserPreferences.sinceYouWatchedNumRows, option);
      return;
    }
  }

  // The server stores this as an int row count, so map it back onto the enum by value.
  void _applySinceYouWatchedNumRows(Map<String, dynamic> data) {
    final value = data['sinceYouWatchedNumRows'];
    if (value is! int) return;

    final match = prefs.SinceYouWatchedNumRows.values.where(
      (e) => e.value == value,
    );
    if (match.isEmpty) return;

    final effective = _prefs.getEffectivePreference(
      UserPreferences.sinceYouWatchedNumRows,
    );
    _store.set(effective, match.first);
  }

  void _applyString<T>(
    Map<String, dynamic> data,
    String serverKey,
    Preference<T> pref, {
    List<Enum>? enumValues,
    bool intFromString = false,
    String? Function(String value)? normalize,
  }) {
    var value = data[serverKey];
    if (value == null) return;
    if (normalize != null && value is String) {
      value = normalize(value);
      if (value == null) return;
    }

    if (intFromString && value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) {
        _storeSynced(pref as Preference<int>, parsed);
      }
      return;
    }

    if (enumValues != null && pref is EnumPreference) {
      if (value is String) {
        final match = enumValues.cast<Enum>().where(
          (e) => e.name.toLowerCase() == value.toLowerCase(),
        );
        if (match.isNotEmpty) {
          _storeSynced(pref, match.first as T);
        }
      }
      return;
    }

    if (value is String) {
      _storeSynced(pref as Preference<String>, value);
    }
  }

  void _applyStringList(
    Map<String, dynamic> data,
    String serverKey,
    Preference<String> pref,
  ) {
    final value = data[serverKey];
    if (value is List) {
      _storeSynced(pref, value.cast<String>().join(','));
    }
  }

  void _applyMediaBarMode(Map<String, dynamic> data) {
    final modeFromServer = _readString(data, 'mediaBarMode');
    if (modeFromServer != null && modeFromServer.trim().isNotEmpty) {
      final normalized = UserPreferences.normalizeMediaBarMode(modeFromServer);
      _storeSynced(UserPreferences.mediaBarMode, normalized);
      _storeSynced(
        UserPreferences.mediaBarEnabled,
        UserPreferences.isMediaBarModeEnabled(normalized),
      );
      return;
    }

    final legacyEnabled = _readBool(data, 'mediaBarEnabled');
    if (legacyEnabled != null) {
      _storeSynced(UserPreferences.mediaBarEnabled, legacyEnabled);
      _storeSynced(
        UserPreferences.mediaBarMode,
        legacyEnabled
            ? UserPreferences.mediaBarModeMoonfin
            : UserPreferences.mediaBarModeOff,
      );
    }
  }

  // The Moonbase dashboard stores a few rating source keys in camelCase while
  // the client uses lowercase. Keep one canonical map and derive its inverse so
  // the two directions can never drift.
  static const Map<String, String> _serverToClientRatingSource = {
    'metacriticUser': 'metacriticuser',
    'myAnimeList': 'myanimelist',
    'rogerEbert': 'rogerebert',
    // AniList is no longer a selectable source, but old profiles may still
    // carry it, so keep decoding it so it round-trips harmlessly.
    'aniList': 'anilist',
  };
  static final Map<String, String> _clientToServerRatingSource = {
    for (final entry in _serverToClientRatingSource.entries)
      entry.value: entry.key,
  };

  List<String> _csvToList(Preference<String> pref) {
    return _prefs.get(pref).split(',').where((s) => s.isNotEmpty).toList();
  }

  List<String> _ratingSourcesForServer(Preference<String> pref) =>
      _csvToList(pref).map((s) => _clientToServerRatingSource[s] ?? s).toList();

  /// [emptyKeepsLocal] treats an empty list as unset. A user with no settings
  /// file gets the raw admin defaults, where an unset list arrives as [].
  void _applyRatingSources(
    Map<String, dynamic> resolved,
    String serverKey,
    Preference<String> pref, {
    bool emptyKeepsLocal = true,
  }) {
    final raw = resolved[serverKey];
    if (raw is! List || (emptyKeepsLocal && raw.isEmpty)) return;
    final sources = raw
        .cast<String>()
        .map((s) => _serverToClientRatingSource[s] ?? s)
        .join(',');
    _store.set(_prefs.getEffectivePreference(pref), sources);
  }

  Map<String, dynamic> _buildProfileFromLocal() {
    final mediaBarMode = UserPreferences.normalizeMediaBarMode(
      _prefs.get(UserPreferences.mediaBarMode),
    );
    final mediaBarEnabled = UserPreferences.isMediaBarModeEnabled(mediaBarMode);
    final payload = <String, dynamic>{
      // Everything the field table describes. The bespoke entries below cover the
      // settings that need real logic rather than a straight codec.
      for (final field in syncedFields)
        if (!field.receiveOnly && _shouldExportSyncedField(field))
          field.serverKey: _encodeSyncedField(field),
      _seerrHideNsfwKey: _seerrPrefs.blockNsfw,
      'sinceYouWatchedNumRows': _prefs.get(UserPreferences.sinceYouWatchedNumRows).value,
      'mediaBarEnabled': mediaBarEnabled,
      'mediaBarMode': mediaBarMode,
      'mediaBarContentType': UserPreferences.normalizeMediaBarContentType(
        _prefs.get(UserPreferences.mediaBarContentType),
      ),
      'mdblistRatingSources': _ratingSourcesForServer(
        UserPreferences.enabledRatings,
      ),
      'homeRowsMdblistRatingSources': _ratingSourcesForServer(
        UserPreferences.homeRowsEnabledRatings,
      ),
      'mediaBarMdblistRatingSources': _ratingSourcesForServer(
        UserPreferences.mediaBarEnabledRatings,
      ),
      'homeRowOrder': _prefs.homeSectionsConfig
          .where((c) => c.enabled)
          .map((c) => c.type.serializedName)
          .toList(),
      'homeSections':
          _prefs.homeSectionsConfig.map((c) => c.toJson()).toList(),
      'seerrRows': {
        'rowOrder': _seerrPrefs.activeRows
            .map((t) => t.serializedName)
            .toList(),
      },};

    // Only include keys when set. Pushing an explicit null would clear the
    // server-side profile value that other devices rely on.
    final mdblistKey = _prefs.get(UserPreferences.mdblistApiKey);
    if (mdblistKey.isNotEmpty && mdblistKey != 'null') {
      payload['mdblistApiKey'] = mdblistKey;
    }

    final tmdbKey = _prefs.get(UserPreferences.tmdbApiKey);
    if (tmdbKey.isNotEmpty && tmdbKey != 'null') {
      payload['tmdbApiKey'] = tmdbKey;
    }

    // Only the rows the user picked a type for, so someone who never picked one keeps
    // getting the admin defaults.
    final homeRowImageTypes = encodeHomeRowImageTypes({
      for (final type in prefs.HomeSectionType.values)
        if (_prefs.containsPreference(UserPreferences.homeRowImageType(type)))
          type: _prefs.get(UserPreferences.homeRowImageType(type)),
    });
    if (homeRowImageTypes != null) {
      payload['homeRowImageTypes'] = homeRowImageTypes;
    }

    return payload;
  }

  void _onPrefsChanged() {
    if (_isSyncingFromServer) return;
    if (!_pluginAvailable || !_prefs.get(UserPreferences.pluginSyncEnabled)) {
      return;
    }
    _pushDebounceTimer?.cancel();
    _pushDebounceTimer = Timer(_pushDebounce, _pushWhenProfileRead);
  }

  /// Sends the pending change once sign-in knows what the server holds.
  ///
  /// Sign-in reads the server profile behind the calls ahead of it, so a change
  /// made in that window would write local state over the stored profile and
  /// take the rows it defines with it. Waiting keeps the change.
  void _pushWhenProfileRead() {
    if (_readingProfileOnSignIn) {
      _pushDebounceTimer = Timer(_pushDebounce, _pushWhenProfileRead);
      return;
    }
    final client = GetIt.instance.isRegistered<MediaServerClient>()
        ? GetIt.instance<MediaServerClient>()
        : null;
    if (client != null &&
        client.accessToken != null &&
        client.accessToken!.isNotEmpty) {
      pushSettings(client);
    }
  }



  bool _isTmdbSectionType(prefs.HomeSectionType type) =>
      UserPreferences.isTmdbSectionType(type);

  Preference<bool> _tmdbPrefForType(prefs.HomeSectionType type) =>
      UserPreferences.tmdbSectionEnabled[type] ??
      (throw ArgumentError('Not a TMDB section type: $type'));

  Preference<bool>? _rowEnabledPreference(prefs.HomeSectionType type) {
    if (_isTmdbSectionType(type)) return _tmdbPrefForType(type);
    return switch (type) {
      prefs.HomeSectionType.imdbTop250Movies =>
        UserPreferences.imdbTop250MoviesEnabled,
      prefs.HomeSectionType.imdbTop250TvShows =>
        UserPreferences.imdbTop250TvShowsEnabled,
      prefs.HomeSectionType.imdbMostPopularMovies =>
        UserPreferences.imdbMostPopularMoviesEnabled,
      prefs.HomeSectionType.imdbMostPopularTvShows =>
        UserPreferences.imdbMostPopularTvShowsEnabled,
      prefs.HomeSectionType.imdbLowestRatedMovies =>
        UserPreferences.imdbLowestRatedMoviesEnabled,
      prefs.HomeSectionType.radarrCalendar =>
        UserPreferences.enableRadarrCalendar,
      prefs.HomeSectionType.sonarrCalendar =>
        UserPreferences.enableSonarrCalendar,
      prefs.HomeSectionType.rewatch => UserPreferences.displayRewatchRow,
      prefs.HomeSectionType.seasonal => UserPreferences.seasonalRowEnabled,
      prefs.HomeSectionType.mdblistWatchingNow =>
        UserPreferences.mdblistWatchingNowEnabled,
      prefs.HomeSectionType.sinceYouWatched1 =>
        UserPreferences.sinceYouWatched1Enabled,
      prefs.HomeSectionType.sinceYouWatched2 =>
        UserPreferences.sinceYouWatched2Enabled,
      prefs.HomeSectionType.sinceYouWatched3 =>
        UserPreferences.sinceYouWatched3Enabled,
      prefs.HomeSectionType.sinceYouWatched4 =>
        UserPreferences.sinceYouWatched4Enabled,
      prefs.HomeSectionType.sinceYouWatched5 =>
        UserPreferences.sinceYouWatched5Enabled,
      _ => null,
    };
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPrefsChanged);
    _pushDebounceTimer?.cancel();
    _syncRetryTimer?.cancel();
    _stopSettingsStream();
    unawaited(_seerrNotifications.close());
    super.dispose();
  }
}

/// A Seerr notification the plugin pushed to this user.
class SeerrNotificationEvent {
  const SeerrNotificationEvent({
    required this.title,
    required this.body,
    required this.route,
    this.requestId,
    this.isRequest = false,
    this.category,
  });

  final String title;
  final String body;

  /// Where a tap goes, or empty when there's nowhere to go.
  final String route;
  final String? requestId;
  final bool isRequest;

  /// What kind of alert this is, which picks its Android channel. Older
  /// plugins send none.
  final String? category;
}
