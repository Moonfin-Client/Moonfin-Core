import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../auth/repositories/session_repository.dart';
import '../l10n/current_app_localizations.dart';
import 'home_section_config.dart';
import 'preference_constants.dart';
import 'seerr_row_config.dart';

class SeerrPreferences {
  final PreferenceStore _store;
  final SessionRepository _session;

  SeerrPreferences(this._store, this._session);

  String _userKey(String key) {
    final uid = _session.activeUserId ?? '';
    return 'seerr_${key}_$uid';
  }

    static String normalizeVariant(String? value) {
        final normalized = value?.trim().toLowerCase() ?? '';
        if (normalized == 'seerr' || normalized == 'jelly') {
            return 'seerr';
        }
        return 'seerr';
    }

  bool get enabled => _store.getBool(_userKey('enabled')) ?? false;
  Future<void> setEnabled(bool value) => _store.setBool(_userKey('enabled'), value);

  String get serverUrl => _store.getString(_userKey('server_url')) ?? '';
  Future<void> setServerUrl(String value) => _store.setString(_userKey('server_url'), value);

  String get authMethod => _store.getString(_userKey('auth_method')) ?? 'jellyfin';
  Future<void> setAuthMethod(String value) => _store.setString(_userKey('auth_method'), value);

  String get apiKey => _store.getString(_userKey('api_key')) ?? '';
  Future<void> setApiKey(String value) => _store.setString(_userKey('api_key'), value);

  bool get moonfinMode => _store.getBool(_userKey('moonfin_mode')) ?? false;
  Future<void> setMoonfinMode(bool value) => _store.setBool(_userKey('moonfin_mode'), value);

  String get moonfinDisplayName => _store.getString(_userKey('moonfin_display_name')) ?? '';
  Future<void> setMoonfinDisplayName(String value) =>
      _store.setString(_userKey('moonfin_display_name'), value);

  // Resolve the shared navigation label for whoever is viewing it. Keep
  // the server's original name in preferences, including across user switches.
  String get _displayName {
    final name = moonfinDisplayName.trim();
    return name == 'Discover' ? currentAppLocalizations().discover : name;
  }

  /// Label for the Seerr integration: the moonbase display name when one is set,
  /// otherwise [fallback] (typically l10n.seerr).
  String labelOrDefault(String fallback) {
    final name = _displayName;
    return name.isNotEmpty ? name : fallback;
  }

  /// [text] with "Seerr" in it replaced by the server's name for its
  /// requests, so a server whose requests aren't Seerr (Silo's own) isn't
  /// called Seerr. Text stays as it is when there's no name.
  String brand(String text) {
    final name = _displayName;
    return name.isEmpty ? text : text.replaceAll('Seerr', name);
  }

  String get moonfinVariant => normalizeVariant(_store.getString(_userKey('moonfin_variant')));
  bool get isSeerrVariant => moonfinVariant == 'seerr';
  Future<void> setMoonfinVariant(String value) =>
      _store.setString(_userKey('moonfin_variant'), normalizeVariant(value));

  String get moonfinUserId => _store.getString(_userKey('moonfin_user_id')) ?? '';
  Future<void> setMoonfinUserId(String value) =>
      _store.setString(_userKey('moonfin_user_id'), value);

  bool get lastConnectionSuccess =>
      _store.getBool(_userKey('last_connection_success')) ?? false;
  Future<void> setLastConnectionSuccess(bool value) =>
      _store.setBool(_userKey('last_connection_success'), value);

  bool get showInNavigation => _store.getBool(_userKey('show_in_navigation')) ?? true;
  Future<void> setShowInNavigation(bool value) =>
      _store.setBool(_userKey('show_in_navigation'), value);

  bool get showInToolbar => _store.getBool(_userKey('show_in_toolbar')) ?? true;
  Future<void> setShowInToolbar(bool value) =>
      _store.setBool(_userKey('show_in_toolbar'), value);

  String get requestsFilter => _store.getString(_userKey('requests_filter')) ?? '';
  Future<void> setRequestsFilter(String value) =>
      _store.setString(_userKey('requests_filter'), value);

  bool get showRequestStatus => _store.getBool(_userKey('show_request_status')) ?? true;
  Future<void> setShowRequestStatus(bool value) =>
      _store.setBool(_userKey('show_request_status'), value);

  bool get blockNsfw => _store.getBool(_userKey('block_nsfw')) ?? true;
  Future<void> setBlockNsfw(bool value) => _store.setBool(_userKey('block_nsfw'), value);

  bool get notifyOnNewRequests => _store.getBool(_userKey('notify_new_requests')) ?? true;
  Future<void> setNotifyOnNewRequests(bool value) =>
      _store.setBool(_userKey('notify_new_requests'), value);

  bool get notifyOnLibraryAdded => _store.getBool(_userKey('notify_library_added')) ?? true;
  Future<void> setNotifyOnLibraryAdded(bool value) =>
      _store.setBool(_userKey('notify_library_added'), value);

  bool get notifyOnIssues => _store.getBool(_userKey('notify_issues')) ?? true;
  Future<void> setNotifyOnIssues(bool value) =>
      _store.setBool(_userKey('notify_issues'), value);

  // Off by default: library churn (upgrades, re-scans) is noisy, and the
  // Seerr "library added" pref above already covers requested media.
  bool get notifyOnNewMedia =>
      _store.getBool(_userKey('notify_new_media')) ?? false;
  Future<void> setNotifyOnNewMedia(bool value) =>
      _store.setBool(_userKey('notify_new_media'), value);

  // Handles on the same keys, so settings tiles can bind to them.
  Preference<bool> get notifyOnNewRequestsPref =>
      Preference(key: _userKey('notify_new_requests'), defaultValue: true);
  Preference<bool> get notifyOnLibraryAddedPref =>
      Preference(key: _userKey('notify_library_added'), defaultValue: true);
  Preference<bool> get notifyOnIssuesPref =>
      Preference(key: _userKey('notify_issues'), defaultValue: true);
  Preference<bool> get notifyOnNewMediaPref =>
      Preference(key: _userKey('notify_new_media'), defaultValue: false);
  Preference<bool> get notifyOnRecordingsPref =>
      Preference(key: _userKey('notify_recordings'), defaultValue: true);
  EnumPreference<NewMediaScope> get newMediaScopePref => EnumPreference(
    key: _userKey('new_media_scope'),
    defaultValue: NewMediaScope.all,
    values: NewMediaScope.values,
  );

  /// Comma separated library ids, empty for every library.
  Preference<String> get newMediaLibraryIdsPref =>
      Preference(key: _userKey('new_media_libraries'), defaultValue: '');
  Preference<bool> get quietHoursEnabledPref =>
      Preference(key: _userKey('quiet_hours_enabled'), defaultValue: false);
  Preference<String> get quietHoursStartPref =>
      Preference(key: _userKey('quiet_hours_start'), defaultValue: '22:00');
  Preference<String> get quietHoursEndPref =>
      Preference(key: _userKey('quiet_hours_end'), defaultValue: '07:00');

  // Set by clients before the server kept per-key choices. It means the four
  // original choices changed and haven't reached the server.
  bool get notificationPrefsUnsynced =>
      _store.getBool(_userKey('notify_prefs_unsynced')) ?? false;
  Future<void> setNotificationPrefsUnsynced(bool value) =>
      _store.setBool(_userKey('notify_prefs_unsynced'), value);

  /// Server keys of notification choices changed here that haven't reached
  /// the server yet. Only these go up, so an admin default keeps applying to
  /// every choice the user never touched.
  Set<String> get dirtyNotificationPrefs => {
    ...(_store.getString(_userKey('notify_prefs_dirty')) ?? '')
        .split(',')
        .where((key) => key.isNotEmpty),
    if (notificationPrefsUnsynced) ...legacyNotificationPrefKeys,
  };

  Future<void> setDirtyNotificationPrefs(Set<String> keys) async {
    await _store.setString(_userKey('notify_prefs_dirty'), keys.join(','));
    if (keys.isEmpty) await setNotificationPrefsUnsynced(false);
  }

  /// The choices every Moonbase version takes.
  static const legacyNotificationPrefKeys = {
    'notifyOnNewRequests',
    'notifyOnLibraryAdded',
    'notifyOnIssues',
    'notifyOnNewMedia',
  };

  SeerrFetchLimit get fetchLimit {
    final stored = _store.getString(_userKey('fetch_limit'));
    if (stored == null || stored.isEmpty) return SeerrFetchLimit.medium;
    for (final v in SeerrFetchLimit.values) {
      if (v.name == stored) return v;
    }
    return SeerrFetchLimit.medium;
  }

  Future<void> setFetchLimit(SeerrFetchLimit value) =>
      _store.setString(_userKey('fetch_limit'), value.name);

  List<SeerrRowConfig> get rowsConfig =>
      SeerrRowConfig.fromJsonString(_store.getString(_userKey('rows_config')) ?? '');

  Future<void> setRowsConfig(List<SeerrRowConfig> value) =>
      _store.setString(_userKey('rows_config'), SeerrRowConfig.toJsonString(value));

  List<SeerrRowConfig> get homeRowsConfig {
    final raw = _store.getString(_userKey('home_rows_config'));
    if (raw != null && raw.isNotEmpty) {
      return SeerrRowConfig.fromJsonString(raw);
    }
    // Fall back to the old home_sections_config state when this has never been
    // saved, so upgrades keep the rows the user already chose.
    return _homeRowsConfigFromSections();
  }

  Future<void> setHomeRowsConfig(List<SeerrRowConfig> value) =>
      _store.setString(_userKey('home_rows_config'), SeerrRowConfig.toJsonString(value));

  List<SeerrRowConfig> _homeRowsConfigFromSections() {
    final sectionsJson = _store.getString('home_sections_config');
    if (sectionsJson == null || sectionsJson.isEmpty) {
      return SeerrRowConfig.defaults();
    }
    final sections = HomeSectionConfig.fromJsonString(sectionsJson);
    return SeerrRowConfig.defaults().map((row) {
      final idx = sections.indexWhere((s) => s.type == row.type.homeSectionType);
      return idx >= 0 ? row.copyWith(enabled: sections[idx].enabled) : row;
    }).toList();
  }

  bool isSeerrHomeRowEnabled(HomeSectionType type) {
    final seerrType = type.seerrRowType;
    if (seerrType == null || !enabled) return false;
    final config = homeRowsConfig.firstWhere(
      (c) => c.type == seerrType,
      orElse: () => SeerrRowConfig(type: seerrType, enabled: false, order: 0),
    );
    return config.enabled;
  }

  List<SeerrRowType> get activeRows {
    final configs = rowsConfig.where((c) => c.enabled).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return configs.map((c) => c.type).toList();
  }

  String get hdMovieProfileId => _store.getString(_userKey('hd_movie_profile_id')) ?? '';
  Future<void> setHdMovieProfileId(String value) =>
      _store.setString(_userKey('hd_movie_profile_id'), value);

  String get fourKMovieProfileId => _store.getString(_userKey('4k_movie_profile_id')) ?? '';
  Future<void> setFourKMovieProfileId(String value) =>
      _store.setString(_userKey('4k_movie_profile_id'), value);

  String get hdTvProfileId => _store.getString(_userKey('hd_tv_profile_id')) ?? '';
  Future<void> setHdTvProfileId(String value) =>
      _store.setString(_userKey('hd_tv_profile_id'), value);

  String get fourKTvProfileId => _store.getString(_userKey('4k_tv_profile_id')) ?? '';
  Future<void> setFourKTvProfileId(String value) =>
      _store.setString(_userKey('4k_tv_profile_id'), value);

  String get hdMovieRootFolderId => _store.getString(_userKey('hd_movie_root_folder_id')) ?? '';
  Future<void> setHdMovieRootFolderId(String value) =>
      _store.setString(_userKey('hd_movie_root_folder_id'), value);

  String get fourKMovieRootFolderId =>
      _store.getString(_userKey('4k_movie_root_folder_id')) ?? '';
  Future<void> setFourKMovieRootFolderId(String value) =>
      _store.setString(_userKey('4k_movie_root_folder_id'), value);

  String get hdTvRootFolderId => _store.getString(_userKey('hd_tv_root_folder_id')) ?? '';
  Future<void> setHdTvRootFolderId(String value) =>
      _store.setString(_userKey('hd_tv_root_folder_id'), value);

  String get fourKTvRootFolderId => _store.getString(_userKey('4k_tv_root_folder_id')) ?? '';
  Future<void> setFourKTvRootFolderId(String value) =>
      _store.setString(_userKey('4k_tv_root_folder_id'), value);

  String get hdMovieServerId => _store.getString(_userKey('hd_movie_server_id')) ?? '';
  Future<void> setHdMovieServerId(String value) =>
      _store.setString(_userKey('hd_movie_server_id'), value);

  String get fourKMovieServerId => _store.getString(_userKey('4k_movie_server_id')) ?? '';
  Future<void> setFourKMovieServerId(String value) =>
      _store.setString(_userKey('4k_movie_server_id'), value);

  String get hdTvServerId => _store.getString(_userKey('hd_tv_server_id')) ?? '';
  Future<void> setHdTvServerId(String value) =>
      _store.setString(_userKey('hd_tv_server_id'), value);

  String get fourKTvServerId => _store.getString(_userKey('4k_tv_server_id')) ?? '';
  Future<void> setFourKTvServerId(String value) =>
      _store.setString(_userKey('4k_tv_server_id'), value);

  Future<void> clearAll() async {
    final keys = [
      'enabled', 'server_url', 'auth_method', 'api_key',
      'moonfin_mode', 'moonfin_display_name', 'moonfin_variant', 'moonfin_user_id',
      'last_connection_success',
      'show_in_navigation', 'show_in_toolbar', 'show_request_status',
      'requests_filter',
      'block_nsfw', 'notify_new_requests', 'notify_library_added',
      'notify_issues', 'notify_new_media', 'notify_recordings',
      'new_media_scope', 'new_media_libraries', 'quiet_hours_enabled',
      'quiet_hours_start', 'quiet_hours_end', 'notify_prefs_dirty',
      'fetch_limit', 'rows_config', 'home_rows_config',
      'hd_movie_profile_id', '4k_movie_profile_id',
      'hd_tv_profile_id', '4k_tv_profile_id',
      'hd_movie_root_folder_id', '4k_movie_root_folder_id',
      'hd_tv_root_folder_id', '4k_tv_root_folder_id',
      'hd_movie_server_id', '4k_movie_server_id',
      'hd_tv_server_id', '4k_tv_server_id',
    ];
    for (final key in keys) {
      await _store.remove(_userKey(key));
    }
  }
}

/// Which new episodes notify: every show, or only shows the user favorited or
/// started. The names are the values the server reads.
enum NewMediaScope { all, watching }

/// [SeerrPreferences.brand] for widgets, which may build before the
/// preferences are registered.
String seerrBrand(String text) => GetIt.instance.isRegistered<SeerrPreferences>()
    ? GetIt.instance<SeerrPreferences>().brand(text)
    : text;
