import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart'
    show KeyboardStyle;
import 'package:flutter/foundation.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../data/models/aggregated_item.dart';
import '../data/models/series_track_preference.dart';
import '../playback/audio_capability_profile.dart';
import '../util/device_performance.dart';
import '../util/idiom/app_ui_idiom.dart';
import '../util/language_matching.dart';
import '../util/platform_detection.dart';
import '../preview/preview_mode.dart';
import 'home_rows.dart';
import 'home_section_config.dart';
import 'media_bar_style.dart';
import 'preference_constants.dart';
import 'seerr_row_config.dart';

class UserPreferences extends ChangeNotifier {
  static const _lastServerIdPreferenceKey = 'pref_last_server_id';
  static const _lastUserIdPreferenceKey = 'pref_last_user_id';
  static const _itemSecondarySubtitleSelectionPrefix =
      'pref_item_secondary_subtitle_selection_';

  static const mediaBarModeMoonfin = 'moonfin';
  static const mediaBarModeMakd = 'makd';
  static const mediaBarModeBookshelf = 'bookshelf';
  static const mediaBarModeGallery = 'gallery';
  static const mediaBarModeBanner = 'banner';
  static const mediaBarModeAya = 'aya';
  static const mediaBarModeOff = 'off';
  static final mediaBarModeValues = {
    for (final style in MediaBarStyle.values) style.name,
  };

  static const seasonalNone = 'none';
  static const seasonalSnow = 'snow';
  static const seasonalFireworks = 'fireworks';
  static const seasonalConfetti = 'confetti';
  static const seasonalLeaves = 'leaves';
  static const seasonalChristmas = 'christmas';
  static const seasonalPetals = 'petals';
  static const seasonalFireflies = 'fireflies';
  static const seasonalHalloween = 'halloween';
  static const seasonalValentines = 'valentines';
  static const seasonalEaster = 'easter';
  static const seasonalPride = 'pride';
  static const seasonalLunar = 'lunar';
  static const seasonalDiwali = 'diwali';
  static const seasonalSurpriseValues = <String>{
    seasonalNone,
    seasonalSnow,
    seasonalFireworks,
    seasonalConfetti,
    seasonalLeaves,
    seasonalChristmas,
    seasonalPetals,
    seasonalFireflies,
    seasonalHalloween,
    seasonalValentines,
    seasonalEaster,
    seasonalPride,
    seasonalLunar,
    seasonalDiwali,
  };

  // The original Android TV client and older Smart-TV builds sync these names.
  static const _legacySeasonalSurprise = <String, String>{
    'winter': seasonalSnow,
    'fall': seasonalLeaves,
    'spring': seasonalPetals,
    'summer': seasonalFireflies,
  };

  static const seasonalDensityLight = 'light';
  static const seasonalDensityNormal = 'normal';
  static const seasonalDensityHeavy = 'heavy';
  static const seasonalDensityValues = <String>{
    seasonalDensityLight,
    seasonalDensityNormal,
    seasonalDensityHeavy,
  };

  // The seasonal row follows the viewer's country. Automatic reads it from the device, and
  // the list only names the countries Moonbase tells apart.
  static const seasonalRowCountryAuto = 'auto';
  static const seasonalRowCountryOther = 'other';
  static const seasonalRowCountryOptions = <String>[
    seasonalRowCountryAuto,
    'US',
    'CA',
    seasonalRowCountryOther,
  ];

  /// The holidays Moonbase can build the row for, in the order it tries them.
  static const seasonalHolidayIds = <String>[
    'newYear',
    'valentines',
    'easter',
    'pride',
    'halloween',
    'thanksgiving',
    'christmas',
    'lunarNewYear',
    'diwali',
  ];

  // Where the bar draws its titles from. Every source still passes through the
  // library, collection, content type and genre filters. Random shuffles what
  // comes back, and the others take the newest from each library in turn.
  static const mediaBarSourceRandom = 'random';
  static const mediaBarSourceRecentlyAdded = 'recentlyAdded';
  static const mediaBarSourceRecentlyReleased = 'recentlyReleased';
  // Series with episodes that aired lately, found from the episodes rather than
  // the series, whose own date is its first season's.
  static const mediaBarSourceNewReleases = 'newReleases';
  static const mediaBarSourceTypeValues = <String>{
    mediaBarSourceRandom,
    mediaBarSourceRecentlyAdded,
    mediaBarSourceRecentlyReleased,
    mediaBarSourceNewReleases,
  };

  // Display order applied to the selected media bar slides after the source
  // chooses them. 'default' leaves the source's own order untouched.
  static const mediaBarSortDefault = 'default';
  static const mediaBarSortRandom = 'random';
  static const mediaBarSortDateAddedDesc = 'dateAddedDesc';
  static const mediaBarSortDateAddedAsc = 'dateAddedAsc';
  static const mediaBarSortReleaseDateDesc = 'releaseDateDesc';
  static const mediaBarSortReleaseDateAsc = 'releaseDateAsc';
  static const mediaBarSortOrderValues = <String>{
    mediaBarSortDefault,
    mediaBarSortRandom,
    mediaBarSortDateAddedDesc,
    mediaBarSortDateAddedAsc,
    mediaBarSortReleaseDateDesc,
    mediaBarSortReleaseDateAsc,
  };

  // What a focused home card plays. episodePreviewEnabled says whether it
  // plays anything, which older apps also read, and mediaPreviewMode says
  // which kind.
  static const mediaPreviewOff = 'off';
  static const mediaPreviewMedia = 'media';
  static const mediaPreviewTrailer = 'trailer';

  // How the home screen shows the focused item's backdrop. homeBackdropEnabled
  // says whether it shows one, which other apps also read, and
  // homeBackdropStyle says how.
  static const homeBackdropOff = 'off';
  static const homeBackdropFullScreen = 'fullScreen';
  static const homeBackdropCorner = 'corner';
  static const homeBackdropTop = 'top';

  // How a phone sizes the details backdrop: zoomed to fill the screen, or the
  // whole picture across the top.
  static const detailsBackdropFullScreen = 'fullScreen';
  static const detailsBackdropFit = 'fit';

  final PreferenceStore _store;

  UserPreferences(this._store) {
    _adoptNewlyScopedPreferences();
    _migrateHomeRows();
    _repairMediaBarContentType();
    _repairMediaBarSourceType();
    _migrateDefaultAudioLanguagePreference();
    _migrateThemeMediaBarLayout();
    _migrateSeerrRowsVisibility();
    _enforceMediaQueuingAlwaysOn();
    _seedClockFormatFromSystem();
    _migrateScreensaverPreferences();
    _migrateSystemImePreference();
    _skipTvDownloadCarryOnFreshInstall();
    seedHideDescriptionTogglesFromLegacy();
  }

  // Android TV's download opt-in was once a switch of its own, kept on the
  // device. Every Core device has been sending the synced TV button list
  // without Download in it since July, so each account carries the old
  // switch into that list once, after its first sync on this version. The
  // switch is kept until every account stored on the device has done that.
  static const _legacyTvOfflineDownloadsKey = 'tv_offline_downloads';
  static final _tvDownloadOptInCarried = Preference(
    key: 'tv_download_opt_in_carried',
    defaultValue: false,
  );
  static final _tvDownloadCarryDone = Preference(
    key: 'tv_download_opt_in_carry_done',
    defaultValue: false,
  );

  // A device with no account yet has no old switch to carry.
  void _skipTvDownloadCarryOnFreshInstall() {
    if (_store.containsKey(_legacyTvOfflineDownloadsKey) ||
        _activeProfileScopeSuffix() != null) {
      return;
    }
    _store.set(_tvDownloadCarryDone, true);
  }

  /// Whether this account's TV button list alone decides the download
  /// actions. Until the account has carried the old switch over, the switch
  /// has to be on too.
  bool get tvDownloadListDecides =>
      get(_tvDownloadCarryDone) ||
      get(_tvDownloadOptInCarried) ||
      _store.getBool(_legacyTvOfflineDownloadsKey) == true;

  /// Carries the old TV download switch into the active account's button
  /// list, once, after the server's settings have been applied or found
  /// absent. [storedScopes] are the server and user pairs stored on the
  /// device, and the switch goes once all of them are done. True when the
  /// list was written and should go back to the server.
  Future<bool> carryTvDownloadOptIn(Iterable<String> storedScopes) async {
    if (!PlatformDetection.isTV ||
        _activeProfileScopeSuffix() == null ||
        get(_tvDownloadCarryDone) ||
        get(_tvDownloadOptInCarried)) {
      return false;
    }
    final optedIn = _store.getBool(_legacyTvOfflineDownloadsKey) == true;
    final ids = get(hiddenDetailButtonsTv)
        .split(',')
        .where((id) => id.isNotEmpty && id != 'download')
        .toList();
    // Opted in with nothing stored would leave the default, which hides it.
    final write =
        !optedIn ||
        !containsPreference(hiddenDetailButtonsTv, scopedOnly: true);
    if (write) {
      if (!optedIn) ids.add('download');
      await set(hiddenDetailButtonsTv, ids.join(','));
    }
    await set(_tvDownloadOptInCarried, true);
    if (storedScopes.every(
      (scope) =>
          _store.getBool('${_tvDownloadOptInCarried.key}_$scope') == true,
    )) {
      await _store.set(_tvDownloadCarryDone, true);
      await _store.remove(_legacyTvOfflineDownloadsKey);
    }
    return write;
  }

  // The media bar's tree used to share the screens layout switch. Its value
  // is stored even when off, so turning the screens layout on later can't
  // carry over at the next launch.
  void _migrateThemeMediaBarLayout() =>
      _setIfMissing(themeMediaBarLayout, get(themeScreenLayouts));

  // The global "Display Seerr Discovery Rows" toggle (default off) was removed.
  // Seerr rows now show whenever any Seerr row category is enabled. Preserve the
  // opt-out for anyone who had that toggle off by disabling their stored Seerr row
  // configs, so the rows don't suddenly appear after upgrading. Gating on the
  // legacy key's presence makes this run once and skips users who never had it.
  void _migrateSeerrRowsVisibility() {
    const legacyKey = 'pref_display_seerr_rows';
    if (!_store.containsKey(legacyKey)) return;

    final wasVisible = _store.getBool(legacyKey) ?? false;
    if (!wasVisible) {
      for (final key in _store.keys.toList()) {
        if (!key.startsWith('seerr_rows_config_')) continue;
        final disabled = SeerrRowConfig.fromJsonString(
          _store.getString(key) ?? '',
        ).map((c) => c.copyWith(enabled: false)).toList();
        _store.setString(key, SeerrRowConfig.toJsonString(disabled));
      }
    }

    _store.remove(legacyKey);
  }

  // Navbar colour and opacity once inherited their values from the media bar overlay
  // settings. That carry-over is gone on purpose.
  //
  // Both preferences are stored per server and user. The old code wrote the bare keys while
  // reads went through the scoped ones, so for anyone signed in it quietly did nothing for
  // several releases. Routing it through the scoped keys woke it up, and because a scoped
  // value is missing for every server and user the app hasn't seen yet, it re-ran on each
  // new one and stamped the media bar's colour and opacity onto a navbar the user had
  // already styled. The result was then pushed to the plugin and handed to every other
  // client. There is no way to carry the old values across now that reads are scoped, so
  // the navbar simply keeps its own defaults.

  // A preference that moves to per server storage leaves its old value under the bare key,
  // where nothing reads it any more, so the setting looks like it was reset. Hand that value
  // to the server the user is on and drop the bare key, which leaves any other server to
  // start from its own defaults rather than inheriting a choice made for a different one.
  void _adoptNewlyScopedPreferences() {
    final suffix = _activeProfileScopeSuffix();
    if (suffix == null) return;

    for (final key in _scopedPreferenceKeys) {
      if (!_store.containsKey(key)) continue;

      final scopedKey = '${key}_$suffix';
      if (!_store.containsKey(scopedKey)) {
        _copyStoredValue(key, scopedKey);
      }
      _store.remove(key);
    }
  }

  // The store is typed per getter and doesn't record which type a key holds, so each one is
  // tried in turn. Reading a key as the wrong type throws on some platforms.
  void _copyStoredValue(String from, String to) {
    try {
      final asBool = _store.getBool(from);
      if (asBool != null) {
        _store.setBool(to, asBool);
        return;
      }
    } catch (_) {}

    try {
      final asInt = _store.getInt(from);
      if (asInt != null) {
        _store.setInt(to, asInt);
        return;
      }
    } catch (_) {}

    try {
      final asString = _store.getString(from);
      if (asString != null) _store.setString(to, asString);
    } catch (_) {}
  }

  // Media bar item types and media bar source once shared a key with other clients, so a
  // source of "library" could land in the item type preference. The picker never offered
  // that value, so it showed as a selection the user could look at but not choose again.
  // Put any such value back to a real one, across every stored scope.
  void _repairMediaBarContentType() {
    for (final key in _store.keys.toList()) {
      if (key != mediaBarContentType.key &&
          !key.startsWith('${mediaBarContentType.key}_')) {
        continue;
      }
      final stored = _store.getString(key);
      if (stored == null || mediaBarContentTypeValues.contains(stored)) {
        continue;
      }
      _store.setString(key, normalizeMediaBarContentType(stored));
    }
  }

  // The library and collection sources saved before draw like random here.
  void _repairMediaBarSourceType() {
    for (final key in _store.keys.toList()) {
      if (key != mediaBarSourceType.key &&
          !key.startsWith('${mediaBarSourceType.key}_')) {
        continue;
      }
      final stored = _store.getString(key);
      if (stored == null || mediaBarSourceTypeValues.contains(stored)) {
        continue;
      }
      _store.setString(key, normalizeMediaBarSourceType(stored));
    }
  }

  void _migrateDefaultAudioLanguagePreference() {
    final current = get(defaultAudioLanguage).trim();
    _setIfMissing(defaultAudioLanguage, current.isNotEmpty ? current : 'auto');
  }

  void _enforceMediaQueuingAlwaysOn() {
    if (get(mediaQueuingEnabled) != true) {
      _setIfMissing(mediaQueuingEnabled, true);
    }
  }

  // These are stored per server, and _adoptNewlyScopedPreferences has already
  // moved them under the active scope and dropped the bare key by the time this
  // runs. Reading the bare key would find nothing, and writing it would land
  // where nothing reads.
  void _migrateScreensaverPreferences() {
    final mode = getEffectivePreference(screensaverMode);
    final clockMode = getEffectivePreference(screensaverClockMode);
    final backdrop = getEffectivePreference(screensaverBackdrop);
    final component = getEffectivePreference(screensaverComponent);
    final movement = getEffectivePreference(screensaverMovement);

    if (_store.containsKey(mode.key) && !_store.containsKey(backdrop.key)) {
      final legacyMode = _store.get(mode);
      if (legacyMode == ScreensaverMode.logo) {
        _store.set(backdrop, ScreensaverBackdrop.black);
        _store.set(component, ScreensaverComponent.moonfinLogo);
        _store.set(movement, ScreensaverMovement.fast);
      } else if (legacyMode == ScreensaverMode.library) {
        _store.set(backdrop, ScreensaverBackdrop.library);
      }
    }
    if (_store.containsKey(clockMode.key) &&
        !_store.containsKey(movement.key)) {
      final legacyClock = _store.get(clockMode);
      if (legacyClock == ScreensaverClockMode.bouncing) {
        _store.set(component, ScreensaverComponent.clock);
        _store.set(movement, ScreensaverMovement.fast);
      } else if (legacyClock == ScreensaverClockMode.staticCorner) {
        _store.set(component, ScreensaverComponent.clock);
        _store.set(movement, ScreensaverMovement.staticCorner);
      } else if (legacyClock == ScreensaverClockMode.off) {
        _store.set(component, ScreensaverComponent.none);
        _store.set(movement, ScreensaverMovement.fast);
      }
    }
  }

  // Prefer System Keyboard became the Native keyboard style. Only an explicit
  // on carries over, everyone else gets the new default.
  void _migrateSystemImePreference() {
    final legacy = getEffectivePreference(_legacyPreferSystemIme);
    final style = getEffectivePreference(keyboardStyle);
    if (_store.containsKey(style.key) || !_store.containsKey(legacy.key)) {
      return;
    }
    if (_store.get(legacy)) _store.set(style, KeyboardStyle.native);
  }

  /// Carries the old single switch into the Movie and Episode toggles that
  /// replaced it, unless they were already set.
  void seedHideDescriptionTogglesFromLegacy() {
    if (!get(hideDetailsMediaDescription)) return;
    for (final pref in [
      hideDetailsMediaDescriptionMovie,
      hideDetailsMediaDescriptionEpisode,
    ]) {
      if (!containsPreference(pref)) {
        _store.set(getEffectivePreference(pref), true);
      }
    }
  }

  // On first run, default the 12h/24h clock to the device's locale so users in
  // 24h regions aren't stuck on 12h. Runs once; an explicit choice is kept.
  void _seedClockFormatFromSystem() {
    if (!ui.PlatformDispatcher.instance.alwaysUse24HourFormat) return;

    // This preference is stored per server and user, so the seed has to go through the
    // effective key. Writing the bare key put the value somewhere nothing reads it.
    final effective = getEffectivePreference(use24HourClock);
    if (_store.containsKey(effective.key)) return;
    _store.set(effective, true);
  }

  /// Initialize local language preferences from the current server's
  /// [UserConfiguration].  This will not overwrite explicitly set preferences,
  ///  only keys that are missing.
  ///
  /// - Audio: if the local pref is still default ('auto') and never
  ///   explicitly stored), replace it with the server's AudioLanguagePreference.
  /// - Subtitles: if the local pref has never been explicitly stored (empty
  ///   default), replace it with the server's SubtitleLanguagePreference.
  /// - SubtitleMode: if the local pref has never been explicitly stored (empty
  ///   default), convert it to the closest Moonfin subtitle mode.
  void initLanguagePrefs(
    UserConfiguration config, {
    String? expectedProfileScope,
  }) {
    final activeScope = _activeProfileScopeSuffix();
    if (expectedProfileScope != null && expectedProfileScope != activeScope) {
      return;
    }

    final sysIso3 = toIso3Language(
      normalizeLanguage(ui.PlatformDispatcher.instance.locale.languageCode),
    );

    // defaultAudioLanguage
    final serverAudio = config.audioLanguagePreference;
    final audioToSet = (serverAudio != null && serverAudio.isNotEmpty)
        ? serverAudio.toLowerCase()
        : sysIso3; // fallback to system language
    _setIfMissing(defaultAudioLanguage, audioToSet);

    // defaultSubtitleLanguage
    final serverSubtitle = config.subtitleLanguagePreference;
    final subToSet = (serverSubtitle != null && serverSubtitle.isNotEmpty)
        ? serverSubtitle.toLowerCase()
        : sysIso3; // fallback to system language
    _setIfMissing(defaultSubtitleLanguage, subToSet);

    // subtitleMode
    if (!containsPreference(subtitleMode, scopedOnly: true)) {
      final mode = switch (config.subtitleMode) {
        'smart' => SubtitleMode.foreign,
        'onlyforced' => SubtitleMode.forced,
        'always' => SubtitleMode.always,
        'none' => SubtitleMode.none,
        _ => SubtitleMode.flagged, // jellyfin 'default'/catch all case
      };
      _setIfMissing(subtitleMode, mode);
    }

    if (activeScope != null) {
      seedHideWatchedFromServer(config, expectedProfileScope: activeScope);
    }
  }

  void seedHideWatchedFromServer(
    UserConfiguration config, {
    String? expectedProfileScope,
  }) {
    final activeScope = _activeProfileScopeSuffix();
    if (expectedProfileScope != null && expectedProfileScope != activeScope) {
      return;
    }
    if (!containsPreference(hideWatchedInRecentRows, scopedOnly: true) &&
        config.hidePlayedInLatest) {
      final scoped = _scopedPreference(hideWatchedInRecentRows);
      if (scoped != null) {
        _store.set(scoped, true);
        notifyListeners();
      } else if (expectedProfileScope == null) {
        _store.set(hideWatchedInRecentRows, true);
        notifyListeners();
      }
    }
  }

  String? activeProfileScopeSuffix() => _activeProfileScopeSuffix();

  String? _activeProfileScopeSuffix() {
    return _profileScopeSuffix(
      _store.getString(_lastServerIdPreferenceKey) ?? '',
      _store.getString(_lastUserIdPreferenceKey) ?? '',
    );
  }

  static String? _profileScopeSuffix(String serverId, String userId) {
    final server = serverId.trim();
    final user = userId.trim();
    if (server.isEmpty || user.isEmpty) return null;
    return '${server}_$user';
  }

  static final Set<String> _scopedPreferenceKeys = {
    // Per account but never synced: the result of this device's last
    // subscription check, and whether that account has already been told
    // the device is too full to keep downloading.
    'auto_download_last_run',
    'auto_download_storage_notice_shown',
    // Per account but never synced: smart downloads follows that account's
    // watch history, so its switch, its number and the markers the checks
    // keep against that history belong to it.
    'smart_downloads_enabled',
    'smart_downloads_keep_ready',
    'smart_downloads_enabled_at',
    'smart_downloads_played_since',
    'smart_downloads_applied_keep_ready',
    // Per account but never synced: the profile this device syncs with.
    'pref_plugin_sync_profile',
    // Per account but never synced: what a theme's layout replaced.
    'pref_theme_layout_snapshot',
    'pref_theme_screen_layouts',
    'pref_theme_media_bar_layout',
    // Per account but never synced: Mine or Everyone on the Recordings
    // screen, which only means something for that user on that server.
    'pref_livetv_recordings_scope',
    // Per account but never synced: the Favorites tab last open here.
    'favorites_last_tab',
    // Newly synced settings. Anything that goes to the server profile has to be stored
    // per server and user, or one server's value is read back on the next.
    'all_genres_image_type',
    'ass_enabled',
    'audio_night_mode',
    'confirm_exit',
    'controlsHideDelay',
    'hdrControlsDimming',
    'defaultFavoritesFilter',
    'detailButtonOrderDesktop',
    'detailButtonOrderMobile',
    'detailButtonOrderTv',
    'detailButtonsMaxVisible',
    'detailMetadataOrderDesktop',
    'detailMetadataOrderMobile',
    'detailMetadataOrderTv',
    'download_default_quality',
    'auto_download_enabled',
    'auto_download_keep_unwatched',
    'auto_download_delete_after_hours',
    'auto_download_background_refresh',
    'download_report_as_activity',
    'download_storage_limit_mb',
    'download_wifi_only',
    'hiddenDetailButtonsDesktop',
    'hiddenDetailButtonsMobile',
    'hiddenDetailButtonsTv',
    // Per account but never synced: whether the old TV download switch was
    // carried into this account's button list.
    'tv_download_opt_in_carried',
    'hiddenDetailMetadataDesktop',
    'hiddenDetailMetadataMobile',
    'hiddenDetailMetadataTv',
    'hiddenDetailSectionsDesktop',
    'hiddenDetailSectionsMobile',
    'hiddenDetailSectionsTv',
    'hiddenOsdButtonsDesktop',
    'hiddenOsdButtonsMobile',
    'hiddenOsdButtonsTv',
    'imdb_lowest_rated_movies_enabled',
    'imdb_most_popular_movies_enabled',
    'imdb_most_popular_tv_shows_enabled',
    'imdb_top_250_movies_enabled',
    'imdb_top_250_tv_shows_enabled',
    'live_tv_channel_sort_by',
    'live_tv_last_channel_id',
    'music_playback_time_display',
    'osdButtonOrderDesktop',
    'osdButtonOrderMobile',
    'osdButtonOrderTv',
    'osdLockEnabled',
    'pgs_enabled',
    'playback_time_above_center',
    'playback_time_above_left',
    'playback_time_above_right',
    'playback_time_below_center',
    'playback_time_below_left',
    'playback_time_below_right',
    'playerSwipeGestures',
    'player_zoom_mode',
    'pref_audio_rows_sort_by',
    'pref_audio_rows_sort_order',
    'pref_crash_reports_enabled',
    'pref_diagnostic_logging_enabled',
    'pref_display_studios_rows',
    'pref_epg_mobile_view',
    'pref_favorites_view_style',
    'pref_group_items_into_collections',
    'pref_home_row_info_overlay',
    'pref_imdb_rows_sort_by',
    'pref_imdb_rows_sort_order',
    'pref_interface_style',
    'pref_live_direct',
    'pref_max_bitrate',
    'pref_max_video_resolution',
    'pref_playlists_row_show_episodes',
    'pref_playlists_row_sort_by',
    'pref_playlists_row_sort_order',
    'pref_recommendations_apply_parental_rating_cap',
    'pref_resume_last_queue_on_play',
    'pref_screensaver_backdrop',
    'pref_screensaver_clock_mode',
    'pref_screensaver_collection_ids',
    'pref_screensaver_component',
    'pref_screensaver_content_type',
    'pref_screensaver_dimming',
    'pref_screensaver_during_audio',
    'pref_screensaver_enabled',
    'pref_screensaver_excluded_genres',
    'pref_screensaver_library_ids',
    'pref_screensaver_max_age_rating',
    'pref_screensaver_mode',
    'pref_screensaver_movement',
    'pref_screensaver_position',
    'pref_screensaver_require_rating',
    'pref_screensaver_size',
    'pref_screensaver_timeout',
    'pref_seerr_rows_sort_by',
    'pref_seerr_rows_sort_order',
    'pref_sleep_after_idle',
    'pref_studios_row_selected_ids',
    'pref_studios_row_sort_by',
    'pref_studios_row_sort_order',
    'pref_syncplay_enabled',
    'pref_tmdb_rows_sort_by',
    'pref_tmdb_rows_sort_order',
    'pref_watch_party_alerts',
    'pref_watch_party_chat_overlay',
    'pref_watch_party_service',
    'showChapterMarkers',
    'showDescriptionOnPause',
    'since_you_watched_1_enabled',
    'since_you_watched_2_enabled',
    'since_you_watched_3_enabled',
    'since_you_watched_4_enabled',
    'since_you_watched_5_enabled',
    'skipBackLength',
    'skipForwardLength',
    'syncplay_advanced_correction_enabled',
    'syncplay_enable_sync_correction',
    'syncplay_extra_time_offset',
    'syncplay_max_delay_speed_to_sync',
    'syncplay_min_delay_skip_to_sync',
    'syncplay_min_delay_speed_to_sync',
    'syncplay_speed_to_sync_duration',
    'syncplay_use_skip_to_sync',
    'syncplay_use_speed_to_sync',
    'unpauseRewindDuration',
    'update_notifications_enabled',
    'video_start_delay',
    // These sync to the server profile, which is per server and per user, so they have
    // to be scoped as well. While they were not, a value set on one server was read
    // back on the next one the user signed in to and then pushed into its profile.
    'hidden_continue_watching_items',
    'hidden_next_up_series',
    'pref_recommendation_system_source',
    'pref_detail_screen_style',
    'pref_detail_original_title_mode',
    'pref_library_original_title_mode',
    'pref_playlists_group_by_type',
    'pref_library_style',
    'pref_book_library_style',
    'pref_music_library_style',
    'pref_detail_expanded_tabs',
    'pref_detail_show_technical_details',
    'pref_detail_show_full_date',
    'pref_detail_trailers_external',
    'pref_hide_details_media_description',
    'pref_hide_details_media_description_movie',
    'pref_hide_details_media_description_show',
    'pref_hide_details_media_description_season',
    'pref_hide_details_media_description_episode',
    'pref_hide_details_media_description_box_set',
    'pref_detail_use_series_thumbnails',
    'pref_minimalist_episode_details',
    'pref_hide_home_media_description',
    'pref_hide_home_watch_progress',
    'pref_hide_home_unwatched_count',
    'pref_hide_library_watch_progress',
    'pref_hide_library_unwatched_count',
    'pref_display_audio_rows',
    'pref_display_since_you_watched_rows',
    'pref_since_you_watched_source',
    'pref_since_you_watched_source_type',
    'pref_since_you_watched_source_item',
    'pref_since_you_watched_include_watched',
    'pref_display_playlists_rows',
    'pref_display_rewatch_row',
    'pref_rewatch_sort_by',
    'pref_rewatch_include_movies',
    'pref_rewatch_include_shows',
    'pref_rewatch_include_collections',
    'seerr_enabled',
    'pref_enable_tv_queuing',
    'pref_enable_cinema_mode',
    'pref_enable_cinema_mode_episodes',
    'pref_cinema_mode_skip_enabled',
    'pref_resume_preroll',
    'media_segment_actions',
    'pref_autoplay_next_episode',
    'next_up_behavior',
    'next_up_timeout',
    'replace_skip_outro_with_next_up',
    'enable_still_watching',
    'pref_language_override',
    'pref_media_segment_countdown',
    'pref_media_segment_auto_hide',
    'pref_desktop_scroll_sensitivity',
    'pref_desktop_ui_scale',
    'poster_size_library',
    'poster_size_playlist',
    'poster_size_favorites',
    'poster_size_all_genres',
    'poster_size_seerr',
    'pref_home_rows_fullscreen',
    'pref_show_seerr_button',
    'pref_show_seerr_availability_badges',
    'pref_seerr_badge_style',
    'pref_show_server_messages_button',
    'pref_show_friends_button',
    'pref_show_book_discover_tab',
    'pref_book_folders_as_series',
    'pref_show_media_details_on_library_page',
    'pref_library_card_titles',
    'pref_use_detailed_sub_headings',
    'pref_hide_backdrops_in_libraries',
    'pref_show_clock',
    'pref_use_24_hour_clock',
    'pref_date_format',
    'pref_clock_behavior',
    'pref_prefer_system_ime_keyboard',
    'pref_keyboard_style',
    'pref_audio_language',
    'pref_fallback_audio_language',
    'pref_prefer_default_audio_track',
    'pref_prefer_audio_description',
    'pref_subtitle_language',
    'pref_secondary_subtitle_language',
    'pref_fallback_subtitle_language',
    'pref_subtitle_mode',
    'subtitles_background_color',
    'subtitles_text_weight',
    'subtitles_text_color',
    'subtitles_text_stroke_color',
    'subtitles_text_size',
    'subtitles_offset_position',
    'subtitles_stroke_width',
    'subtitles_shadow',
    'subtitles_shadow_intensity',
    'subtitles_shadow_offset',
    'subtitles_shadow_blur',
    'subtitles_font',
    'secondary_subtitle_size_adjustment',
    'secondary_subtitle_offset_adjustment',
    'secondary_subtitle_text_color',
    'subtitles_default_to_none',
    'subtitles_hdr_separate',
    'subtitles_hdr_background_color',
    'subtitles_hdr_text_weight',
    'subtitles_hdr_text_color',
    'subtitles_hdr_text_stroke_color',
    'subtitles_hdr_text_size',
    'subtitles_hdr_offset_position',
    'subtitles_use_embedded_styles',
    'subtitles_use_embedded_font_sizes',
    'prefer_sdh_subtitles',
    'prefer_text_subtitles',
    'prefer_external_subtitles',
    'pref_rewind_subtitles',
    'pref_quick_subtitle_toggle',
    'pref_quick_subtitle_toggle_toast',
    'app_theme_id',
    'pref_custom_theme_id',
    'pref_glass_quality',
    'pref_oled_mode',
    'pref_kids_mode',
    'pref_kids_mode_show_ids',
    'pref_kids_mode_movie_ids',
    'pref_kids_mode_game_ids',
    'pref_kids_mode_grown_ups',
    // The other half of parental controls, kept beside Kids Mode because the
    // two get set together and have the same reason to be scoped.
    'blocked_ratings',
    'blocked_series_ids',
    'pref_navbar_position',
    'pref_bottom_navbar_style',
    'pref_top_navbar_style',
    'pref_sidebar_style',
    'pref_bottom_navbar_tabs',
    'focus_color',
    'pref_watched_indicator_behavior',
    'pref_show_poster_labels',
    'pref_card_focus_expansion',
    'pref_home_rows_style',
    'pref_home_rows',
    'pref_modern_home_rows_padding',
    'pref_classic_home_rows_padding',
    'pref_modern_cards_my_media',
    'poster_size',
    'pref_display_favorites_rows',
    'pref_display_collections_rows',
    'pref_display_genres_rows',
    'pref_favorites_row_sort_by',
    'pref_favorites_row_sort_order',
    'pref_collections_row_show_episodes',
    'pref_collections_row_sort_by',
    'pref_collections_row_sort_order',
    'pref_genres_row_sort_by',
    'pref_genres_row_sort_order',
    'pref_genres_row_item_filter',
    'pref_show_shuffle_button',
    'pref_show_genres_button',
    'pref_show_favorites_button',
    'pref_show_live_tv_button',
    'pref_show_syncplay_button',
    'pref_show_downloads_button',
    'pref_show_libraries_in_toolbar',
    'pref_show_libraries_individually',
    'pref_navbar_always_expanded',
    'pref_shuffle_content_type',
    'pref_merge_continue_watching_next_up',
    'pref_next_up_max_days',
    'enable_multi_server_libraries',
    'merge_libraries_by_type',
    'pref_merge_recent_rows_by_type',
    'pref_hide_watched_in_recent_rows',
    'seasonal_surprise',
    'seasonal_density',
    'seasonal_follower',
    'seasonal_row_enabled',
    'seasonal_row_country',
    'seasonal_row_hidden_holidays',
    'seasonal_row_all_year',
    'mediaBarEnabled',
    'mediaBarMode',
    'mediaBarContentType',
    'mediaBarSourceType',
    'mediaBarItemCount',
    'mediaBarSortOrder',
    'mediaBarNewReleaseBanner',
    'mediaBarNewReleaseDays',
    'mediaBarNewReleaseKinds',
    'mediaBarNewMovieDays',
    'mediaBarNewMovieDetail',
    'mediaBarFollowedFirst',
    'mediaBarOverlayOpacity',
    'mediaBarOverlayColor',
    'navbarOpacity',
    'navbarColor',
    'mediaBarAutoAdvance',
    'mediaBarIntervalMs',
    'mediaBarRowPeek',
    'mediaBarTrailerPreview',
    'mediaBarTrailerAudio',
    'trailerVolume',
    'mediaBarTrailerCaptions',
    'episodePreviewEnabled',
    'mediaPreviewMode',
    'previewAudioEnabled',
    'previewVolume',
    'mediaBarLibraryIds',
    'mediaBarCollectionIds',
    'mediaBarExcludedGenres',
    'mediaBarExternalLists',
    'themeMusicEnabled',
    'themeMusicVolume',
    'themeMusicOnHomeRows',
    'themeMusicLoop',
    'homeRowsUniversalOverride',
    'homeRowsUniversalImageType',
    'pref_enable_series_thumbnails',
    'pref_media_type_badge_behavior',
    'pref_show_home_backdrop',
    'pref_home_backdrop_style',
    'pref_show_details_backdrop',
    'pref_details_backdrop_size',
    'pref_details_backdrop_shuffle',
    'pref_details_backdrop_interval_ms',
    'detailsBackgroundBlurAmount',
    'browsingBackgroundBlurAmount',
    'enableAdditionalRatings',
    'mdblistApiKey',
    'showRatingLabels',
    'showRatingBadges',
    'enableEpisodeRatings',
    'pref_personal_rating_style',
    'pref_personal_rating_intervals',
    'tmdbApiKey',
    'seerrShowMissingCollectionItems',
    'enabledRatings',
    'homeRowsEnableAdditionalRatings',
    'homeRowsEnabledRatings',
    'homeRowsEnableEpisodeRatings',
    'homeRowsShowRatingLabels',
    'homeRowsShowRatingBadges',
    'mediaBarEnableAdditionalRatings',
    'mediaBarEnabledRatings',
    'mediaBarShowRatingLabels',
    'mediaBarShowRatingBadges',
    'home_sections_config',
    'pref_audio_display_latest',
    'pref_audio_display_last_played',
    'pref_audio_display_favorites',
    'pref_audio_display_playlists',
    'pref_audio_display_album_artists',
    'pref_audio_display_artists',
    'pref_audio_display_albums',
    'pref_audio_sort_option',
    'pref_person_page_sort_option',
    'pref_person_page_group_items',
    'tmdb_popular_movies_enabled',
    'tmdb_top_rated_movies_enabled',
    'tmdb_now_playing_movies_enabled',
    'tmdb_upcoming_movies_enabled',
    'tmdb_popular_tv_enabled',
    'tmdb_top_rated_tv_enabled',
    'tmdb_airing_today_tv_enabled',
    'tmdb_on_the_air_tv_enabled',
    'tmdb_trending_movie_daily_enabled',
    'tmdb_trending_movie_weekly_enabled',
    'tmdb_trending_tv_daily_enabled',
    'tmdb_trending_tv_weekly_enabled',
    'tmdb_trending_all_weekly_enabled',
    'mdblistWatchingNowEnabled',
    'enable_radarr_calendar',
    'enable_sonarr_calendar',
    'radarr_calendar_show_cinema',
    'radarr_calendar_show_digital',
    'radarr_calendar_show_physical',
    'radarr_calendar_show_date',
    'sonarr_calendar_show_date',
    'sonarr_calendar_show_episode_info',
    'radarr_calendar_hide_downloaded',
    'sonarr_calendar_hide_downloaded',
    'last_radarr_calendar_fetch_time',
    'last_sonarr_calendar_fetch_time',
    'merge_radarr_sonarr_calendars',
    'pref_show_calendar_button',
    'pref_calendar_style',
    'pref_calendar_week_start',
    'pref_calendar_scope',
    'pref_calendar_show_episodes',
    'pref_calendar_show_movies',
    'pref_calendar_libraries',
    'pref_calendar_unmonitored',
    'pref_calendar_specials',
    'pref_calendar_badges',
    'pref_calendar_color_by',
    'pref_calendar_image_type',
    'pref_calendar_spoiler_safe',
    'pref_calendar_select_action',
    'pref_calendar_request_button',
    'pref_calendar_reminders',
    'pref_calendar_row_see_all',
    'pref_show_next_air_date',
    'recently_released_series_type',
    'loading_animation_image',
    'loading_animation_size',
    'loading_animation_position',
    'loading_animation_speed',
    'show_loading_animation_text',
    'pref_continue_watching_default_action',
  };

  bool _isScopedPreference<T>(Preference<T> pref) {
    return _scopedPreferenceKeys.contains(pref.key) ||
        pref.key.startsWith('homeRowImageType_');
  }

  Preference<T> getEffectivePreference<T>(Preference<T> pref) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        return scoped;
      }
    }
    return pref;
  }

  /// The active account's key for each setting. A row of cards reads settings
  /// hundreds of times while it builds, and putting the key together is most
  /// of what a read costs.
  final _scopedKeys = <String, String>{};
  String? _scopeSuffix;
  String _scopedServerId = '';
  String _scopedUserId = '';

  Preference<T>? _scopedPreference<T>(Preference<T> pref) {
    final serverId = _store.getString(_lastServerIdPreferenceKey) ?? '';
    final userId = _store.getString(_lastUserIdPreferenceKey) ?? '';
    if (serverId != _scopedServerId || userId != _scopedUserId) {
      _scopedServerId = serverId;
      _scopedUserId = userId;
      _scopeSuffix = _profileScopeSuffix(serverId, userId);
      _scopedKeys.clear();
    }
    final suffix = _scopeSuffix;
    if (suffix == null) return null;
    return pref.withKey(_scopedKeys[pref.key] ??= '${pref.key}_$suffix');
  }

  /// [get] for an account that may not be the last-used one, with the same
  /// fallback to the unscoped value.
  T getForAccount<T>(Preference<T> pref, String serverId, String userId) {
    final suffix = _profileScopeSuffix(serverId, userId);
    if (_isScopedPreference(pref) && suffix != null) {
      final scoped = pref.withKey('${pref.key}_$suffix');
      if (_store.containsKey(scoped.key)) return _store.get(scoped);
    }
    return _store.get(pref);
  }

  T get<T>(Preference<T> pref) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null &&
          pref.key == themeMediaBarLayout.key &&
          !_store.containsKey(scoped.key)) {
        // Launch only migrates the account active then. One that becomes
        // active later copies its own screens value the first time it's read.
        _migrateThemeMediaBarLayout();
      }
      if (scoped != null && _store.containsKey(scoped.key)) {
        return _store.get(scoped);
      }
      return _store.get(pref);
    }

    return _store.get(pref);
  }

  Future<void> set<T>(Preference<T> pref, T value) async {
    // Restoring a theme's layout writes homeRows back whole.
    if (pref.key == homeRows.key) {
      final rows = HomeRowsSettings.decode(value as String);
      if (rows != null) {
        await setHomeRows(rows);
        return;
      }
    }
    // Themes, the setup wizard and older code still write the old single
    // style and switch. They change All rows.
    // setHomeRows writes the style back, worked out to the same value.
    if (pref.key == homeRowsStyle.key) {
      await setHomeRows(
        homeRowsSettings.withLegacyStyle(
          value as HomeRowsStyle,
          overlay: get(homeRowInfoOverlay),
        ),
      );
      return;
    } else if (pref.key == homeRowInfoOverlay.key &&
        homeRowsSettings.allType == HomeRowKind.classic) {
      await setHomeRows(homeRowsSettings.withAll(details: value as bool));
    }

    if (pref.key == subtitleMode.key) {
      final prevMode = get(subtitleMode);
      final newMode = value as SubtitleMode;
      if (newMode == SubtitleMode.none) {
        await set(defaultSubtitleLanguage, '');
      } else if (prevMode == SubtitleMode.none &&
          !containsPreference(defaultSubtitleLanguage, scopedOnly: true)) {
        final sysLang = ui.PlatformDispatcher.instance.locale.languageCode;
        final iso3 = toIso3Language(normalizeLanguage(sysLang));
        await set(defaultSubtitleLanguage, iso3);
      }
    }

    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        await _store.set(scoped, value);
      } else {
        await _store.set(pref, value);
      }
      notifyListeners();
      return;
    }

    await _store.set(pref, value);
    notifyListeners();
  }

  /// [set] without telling the listeners, for a value only one screen reads.
  /// Telling them reloads the libraries and looks for settings to sync.
  Future<void> setQuietly<T>(Preference<T> pref, T value) =>
      _store.set(getEffectivePreference(pref), value);

  /// set pref if it doesn't exist, scoped to the active profile
  void _setIfMissing<T>(Preference<T> pref, T value) {
    final scoped = _scopedPreference(pref);
    if (scoped != null && !_store.containsKey(scoped.key)) {
      _store.set(scoped, value);
    }
  }

  /// Clears any stored value for [pref] so subsequent reads fall back to the
  /// default / capability-derived value. Used to return a tri-state passthrough
  /// toggle to its "Auto (follow detection)" state.
  Future<void> removePreference<T>(Preference<T> pref) async {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped != null) {
        await _store.delete(scoped);
      }
    }
    await _store.delete(pref);
    notifyListeners();
  }

  String? _homeRowsCacheRaw;
  HomeRowsSettings? _homeRowsCache;

  /// How every Home row looks for the active account. An account that hasn't
  /// been moved over yet reads its old settings.
  HomeRowsSettings get homeRowsSettings {
    final raw = get(homeRows);
    if (raw.isNotEmpty) {
      if (raw != _homeRowsCacheRaw) {
        _homeRowsCacheRaw = raw;
        _homeRowsCache = HomeRowsSettings.decode(raw);
      }
      final cached = _homeRowsCache;
      if (cached != null) return cached;
    }
    return HomeRowsSettings.fromLegacy(legacyHomeRowValues());
  }

  /// The old Home settings as the active account has them now.
  LegacyHomeRows legacyHomeRowValues() =>
      _legacyHomeRowValues(_activeProfileScopeSuffix());

  /// Stores [settings] and the old settings worked out from them, which
  /// older apps and other clients still read.
  Future<void> setHomeRows(HomeRowsSettings settings) async {
    await _store.set(getEffectivePreference(homeRows), settings.encode());
    await _writeLegacyHomeRows(settings);
    notifyListeners();
  }

  /// The old Home settings as [settings] would have set them. Written straight
  /// to the store, so the hooks in [set] don't turn them back into a change.
  Future<void> _writeLegacyHomeRows(HomeRowsSettings settings) async {
    await _store.set(
      getEffectivePreference(homeRowsStyle),
      settings.legacyStyle,
    );
    // Only Classic showed the overlay, so the switch keeps its value for
    // when an older app goes back to Classic.
    if (settings.allType == HomeRowKind.classic) {
      await _store.set(
        getEffectivePreference(homeRowInfoOverlay),
        settings.allDetails,
      );
    }
    await _store.set(
      getEffectivePreference(modernCardsOnMyMediaRow),
      settings.legacyModernCardsOnMyMedia,
    );
    final allImageType = settings.allImageType;
    if (allImageType != null && get(homeRowsUniversalOverride)) {
      // Older apps put the universal type on every row, so a row with a type
      // of its own turns it off and they read each row's own key instead.
      final oneType = settings.rows.values.every(
        (row) => row.imageType == null || row.imageType == allImageType,
      );
      await _store.set(
        oneType
            ? getEffectivePreference(homeRowsUniversalImageType)
            : getEffectivePreference(homeRowsUniversalOverride),
        oneType ? allImageType : false,
      );
    }
    for (final section in HomeSectionType.values) {
      if (section == HomeSectionType.none) continue;
      final row = HomeSectionConfig(type: section);
      if (allImageType == null && settings.entryFor(row).imageType == null) {
        // No saved type is how older apps knew a row kept its default. A
        // bare key from before accounts had their own would show through, so
        // that account saves the default instead.
        final bare = homeRowImageType(section);
        final saved = getEffectivePreference(bare);
        if (saved.key != bare.key && _store.containsKey(bare.key)) {
          await _store.set(saved, settings.imageTypeFor(row));
        } else if (_store.containsKey(saved.key)) {
          await _store.delete(saved);
        }
        continue;
      }
      await _store.set(
        getEffectivePreference(homeRowImageType(section)),
        settings.imageTypeFor(row),
      );
    }
  }

  // Home rows used to share one style, switch and image type per row. Each
  // stored account gets them turned into homeRows once, from what it saved,
  // so updating changes nobody's Home.
  void _migrateHomeRows() {
    final scope = _activeProfileScopeSuffix();
    if (scope != null) unawaited(_migrateHomeRowsFor(scope));
  }

  /// Moves every account in [scopes] (server id and user id, joined by an
  /// underscore) over to homeRows. Accounts that have it already are left
  /// alone.
  Future<void> migrateHomeRows(Iterable<String> scopes) async {
    for (final scope in scopes) {
      await _migrateHomeRowsFor(scope);
    }
  }

  Future<void> _migrateHomeRowsFor(String scope) async {
    final scoped = homeRows.withKey('${homeRows.key}_$scope');
    if (_store.containsKey(scoped.key)) return;
    await _store.set(
      scoped,
      HomeRowsSettings.fromLegacy(_legacyHomeRowValues(scope)).encode(),
    );
  }

  LegacyHomeRows _legacyHomeRowValues(String? scope) {
    T read<T>(Preference<T> pref) {
      if (scope != null) {
        final scoped = pref.withKey('${pref.key}_$scope');
        if (_store.containsKey(scoped.key)) return _store.get(scoped);
      }
      return _store.get(pref);
    }

    bool saved<T>(Preference<T> pref) =>
        (scope != null && _store.containsKey('${pref.key}_$scope')) ||
        _store.containsKey(pref.key);

    return (
      style: read(homeRowsStyle),
      overlay: read(homeRowInfoOverlay),
      modernCardsOnMyMedia: read(modernCardsOnMyMediaRow),
      universalImageType: read(homeRowsUniversalOverride)
          ? read(homeRowsUniversalImageType)
          : null,
      rowImageTypes: {
        for (final section in HomeSectionType.values)
          if (section != HomeSectionType.none &&
              saved(homeRowImageType(section)))
            section: read(homeRowImageType(section)),
      },
    );
  }

  Future<void> flushPendingWrites() => _store.flushPendingWrites();

  static const String _gameGridCellAspectPrefix = 'game_grid_cell_aspect:';

  /// Last retro grid cell shape for a `libraryId/systemId` scope.
  double? gameGridCellAspect(String scope) =>
      _store.getDouble('$_gameGridCellAspectPrefix$scope');

  Future<void> setGameGridCellAspect(String scope, double aspectRatio) =>
      _store.setDouble('$_gameGridCellAspectPrefix$scope', aspectRatio);

  static const String _touchPadTypePrefix = 'touch_pad_type:';

  /// The on-screen pad's libretro controller type for a core, null for the
  /// core's default pad. Per device, like the pad itself.
  int? touchPadControllerType(String coreId) =>
      _store.getInt('$_touchPadTypePrefix$coreId');

  Future<void> setTouchPadControllerType(String coreId, int deviceType) =>
      _store.setInt('$_touchPadTypePrefix$coreId', deviceType);

  bool containsPreferenceKey(String key) => _store.containsKey(key);

  bool containsPreference<T>(Preference<T> pref, {bool scopedOnly = false}) {
    if (_isScopedPreference(pref)) {
      final scoped = _scopedPreference(pref);
      if (scoped == null) {
        return !scopedOnly && _store.containsKey(pref.key);
      }
      final hasScoped = _store.containsKey(scoped.key);
      if (scopedOnly) {
        return hasScoped;
      }
      return hasScoped || _store.containsKey(pref.key);
    }
    if (scopedOnly) return false;

    return _store.containsKey(pref.key);
  }

  bool get canFetchEpisodeRatings => canFetchEpisodeRatingsFor(detailsRatings);

  bool canFetchEpisodeRatingsFor(RatingSettings settings) {
    final episodes = settings.episodeRatings;
    return episodes != null &&
        get(settings.additionalRatings) &&
        get(episodes) &&
        get(settings.sources).split(',').map((s) => s.trim()).contains('tmdb');
  }

  /// What this device can afford, taking the user's choice over the probe.
  DevicePerformanceTier resolveDevicePerformanceTier() =>
      resolveDevicePerformanceTierFor(
        get(performanceMode),
        PlatformDetection.deviceMemory,
      );

  /// Whether a media bar trailer may play here. A device on the reduced tier
  /// keeps the still image, because the decoder is what takes it down.
  bool resolveMediaBarTrailerPreview() => inlinePreviewAllowed(
    userEnabled: get(mediaBarTrailerPreview),
    tier: resolveDevicePerformanceTier(),
  );

  AudioFallbackCodec resolveAudioFallbackCodec() => get(audioFallbackCodec);

  Set<String> resolveTranscodeAudioCodecs() =>
      get(transcodeAudioCodecs)
          .split(',')
          .map((codec) => codec.trim())
          .where((codec) => codec.isNotEmpty)
          .toSet();

  int resolveMaxAudioChannels() => get(maxAudioChannels);

  Duration resolveControlsHideDelay() =>
      Duration(milliseconds: get(controlsHideDelay));

  PosterSize resolveLibraryPosterSize() {
    if (containsPreference(libraryPosterSize, scopedOnly: true)) {
      return get(libraryPosterSize);
    }
    return get(posterSize).upToExtraLarge;
  }

  /// Favorites, All Genres and Seerr browse keep their own size, following
  /// the library size until one is picked on that screen.
  PosterSize resolveScreenPosterSize(EnumPreference<PosterSize> preference) {
    if (containsPreference(preference, scopedOnly: true)) {
      return get(preference);
    }
    return resolveLibraryPosterSize();
  }

  PosterSize resolvePlaylistPosterSize() {
    if (containsPreference(playlistPosterSize, scopedOnly: true)) {
      return get(playlistPosterSize);
    }
    return get(posterSize).upToExtraLarge;
  }

  /// The hardware audio capabilities last detected by the platform probe, or an
  /// optimistic (decode-everything / passthrough-nothing) profile when none has
  /// been detected. Mirrors how the playback backends build their profile.
  AudioCapabilityProfile get detectedAudioCapabilities =>
      PlatformDetection.hasAudioCapabilities
      ? AudioCapabilityProfile.fromMap(
          PlatformDetection.audioCapabilitiesSnapshot,
        )
      : const AudioCapabilityProfile.optimistic();

  /// The live passthrough output: the preference when the engine is Media3
  /// on Android TV, otherwise [AudioPassthroughOutput.platform]. The single
  /// choke point that keeps every other engine and platform untouched.
  AudioPassthroughOutput get media3PassthroughOutput =>
      get(playbackEnginePreference) == PlaybackEnginePreference.media3 &&
          PlatformDetection.isAndroid &&
          PlatformDetection.isTV
      ? get(audioPassthroughOutput)
      : AudioPassthroughOutput.platform;

  /// Whether the IEC app packer carries every eligible codec.
  bool get media3IecPackerSelected =>
      media3PassthroughOutput == AudioPassthroughOutput.iecPacker;

  /// Whether the Prismatic Engine plays on Android. There it hands a receiver
  /// AC-3, E-AC-3 and DTS as they are or wrapped as IEC 61937, whichever the
  /// device takes, and the HD formats wrapped only.
  bool get prismaticOnAndroid =>
      get(playbackEnginePreference) == PlaybackEnginePreference.prismatic &&
      PlatformDetection.isAndroid;

  // Mode-aware passthrough resolution. Disabled bitstreams nothing, auto
  // follows the detected hardware capability, and manual follows the stored
  // toggles. Callers may pass a profile they already built, and when omitted
  // the live detected profile is used. Under the IEC packer the capability
  // predicate is the codec's IEC carrier eligibility instead of the raw
  // passthrough encoding, so auto mode and the advertised server profile
  // follow what the IEC path can actually carry. [appPacked] overrides that
  // per codec, for the TrueHD-only packer.
  bool _resolvePassthrough(
    Preference<bool> pref,
    bool Function(AudioCapabilityProfile) capabilityOf,
    bool Function(AudioCapabilityProfile) iecCapabilityOf,
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode, {
    bool? appPacked,
    bool wrappedOnly = false,
  }) {
    final AudioPassthroughMode effective =
        PlatformDetection.systemDecidesPassthrough
        ? AudioPassthroughMode.auto
        : mode ?? get(audioPassthroughMode);
    switch (effective) {
      case AudioPassthroughMode.disabled:
        return false;
      case AudioPassthroughMode.auto:
        final capabilities = profile ?? detectedAudioCapabilities;
        if (prismaticOnAndroid) {
          // Some boxes leave the HD formats off their list even for a
          // receiver that takes them, so DTS vouches for those too.
          final listed =
              capabilityOf(capabilities) ||
              (wrappedOnly && capabilities.canPassthroughDts);
          if (listed && !wrappedOnly) return true;
          // A box can open a wrapped track whatever is plugged in, and a TV
          // that can't decode it stays silent. So wrapping only counts for a
          // listed format, or on a box that lists none.
          return iecCapabilityOf(capabilities) &&
              (listed || !capabilities.hasCompressedPassthroughRoute);
        }
        return (appPacked ?? media3IecPackerSelected)
            ? iecCapabilityOf(capabilities)
            : capabilityOf(capabilities);
      case AudioPassthroughMode.manual:
        return get(pref);
    }
  }

  bool resolveAc3PassthroughEnabled([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) =>
      _resolvePassthrough(
        ac3PassthroughEnabled,
        (p) => p.canPassthroughAc3,
        (p) => p.canIecAc3,
        profile,
        mode,
      );

  bool resolveEac3PassthroughEnabled([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) =>
      _resolvePassthrough(
        eac3PassthroughEnabled,
        (p) => p.canPassthroughEac3,
        (p) => p.canIecEac3,
        profile,
        mode,
      );

  bool resolveDtsCorePassthroughEnabled([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) =>
      _resolvePassthrough(
        dtsCorePassthroughEnabled,
        (p) => p.canPassthroughDts,
        (p) => p.canIecDts,
        profile,
        mode,
      );

  /// DTS-HD rides on a DTS core stream, so bitstreaming it also requires the
  /// core toggle in manual mode (and core capability in auto).
  bool resolveDtsHdPassthroughEnabled([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) =>
      resolveDtsCorePassthroughEnabled(profile, mode) &&
      _resolvePassthrough(
        dtsHdPassthroughEnabled,
        (p) => p.canPassthroughDtsHd,
        (p) => p.canIecDtsHd,
        profile,
        mode,
        wrappedOnly: true,
      );

  bool resolveTrueHdPassthroughEnabled([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) =>
      _resolvePassthrough(
        trueHdPassthroughEnabled,
        (p) => p.canPassthroughTrueHd,
        (p) => p.canIecTrueHd,
        profile,
        mode,
        appPacked: media3PassthroughOutput != AudioPassthroughOutput.platform,
        wrappedOnly: true,
      );

  /// The effective passthrough codec set for the current mode, in wire form
  /// for the native player and the mpv spdif synthesis.
  Set<PassthroughCodec> resolvedPassthroughCodecs([
    AudioCapabilityProfile? profile,
    AudioPassthroughMode? mode,
  ]) {
    // Resolved once so the five resolvers below don't each rebuild it.
    final capabilities = profile ?? detectedAudioCapabilities;
    return <PassthroughCodec>{
      if (resolveAc3PassthroughEnabled(capabilities, mode))
        PassthroughCodec.ac3,
      if (resolveEac3PassthroughEnabled(capabilities, mode))
        PassthroughCodec.eac3,
      if (resolveDtsCorePassthroughEnabled(capabilities, mode))
        PassthroughCodec.dtsCore,
      if (resolveDtsHdPassthroughEnabled(capabilities, mode))
        PassthroughCodec.dtsHd,
      if (resolveTrueHdPassthroughEnabled(capabilities, mode))
        PassthroughCodec.trueHd,
    };
  }

  /// What auto mode would hand this device, whichever mode is set.
  Set<PassthroughCodec> get supportedPassthroughCodecs =>
      resolvedPassthroughCodecs(null, AudioPassthroughMode.auto);

  /// The five per-codec passthrough toggle preferences.
  static List<Preference<bool>> get passthroughTogglePreferences =>
      <Preference<bool>>[
        ac3PassthroughEnabled,
        eac3PassthroughEnabled,
        dtsCorePassthroughEnabled,
        dtsHdPassthroughEnabled,
        trueHdPassthroughEnabled,
      ];

  /// Switches the passthrough mode. Entering manual seeds any toggle that was
  /// never written from the detected capability, so the switches start out
  /// showing what the hardware can actually do instead of a wall of "off".
  Future<void> setAudioPassthroughMode(AudioPassthroughMode mode) async {
    await set(audioPassthroughMode, mode);
    if (mode == AudioPassthroughMode.manual) {
      await seedAbsentPassthroughToggles();
    }
  }

  /// Writes the detected capability into each toggle that has no stored value.
  /// Idempotent: existing values are never touched, so it is safe to run again
  /// after a late hardware probe.
  Future<void> seedAbsentPassthroughToggles() async {
    final supported = supportedPassthroughCodecs;
    Future<void> seed(Preference<bool> pref, PassthroughCodec codec) async {
      if (!containsPreference(pref)) await set(pref, supported.contains(codec));
    }

    await seed(ac3PassthroughEnabled, PassthroughCodec.ac3);
    await seed(eac3PassthroughEnabled, PassthroughCodec.eac3);
    await seed(dtsCorePassthroughEnabled, PassthroughCodec.dtsCore);
    await seed(dtsHdPassthroughEnabled, PassthroughCodec.dtsHd);
    await seed(trueHdPassthroughEnabled, PassthroughCodec.trueHd);
  }

  /// Clears every per-codec passthrough toggle back to unwritten, so the next
  /// entry into manual mode reseeds them from detection.
  Future<void> clearPassthroughOverrides() async {
    for (final pref in passthroughTogglePreferences) {
      await removePreference(pref);
    }
  }

  void notifyPreferenceChanged() {
    notifyListeners();
  }

  bool _notificationsSuppressed = false;
  bool _notificationPending = false;

  @override
  void notifyListeners() {
    if (_notificationsSuppressed) {
      _notificationPending = true;
      return;
    }
    super.notifyListeners();
  }

  /// Runs [action] with listener notifications held back, then emits a single
  /// notification if any write fired during it. Lets the settings sync apply
  /// a whole profile without notifying every listener once per key.
  Future<T> batchNotifications<T>(Future<T> Function() action) async {
    if (_notificationsSuppressed) return action();
    _notificationsSuppressed = true;
    try {
      return await action();
    } finally {
      _notificationsSuppressed = false;
      if (_notificationPending) {
        _notificationPending = false;
        super.notifyListeners();
      }
    }
  }

  static String normalizeMediaBarMode(String? mode) {
    final normalized = (mode ?? '').trim().toLowerCase();
    if (mediaBarModeValues.contains(normalized)) {
      return normalized;
    }
    return mediaBarModeMoonfin;
  }

  /// The effect a synced or stored value stands for, or null when this client doesn't know
  /// the value, so a sync can leave the local choice alone.
  static String? parseSeasonalSurprise(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    if (seasonalSurpriseValues.contains(normalized)) return normalized;
    return _legacySeasonalSurprise[normalized];
  }

  static String normalizeSeasonalSurprise(String? value) =>
      parseSeasonalSurprise(value) ?? seasonalNone;

  static String? parseSeasonalDensity(String? value) {
    final normalized = (value ?? '').trim().toLowerCase();
    return seasonalDensityValues.contains(normalized) ? normalized : null;
  }

  static String normalizeSeasonalDensity(String? value) =>
      parseSeasonalDensity(value) ?? seasonalDensityNormal;

  /// Automatic, Other, or an ISO alpha-2 code upper-cased. Anything else is unknown.
  static String? parseSeasonalRowCountry(String? value) {
    final lower = (value ?? '').trim().toLowerCase();
    if (lower == seasonalRowCountryAuto || lower == seasonalRowCountryOther) {
      return lower;
    }
    return parseCountryCode(value);
  }

  /// [value] upper-cased when it is a two letter country code, else null.
  static String? parseCountryCode(String? value) {
    final trimmed = (value ?? '').trim();
    final isCode = trimmed.length == 2 &&
        trimmed.codeUnits.every((c) => (c >= 65 && c <= 90) || (c >= 97 && c <= 122));
    return isCode ? trimmed.toUpperCase() : null;
  }

  static Set<String> parseSeasonalRowHiddenHolidays(String value) =>
      value.split(',').map((h) => h.trim()).where((h) => h.isNotEmpty).toSet();

  static bool isMediaBarModeEnabled(String? mode) {
    return normalizeMediaBarMode(mode) != mediaBarModeOff;
  }

  static bool mediaBarModeAllowsRowPeek(String? mode) =>
      MediaBarStyle.of(mode).allowsRowPeek;

  /// Item types the media bar can show.
  ///
  /// Separate from where it draws items, which other clients call the source type. The two
  /// once shared a key, so a source of "library" could arrive here and sit in the picker as
  /// a value it never offered.
  static const mediaBarContentTypeBoth = 'both';
  static const mediaBarContentTypeMovies = 'movies';
  static const mediaBarContentTypeTvShows = 'tvshows';
  static const mediaBarContentTypeValues = <String>{
    mediaBarContentTypeBoth,
    mediaBarContentTypeMovies,
    mediaBarContentTypeTvShows,
  };

  static String normalizeMediaBarContentType(String? contentType) {
    final normalized = (contentType ?? '').trim().toLowerCase();
    if (mediaBarContentTypeValues.contains(normalized)) {
      return normalized;
    }
    return mediaBarContentTypeBoth;
  }

  static String normalizeMediaBarSourceType(String? sourceType) {
    final normalized = (sourceType ?? '').trim().toLowerCase();
    return mediaBarSourceTypeValues.firstWhere(
      (value) => value.toLowerCase() == normalized,
      orElse: () => mediaBarSourceRandom,
    );
  }

  static String normalizeMediaBarSortOrder(String? sortOrder) {
    final normalized = (sortOrder ?? '').trim().toLowerCase();
    return mediaBarSortOrderValues.firstWhere(
      (value) => value.toLowerCase() == normalized,
      orElse: () => mediaBarSortDefault,
    );
  }

  static final posterSize = EnumPreference(
    key: 'poster_size',
    defaultValue: PosterSize.medium,
    values: PosterSize.values,
  );

  static final libraryPosterSize = EnumPreference(
    key: 'poster_size_library',
    defaultValue: PosterSize.medium,
    values: PosterSize.gridValues,
  );

  static final playlistPosterSize = EnumPreference(
    key: 'poster_size_playlist',
    defaultValue: PosterSize.medium,
    values: PosterSize.gridValues,
  );

  static final favoritesPosterSize = EnumPreference(
    key: 'poster_size_favorites',
    defaultValue: PosterSize.medium,
    values: PosterSize.gridValues,
  );

  static final allGenresPosterSize = EnumPreference(
    key: 'poster_size_all_genres',
    defaultValue: PosterSize.medium,
    values: PosterSize.gridValues,
  );

  static final seerrPosterSize = EnumPreference(
    key: 'poster_size_seerr',
    defaultValue: PosterSize.medium,
    values: PosterSize.gridValues,
  );

  static final homeRowsStyle = EnumPreference(
    key: 'pref_home_rows_style',
    defaultValue: PlatformDetection.useMobileUi
        ? HomeRowsStyle.v1
        : (PlatformDetection.isTV ? HomeRowsStyle.carousel : HomeRowsStyle.v2),
    values: HomeRowsStyle.values,
  );

  /// Each Home row's type, details and image type, as [HomeRowsSettings]
  /// JSON. Read it through [homeRowsSettings]. [homeRowsStyle],
  /// [homeRowInfoOverlay], [modernCardsOnMyMediaRow] and the per-row image
  /// types are worked out from it for older apps, see [setHomeRows].
  static final homeRows = Preference<String>(
    key: 'pref_home_rows',
    defaultValue: '',
  );

  static final fullScreenRows = Preference(
    key: 'pref_home_rows_fullscreen',
    defaultValue: false,
  );

  static final modernHomeRowsPadding = Preference<int>(
    key: 'pref_modern_home_rows_padding',
    defaultValue: 360,
  );

  static final classicHomeRowsPadding = Preference<int>(
    key: 'pref_classic_home_rows_padding',
    defaultValue: 30,
  );

  static final modernCardsOnMyMediaRow = Preference<bool>(
    key: 'pref_modern_cards_my_media',
    defaultValue: false,
  );

  /// How far a mouse wheel notch scrolls, as a percentage of what the platform
  /// reports.
  static final desktopScrollSensitivity = Preference(
    key: 'pref_desktop_scroll_sensitivity',
    defaultValue: 100,
  );

  static final desktopUiScale = EnumPreference(
    key: 'pref_desktop_ui_scale',
    defaultValue: DesktopUiScale.medium,
    values: DesktopUiScale.values,
  );

  static final cardFocusExpansion = Preference(
    key: 'pref_card_focus_expansion',
    defaultValue: true,
  );

  static final homeBackdropEnabled = Preference(
    key: 'pref_show_home_backdrop',
    defaultValue: true,
  );

  static final homeBackdropStyle = Preference(
    key: 'pref_home_backdrop_style',
    defaultValue: homeBackdropFullScreen,
  );

  /// How the home screen draws the backdrop, off when the switch is off.
  String resolveHomeBackdropStyle() {
    if (!get(homeBackdropEnabled)) return homeBackdropOff;
    return switch (get(homeBackdropStyle)) {
      homeBackdropCorner => homeBackdropCorner,
      homeBackdropTop => homeBackdropTop,
      _ => homeBackdropFullScreen,
    };
  }

  /// Brings the stored style in line with the switch, so the picker shows what
  /// the home screen draws. A sync can flip the switch on its own.
  Future<void> reconcileHomeBackdropStyle() async {
    final resolved = resolveHomeBackdropStyle();
    if (get(homeBackdropStyle) != resolved) {
      await set(homeBackdropStyle, resolved);
    }
  }

  static final detailsBackdropEnabled = Preference(
    key: 'pref_show_details_backdrop',
    defaultValue: true,
  );

  static final detailsBackdropSize = Preference(
    key: 'pref_details_backdrop_size',
    defaultValue: detailsBackdropFullScreen,
  );

  static final detailsBackdropShuffle = Preference(
    key: 'pref_details_backdrop_shuffle',
    defaultValue: true,
  );

  static final detailsBackdropIntervalMs = Preference(
    key: 'pref_details_backdrop_interval_ms',
    defaultValue: 15000,
  );

  /// Plays retro games through the native libretro backend instead of the
  /// EmulatorJS WebView, on platforms that have both. Deliberately not synced:
  /// the right backend is a per-device choice.
  static final useNativeEmulator = Preference(
    key: 'pref_use_native_emulator',
    defaultValue: true,
  );

  /// How the device is held while a game plays, for both game backends.
  /// Deliberately not synced: it belongs to the device in hand.
  static final gamePlaybackOrientation = EnumPreference(
    key: 'pref_game_playback_orientation',
    defaultValue: GamePlaybackOrientation.landscape,
    values: GamePlaybackOrientation.values,
  );

  /// Enables Android's experimental libretro hardware-rendering path.
  static final useHardwareRendering = Preference(
    key: 'pref_use_hardware_rendering',
    defaultValue: true,
  );

  static final seriesThumbnailsEnabled = Preference(
    key: 'pref_enable_series_thumbnails',
    defaultValue: false,
  );

  static final mediaTypeBadgeBehavior = EnumPreference(
    key: 'pref_media_type_badge_behavior',
    defaultValue: MediaTypeBadgeBehavior.always,
    values: MediaTypeBadgeBehavior.values,
  );

  static final homeRowInfoOverlay = Preference(
    key: 'pref_home_row_info_overlay',
    defaultValue: PlatformDetection.isTV,
  );

  static final favoritesViewStyle = EnumPreference(
    key: 'pref_favorites_view_style',
    defaultValue: FavoritesViewStyle.home,
    values: FavoritesViewStyle.values,
  );

  static final displayFavoritesRows = Preference(
    key: 'pref_display_favorites_rows',
    defaultValue: false,
  );

  static final displayCollectionsRows = Preference(
    key: 'pref_display_collections_rows',
    defaultValue: false,
  );

  static final displayGenresRows = Preference(
    key: 'pref_display_genres_rows',
    defaultValue: false,
  );

  static final displayStudiosRows = Preference(
    key: 'pref_display_studios_rows',
    defaultValue: false,
  );

  static final displayPlaylistsRows = Preference(
    key: 'pref_display_playlists_rows',
    defaultValue: false,
  );

  static final displayAudioRows = Preference(
    key: 'pref_display_audio_rows',
    defaultValue: false,
  );

  static final displaySinceYouWatchedRows = Preference(
    key: 'pref_display_since_you_watched_rows',
    defaultValue: true,
  );

  static final sinceYouWatched1Enabled = Preference(
    key: 'since_you_watched_1_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched2Enabled = Preference(
    key: 'since_you_watched_2_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched3Enabled = Preference(
    key: 'since_you_watched_3_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched4Enabled = Preference(
    key: 'since_you_watched_4_enabled',
    defaultValue: false,
  );

  static final sinceYouWatched5Enabled = Preference(
    key: 'since_you_watched_5_enabled',
    defaultValue: false,
  );

  static final sinceYouWatchedSource = EnumPreference(
    key: 'pref_since_you_watched_source',
    defaultValue: SinceYouWatchedSource.local,
    values: SinceYouWatchedSource.values,
  );

  static final sinceYouWatchedSourceType = EnumPreference(
    key: 'pref_since_you_watched_source_type',
    defaultValue: SinceYouWatchedSourceType.movies,
    values: SinceYouWatchedSourceType.values,
  );

  static final sinceYouWatchedSourceItem = EnumPreference(
    key: 'pref_since_you_watched_source_item',
    defaultValue: SinceYouWatchedSourceItem.recentlyWatched,
    values: SinceYouWatchedSourceItem.values,
  );

  static final sinceYouWatchedNumRows = EnumPreference(
    key: 'pref_since_you_watched_num_rows',
    defaultValue: SinceYouWatchedNumRows.one,
    values: SinceYouWatchedNumRows.values,
  );

  static final sinceYouWatchedIncludeWatched = Preference(
    key: 'pref_since_you_watched_include_watched',
    defaultValue: false,
  );

  static final displayRewatchRow = Preference(
    key: 'pref_display_rewatch_row',
    defaultValue: true,
  );

  static final rewatchSortBy = EnumPreference(
    key: 'pref_rewatch_sort_by',
    defaultValue: RewatchSortBy.recentlyWatched,
    values: RewatchSortBy.values,
  );

  static final rewatchIncludeMovies = Preference(
    key: 'pref_rewatch_include_movies',
    defaultValue: true,
  );

  static final rewatchIncludeShows = Preference(
    key: 'pref_rewatch_include_shows',
    defaultValue: true,
  );

  static final rewatchIncludeCollections = Preference(
    key: 'pref_rewatch_include_collections',
    defaultValue: true,
  );
  static final favoritesRowSortBy = EnumPreference(
    key: 'pref_favorites_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final favoritesRowSortOrder = EnumPreference(
    key: 'pref_favorites_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final collectionsRowSortBy = EnumPreference(
    key: 'pref_collections_row_sort_by',
    defaultValue: LibrarySortBy.playlistOrder,
    values: LibrarySortBy.values,
  );

  static final collectionsRowSortOrder = EnumPreference(
    key: 'pref_collections_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final collectionsRowShowEpisodes = Preference(
    key: 'pref_collections_row_show_episodes',
    defaultValue: false,
  );

  static final genresRowSortBy = EnumPreference(
    key: 'pref_genres_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final genresRowSortOrder = EnumPreference(
    key: 'pref_genres_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final playlistsRowSortBy = EnumPreference(
    key: 'pref_playlists_row_sort_by',
    defaultValue: LibrarySortBy.playlistOrder,
    values: LibrarySortBy.values,
  );

  static final playlistsRowSortOrder = EnumPreference(
    key: 'pref_playlists_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final playlistsRowShowEpisodes = Preference(
    key: 'pref_playlists_row_show_episodes',
    defaultValue: false,
  );

  static final audioRowsSortBy = EnumPreference(
    key: 'pref_audio_rows_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final audioRowsSortOrder = EnumPreference(
    key: 'pref_audio_rows_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final studiosRowSortBy = EnumPreference(
    key: 'pref_studios_row_sort_by',
    defaultValue: LibrarySortBy.name,
    values: LibrarySortBy.values,
  );

  static final studiosRowSortOrder = EnumPreference(
    key: 'pref_studios_row_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final studiosRowSelectedIds = Preference<String>(
    key: 'pref_studios_row_selected_ids',
    defaultValue: '',
  );

  static final imdbRowsSortBy = EnumPreference(
    key: 'pref_imdb_rows_sort_by',
    defaultValue: ExternalRowSortBy.none,
    values: ExternalRowSortBy.values,
  );

  static final imdbRowsSortOrder = EnumPreference(
    key: 'pref_imdb_rows_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final tmdbRowsSortBy = EnumPreference(
    key: 'pref_tmdb_rows_sort_by',
    defaultValue: ExternalRowSortBy.none,
    values: ExternalRowSortBy.values,
  );

  static final tmdbRowsSortOrder = EnumPreference(
    key: 'pref_tmdb_rows_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final seerrRowsSortBy = EnumPreference(
    key: 'pref_seerr_rows_sort_by',
    defaultValue: ExternalRowSortBy.none,
    values: ExternalRowSortBy.values,
  );

  static final seerrRowsSortOrder = EnumPreference(
    key: 'pref_seerr_rows_sort_order',
    defaultValue: SortDirection.ascending,
    values: SortDirection.values,
  );

  static final genresRowItemFilter = EnumPreference(
    key: 'pref_genres_row_item_filter',
    defaultValue: GenresRowItemFilter.both,
    values: GenresRowItemFilter.values,
  );

  static final watchedIndicatorBehavior = EnumPreference(
    key: 'pref_watched_indicator_behavior',
    defaultValue: WatchedIndicatorBehavior.always,
    values: WatchedIndicatorBehavior.values,
  );

  /// The labels the server's admin puts on posters, such as 4K or VFQ. The admin
  /// picks who gets them, and this lets each person turn them off for themselves.
  static final showPosterLabels = Preference(
    key: 'pref_show_poster_labels',
    defaultValue: true,
  );

  static final mergeContinueWatchingNextUp = Preference(
    key: 'pref_merge_continue_watching_next_up',
    defaultValue: true,
  );

  static final continueWatchingDefaultAction = EnumPreference(
    key: 'pref_continue_watching_default_action',
    defaultValue: ContinueWatchingDefaultAction.details,
    values: ContinueWatchingDefaultAction.values,
  );

  // Zero means no limit. The 365 days match what the other Moonfin clients and
  // Jellyfin's own web client already default to.
  static final nextUpMaxDays = Preference(
    key: 'pref_next_up_max_days',
    defaultValue: 365,
  );

  static final focusColor = EnumPreference(
    key: 'focus_color',
    defaultValue: AppTheme.white,
    values: AppTheme.values,
  );

  /// Phones and desktops keep their own keyboard by default, every TV starts
  /// on Docked.
  static final keyboardStyle = EnumPreference(
    key: 'pref_keyboard_style',
    defaultValue: PlatformDetection.useMobileUi || PlatformDetection.isDesktop
        ? KeyboardStyle.native
        : KeyboardStyle.docked,
    values: KeyboardStyle.values,
  );

  static final _legacyPreferSystemIme = Preference(
    key: 'pref_prefer_system_ime_keyboard',
    defaultValue: false,
  );

  /// Whether a game controller drives the app UI. Games take the pad for
  /// themselves either way. Belongs to the device rather than the account,
  /// like [useExternalPlayer], so it's neither synced nor stored per server.
  ///
  /// On by default on Apple TV. Off there routes controller input to the
  /// GameController profiles instead of the responder chain, which takes the
  /// arrow presses third party remotes send along with it. Screens where Back
  /// leaves the app turn it back on so Menu reaches the Home screen.
  static final gamepadNavigationEnabled = Preference(
    key: 'pref_gamepad_navigation_enabled',
    defaultValue: PlatformDetection.isAppleTV,
  );

  /// How far a Siri Remote touchpad swipe moves focus on Apple TV. Belongs to
  /// the device, since it tunes a physical remote, so it isn't synced.
  static final siriRemoteSwipeSensitivity = EnumPreference(
    key: 'pref_siri_remote_swipe_sensitivity',
    defaultValue: SiriRemoteSwipeSensitivity.medium,
    values: SiriRemoteSwipeSensitivity.values,
  );

  /// What the Apple TV Top Shelf shows above the app icon. The shelf is on the
  /// Apple TV home screen whoever is signed in, so this belongs to the device
  /// and is neither synced nor scoped to an account.
  static final topShelfContent = EnumPreference(
    key: 'pref_top_shelf_content',
    defaultValue: TopShelfContent.latestMedia,
    values: TopShelfContent.values,
  );

  static final visualTheme = EnumPreference(
    key: 'app_theme_id',
    defaultValue: PlatformDetection.isApple || PlatformDetection.isAppleTV
        ? VisualThemeId.glass
        : VisualThemeId.moonfin,
    values: VisualThemeId.values,
  );

  static final interfaceStyle = EnumPreference(
    key: 'pref_interface_style',
    defaultValue: InterfaceStyle.automatic,
    values: InterfaceStyle.values,
  );

  static final interfaceLayout = EnumPreference(
    key: 'pref_interface_layout',
    defaultValue: InterfaceLayout.automatic,
    values: InterfaceLayout.values,
  );

  static final glassQuality = EnumPreference(
    key: 'pref_glass_quality',
    defaultValue: GlassQualityMode.auto,
    values: GlassQualityMode.values,
  );

  /// How much this device is asked to spend on decoded images and inline
  /// video. Auto on every platform: the variation belongs in the resolver, not
  /// in the default. Deliberately neither scoped nor synced, because it is a
  /// fact about this device rather than about the account, and because the
  /// tier has to resolve before sign-in makes a scoped key readable.
  static final performanceMode = EnumPreference(
    key: 'pref_performance_mode',
    defaultValue: DevicePerformanceMode.auto,
    values: DevicePerformanceMode.values,
  );

  /// Read natively by MoonfinApplication before Flutter starts, so the key and
  /// the stored names must stay as they are, and it can't be scoped or synced.
  static final rendererMode = EnumPreference(
    key: 'pref_renderer',
    defaultValue: RendererMode.auto,
    values: RendererMode.values,
  );

  /// Deepens chrome toward pure black and enriches artwork, on top of the
  /// selected theme. Off by default so no existing install changes look.
  static final oledMode = EnumPreference(
    key: 'pref_oled_mode',
    defaultValue: OledMode.off,
    values: OledMode.values,
  );

  /// Strips the app back to what a child needs and locks the way out behind a
  /// PIN. Scoped but deliberately not synced, so a parent handing over the TV
  /// doesn't put their phone in Kids Mode too.
  static final kidsModeEnabled = Preference(
    key: 'pref_kids_mode',
    defaultValue: false,
  );

  /// The shows a server admin picked for My Shows in Kids Mode, as comma
  /// separated item ids. Empty shows every series the account can see.
  static final kidsModeShowIds = Preference(
    key: 'pref_kids_mode_show_ids',
    defaultValue: '',
  );

  /// The movies a server admin picked for My Movies in Kids Mode, as comma
  /// separated item ids. Empty shows every movie the account can see.
  static final kidsModeMovieIds = Preference(
    key: 'pref_kids_mode_movie_ids',
    defaultValue: '',
  );

  /// The games a server admin picked for My Games in Kids Mode, as comma
  /// separated game ids. Empty shows every game the account can open.
  static final kidsModeGameIds = Preference(
    key: 'pref_kids_mode_game_ids',
    defaultValue: '',
  );

  /// Who a child in Kids Mode can ask to leave it, as the JSON list of
  /// `{userId, title}` a server admin set. Empty hides the Ask button.
  static final kidsModeGrownUps = Preference(
    key: 'pref_kids_mode_grown_ups',
    defaultValue: '',
  );

  /// Settled quality of the adaptive glass renderer from the last session.
  /// Seeds GlassAdaptiveScope's initialQuality so repeat launches skip the
  /// warm-up benchmark. [GlassSettledQuality.unset] means benchmark again.
  static final glassSettledQuality = EnumPreference(
    key: 'pref_glass_settled_quality',
    defaultValue: GlassSettledQuality.unset,
    values: GlassSettledQuality.values,
  );

  /// Animation speed for page navigation transitions.
  static final pageTransitionSpeed = EnumPreference(
    key: 'pref_page_transition_speed',
    defaultValue: PageTransitionSpeed.medium,
    values: PageTransitionSpeed.values,
  );

  /// Animation speed for focus movement and row scrolling.
  static final navigationAnimationSpeed = EnumPreference(
    key: 'pref_navigation_animation_speed',
    defaultValue: NavigationAnimationSpeed.medium,
    values: NavigationAnimationSpeed.values,
  );

  /// Animation speed for Modern card focus expansion transitions.
  static final modernCardTransitionSpeed = EnumPreference(
    key: 'pref_modern_card_transition_speed',
    defaultValue: ModernCardTransitionSpeed.medium,
    values: ModernCardTransitionSpeed.values,
  );

  /// Structural style for the media detail screen. Stored per server and user,
  /// because it syncs to that server's profile.
  static final detailScreenStyle = EnumPreference(
    key: 'pref_detail_screen_style',
    defaultValue: PlatformDetection.useMobileUi
        ? DetailScreenStyle.modern
        : DetailScreenStyle.frost,
    values: DetailScreenStyle.values,
  );

  /// How original titles are shown on item detail pages when they differ from
  /// the localized title. Stored per server like [detailScreenStyle].
  static final detailOriginalTitleMode = EnumPreference(
    key: 'pref_detail_original_title_mode',
    defaultValue: OriginalTitleDisplay.off,
    values: OriginalTitleDisplay.values,
  );

  /// How original titles are shown on library cards and HUD when they differ
  /// from the localized title. Stored per server like [detailScreenStyle].
  static final libraryOriginalTitleMode = EnumPreference(
    key: 'pref_library_original_title_mode',
    defaultValue: OriginalTitleDisplay.off,
    values: const [
      OriginalTitleDisplay.off,
      OriginalTitleDisplay.replace,
      OriginalTitleDisplay.parentheses,
    ],
  );

  /// When on, the modern detail tabs behave like the search tabs: the first
  /// tab starts expanded and moving focus across tabs shows their content
  /// without pressing select. When off, tabs start collapsed on TV and each
  /// one is opened/closed by pressing it. Stored per server like [detailScreenStyle].
  static final detailExpandedTabs = Preference(
    key: 'pref_detail_expanded_tabs',
    defaultValue: true,
  );

  /// When on, the modern detail screen shows codec and stream technical details. Stored per
  /// server like [detailScreenStyle].
  static final detailShowTechnicalDetails = Preference(
    key: 'pref_detail_show_technical_details',
    defaultValue: false,
  );

  /// When on, details pages display the full release or air date instead of
  /// only the production year. Stored per server like [detailScreenStyle].
  static final detailShowFullDate = Preference(
    key: 'pref_detail_show_full_date',
    defaultValue: false,
  );

  /// When on, the details screen hands remote trailers to the system, the
  /// YouTube app on TV or the browser elsewhere, instead of the in-app
  /// player. Local trailers are server files only this app can stream, so
  /// they always play in-app. Stored per server like [detailScreenStyle].
  static final detailTrailersExternal = Preference(
    key: 'pref_detail_trailers_external',
    defaultValue: false,
  );

  /// When on, media description paragraph on the details page is hidden.
  static final hideDetailsMediaDescription = Preference(
    key: 'pref_hide_details_media_description',
    defaultValue: false,
  );

  /// Hides the description on movie detail pages.
  static final hideDetailsMediaDescriptionMovie = Preference(
    key: 'pref_hide_details_media_description_movie',
    defaultValue: false,
  );

  /// Hides the description on show detail pages.
  static final hideDetailsMediaDescriptionShow = Preference(
    key: 'pref_hide_details_media_description_show',
    defaultValue: false,
  );

  /// Hides the description on season detail pages.
  static final hideDetailsMediaDescriptionSeason = Preference(
    key: 'pref_hide_details_media_description_season',
    defaultValue: false,
  );

  /// Hides the description on episode detail pages and in episode lists.
  static final hideDetailsMediaDescriptionEpisode = Preference(
    key: 'pref_hide_details_media_description_episode',
    defaultValue: false,
  );

  /// Hides the description on collection detail pages.
  static final hideDetailsMediaDescriptionBoxSet = Preference(
    key: 'pref_hide_details_media_description_box_set',
    defaultValue: false,
  );

  /// When on, thumbnails on Classic details page are replaced with series thumbnail.
  static final detailUseSeriesThumbnails = Preference(
    key: 'pref_detail_use_series_thumbnails',
    defaultValue: false,
  );

  /// When on, Minimalist's episode cards show each episode's description,
  /// runtime and progress. Off keeps them to the number and the title.
  static final minimalistEpisodeDetails = Preference(
    key: 'pref_minimalist_episode_details',
    defaultValue: false,
  );

  /// When on, media description paragraph on the Home screen is hidden.
  static final hideHomeMediaDescription = Preference(
    key: 'pref_hide_home_media_description',
    defaultValue: false,
  );

  static final hideHomeWatchProgress = Preference(
    key: 'pref_hide_home_watch_progress',
    defaultValue: false,
  );

  static final hideHomeUnwatchedCount = Preference(
    key: 'pref_hide_home_unwatched_count',
    defaultValue: false,
  );

  /// Algorithm source for the similar items recommendation system. Stored per server and
  /// user, because it syncs to that server's profile.
  static final recommendationSystemSource = EnumPreference(
    key: 'pref_recommendation_system_source',
    defaultValue: RecommendationSystemSource.local,
    values: RecommendationSystemSource.values,
  );

  /// Apply parental rating ceiling to Moonfin Recommends suggestions.
  static final recommendationsApplyParentalRatingCap = Preference(
    key: 'pref_recommendations_apply_parental_rating_cap',
    defaultValue: true,
  );

  /// The style to build, once Kids Mode has had its say. Read this and the
  /// other effective getters rather than the preferences above anywhere the
  /// details screen is being put together.
  ///
  /// Applied on read rather than by rewriting the saved values, so turning
  /// Kids Mode off gives the user their own screen back untouched. That also
  /// keeps the mode out of the sync payload, since the profile push reads the
  /// raw preference and would otherwise carry a forced value to the parent's
  /// other devices.
  DetailScreenStyle get effectiveDetailScreenStyle => get(kidsModeEnabled)
      ? DetailScreenStyle.minimalist
      : get(detailScreenStyle);

  bool get effectiveDetailExpandedTabs =>
      get(kidsModeEnabled) ? false : get(detailExpandedTabs);

  bool get effectiveDetailShowTechnicalDetails =>
      get(kidsModeEnabled) ? false : get(detailShowTechnicalDetails);

  /// Handing a trailer to the browser or the YouTube app is a way out of the
  /// app, which is the one thing Kids Mode exists to close.
  bool get effectiveDetailTrailersExternal =>
      get(kidsModeEnabled) ? false : get(detailTrailersExternal);

  /// True means hidden. The preference is named for hiding, so Kids Mode
  /// forces it on rather than off to leave the description out. Otherwise it
  /// follows the Episode toggle, or the old single switch while that toggle
  /// was never set.
  bool get effectiveHideDetailsMediaDescription => get(kidsModeEnabled)
      ? true
      : (containsPreference(hideDetailsMediaDescriptionEpisode)
            ? get(hideDetailsMediaDescriptionEpisode)
            : get(hideDetailsMediaDescription));

  bool get effectiveDetailUseSeriesThumbnails =>
      get(kidsModeEnabled) ? false : get(detailUseSeriesThumbnails);

  /// Kids Mode lands on the Minimalist screen, where a score means little
  /// to a child and the row carries outside branding.
  bool get effectiveShowDetailRatings => !get(kidsModeEnabled);

  /// Kids Mode has no media bar, so Home leads with the tiles. Settings and
  /// the profile push keep reading the stored mode.
  String get effectiveMediaBarMode =>
      get(kidsModeEnabled) ? mediaBarModeOff : get(mediaBarMode);

  /// Kids Mode shows the two as one row whatever the account chose for itself.
  /// Apart they read as two separate places to carry on from, which is a
  /// distinction that means nothing to a child.
  bool get effectiveMergeContinueWatchingNextUp =>
      get(kidsModeEnabled) || get(mergeContinueWatchingNextUp);

  /// Merging needs every server's libraries listed in the first place.
  bool get effectiveMergeLibrariesByType =>
      get(enableMultiServerLibraries) && get(mergeLibrariesByType);

  /// The online source is an outside catalog no parental rating reaches, so
  /// Kids Mode keeps recommendations inside the server's own library.
  RecommendationSystemSource get effectiveRecommendationSystemSource =>
      get(kidsModeEnabled)
      ? RecommendationSystemSource.local
      : get(recommendationSystemSource);

  bool get effectiveRecommendationsApplyParentalRatingCap => get(kidsModeEnabled)
      ? true
      : get(recommendationsApplyParentalRatingCap);

  /// Default mobile view for the Live TV guide (Now/Next list vs compact grid).
  static final epgMobileView = EnumPreference(
    key: 'pref_epg_mobile_view',
    defaultValue: EpgMobileView.list,
    values: EpgMobileView.values,
  );

  /// Optional id of a plugin-supplied custom theme. When non-empty and the id
  /// resolves to a registered custom theme, it overrides [visualTheme]. A
  /// reserved built-in id picks that built-in. Empty string means "use the
  /// built-in [visualTheme] selection".
  static final customThemeId = Preference(
    key: 'pref_custom_theme_id',
    defaultValue: '',
  );

  /// The settings a theme's layout replaced on this device, as a JSON map of
  /// synced keys to their wire values, for Restore my previous layout. Empty
  /// when there is nothing to restore.
  static final themeLayoutSnapshot = Preference(
    key: 'pref_theme_layout_snapshot',
    defaultValue: '',
  );

  /// Whether screens a theme lays out with its own layout tree draw that
  /// tree on this device. Taking a theme's layout turns it on, and it's never
  /// synced.
  static final themeScreenLayouts = Preference(
    key: 'pref_theme_screen_layouts',
    defaultValue: false,
  );

  /// Whether a theme's media bar tree draws on this device. Taking a theme's
  /// layout turns it on, and it's never synced.
  static final themeMediaBarLayout = Preference(
    key: 'pref_theme_media_bar_layout',
    defaultValue: false,
  );

  static final showClock = Preference(
    key: 'pref_show_clock',
    defaultValue: true,
  );

  static final use24HourClock = Preference(
    key: 'pref_use_24_hour_clock',
    defaultValue: false,
  );

  static final dateFormat = EnumPreference(
    key: 'pref_date_format',
    defaultValue: DateFormatSetting.system,
    values: DateFormatSetting.values,
  );

  // Opt-in: trust self-signed / private-CA TLS certificates. Off by default so
  // certificate validation stays on for everyone who doesn't need it.
  static final allowSelfSignedCerts = Preference(
    key: 'pref_allow_self_signed_certs',
    defaultValue: false,
  );

  static final showShuffleButton = Preference(
    key: 'pref_show_shuffle_button',
    defaultValue: true,
  );

  static final showGenresButton = Preference(
    key: 'pref_show_genres_button',
    defaultValue: true,
  );

  static final showFavoritesButton = Preference(
    key: 'pref_show_favorites_button',
    defaultValue: true,
  );

  static final showLiveTvButton = Preference(
    key: 'pref_show_live_tv_button',
    defaultValue: false,
  );

  static final showDownloadsButton = Preference(
    key: 'pref_show_downloads_button',
    defaultValue: true,
  );

  static final showAlphabeticalFilters = Preference(
    key: 'pref_show_alphabetical_filters',
    defaultValue: false,
  );

  static final showSyncPlayButton = Preference(
    key: 'pref_show_syncplay_button',
    defaultValue: false,
  );

  static final showLibrariesInToolbar = Preference(
    key: 'pref_show_libraries_in_toolbar',
    defaultValue: true,
  );

  static final showLibrariesIndividually = Preference(
    key: 'pref_show_libraries_individually',
    defaultValue: false,
  );

  static final navbarAlwaysExpanded = Preference(
    key: 'pref_navbar_always_expanded',
    defaultValue: false,
  );

  static final showSeerrButton = Preference(
    key: 'pref_show_seerr_button',
    defaultValue: true,
  );

  static final showSeerrAvailabilityBadges = Preference(
    key: 'pref_show_seerr_availability_badges',
    defaultValue: true,
  );

  static final seerrBadgeStyle = EnumPreference(
    key: 'pref_seerr_badge_style',
    defaultValue: SeerrBadgeStyle.badge,
    values: SeerrBadgeStyle.values,
  );

  /// Off by default. An admin who wants it on for everyone can set it in the
  /// Moonbase default settings.
  static final showServerMessagesButton = Preference(
    key: 'pref_show_server_messages_button',
    defaultValue: false,
  );

  /// Off by default. Friends and chat stay reachable from the achievements
  /// screen, so this only adds a shortcut for people who use them.
  static final showFriendsButton = Preference(
    key: 'pref_show_friends_button',
    defaultValue: false,
  );

  /// On by default, since a chat banner over a film is rarely wanted. Kept on
  /// the device rather than in the plugin, whose own setting defaults to off.
  static final muteChatBannersDuringPlayback = Preference(
    key: 'pref_mute_chat_banners_during_playback',
    defaultValue: true,
  );

  /// On by default, so a server without Moonbase keeps the tab. An admin can
  /// set a different default in the Moonbase default settings.
  static final showBookDiscoverTab = Preference(
    key: 'pref_show_book_discover_tab',
    defaultValue: true,
  );

  /// Off by default, as it is assumed the book metadata should include series
  /// info. A user can override depending on their specific library structure
  static final bookFoldersAsSeries = Preference(
    key: 'pref_book_folders_as_series',
    defaultValue: false,
  );

  /// Lists the book library's titles in rows instead of a cover grid.
  static final bookLibraryListView = Preference(
    key: 'pref_book_library_list_view',
    defaultValue: false,
  );

  static final navbarPosition = EnumPreference(
    key: 'pref_navbar_position',
    defaultValue:
        PlatformDetection.useMobileUi &&
            (!PlatformDetection.isWeb || PreviewMode.active)
        ? NavbarPosition.bottom
        : NavbarPosition.top,
    values: NavbarPosition.values,
  );

  // Anyone on the bottom navbar before these styles has nothing stored here,
  // so they land on Dock. That's the whole migration.
  static final bottomNavbarStyle = EnumPreference(
    key: 'pref_bottom_navbar_style',
    defaultValue: BottomNavbarStyle.dock,
    values: BottomNavbarStyle.values,
  );

  static final topNavbarStyle = EnumPreference(
    key: 'pref_top_navbar_style',
    defaultValue: TopNavbarStyle.classic,
    values: TopNavbarStyle.values,
  );

  static final sidebarStyle = EnumPreference(
    key: 'pref_sidebar_style',
    defaultValue: SidebarStyle.classic,
    values: SidebarStyle.values,
  );

  /// Comma separated [BottomNavTab] names pinned between Home and You. Empty
  /// means automatic, resolved from the nav button toggles.
  static final bottomNavbarTabs = Preference(
    key: 'pref_bottom_navbar_tabs',
    defaultValue: '',
  );

  static final shuffleContentType = Preference(
    key: 'pref_shuffle_content_type',
    defaultValue: 'both',
  );
  static final clockBehavior = EnumPreference(
    key: 'pref_clock_behavior',
    defaultValue: ClockBehavior.always,
    values: ClockBehavior.values,
  );
  static final enableMultiServerLibraries = Preference(
    key: 'enable_multi_server_libraries',
    defaultValue: false,
  );
  /// Shows every server's movie libraries as one Movies library and their
  /// show libraries as one TV Shows library, with a title several servers
  /// hold listed once.
  static final mergeLibrariesByType = Preference(
    key: 'merge_libraries_by_type',
    defaultValue: false,
  );
  static final mergeRecentRowsByType = Preference(
    key: 'pref_merge_recent_rows_by_type',
    defaultValue: false,
  );
  static final hideWatchedInRecentRows = Preference(
    key: 'pref_hide_watched_in_recent_rows',
    defaultValue: false,
  );

  static final diagnosticLoggingEnabled = Preference(
    key: 'pref_diagnostic_logging_enabled',
    defaultValue: false,
  );

  /// Gates uploading crash reports to the server. Capture itself always runs
  /// and stays on the device.
  static final crashReportsEnabled = Preference(
    key: 'pref_crash_reports_enabled',
    defaultValue: true,
  );

  static final groupItemsIntoCollections = Preference(
    key: 'pref_group_items_into_collections',
    defaultValue: false,
  );

  static final playlistsGroupByType = Preference(
    key: 'pref_playlists_group_by_type',
    defaultValue: true,
  );

  /// Header layout for the library browse screen. Stored per server and user
  /// like [detailScreenStyle].
  static final libraryStyle = EnumPreference(
    key: 'pref_library_style',
    defaultValue: LibraryStyle.classic,
    values: LibraryStyle.values,
  );

  /// Layout for book and audiobook libraries, stored per server and user.
  static final bookLibraryStyle = EnumPreference(
    key: 'pref_book_library_style',
    defaultValue: BookLibraryStyle.bookstore,
    values: BookLibraryStyle.values,
  );

  /// Layout for music libraries, stored per server and user.
  static final musicLibraryStyle = EnumPreference(
    key: 'pref_music_library_style',
    defaultValue: MusicLibraryStyle.immersive,
    values: MusicLibraryStyle.values,
  );

  static final showMediaDetailsOnLibraryPage = Preference(
    key: 'pref_show_media_details_on_library_page',
    defaultValue: true,
  );

  static final libraryCardTitles = Preference(
    key: 'pref_library_card_titles',
    defaultValue: true,
  );

  static final useDetailedSubHeadings = Preference(
    key: 'pref_use_detailed_sub_headings',
    defaultValue: true,
  );

  static final hideBackdropsInLibraries = Preference(
    key: 'pref_hide_backdrops_in_libraries',
    defaultValue: false,
  );

  static final hideLibraryWatchProgress = Preference(
    key: 'pref_hide_library_watch_progress',
    defaultValue: false,
  );

  static final hideLibraryUnwatchedCount = Preference(
    key: 'pref_hide_library_unwatched_count',
    defaultValue: false,
  );

  static final maxBitrate = Preference(
    key: 'pref_max_bitrate',
    defaultValue: '120',
  );

  static final maxVideoResolution = EnumPreference(
    key: 'pref_max_video_resolution',
    defaultValue: MaxVideoResolution.auto,
    values: MaxVideoResolution.values,
  );

  static final bufferAhead = Preference(
    key: 'buffer_ahead',
    defaultValue: 'default',
  );

  static final mediaQueuingEnabled = Preference(
    key: 'pref_enable_tv_queuing',
    defaultValue: true,
  );

  static final autoplayNextEpisode = Preference(
    key: 'pref_autoplay_next_episode',
    defaultValue: true,
  );

  static final nextUpBehavior = EnumPreference(
    key: 'next_up_behavior',
    defaultValue: NextUpBehavior.extended,
    values: NextUpBehavior.values,
  );

  static final nextUpTimeout = Preference(
    key: 'next_up_timeout',
    defaultValue: 7000,
  );

  static final resumeSubtractDuration = Preference(
    key: 'pref_resume_preroll',
    defaultValue: '0',
  );

  static final cinemaModeEnabled = Preference(
    key: 'pref_enable_cinema_mode',
    defaultValue: true,
  );

  /// Off by default, because a preroll before every episode of a binge wears
  /// thin much faster than one before a film.
  static final cinemaModeEpisodesEnabled = Preference(
    key: 'pref_enable_cinema_mode_episodes',
    defaultValue: false,
  );

  static final cinemaModeSkipEnabled = Preference(
    key: 'pref_cinema_mode_skip_enabled',
    defaultValue: false,
  );

  static final stillWatchingBehavior = EnumPreference(
    key: 'enable_still_watching',
    defaultValue: StillWatchingBehavior.disabled,
    values: StillWatchingBehavior.values,
  );

  static final screensaverEnabled = Preference(
    key: 'pref_screensaver_enabled',
    defaultValue: true,
  );

  static final screensaverBackdrop = EnumPreference(
    key: 'pref_screensaver_backdrop',
    defaultValue: ScreensaverBackdrop.library,
    values: ScreensaverBackdrop.values,
  );

  static final screensaverComponent = EnumPreference(
    key: 'pref_screensaver_component',
    defaultValue: ScreensaverComponent.moonfinLogo,
    values: ScreensaverComponent.values,
  );

  static final screensaverMovement = EnumPreference(
    key: 'pref_screensaver_movement',
    defaultValue: ScreensaverMovement.moderate,
    values: ScreensaverMovement.values,
  );

  static final screensaverPosition = EnumPreference(
    key: 'pref_screensaver_position',
    defaultValue: ScreensaverPosition.middle,
    values: ScreensaverPosition.values,
  );

  static final screensaverSize = EnumPreference(
    key: 'pref_screensaver_size',
    defaultValue: ScreensaverSize.medium,
    values: ScreensaverSize.values,
  );

  static final screensaverContentType = Preference(
    key: 'pref_screensaver_content_type',
    defaultValue: 'both',
  );

  static final screensaverLibraryIds = Preference(
    key: 'pref_screensaver_library_ids',
    defaultValue: '',
  );

  static final screensaverCollectionIds = Preference(
    key: 'pref_screensaver_collection_ids',
    defaultValue: '',
  );

  static final screensaverExcludedGenres = Preference(
    key: 'pref_screensaver_excluded_genres',
    defaultValue: '',
  );

  static final screensaverMode = EnumPreference(
    key: 'pref_screensaver_mode',
    defaultValue: ScreensaverMode.library,
    values: ScreensaverMode.values,
  );

  static final screensaverTimeout = EnumPreference(
    key: 'pref_screensaver_timeout',
    defaultValue: ScreensaverTimeout.m5,
    values: ScreensaverTimeout.values,
  );

  static final screensaverDuringAudio = Preference(
    key: 'pref_screensaver_during_audio',
    defaultValue: false,
  );

  /// Minutes without a button press before the TV is left to sleep, or 0 for
  /// never.
  static final sleepAfterIdle = Preference(
    key: 'pref_sleep_after_idle',
    defaultValue: 60,
  );

  static final screensaverDimming = Preference(
    key: 'pref_screensaver_dimming',
    defaultValue: 30,
  );

  static final screensaverClockMode = EnumPreference(
    key: 'pref_screensaver_clock_mode',
    defaultValue: ScreensaverClockMode.off,
    values: ScreensaverClockMode.values,
  );

  static final screensaverMaxAgeRating = Preference(
    key: 'pref_screensaver_max_age_rating',
    defaultValue: 'any',
  );

  static final screensaverRequireRating = Preference(
    key: 'pref_screensaver_require_rating',
    defaultValue: false,
  );

  static final useExternalPlayer = Preference(
    key: 'external_player',
    defaultValue: false,
  );

  /// Narrows [useExternalPlayer] to Live TV, so everything else stays in the
  /// built-in player.
  static final externalPlayerLiveTvOnly = Preference(
    key: 'external_player_live_tv_only',
    defaultValue: false,
  );

  static final externalPlayerComponentName = Preference(
    key: 'external_player_component',
    defaultValue: '',
  );

  static final refreshRateSwitchingBehavior = EnumPreference(
    key: 'refresh_rate_switching_behavior',
    defaultValue: RefreshRateSwitchingBehavior.disabled,
    values: RefreshRateSwitchingBehavior.values,
  );

  static final autoHdrSwitchingBehavior = EnumPreference(
    key: 'auto_hdr_switching_behavior',
    defaultValue: AutoHdrSwitchingBehavior.disabled,
    values: AutoHdrSwitchingBehavior.values,
  );

  /// Windows and Linux on Wayland. A native window that fails to start falls
  /// back to the texture by itself. Linux keeps SDR on the texture by default:
  /// the surface output is newer there, and SDR gains nothing from it.
  static final videoRenderer = EnumPreference(
    key: 'video_renderer',
    defaultValue: PlatformDetection.isLinux
        ? VideoRenderer.nativeHdrOnly
        : VideoRenderer.nativeWindow,
    values: VideoRenderer.values,
  );

  static final preferExoPlayerFfmpeg = Preference(
    key: 'exoplayer_prefer_ffmpeg',
    defaultValue: !(PlatformDetection.isAndroid && PlatformDetection.isTV),
  );

  static final hevcSoftwareDirectPlay = Preference(
    key: 'hevc_software_direct_play',
    defaultValue: false,
  );

  static final av1SoftwareUhdDirectPlay = Preference(
    key: 'av1_software_uhd_direct_play',
    defaultValue: false,
  );

  static final cadenceSlowdown = Preference(
    key: 'cadence_slowdown',
    defaultValue: false,
  );

  static final upscaleLowResolutionVideo = Preference(
    key: 'upscale_low_resolution_video',
    defaultValue: false,
  );

  static final upscaleFullHdVideo = Preference(
    key: 'upscale_full_hd_video',
    defaultValue: false,
  );

  static final upscaleAnimationLineArt = Preference(
    key: 'upscale_animation_line_art',
    defaultValue: false,
  );

  static final hdrToneMapPeakNits = Preference(
    key: 'hdr_tone_map_peak_nits',
    defaultValue: 'off',
  );

  static final media3SkipSilence = Preference(
    key: 'media3_skip_silence',
    defaultValue: false,
  );

  static final media3TunnelingDisabled = Preference(
    key: 'media3_tunneling_disabled',
    defaultValue: true,
  );

  static final media3MapDolbyVisionProfile7ToHevc = Preference(
    key: 'media3_map_dolby_vision_profile7_to_hevc',
    defaultValue: false,
  );

  static final media3StripDolbyVisionWithHdr10Plus = Preference(
    key: 'media3_strip_dolby_vision_with_hdr10_plus',
    defaultValue: false,
  );

  static final media3AllowExternalAudioEffects = Preference(
    key: 'media3_allow_external_audio_effects',
    defaultValue: true,
  );

  static final tunnelingFallbackDisabled = Preference(
    key: 'tunneling_fallback_disabled',
    defaultValue: false,
  );

  static final playerZoomMode = EnumPreference(
    key: 'player_zoom_mode',
    defaultValue: ZoomMode.fit,
    values: ZoomMode.values,
  );

  /// Off by default: it costs picture width, and only video wide enough to
  /// reach the housing gains anything.
  static final keepVideoClearOfDynamicIsland = Preference(
    key: 'pref_video_clear_of_dynamic_island',
    defaultValue: false,
  );

  /// One-shot encoded-letterbox crop at start. libmpv on Linux/Windows,
  /// Media3 (and libmpv if selected) on Android phone and TV. Hidden on
  /// iOS, macOS, tvOS, and the web's own player.
  /// [cropBlackBarsIntervalSeconds] keeps scanning.
  static final cropBlackBars = Preference(
    key: 'crop_black_bars',
    defaultValue: false,
  );

  /// Seconds between recrops while [cropBlackBars] is on. `0` is once at
  /// start. `1` / `5` / `10` keep scanning where playback can afford it.
  /// 4K software/copy-back decode and decoder-mode switches use one scan to
  /// avoid frame drops. Repeated scans also stop if they begin dropping frames.
  static final cropBlackBarsIntervalSeconds = Preference<int>(
    key: 'crop_black_bars_interval_seconds',
    defaultValue: 0,
  );

  static final desktopScrollWheelAction = EnumPreference(
    key: 'desktop_scroll_wheel_action',
    defaultValue: DesktopScrollWheelAction.volume,
    values: DesktopScrollWheelAction.values,
  );

  static final trickPlayMode = EnumPreference(
    key: 'trickplay_mode',
    defaultValue: TrickplayMode.single,
    values: TrickplayMode.values,
  );

  static final trickPlayPreviewScalePercent = Preference<int>(
    key: 'trickplay_preview_scale_percent',
    defaultValue: 30,
  );

  static final trickPlayVerticalPositionPercent = Preference<int>(
    key: 'trickplay_vertical_position_percent',
    defaultValue: 0,
  );

  static final trickPlayFollowScrubPosition = Preference<bool>(
    key: 'trickplay_follow_scrub_position',
    defaultValue: true,
  );

  static final trickPlayPauseWhileScrubbing = Preference<bool>(
    key: 'trickplay_pause_while_scrubbing',
    defaultValue: true,
  );

  // Defaults chosen so the overlay looks unchanged for anyone who never opens
  // the setting.
  static final playbackTimeAboveLeft = EnumPreference(
    key: 'playback_time_above_left',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeAboveCenter = EnumPreference(
    key: 'playback_time_above_center',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeAboveRight = EnumPreference(
    key: 'playback_time_above_right',
    defaultValue: PlaybackTimeSlot.endsAt,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowLeft = EnumPreference(
    key: 'playback_time_below_left',
    defaultValue: PlaybackTimeSlot.elapsed,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowCenter = EnumPreference(
    key: 'playback_time_below_center',
    defaultValue: PlaybackTimeSlot.none,
    values: PlaybackTimeSlot.values,
  );

  static final playbackTimeBelowRight = EnumPreference(
    key: 'playback_time_below_right',
    defaultValue: PlaybackTimeSlot.totalDuration,
    values: PlaybackTimeSlot.values,
  );

  /// The music player has one label rather than six slots, so it picks a mode.
  static final musicPlaybackTimeDisplay = EnumPreference(
    key: 'music_playback_time_display',
    defaultValue: PlaybackTimeDisplay.totalDuration,
    values: PlaybackTimeDisplay.values,
  );

  static final pgsDirectPlay = Preference(
    key: 'pgs_enabled',
    defaultValue: true,
  );

  static final assDirectPlay = Preference(
    key: 'ass_enabled',
    defaultValue: true,
  );

  static final videoStartDelay = Preference(
    key: 'video_start_delay',
    defaultValue: 0,
  );

  /// The saved audio delay, in milliseconds, for audio the device decodes.
  /// Negative plays the audio earlier. Added to the delay set in the player.
  static final audioDelayDecoded = Preference(
    key: 'audio_delay_decoded_ms',
    defaultValue: 0,
  );

  /// The saved audio delay, in milliseconds, for passthrough audio. Kept
  /// apart from [audioDelayDecoded] because a receiver decoding a bitstream
  /// usually lags by a different amount than one playing PCM.
  static final audioDelayPassthrough = Preference(
    key: 'audio_delay_passthrough_ms',
    defaultValue: 0,
  );
  static final audioFallbackCodec = EnumPreference(
    key: 'audio_fallback_codec',
    defaultValue: AudioFallbackCodec.auto,
    values: AudioFallbackCodec.values,
  );

  /// Audio codecs the server converts in a video instead of the device
  /// playing them, comma separated. Kept on the device, not synced, since it
  /// describes this device's output chain.
  static final transcodeAudioCodecs = Preference(
    key: 'pref_transcode_audio_codecs',
    defaultValue: '',
  );

  static final audioPassthroughMode = EnumPreference(
    key: 'pref_audio_passthrough_mode',
    defaultValue: AudioPassthroughMode.auto,
    values: AudioPassthroughMode.values,
  );

  /// How bitstreams reach the AudioTrack on the Media3 engine, see
  /// [AudioPassthroughOutput].
  static final audioPassthroughOutput = EnumPreference(
    key: 'pref_audio_passthrough_output',
    defaultValue: AudioPassthroughOutput.platform,
    values: AudioPassthroughOutput.values,
  );

  /// Linux only: decode a passthrough track when the output plays it silently.
  static final passthroughSilentFallback = Preference(
    key: 'pref_passthrough_silent_fallback',
    defaultValue: true,
  );

  static final downmixToStereo = Preference(
    key: 'pref_downmix_to_stereo',
    defaultValue: false,
  );

  /// One-time flag: the old preset, output mode, and variant toggles have been
  /// folded into [audioPassthroughMode], [downmixToStereo], and the five base
  /// toggles.
  static final audioModeMigrated = Preference(
    key: 'pref_audio_passthrough_mode_migrated_v1',
    defaultValue: false,
  );

  static final maxAudioChannels = Preference<int>(
    key: 'pref_max_audio_channels',
    defaultValue: 0,
  );

  static final ac3PassthroughEnabled = Preference(
    key: 'pref_passthrough_ac3',
    defaultValue: false,
  );

  static final eac3PassthroughEnabled = Preference(
    key: 'pref_passthrough_eac3',
    defaultValue: false,
  );

  static final dtsCorePassthroughEnabled = Preference(
    key: 'pref_passthrough_dts_core',
    defaultValue: false,
  );

  static final dtsHdPassthroughEnabled = Preference(
    key: 'pref_passthrough_dts_hd',
    defaultValue: false,
  );

  static final trueHdPassthroughEnabled = Preference(
    key: 'pref_passthrough_truehd',
    defaultValue: false,
  );

  static final audioNightMode = Preference(
    key: 'audio_night_mode',
    defaultValue: false,
  );

  static final binauralHeadphones = Preference(
    key: 'binaural_headphones',
    defaultValue: false,
  );

  static final loudnessTargetLufs = Preference(
    key: 'loudness_target_lufs',
    defaultValue: 'off',
  );

  static final atmosSpeakerLayout = Preference(
    key: 'atmos_speaker_layout',
    defaultValue: 'off',
  );

  static final customMpvConfEnabled = Preference(
    key: 'custom_mpv_conf_enabled',
    defaultValue: false,
  );

  static final customMpvConfPath = Preference(
    key: 'custom_mpv_conf_path',
    defaultValue: '',
  );

  static final customMpvConfUnsafeAdvanced = Preference(
    key: 'custom_mpv_conf_unsafe_advanced',
    defaultValue: false,
  );

  static final hardwareDecoding = Preference(
    key: 'hardware_decoding',
    defaultValue:
        PlatformDetection.isAndroid ||
        PlatformDetection.isIOS ||
        PlatformDetection.isWindows,
  );

  /// The same switch while the Prismatic Engine is picked. It starts on
  /// everywhere, because the engine goes back to software by itself where the
  /// GPU lets it down.
  static final prismaticHardwareDecoding = Preference(
    key: hardwareDecoding.key,
    defaultValue: true,
  );

  static final playbackEnginePreference = EnumPreference(
    key: 'playback_engine_preference',
    defaultValue: PlatformDetection.isAndroid
        ? PlaybackEnginePreference.media3
        : PlaybackEnginePreference.mpv,
    values: PlaybackEnginePreference.values,
  );

  /// Which player video plays through on iOS, Apple TV and macOS. Belongs to
  /// the device rather than the account, so it isn't synced.
  static final applePlayerUi = EnumPreference(
    key: 'pref_apple_player_ui',
    defaultValue: ApplePlayerUi.native,
    values: ApplePlayerUi.values,
  );

  /// A phone and a desktop can each want their own, so it isn't synced.
  static final playerTransportPosition = EnumPreference(
    key: 'pref_player_transport_position',
    defaultValue: PlayerTransportPosition.onScreen,
    values: PlayerTransportPosition.values,
  );

  static final dolbyVisionFallbackBehavior = EnumPreference(
    key: 'dolby_vision_fallback_behavior',
    defaultValue: DolbyVisionFallbackBehavior.ask,
    values: DolbyVisionFallbackBehavior.values,
  );

  static final dolbyVisionProfile7DirectPlayBehavior = EnumPreference(
    key: 'dolby_vision_profile7_direct_play_behavior',
    defaultValue: DolbyVisionProfile7DirectPlayBehavior.auto,
    values: DolbyVisionProfile7DirectPlayBehavior.values,
  );

  static final languageOverride = Preference<String>(
    key: 'pref_language_override',
    defaultValue: 'system',
  );

  static final defaultAudioLanguage = Preference(
    key: 'pref_audio_language',
    defaultValue: 'auto',
  );
  static final fallbackAudioLanguage = Preference<String>(
    key: 'pref_fallback_audio_language',
    defaultValue: '',
  );
  static final preferDefaultAudioTrack = Preference<bool>(
    key: 'pref_prefer_default_audio_track',
    defaultValue: false,
  );
  static final preferAudioDescription = Preference<bool>(
    key: 'pref_prefer_audio_description',
    defaultValue: false,
  );
  static final defaultSubtitleLanguage = Preference(
    key: 'pref_subtitle_language',
    defaultValue: '',
  );
  /// Off keeps the single subtitle list, without the step that picks a
  /// primary or secondary track.
  static final secondarySubtitlesEnabled = Preference<bool>(
    key: 'pref_secondary_subtitles_enabled',
    defaultValue: false,
  );
  static final preferredSecondarySubtitleLanguage = Preference<String>(
    key: 'pref_secondary_subtitle_language',
    defaultValue: '',
  );

  static final subtitlesBackgroundColor = Preference(
    key: 'subtitles_background_color',
    defaultValue: 0x00000000,
  );

  static final subtitlesTextWeight = Preference(
    key: 'subtitles_text_weight',
    defaultValue: 400,
  );

  static final subtitlesTextColor = Preference(
    key: 'subtitles_text_color',
    defaultValue: 0xFFFFFFFF,
  );

  static final subtitleTextStrokeColor = Preference(
    key: 'subtitles_text_stroke_color',
    defaultValue: 0xFF000000,
  );

  static final subtitlesTextSize = Preference(
    key: 'subtitles_text_size',
    defaultValue: 20.0,
  );

  static final subtitlesOffsetPosition = Preference(
    key: 'subtitles_offset_position',
    defaultValue: 0.04,
  );

  /// The outline as a percent of the width each player draws by default.
  static final subtitlesStrokeWidth = Preference(
    key: 'subtitles_stroke_width',
    defaultValue: 100,
  );

  static final subtitlesShadow = Preference(
    key: 'subtitles_shadow',
    defaultValue: false,
  );

  /// Percent opacity of the black drop shadow.
  static final subtitlesShadowIntensity = Preference(
    key: 'subtitles_shadow_intensity',
    defaultValue: 80,
  );

  /// Steps of 2% of the text size.
  static final subtitlesShadowOffset = Preference(
    key: 'subtitles_shadow_offset',
    defaultValue: 2,
  );

  /// Steps of 2% of the text size.
  static final subtitlesShadowBlur = Preference(
    key: 'subtitles_shadow_blur',
    defaultValue: 2,
  );

  /// A family from the downloadable subtitle fonts, or empty for each
  /// player's own font.
  static final subtitlesFont = Preference(
    key: 'subtitles_font',
    defaultValue: '',
  );

  static final secondarySubtitleSizeAdjustment = Preference<double>(
    key: 'secondary_subtitle_size_adjustment',
    defaultValue: 0.0,
  );

  static final secondarySubtitleOffsetPosition = Preference<double>(
    key: 'secondary_subtitle_offset_adjustment',
    defaultValue: 0.0,
  );

  /// -1 means the secondary track uses the primary subtitle color.
  static final secondarySubtitleTextColor = Preference<int>(
    key: 'secondary_subtitle_text_color',
    defaultValue: -1,
  );

  /// A second appearance used only while HDR reaches the screen, defaulting to
  /// grey text since white reads far brighter in HDR than in SDR.
  static final subtitlesHdrSeparate = Preference(
    key: 'subtitles_hdr_separate',
    defaultValue: false,
  );

  static final subtitlesHdrBackgroundColor = Preference(
    key: 'subtitles_hdr_background_color',
    defaultValue: 0x00000000,
  );

  static final subtitlesHdrTextWeight = Preference(
    key: 'subtitles_hdr_text_weight',
    defaultValue: 400,
  );

  static final subtitlesHdrTextColor = Preference(
    key: 'subtitles_hdr_text_color',
    defaultValue: 0xFF808080,
  );

  static final subtitlesHdrTextStrokeColor = Preference(
    key: 'subtitles_hdr_text_stroke_color',
    defaultValue: 0xFF000000,
  );

  static final subtitlesHdrTextSize = Preference(
    key: 'subtitles_hdr_text_size',
    defaultValue: 20.0,
  );

  static final subtitlesHdrOffsetPosition = Preference(
    key: 'subtitles_hdr_offset_position',
    defaultValue: 0.04,
  );

  static final subtitleMode = EnumPreference(
    key: 'pref_subtitle_mode',
    defaultValue: SubtitleMode.flagged,
    values: SubtitleMode.values,
  );

  static final fallbackSubtitleLanguage = Preference(
    key: 'pref_fallback_subtitle_language',
    defaultValue: '',
  );

  /// Languages a subtitle download searches, comma separated. Empty searches
  /// one language guessed from the video. Kept on the device, not synced.
  static final subtitleDownloadLanguages = Preference(
    key: 'pref_subtitle_download_languages',
    defaultValue: '',
  );

  /// Whether embedded subtitle styles (colours, positioning, fonts) should be
  /// applied when rendering text tracks. Disable to force the user's caption
  /// style preferences instead. Media3 (Android) only.
  static final subtitlesUseEmbeddedStyles = Preference(
    key: 'subtitles_use_embedded_styles',
    defaultValue: true,
  );

  /// Whether embedded subtitle font-size hints should be applied. Independent
  /// of [subtitlesUseEmbeddedStyles] so users can keep colours but override
  /// font sizes. Media3 (Android) only.
  static final subtitlesUseEmbeddedFontSizes = Preference(
    key: 'subtitles_use_embedded_font_sizes',
    defaultValue: true,
  );

  static final preferSdhSubtitles = Preference(
    key: 'prefer_sdh_subtitles',
    defaultValue: false,
  );

  static final preferTextSubtitles = Preference(
    key: 'prefer_text_subtitles',
    defaultValue: false,
  );

  static final preferExternalSubtitles = Preference(
    key: 'prefer_external_subtitles',
    defaultValue: false,
  );

  static final rewindSubtitles = Preference(
    key: 'pref_rewind_subtitles',
    defaultValue: false,
  );

  static final quickSubtitleToggle = Preference(
    key: 'pref_quick_subtitle_toggle',
    defaultValue: false,
  );

  static final quickSubtitleToggleToast = Preference(
    key: 'pref_quick_subtitle_toggle_toast',
    defaultValue: true,
  );

  static final mediaSegmentActions = Preference(
    key: 'media_segment_actions',
    defaultValue: 'intro:askToSkip,outro:askToSkip',
  );

  static final mediaSegmentCountdown = EnumPreference(
    key: 'pref_media_segment_countdown',
    defaultValue: MediaSegmentCountdown.both,
    values: MediaSegmentCountdown.values,
  );

  static final mediaSegmentAutoHide = EnumPreference(
    key: 'pref_media_segment_auto_hide',
    defaultValue: MediaSegmentAutoHide.off,
    values: MediaSegmentAutoHide.values,
  );

  static final replaceSkipOutroWithNextUp = Preference(
    key: 'replace_skip_outro_with_next_up',
    defaultValue: false,
  );

  static final skipBackLength = Preference(
    key: 'skipBackLength',
    defaultValue: 10000,
  );

  // Restore the last audio queue when play arrives with nothing queued
  // (car head units, steering-wheel and Bluetooth play buttons).
  static final resumeLastQueueOnPlay = Preference(
    key: 'pref_resume_last_queue_on_play',
    defaultValue: true,
  );

  static final skipForwardLength = Preference(
    key: 'skipForwardLength',
    defaultValue: 30000,
  );

  static final appleTvClickpadSeekMode = EnumPreference(
    key: 'appleTvClickpadSeekMode',
    defaultValue: AppleTvClickpadSeekMode.always,
    values: AppleTvClickpadSeekMode.values,
  );

  static final controlsHideDelay = Preference(
    key: 'controlsHideDelay',
    defaultValue: 5000,
  );

  /// How much the player controls dim while HDR plays, in percent.
  static final hdrControlsDimming = Preference(
    key: 'hdrControlsDimming',
    defaultValue: 0,
  );

  static final unpauseRewindDuration = Preference(
    key: 'unpauseRewindDuration',
    defaultValue: 0,
  );

  static final audiobookDefaultSpeed = Preference(
    key: 'pref_audiobook_default_speed',
    defaultValue: 1.0,
  );

  static final audiobookSleepPresetMin = Preference(
    key: 'pref_audiobook_sleep_preset_min',
    defaultValue: 15,
  );

  static final audiobookExtendSleepTimer = Preference(
    key: 'pref_audiobook_extend_sleep_timer',
    defaultValue: false,
  );

  static final audiobookDrawerTab = Preference(
    key: 'pref_audiobook_drawer_tab',
    defaultValue: 'chapters',
  );

  static final showDescriptionOnPause = Preference(
    key: 'showDescriptionOnPause',
    defaultValue: false,
  );
  static final osdLockEnabled = Preference(
    key: 'osdLockEnabled',
    defaultValue: false,
  );
  static final showChapterMarkers = Preference(
    key: 'showChapterMarkers',
    defaultValue: false,
  );
  static final playerSwipeGestures = Preference(
    key: 'playerSwipeGestures',
    defaultValue: true,
  );

  /// Kept on the device rather than synced, since it tunes the local touch
  /// screen.
  static final playerSwipeSeek = Preference(
    key: 'pref_player_swipe_seek',
    defaultValue: true,
  );

  /// Where brightness and volume swipe gesture indicators appear relative to the swipe side.
  /// Belongs to the device, since it tunes the local touch screen, so it isn't synced.
  static final gestureIndicatorPlacement = EnumPreference(
    key: 'pref_gesture_indicator_placement',
    defaultValue: GestureIndicatorPlacement.same,
    values: GestureIndicatorPlacement.values,
  );
  static final detailButtonOrderTv = Preference(
    key: 'detailButtonOrderTv',
    defaultValue: '',
  );
  static final detailButtonOrderMobile = Preference(
    key: 'detailButtonOrderMobile',
    defaultValue: '',
  );
  static final detailButtonOrderDesktop = Preference(
    key: 'detailButtonOrderDesktop',
    defaultValue: '',
  );
  static final osdButtonOrderTv = Preference(
    key: 'osdButtonOrderTv',
    defaultValue: '',
  );
  static final osdButtonOrderMobile = Preference(
    key: 'osdButtonOrderMobile',
    defaultValue: '',
  );
  static final osdButtonOrderDesktop = Preference(
    key: 'osdButtonOrderDesktop',
    defaultValue: '',
  );
  /// Android TV keeps its download actions hidden until the Download button is
  /// switched on, so this list starts with it.
  static final hiddenDetailButtonsTv = Preference(
    key: 'hiddenDetailButtonsTv',
    defaultValue: 'download',
  );
  static final hiddenDetailButtonsMobile = Preference(
    key: 'hiddenDetailButtonsMobile',
    defaultValue: '',
  );
  static final hiddenDetailButtonsDesktop = Preference(
    key: 'hiddenDetailButtonsDesktop',
    defaultValue: '',
  );
  static final detailButtonsMaxVisible = Preference(
    key: 'detailButtonsMaxVisible',
    defaultValue: 0,
  );
  static final detailMetadataOrderTv = Preference(
    key: 'detailMetadataOrderTv',
    defaultValue: '',
  );
  static final detailMetadataOrderMobile = Preference(
    key: 'detailMetadataOrderMobile',
    defaultValue: '',
  );
  static final detailMetadataOrderDesktop = Preference(
    key: 'detailMetadataOrderDesktop',
    defaultValue: '',
  );
  static final hiddenDetailMetadataTv = Preference(
    key: 'hiddenDetailMetadataTv',
    defaultValue: '',
  );
  static final hiddenDetailMetadataMobile = Preference(
    key: 'hiddenDetailMetadataMobile',
    defaultValue: '',
  );
  static final hiddenDetailMetadataDesktop = Preference(
    key: 'hiddenDetailMetadataDesktop',
    defaultValue: '',
  );
  static final hiddenDetailSectionsTv = Preference(
    key: 'hiddenDetailSectionsTv',
    defaultValue: '',
  );
  static final hiddenDetailSectionsMobile = Preference(
    key: 'hiddenDetailSectionsMobile',
    defaultValue: '',
  );
  static final hiddenDetailSectionsDesktop = Preference(
    key: 'hiddenDetailSectionsDesktop',
    defaultValue: '',
  );
  static final hiddenOsdButtonsTv = Preference(
    key: 'hiddenOsdButtonsTv',
    defaultValue: '',
  );
  static final hiddenOsdButtonsMobile = Preference(
    key: 'hiddenOsdButtonsMobile',
    defaultValue: '',
  );
  static final hiddenOsdButtonsDesktop = Preference(
    key: 'hiddenOsdButtonsDesktop',
    defaultValue: '',
  );
  static final mediaBarEnabled = Preference(
    key: 'mediaBarEnabled',
    defaultValue: true,
  );

  static final mediaBarMode = Preference(
    key: 'mediaBarMode',
    defaultValue: PlatformDetection.useMobileUi
        ? mediaBarModeGallery
        : mediaBarModeMoonfin,
  );

  static final mediaBarContentType = Preference(
    key: 'mediaBarContentType',
    defaultValue: 'both',
  );

  static final mediaBarSourceType = Preference(
    key: 'mediaBarSourceType',
    defaultValue: mediaBarSourceRandom,
  );

  static final mediaBarItemCount = Preference(
    key: 'mediaBarItemCount',
    defaultValue: '10',
  );

  static final mediaBarSortOrder = Preference(
    key: 'mediaBarSortOrder',
    defaultValue: mediaBarSortDefault,
  );

  /// Flags a series slide whose episodes aired lately as a new season or new
  /// episodes, whatever source put it on the bar.
  static final mediaBarNewReleaseBanner = Preference(
    key: 'mediaBarNewReleaseBanner',
    defaultValue: true,
  );

  /// How many days back an episode's air date still counts as new, for the
  /// banner and for the new releases source.
  static final mediaBarNewReleaseDays = Preference(
    key: 'mediaBarNewReleaseDays',
    defaultValue: 30,
  );

  static const mediaBarNewSeries = 'newSeries';
  static const mediaBarNewSeason = 'newSeason';
  static const mediaBarNewEpisodes = 'newEpisodes';
  static const mediaBarNewMovie = 'newMovie';

  /// Which labels the banner puts on, comma separated. The banner switch above
  /// still turns them all off, since older apps only read that.
  static final mediaBarNewReleaseKinds = Preference(
    key: 'mediaBarNewReleaseKinds',
    defaultValue:
        '$mediaBarNewSeries,$mediaBarNewSeason,$mediaBarNewEpisodes,$mediaBarNewMovie',
  );

  /// How many days after its release a movie stays new. Longer than for
  /// series, since a cinema release reaches servers months after it opens.
  static final mediaBarNewMovieDays = Preference(
    key: 'mediaBarNewMovieDays',
    defaultValue: 120,
  );

  /// Whether the new movie label shows the movie's tagline under it.
  static final mediaBarNewMovieDetail = Preference(
    key: 'mediaBarNewMovieDetail',
    defaultValue: true,
  );

  /// Series the user has started or marked as favorite go to the front of
  /// the bar.
  static final mediaBarFollowedFirst = Preference(
    key: 'mediaBarFollowedFirst',
    defaultValue: false,
  );

  static final navbarOpacity = Preference(
    key: 'navbarOpacity',
    defaultValue: 50,
  );

  static final navbarColor = Preference(
    key: 'navbarColor',
    defaultValue: 'gray',
  );

  static final mediaBarOverlayOpacity = Preference(
    key: 'mediaBarOverlayOpacity',
    defaultValue: 50,
  );

  static final mediaBarOverlayColor = Preference(
    key: 'mediaBarOverlayColor',
    defaultValue: 'gray',
  );

  static final mediaBarAutoAdvance = Preference(
    key: 'mediaBarAutoAdvance',
    defaultValue: true,
  );

  static final mediaBarIntervalMs = Preference(
    key: 'mediaBarIntervalMs',
    defaultValue: 10000,
  );

  /// Shows the top half of the first home row over the bottom of the media
  /// bar on TV and desktop.
  static final mediaBarRowPeek = Preference(
    key: 'mediaBarRowPeek',
    defaultValue: false,
  );

  static final mediaBarTrailerPreview = Preference(
    key: 'mediaBarTrailerPreview',
    defaultValue: false,
  );

  static final mediaBarTrailerAudio = Preference(
    key: 'mediaBarTrailerAudio',
    defaultValue: false,
  );

  /// How loud media bar trailers play, 0 to 100.
  static final trailerVolume = Preference(
    key: 'trailerVolume',
    defaultValue: 100,
  );

  static final mediaBarTrailerCaptions = Preference(
    key: 'mediaBarTrailerCaptions',
    defaultValue: false,
  );

  static final mediaBarLibraryIds = Preference(
    key: 'mediaBarLibraryIds',
    defaultValue: '',
  );

  static final mediaBarCollectionIds = Preference(
    key: 'mediaBarCollectionIds',
    defaultValue: '',
  );

  static final mediaBarExcludedGenres = Preference(
    key: 'mediaBarExcludedGenres',
    defaultValue: '',
  );

  /// The outside lists the media bar also draws from, by the id each one's
  /// home row has.
  static final mediaBarExternalLists = Preference(
    key: 'mediaBarExternalLists',
    defaultValue: '',
  );

  static final episodePreviewEnabled = Preference(
    key: 'episodePreviewEnabled',
    defaultValue: false,
  );

  static final mediaPreviewMode = Preference(
    key: 'mediaPreviewMode',
    defaultValue: mediaPreviewMedia,
  );

  /// The preview a focused home card plays, off when the switch is off.
  String resolveMediaPreviewMode() {
    if (!get(episodePreviewEnabled)) return mediaPreviewOff;
    return get(mediaPreviewMode) == mediaPreviewTrailer
        ? mediaPreviewTrailer
        : mediaPreviewMedia;
  }

  /// Brings the stored mode in line with the switch, so the picker shows what
  /// plays. An app that only knows the switch can flip it on its own, and
  /// settings from before the mode existed only have the switch.
  Future<void> reconcileMediaPreviewMode() async {
    final resolved = resolveMediaPreviewMode();
    if (get(mediaPreviewMode) != resolved) {
      await set(mediaPreviewMode, resolved);
    }
  }

  static final previewAudioEnabled = Preference(
    key: 'previewAudioEnabled',
    defaultValue: true,
  );

  /// How loud media previews on cards play, 0 to 100.
  static final previewVolume = Preference(
    key: 'previewVolume',
    defaultValue: 100,
  );
  static final homeRowsUniversalOverride = Preference(
    key: 'homeRowsUniversalOverride',
    defaultValue: false,
  );

  static final homeRowsUniversalImageType = EnumPreference(
    key: 'homeRowsUniversalImageType',
    defaultValue: ImageType.thumb,
    values: ImageType.values,
  );

  static EnumPreference<ImageType> homeRowImageType(
    HomeSectionType sectionType,
  ) => EnumPreference(
    key: 'homeRowImageType_${sectionType.serializedName}',
    defaultValue: homeRowsDefaultImageType(sectionType),
    values: ImageType.values,
  );

  static final detailsBackgroundBlurAmount = Preference(
    key: 'detailsBackgroundBlurAmount',
    defaultValue: 10,
  );

  static final browsingBackgroundBlurAmount = Preference(
    key: 'browsingBackgroundBlurAmount',
    defaultValue: 10,
  );
  static final enableAdditionalRatings = Preference(
    key: 'enableAdditionalRatings',
    defaultValue: false,
  );

  static final mdblistApiKey = Preference(
    key: 'mdblistApiKey',
    defaultValue: '',
  );

  static final enableEpisodeRatings = Preference(
    key: 'enableEpisodeRatings',
    defaultValue: true,
  );

  static final personalRatingStyle = EnumPreference(
    key: 'pref_personal_rating_style',
    values: PersonalRatingStyle.values,
    defaultValue: PersonalRatingStyle.thumbs,
  );

  static final personalRatingIntervals = Preference<int>(
    key: 'pref_personal_rating_intervals',
    defaultValue: 11,
  );

  static final tmdbApiKey = Preference(key: 'tmdbApiKey', defaultValue: '');

  static final showRatingLabels = Preference(
    key: 'showRatingLabels',
    defaultValue: true,
  );

  static final showRatingBadges = Preference(
    key: 'showRatingBadges',
    defaultValue: false,
  );

  static final enabledRatings = Preference(
    key: 'enabledRatings',
    defaultValue: 'stars,imdb,tmdb,tomatoes,metacritic',
  );

  static final homeRowsEnableAdditionalRatings = Preference(
    key: 'homeRowsEnableAdditionalRatings',
    defaultValue: false,
  );

  static final homeRowsEnabledRatings = Preference(
    key: 'homeRowsEnabledRatings',
    defaultValue: 'stars,imdb,tmdb,tomatoes,metacritic',
  );

  static final homeRowsEnableEpisodeRatings = Preference(
    key: 'homeRowsEnableEpisodeRatings',
    defaultValue: true,
  );

  // Off unlike the Details Page one, so the home info area stays compact.
  static final homeRowsShowRatingLabels = Preference(
    key: 'homeRowsShowRatingLabels',
    defaultValue: false,
  );

  static final homeRowsShowRatingBadges = Preference(
    key: 'homeRowsShowRatingBadges',
    defaultValue: true,
  );

  static final mediaBarEnableAdditionalRatings = Preference(
    key: 'mediaBarEnableAdditionalRatings',
    defaultValue: false,
  );

  static final mediaBarEnabledRatings = Preference(
    key: 'mediaBarEnabledRatings',
    defaultValue: 'stars,imdb,tmdb,tomatoes,metacritic',
  );

  static final mediaBarShowRatingLabels = Preference(
    key: 'mediaBarShowRatingLabels',
    defaultValue: true,
  );

  static final mediaBarShowRatingBadges = Preference(
    key: 'mediaBarShowRatingBadges',
    defaultValue: true,
  );

  /// The Details Page set, which every surface without its own set follows.
  static final detailsRatings = RatingSettings(
    additionalRatings: enableAdditionalRatings,
    sources: enabledRatings,
    episodeRatings: enableEpisodeRatings,
    labels: showRatingLabels,
    badges: showRatingBadges,
  );

  static final homeRowsRatings = RatingSettings(
    additionalRatings: homeRowsEnableAdditionalRatings,
    sources: homeRowsEnabledRatings,
    episodeRatings: homeRowsEnableEpisodeRatings,
    labels: homeRowsShowRatingLabels,
    badges: homeRowsShowRatingBadges,
  );

  // The media bar only shows movies and series, so it has no episode switch.
  static final mediaBarRatings = RatingSettings(
    additionalRatings: mediaBarEnableAdditionalRatings,
    sources: mediaBarEnabledRatings,
    labels: mediaBarShowRatingLabels,
    badges: mediaBarShowRatingBadges,
  );

  /// Content ratings the viewer has blocked, as an upper cased CSV. Blocked
  /// means hidden from every list and refused on open and on play, not just
  /// filtered out of the home rows. Scoped but deliberately not synced: a
  /// parent locking down the child's TV hasn't asked for their own phone to be
  /// locked down too.
  static final blockedParentalRatings = Preference(
    key: 'blocked_ratings',
    defaultValue: '',
  );

  /// Series last seen carrying a blocked rating, as a CSV of ids.
  ///
  /// An episode usually carries no rating while its series does, so the gate
  /// looks the series up. A refusal a dropped connection can undo isn't a
  /// refusal, so a series that was once blocked stays blocked until a lookup
  /// succeeds and says otherwise.
  static final blockedSeriesIds = Preference(
    key: 'blocked_series_ids',
    defaultValue: '',
  );

  static final homeSectionsJson = Preference(
    key: 'home_sections_config',
    defaultValue: '',
  );

  static final lastExternalRowsRefreshTime = Preference(
    key: 'last_external_rows_refresh_time',
    defaultValue: 0,
  );

  static final imdbTop250MoviesEnabled = Preference(
    key: 'imdb_top_250_movies_enabled',
    defaultValue: false,
  );

  static final imdbTop250TvShowsEnabled = Preference(
    key: 'imdb_top_250_tv_shows_enabled',
    defaultValue: false,
  );

  static final imdbMostPopularMoviesEnabled = Preference(
    key: 'imdb_most_popular_movies_enabled',
    defaultValue: false,
  );

  static final imdbMostPopularTvShowsEnabled = Preference(
    key: 'imdb_most_popular_tv_shows_enabled',
    defaultValue: false,
  );

  static final imdbLowestRatedMoviesEnabled = Preference(
    key: 'imdb_lowest_rated_movies_enabled',
    defaultValue: false,
  );

  static final tmdbPopularMoviesEnabled = Preference(
    key: 'tmdb_popular_movies_enabled',
    defaultValue: false,
  );

  static final tmdbTopRatedMoviesEnabled = Preference(
    key: 'tmdb_top_rated_movies_enabled',
    defaultValue: false,
  );

  static final tmdbNowPlayingMoviesEnabled = Preference(
    key: 'tmdb_now_playing_movies_enabled',
    defaultValue: false,
  );

  static final tmdbUpcomingMoviesEnabled = Preference(
    key: 'tmdb_upcoming_movies_enabled',
    defaultValue: false,
  );

  static final tmdbPopularTvEnabled = Preference(
    key: 'tmdb_popular_tv_enabled',
    defaultValue: false,
  );

  static final tmdbTopRatedTvEnabled = Preference(
    key: 'tmdb_top_rated_tv_enabled',
    defaultValue: false,
  );

  static final tmdbAiringTodayTvEnabled = Preference(
    key: 'tmdb_airing_today_tv_enabled',
    defaultValue: false,
  );

  static final tmdbOnTheAirTvEnabled = Preference(
    key: 'tmdb_on_the_air_tv_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingMovieDailyEnabled = Preference(
    key: 'tmdb_trending_movie_daily_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingMovieWeeklyEnabled = Preference(
    key: 'tmdb_trending_movie_weekly_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingTvDailyEnabled = Preference(
    key: 'tmdb_trending_tv_daily_enabled',
    defaultValue: false,
  );

  static final tmdbTrendingTvWeeklyEnabled = Preference(
    key: 'tmdb_trending_tv_weekly_enabled',
    defaultValue: false,
  );

  static final mdblistWatchingNowEnabled = Preference<bool>(
    key: 'mdblistWatchingNowEnabled',
    defaultValue: false,
  );

  static final tmdbTrendingAllWeeklyEnabled = Preference(
    key: 'tmdb_trending_all_weekly_enabled',
    defaultValue: false,
  );

  /// Every TMDB home section, against its old switch, which older app versions
  /// still read.
  static final Map<HomeSectionType, Preference<bool>> tmdbSectionEnabled = {
    HomeSectionType.tmdbPopularMovies: tmdbPopularMoviesEnabled,
    HomeSectionType.tmdbTopRatedMovies: tmdbTopRatedMoviesEnabled,
    HomeSectionType.tmdbNowPlayingMovies: tmdbNowPlayingMoviesEnabled,
    HomeSectionType.tmdbUpcomingMovies: tmdbUpcomingMoviesEnabled,
    HomeSectionType.tmdbPopularTv: tmdbPopularTvEnabled,
    HomeSectionType.tmdbTopRatedTv: tmdbTopRatedTvEnabled,
    HomeSectionType.tmdbAiringTodayTv: tmdbAiringTodayTvEnabled,
    HomeSectionType.tmdbOnTheAirTv: tmdbOnTheAirTvEnabled,
    HomeSectionType.tmdbTrendingMovieDaily: tmdbTrendingMovieDailyEnabled,
    HomeSectionType.tmdbTrendingMovieWeekly: tmdbTrendingMovieWeeklyEnabled,
    HomeSectionType.tmdbTrendingTvDaily: tmdbTrendingTvDailyEnabled,
    HomeSectionType.tmdbTrendingTvWeekly: tmdbTrendingTvWeeklyEnabled,
    HomeSectionType.tmdbTrendingAllWeekly: tmdbTrendingAllWeeklyEnabled,
  };

  /// Whether [type] is one of the TMDB sections.
  static bool isTmdbSectionType(HomeSectionType type) =>
      tmdbSectionEnabled.containsKey(type);

  static final enableRadarrCalendar = Preference(
    key: 'enable_radarr_calendar',
    defaultValue: false,
  );

  static final enableSonarrCalendar = Preference(
    key: 'enable_sonarr_calendar',
    defaultValue: false,
  );

  static final radarrCalendarShowCinema = Preference(
    key: 'radarr_calendar_show_cinema',
    defaultValue: true,
  );

  static final radarrCalendarShowDigital = Preference(
    key: 'radarr_calendar_show_digital',
    defaultValue: true,
  );

  static final radarrCalendarShowPhysical = Preference(
    key: 'radarr_calendar_show_physical',
    defaultValue: true,
  );

  static final radarrCalendarShowDate = Preference(
    key: 'radarr_calendar_show_date',
    defaultValue: true,
  );

  static final sonarrCalendarShowDate = Preference(
    key: 'sonarr_calendar_show_date',
    defaultValue: true,
  );

  static final sonarrCalendarShowEpisodeInfo = Preference(
    key: 'sonarr_calendar_show_episode_info',
    defaultValue: true,
  );

  /// Radarr and Sonarr also list what they already downloaded, which is on the
  /// server and not upcoming.
  static final radarrCalendarHideDownloaded = Preference(
    key: 'radarr_calendar_hide_downloaded',
    defaultValue: true,
  );

  static final sonarrCalendarHideDownloaded = Preference(
    key: 'sonarr_calendar_hide_downloaded',
    defaultValue: true,
  );

  static final showCalendarButton = Preference(
    key: 'pref_show_calendar_button',
    defaultValue: true,
  );

  static final calendarStyle = EnumPreference(
    key: 'pref_calendar_style',
    defaultValue: CalendarStyle.agenda,
    values: CalendarStyle.values,
  );

  static final calendarWeekStart = EnumPreference(
    key: 'pref_calendar_week_start',
    defaultValue: CalendarWeekStart.locale,
    values: CalendarWeekStart.values,
  );

  static final calendarScope = EnumPreference(
    key: 'pref_calendar_scope',
    defaultValue: CalendarScope.everything,
    values: CalendarScope.values,
  );

  static final calendarShowEpisodes = Preference(
    key: 'pref_calendar_show_episodes',
    defaultValue: true,
  );

  static final calendarShowMovies = Preference(
    key: 'pref_calendar_show_movies',
    defaultValue: true,
  );

  /// Comma separated library ids. Empty means every library.
  static final calendarLibraryIds = Preference(
    key: 'pref_calendar_libraries',
    defaultValue: '',
  );

  static final calendarIncludeUnmonitored = Preference(
    key: 'pref_calendar_unmonitored',
    defaultValue: false,
  );

  static final calendarShowSpecials = Preference(
    key: 'pref_calendar_specials',
    defaultValue: false,
  );

  static final calendarShowBadges = Preference(
    key: 'pref_calendar_badges',
    defaultValue: true,
  );

  static final calendarColorBy = EnumPreference(
    key: 'pref_calendar_color_by',
    defaultValue: CalendarColorBy.type,
    values: CalendarColorBy.values,
  );

  static final calendarImageType = EnumPreference(
    key: 'pref_calendar_image_type',
    defaultValue: CalendarImageType.poster,
    values: CalendarImageType.values,
  );

  static final calendarSpoilerSafe = Preference(
    key: 'pref_calendar_spoiler_safe',
    defaultValue: false,
  );

  static final calendarSelectAction = EnumPreference(
    key: 'pref_calendar_select_action',
    defaultValue: CalendarSelectAction.details,
    values: CalendarSelectAction.values,
  );

  static final calendarRequestButton = Preference(
    key: 'pref_calendar_request_button',
    defaultValue: true,
  );

  static final calendarReminders = Preference(
    key: 'pref_calendar_reminders',
    defaultValue: true,
  );

  static final calendarRowSeeAll = Preference(
    key: 'pref_calendar_row_see_all',
    defaultValue: true,
  );

  static final showNextAirDate = Preference(
    key: 'pref_show_next_air_date',
    defaultValue: true,
  );

  static final lastRadarrCalendarFetchTime = Preference(
    key: 'last_radarr_calendar_fetch_time',
    defaultValue: 0,
  );

  static final lastSonarrCalendarFetchTime = Preference(
    key: 'last_sonarr_calendar_fetch_time',
    defaultValue: 0,
  );

  static final mergeRadarrSonarrCalendars = Preference(
    key: 'merge_radarr_sonarr_calendars',
    defaultValue: false,
  );

  static final recentlyReleasedSeriesType = EnumPreference(
    key: 'recently_released_series_type',
    defaultValue: RecentlyReleasedSeriesType.series,
    values: RecentlyReleasedSeriesType.values,
  );

  String? _parsedHomeSectionsJson;
  List<HomeSectionConfig> _parsedHomeSections = const [];

  List<HomeSectionConfig> get homeSectionsConfig {
    final json = get(homeSectionsJson);
    // Home reads this for every row it lays out, so only parse it again when
    // the saved layout changes.
    if (json != _parsedHomeSectionsJson) {
      _parsedHomeSections = List.unmodifiable(
        HomeSectionConfig.fromJsonString(json),
      );
      _parsedHomeSectionsJson = json;
    }
    return _parsedHomeSections;
  }

  Future<void> setHomeSectionsConfig(List<HomeSectionConfig> configs) =>
      set(homeSectionsJson, HomeSectionConfig.toJsonString(configs));

  List<HomeSectionType> get activeHomeSections => activeHomeSectionConfigs
      .where((c) => c.isBuiltin && c.type != HomeSectionType.none)
      .map((c) => c.type)
      .toList();

  /// Ordered list of all enabled section configs (builtin + plugin dynamic).
  /// Built-in `none` entries are filtered out.
  List<HomeSectionConfig> get activeHomeSectionConfigs {
    final enabled = homeSectionsConfig.where((c) => c.enabled).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return _forKidsMode(
      enabled
          .where((c) => c.isPluginDynamic || c.type != HomeSectionType.none)
          .toList(),
    );
  }

  /// The only rows Kids Mode leaves standing: what arrived lately and what is
  /// part way through being watched.
  ///
  /// An allow list rather than a block list, so a row added later stays hidden
  /// until someone decides a child should see it. Everything else pulls from
  /// somewhere this mode can't vouch for, whether that's a request queue or an
  /// outside catalog no parental rating reaches.
  ///
  /// Carrying on with something is worth the caveat it brings: these two read
  /// the account's own history, so anything an adult started on the same
  /// account turns up here too. Blocked ratings are what hold that back, and
  /// they're set apart from this mode.
  static const _kidsModeAllowedSections = <HomeSectionType>{
    HomeSectionType.latestMedia,
    HomeSectionType.resume,
    HomeSectionType.nextUp,
  };

  /// Applied on read rather than by rewriting the saved config, so turning
  /// Kids Mode off gives the user their own layout back untouched.
  List<HomeSectionConfig> _forKidsMode(List<HomeSectionConfig> configs) {
    if (!get(kidsModeEnabled)) return configs;

    // Plugin rows go too. A plugin renders whatever it was handed, which is
    // not something this mode is in any position to vouch for.
    return configs
        .where(
          (c) =>
              !c.isPluginDynamic && _kidsModeAllowedSections.contains(c.type),
        )
        .toList();
  }

  static final themeMusicEnabled = Preference(
    key: 'themeMusicEnabled',
    defaultValue: false,
  );

  static final themeMusicVolume = Preference(
    key: 'themeMusicVolume',
    defaultValue: 30,
  );

  // Desktop player volume in percent, independent of the OS volume, up to
  // maxPlayerVolume. Persisted so playback resumes at the last level instead
  // of jumping to max.
  static final playerVolume = Preference(
    key: 'player_volume',
    defaultValue: 100.0,
  );

  static final themeMusicOnHomeRows = Preference(
    key: 'themeMusicOnHomeRows',
    defaultValue: false,
  );
  static final themeMusicLoop = Preference(
    key: 'themeMusicLoop',
    defaultValue: true,
  );
  static final liveTvDirectPlayEnabled = Preference(
    key: 'pref_live_direct',
    defaultValue: false,
  );
  /// The Watch Parties master switch. The key keeps its SyncPlay name.
  static final syncPlayEnabled = Preference(
    key: 'pref_syncplay_enabled',
    defaultValue: true,
  );

  /// What a Jellyfin user starts: `moonbase` or `syncplay`. Rooms of both
  /// kinds can be joined either way.
  static final watchPartyService = EnumPreference(
    key: 'pref_watch_party_service',
    defaultValue: WatchPartyServiceChoice.moonbase,
    values: WatchPartyServiceChoice.values,
  );

  static final watchPartyChatOverlay = Preference(
    key: 'pref_watch_party_chat_overlay',
    defaultValue: true,
  );

  /// In-app banners when someone on the server starts a party. Opt-in.
  static final watchPartyAlerts = Preference(
    key: 'pref_watch_party_alerts',
    defaultValue: false,
  );

  static final syncPlayEnableSyncCorrection = Preference(
    key: 'syncplay_enable_sync_correction',
    defaultValue: true,
  );

  static final syncPlayUseSpeedToSync = Preference(
    key: 'syncplay_use_speed_to_sync',
    defaultValue: true,
  );

  static final syncPlayUseSkipToSync = Preference(
    key: 'syncplay_use_skip_to_sync',
    defaultValue: true,
  );

  static final syncPlayMinDelaySpeedToSync = Preference(
    key: 'syncplay_min_delay_speed_to_sync',
    defaultValue: 100.0,
  );

  static final syncPlayMaxDelaySpeedToSync = Preference(
    key: 'syncplay_max_delay_speed_to_sync',
    defaultValue: 5000.0,
  );

  static final syncPlaySpeedToSyncDuration = Preference(
    key: 'syncplay_speed_to_sync_duration',
    defaultValue: 1000.0,
  );

  static final syncPlayMinDelaySkipToSync = Preference(
    key: 'syncplay_min_delay_skip_to_sync',
    defaultValue: 2000.0,
  );

  static final syncPlayExtraTimeOffset = Preference(
    key: 'syncplay_extra_time_offset',
    defaultValue: 0.0,
  );

  /// How much of a phone's screen the settings sheet covered when it was last
  /// let go with its list showing.
  static final settingsSheetShare = Preference(
    key: 'pref_settings_sheet_share',
    defaultValue: 0.52,
  );

  static final pluginSyncEnabled = Preference(
    key: 'pref_plugin_sync_enabled',
    defaultValue: false,
  );

  /// The settings profile this device pulls from and pushes to. Empty follows
  /// the device's own profile.
  static final pluginSyncProfile = Preference(
    key: 'pref_plugin_sync_profile',
    defaultValue: '',
  );

  /// Where Moonbase runs for a Plex server, as the user typed it. Empty means
  /// next to the Plex server (`plexMoonbaseDefault`).
  static Preference<String> moonbaseUrlForServer(String serverId) =>
      Preference(key: 'pref_moonbase_url_$serverId', defaultValue: '');

  /// A Plex user's Library Visibility and Library Order, as JSON, since Plex
  /// has nowhere to keep them. Empty until the user saves one.
  static Preference<String> plexUserConfiguration(
    String serverId,
    String userId,
  ) => Preference(
    key: 'pref_plex_user_configuration_${serverId}_$userId',
    defaultValue: '',
  );

  static Preference<bool> pluginSyncInitializedForServer(String serverKey) =>
      Preference(
        key: 'pref_plugin_sync_initialized_$serverKey',
        defaultValue: false,
      );

  static Preference<bool> pluginMissingOnServer(String serverKey) =>
      Preference(
        key: 'pref_plugin_missing_$serverKey',
        defaultValue: false,
      );

  /// How far through the first-run setup this server and user have been taken.
  ///
  /// A version rather than a flag, so a release that adds a step can show only
  /// the new one instead of asking everything again. Kept per server and user
  /// because a second server is a fresh set of libraries worth arranging, and
  /// kept out of the synced fields so a new device asks rather than inheriting
  /// somebody else's answer.
  static Preference<int> setupWizardVersionForServer(String serverKey) =>
      Preference(
        key: 'pref_setup_wizard_version_$serverKey',
        defaultValue: 0,
      );

  /// Bumped only when a release adds a step that earns its place. Everything
  /// already answered stays answered.
  static const setupWizardVersion = 1;

  /// Synced across TV builds; Apple TV ignores it, see [shouldConfirmExit].
  static final confirmExit = Preference(
    key: 'confirm_exit',
    defaultValue: true,
  );

  /// Whether leaving the app should ask first. Never on Apple TV.
  bool get shouldConfirmExit =>
      !PlatformDetection.isAppleTV && get(UserPreferences.confirmExit);

  static final remoteMediaNotification = Preference(
    key: 'remote_media_notification',
    defaultValue: false,
  );

  static final updateNotificationsEnabled = Preference(
    key: 'update_notifications_enabled',
    defaultValue: true,
  );

  static final seasonalSurprise = Preference(
    key: 'seasonal_surprise',
    defaultValue: seasonalNone,
  );

  static final seasonalDensity = Preference(
    key: 'seasonal_density',
    defaultValue: seasonalDensityNormal,
  );

  static final seasonalFollower = Preference(
    key: 'seasonal_follower',
    defaultValue: true,
  );

  static final seasonalRowEnabled = Preference(
    key: 'seasonal_row_enabled',
    defaultValue: false,
  );

  static final seasonalRowCountry = Preference(
    key: 'seasonal_row_country',
    defaultValue: seasonalRowCountryAuto,
  );

  /// Holiday ids the viewer switched off, comma separated.
  static final seasonalRowHiddenHolidays = Preference(
    key: 'seasonal_row_hidden_holidays',
    defaultValue: '',
  );

  static final seasonalRowAllYear = Preference(
    key: 'seasonal_row_all_year',
    defaultValue: false,
  );

  static final loadingAnimationImage = EnumPreference(
    key: 'loading_animation_image',
    defaultValue: LoadingAnimationImage.moonfinLogo,
    values: LoadingAnimationImage.values,
  );

  static final loadingAnimationSize = EnumPreference(
    key: 'loading_animation_size',
    defaultValue: LoadingAnimationSize.medium,
    values: LoadingAnimationSize.values,
  );

  static final loadingAnimationPosition = EnumPreference(
    key: 'loading_animation_position',
    defaultValue: LoadingAnimationPosition.middle,
    values: LoadingAnimationPosition.values,
  );

  static final loadingAnimationSpeed = EnumPreference(
    key: 'loading_animation_speed',
    defaultValue: LoadingAnimationSpeed.fast,
    values: LoadingAnimationSpeed.values,
  );

  static final showLoadingAnimationText = Preference(
    key: 'show_loading_animation_text',
    defaultValue: true,
  );

  static final autoLoginUserBehavior = EnumPreference(
    key: 'pref_auto_login_behavior',
    defaultValue: UserSelectBehavior.lastUser,
    values: UserSelectBehavior.values,
  );

  static final autoLoginServerId = Preference(
    key: 'pref_auto_login_server_id',
    defaultValue: '',
  );

  static final autoLoginUserId = Preference(
    key: 'pref_auto_login_user_id',
    defaultValue: '',
  );

  static final lastServerId = Preference(
    key: 'pref_last_server_id',
    defaultValue: '',
  );

  static final lastUserId = Preference(
    key: 'pref_last_user_id',
    defaultValue: '',
  );

  static final alwaysAuthenticate = Preference(
    key: 'pref_always_authenticate',
    defaultValue: false,
  );
  static final liveTvChannelSortBy = EnumPreference(
    key: 'live_tv_channel_sort_by',
    defaultValue: ChannelSortBy.number,
    values: ChannelSortBy.values,
  );

  /// Last Live TV channel watched on this server/account. Channel IDs are
  /// scoped to the active server and user, so this preference is scoped too.
  static final liveTvLastChannelId = Preference(
    key: 'live_tv_last_channel_id',
    defaultValue: '',
  );

  /// Mine or Everyone on the Live TV Recordings screen: '' until the user has
  /// chosen, then 'mine' or 'everyone'. Scoped per server and user.
  static const recordingsScope = Preference<String>(
    key: 'pref_livetv_recordings_scope',
    defaultValue: '',
  );

  static EnumPreference<LibrarySortBy> librarySortBy(String libraryId) =>
      EnumPreference(
        key: 'library_sort_by_$libraryId',
        defaultValue: LibrarySortBy.name,
        values: LibrarySortBy.values,
      );

  static EnumPreference<SortDirection> librarySortDirection(String libraryId) =>
      EnumPreference(
        key: 'library_sort_dir_$libraryId',
        defaultValue: SortDirection.ascending,
        values: SortDirection.values,
      );

  static EnumPreference<PlayedStatusFilter> libraryPlayedFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_played_filter_$libraryId',
    defaultValue: PlayedStatusFilter.all,
    values: PlayedStatusFilter.values,
  );

  static EnumPreference<LikedStatusFilter> libraryLikedFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_liked_filter_$libraryId',
    defaultValue: LikedStatusFilter.all,
    values: LikedStatusFilter.values,
  );

  static EnumPreference<SeriesStatusFilter> librarySeriesFilter(
    String libraryId,
  ) => EnumPreference(
    key: 'library_series_filter_$libraryId',
    defaultValue: SeriesStatusFilter.all,
    values: SeriesStatusFilter.values,
  );

  static Preference<bool> libraryFavoriteFilter(String libraryId) =>
      Preference(key: 'library_fav_filter_$libraryId', defaultValue: false);

  /// The multi choice filters, each held as the selected enum names or the
  /// selected facet values so a library reopens the way it was left.
  static Preference<List<String>> libraryFeatureFilters(String libraryId) =>
      Preference(
        key: 'library_feature_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryVideoQualityFilters(
    String libraryId,
  ) => Preference(
    key: 'library_video_quality_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> libraryVideoSourceFilters(String libraryId) =>
      Preference(
        key: 'library_video_source_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryGenreFilters(String libraryId) =>
      Preference(
        key: 'library_genre_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryOfficialRatingFilters(
    String libraryId,
  ) => Preference(
    key: 'library_official_rating_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> libraryTagFilters(String libraryId) =>
      Preference(key: 'library_tag_filters_$libraryId', defaultValue: const []);

  static Preference<List<String>> libraryYearFilters(String libraryId) =>
      Preference(
        key: 'library_year_filters_$libraryId',
        defaultValue: const [],
      );

  static Preference<List<String>> libraryAudioLanguageFilters(
    String libraryId,
  ) => Preference(
    key: 'library_audio_language_filters_$libraryId',
    defaultValue: const [],
  );

  static Preference<List<String>> librarySubtitleLanguageFilters(
    String libraryId,
  ) => Preference(
    key: 'library_subtitle_language_filters_$libraryId',
    defaultValue: const [],
  );

  static EnumPreference<ImageType> libraryImageType(String libraryId) =>
      EnumPreference(
        key: 'library_image_type_$libraryId',
        defaultValue: ImageType.poster,
        values: ImageType.values,
      );

  static EnumPreference<LibraryScrollDirection> libraryScrollDirection(
    String libraryId,
  ) => EnumPreference(
    key: 'library_scroll_dir_$libraryId',
    defaultValue: LibraryScrollDirection.vertical,
    values: LibraryScrollDirection.values,
  );

  static EnumPreference<LibraryGroupBy> libraryGroupBy(
    String libraryId,
  ) => EnumPreference(
    key: 'library_group_by_$libraryId',
    defaultValue: LibraryGroupBy.none,
    values: LibraryGroupBy.values,
  );

  /// Only written once someone picks it, since the default depends on the
  /// library's type.
  static Preference<bool> libraryFolderView(String libraryId) =>
      Preference(key: 'library_folder_view_$libraryId', defaultValue: false);

  static final allGenresImageType = EnumPreference(
    key: 'all_genres_image_type',
    defaultValue: ImageType.thumb,
    values: ImageType.values,
  );

  /// The tab the Favorites page opens on. It stays at all until one is picked.
  static final lastFavoritesTab = EnumPreference(
    key: 'favorites_last_tab',
    defaultValue: FavoriteTypeFilter.all,
    values: FavoriteTypeFilter.values,
  );

  static final defaultFavoritesFilter = Preference(
    key: 'defaultFavoritesFilter',
    defaultValue: '',
  );

  static final seerrEnabled = Preference(
    key: 'seerr_enabled',
    defaultValue: false,
  );

  static final seerrShowMissingCollectionItems = Preference(
    key: 'seerrShowMissingCollectionItems',
    defaultValue: true,
  );

  static final defaultDownloadQuality = Preference(
    key: 'download_default_quality',
    defaultValue: 'original',
  );

  static final downloadWifiOnly = Preference(
    key: 'download_wifi_only',
    defaultValue: false,
  );

  /// Master switch for auto-download subscriptions. Off pauses every
  /// subscription without forgetting it.
  static final autoDownloadEnabled = Preference(
    key: 'auto_download_enabled',
    defaultValue: true,
  );

  /// Smart downloads: finishing an episode of a series, streamed or
  /// downloaded, downloads the next ones, and a downloaded episode is
  /// deleted once watched.
  static final smartDownloadsEnabled = Preference(
    key: 'smart_downloads_enabled',
    defaultValue: false,
  );

  /// How many unwatched episodes smart downloads keeps downloaded after the
  /// furthest one watched.
  static final smartDownloadsKeepReady = Preference(
    key: 'smart_downloads_keep_ready',
    defaultValue: 1,
  );

  /// ISO time smart downloads was turned on; only watches after it count,
  /// so turning it on doesn't act on the whole watch history. Empty while
  /// off. Written by AutoDownloadService.
  static final smartDownloadsEnabledAt = Preference(
    key: 'smart_downloads_enabled_at',
    defaultValue: '',
  );

  /// ISO time of the latest finished episode a check has acted on, so each
  /// one tops its series up once. Written by AutoDownloadService.
  static final smartDownloadsPlayedSince = Preference(
    key: 'smart_downloads_played_since',
    defaultValue: '',
  );

  /// The episodes to keep ready the last check filled series up to, so
  /// raising it tops up the series being watched without waiting for their
  /// next watch. 0 while off, read as 1. Written by AutoDownloadService.
  static final smartDownloadsAppliedKeepReady = Preference(
    key: 'smart_downloads_applied_keep_ready',
    defaultValue: 0,
  );

  /// How many unwatched episodes a subscription keeps downloaded or in
  /// flight at once. 0 means no cap.
  static final autoDownloadKeepUnwatched = Preference(
    key: 'auto_download_keep_unwatched',
    defaultValue: 3,
  );

  /// Hours after an auto-downloaded episode was watched before it is
  /// deleted: 0 right away, -1 never.
  static final autoDownloadDeleteAfterHours = Preference(
    key: 'auto_download_delete_after_hours',
    defaultValue: -1,
  );

  /// Let the OS wake the app in the background to run subscription checks
  /// (iOS Background App Refresh).
  static final autoDownloadBackgroundRefresh = Preference(
    key: 'auto_download_background_refresh',
    defaultValue: true,
  );

  /// JSON summary of the most recent subscription check, for the settings
  /// screen. Written by AutoDownloadService.
  static final autoDownloadLastRun = Preference(
    key: 'auto_download_last_run',
    defaultValue: '',
  );

  /// Whether the "not enough storage" notice is out: set when a check
  /// first holds episodes back, cleared by a check that fits everything,
  /// so a full phone is announced once rather than every few hours.
  /// Written by AutoDownloadService.
  static final autoDownloadStorageNoticeShown = Preference(
    key: 'auto_download_storage_notice_shown',
    defaultValue: false,
  );

  // JSON-encoded list of server base URLs whose TLS certificate the native
  // download engine rejected (typically self-signed). Downloads for these
  // servers run on the legacy in-process engine, which accepts any cert.
  static final legacyDownloadEngineServers = Preference(
    key: 'download_legacy_engine_servers',
    defaultValue: '',
  );

  static final downloadStorageLimitMb = Preference(
    key: 'download_storage_limit_mb',
    defaultValue: 0,
  );

  /// Hours after an episode or movie the user downloaded by hand was watched
  /// before it is removed: 0 right away, -1 never, [removeWatchedAsk] asks
  /// once one is played to the end from its file. Smart downloads and
  /// followed series remove what they queued by their own settings. One
  /// setting for the device, like the downloads themselves.
  static final downloadRemoveWatchedAfterHours = Preference(
    key: 'download_remove_watched_after_hours',
    defaultValue: -1,
  );

  /// [downloadRemoveWatchedAfterHours] value that deletes nothing on its own
  /// but asks, once a download is played to the end, whether to delete it.
  static const removeWatchedAsk = -2;

  /// When the remove-watched setting was last turned on. Only what is watched
  /// after it is removed, so turning it on never empties the downloads the
  /// user already watched and kept.
  static final downloadRemoveWatchedSince = Preference(
    key: 'download_remove_watched_since',
    defaultValue: '',
  );

  /// Sets the remove-watched delay, stamping when it was turned on.
  Future<void> setRemoveWatchedAfterHours(int hours) async {
    final wasOff = get(downloadRemoveWatchedAfterHours) < 0;
    if (wasOff && hours >= 0) {
      await set(
        downloadRemoveWatchedSince,
        DateTime.now().toUtc().toIso8601String(),
      );
    }
    await set(downloadRemoveWatchedAfterHours, hours);
  }

  /// Downloads the remove-watched rules leave alone, as `serverId:itemId`
  /// entries. A series id keeps all of its episodes. Per server like the
  /// downloads, not per account.
  static final downloadKeptIds = Preference<List<String>>(
    key: 'download_kept_ids',
    defaultValue: const [],
  );

  static String _downloadKeptKey(String serverId, String itemId) =>
      '$serverId:$itemId';

  /// The kept item and series ids of [serverId].
  Set<String> downloadKeptIdsFor(String serverId) {
    final prefix = '$serverId:';
    return {
      for (final key in get(downloadKeptIds))
        if (key.startsWith(prefix)) key.substring(prefix.length),
    };
  }

  bool isDownloadKept(String serverId, String itemId) =>
      get(downloadKeptIds).contains(_downloadKeptKey(serverId, itemId));

  Future<void> setDownloadKept(
    String serverId,
    String itemId, {
    required bool keep,
  }) async {
    final keys = get(downloadKeptIds).toSet();
    final key = _downloadKeptKey(serverId, itemId);
    final changed = keep ? keys.add(key) : keys.remove(key);
    if (changed) await set(downloadKeptIds, keys.toList()..sort());
  }

  /// Drops [itemId] of [serverId] from the Keep list once its download is
  /// deleted, so the list does not outgrow what is on disk.
  Future<void> forgetDownloadKept(String serverId, String itemId) =>
      setDownloadKept(serverId, itemId, keep: false);

  static final downloadConcurrentCount = Preference(
    key: 'download_concurrent_count',
    defaultValue: 2,
  );

  /// The user's download concurrency, clamped to the supported range. The
  /// app-level scheduler and the native engine's holding queue must both use
  /// this single resolver so their limits can never drift apart.
  int get effectiveDownloadConcurrentCount =>
      get(downloadConcurrentCount).clamp(1, 8).toInt();

  static final reportDownloadsAsActivity = Preference(
    key: 'download_report_as_activity',
    defaultValue: true,
  );

  // Byte budget for the on-disk image cache, in megabytes. 0 disables the
  // budget and falls back to the cache manager's object-count cap.
  static final imageCacheLimitMb = Preference(
    key: 'image_cache_limit_mb',
    defaultValue: 350,
  );

  static final customDownloadPath = Preference(
    key: 'download_custom_path',
    defaultValue: '',
  );

  // macOS only: base64 security-scoped bookmark for the custom download folder,
  // so the sandboxed app can regain write access to it across launches.
  static final customDownloadPathBookmark = Preference(
    key: 'download_custom_path_bookmark',
    defaultValue: '',
  );

  static final windowWidth = Preference(key: 'window_width', defaultValue: 0.0);

  static final windowHeight = Preference(
    key: 'window_height',
    defaultValue: 0.0,
  );

  static final windowX = Preference(key: 'window_x', defaultValue: 0.0);

  static final windowY = Preference(key: 'window_y', defaultValue: 0.0);

  static final windowFullscreen = Preference(
    key: 'window_fullscreen',
    defaultValue: false,
  );

  static final windowMaximized = Preference(
    key: 'window_maximized',
    defaultValue: false,
  );

  static final syncPlayAdvancedCorrectionEnabled = Preference(
    key: 'syncplay_advanced_correction_enabled',
    defaultValue: true,
  );

  static final displayAudioLatest = Preference(
    key: 'pref_audio_display_latest',
    defaultValue: true,
  );

  static final displayAudioLastPlayed = Preference(
    key: 'pref_audio_display_last_played',
    defaultValue: true,
  );

  static final displayAudioFavorites = Preference(
    key: 'pref_audio_display_favorites',
    defaultValue: true,
  );

  static final displayAudioPlaylists = Preference(
    key: 'pref_audio_display_playlists',
    defaultValue: true,
  );

  static final displayAudioAlbumArtists = Preference(
    key: 'pref_audio_display_album_artists',
    defaultValue: true,
  );

  static final displayAudioArtists = Preference(
    key: 'pref_audio_display_artists',
    defaultValue: true,
  );

  static final displayAudioAlbums = Preference(
    key: 'pref_audio_display_albums',
    defaultValue: true,
  );

  static final audioSortOption = Preference<String>(
    key: 'pref_audio_sort_option',
    defaultValue: 'name',
  );

  static final personPageSortOption = Preference<String>(
    key: 'pref_person_page_sort_option',
    defaultValue: 'alphabetical',
  );

  static final personPageGroupItems = Preference<bool>(
    key: 'pref_person_page_group_items',
    defaultValue: false,
  );

  SeriesTrackPreference getSeriesSubtitlePreference(String seriesId) {
    final pref = Preference(
      key: 'pref_series_subtitle_lang_$seriesId',
      defaultValue: '',
    );
    final raw = _store.get(pref);
    return SeriesTrackPreference.fromRawString(raw);
  }

  Future<void> setSeriesSubtitlePreference(
    String seriesId,
    SeriesTrackPreference pref,
  ) async {
    final key = Preference(
      key: 'pref_series_subtitle_lang_$seriesId',
      defaultValue: '',
    );
    await _store.set(key, pref.toRawString());
    notifyListeners();
  }

  SeriesTrackPreference getSeriesAudioPreference(String seriesId) {
    final pref = Preference(
      key: 'pref_series_audio_lang_$seriesId',
      defaultValue: '',
    );
    final raw = _store.get(pref);
    return SeriesTrackPreference.fromRawString(raw);
  }

  Future<void> setSeriesAudioPreference(String seriesId, SeriesTrackPreference pref) async {
    final key = Preference(
      key: 'pref_series_audio_lang_$seriesId',
      defaultValue: '',
    );
    await _store.set(key, pref.toRawString());
    notifyListeners();
  }

  int getItemSubtitleStreamIndex(String itemId) {
    final pref = Preference<int>(
      key: 'pref_item_subtitle_index_$itemId',
      defaultValue: -2,
    );
    return _store.get(pref);
  }

  Future<void> setItemSubtitleStreamIndex(String itemId, int? index) async {
    final pref = Preference<int>(
      key: 'pref_item_subtitle_index_$itemId',
      defaultValue: -2,
    );
    if (index == null) {
      await _store.delete(pref);
    } else {
      await _store.set(pref, index);
    }
    notifyListeners();
  }

  Map<String, dynamic>? getItemSecondarySubtitleSelection(String itemId) {
    final pref = Preference<String>(
      key: _itemSecondarySubtitleSelectionKey(itemId),
      defaultValue: '',
    );
    final raw = _store.get(pref);
    if (raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map ? decoded.cast<String, dynamic>() : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> setItemSecondarySubtitleSelection(
    String itemId,
    Map<String, dynamic> selection,
  ) async {
    if (itemId.trim().isEmpty) return;
    final pref = Preference<String>(
      key: _itemSecondarySubtitleSelectionKey(itemId),
      defaultValue: '',
    );
    await _store.set(pref, jsonEncode(selection));
    notifyListeners();
  }

  String _itemSecondarySubtitleSelectionKey(String itemId) {
    final suffix = _activeProfileScopeSuffix();
    return suffix == null
        ? '$_itemSecondarySubtitleSelectionPrefix$itemId'
        : '$_itemSecondarySubtitleSelectionPrefix${suffix}_$itemId';
  }

  int getItemAudioStreamIndex(String itemId) {
    final pref = Preference<int>(
      key: 'pref_item_audio_index_$itemId',
      defaultValue: -2,
    );
    return _store.get(pref);
  }

  Future<void> setItemAudioStreamIndex(String itemId, int? index) async {
    final pref = Preference<int>(
      key: 'pref_item_audio_index_$itemId',
      defaultValue: -2,
    );
    if (index == null) {
      await _store.delete(pref);
    } else {
      await _store.set(pref, index);
    }
    notifyListeners();
  }

  static final hiddenContinueWatchingItems = Preference<String>(
    key: 'hidden_continue_watching_items',
    defaultValue: '{}',
  );

  static final hiddenNextUpSeries = Preference<String>(
    key: 'hidden_next_up_series',
    defaultValue: '{}',
  );

  Map<String, String> getHiddenContinueWatchingItems() {
    try {
      final jsonStr = get(hiddenContinueWatchingItems);
      final map = jsonDecode(jsonStr) as Map;
      return map.cast<String, String>();
    } catch (_) {
      return {};
    }
  }

  Future<void> hideFromContinueWatching(String id) async {
    final items = getHiddenContinueWatchingItems();
    items[id] = DateTime.now().toUtc().toIso8601String();
    await set(hiddenContinueWatchingItems, jsonEncode(items));
  }

  Future<void> unhideFromContinueWatching(String id) async {
    final items = getHiddenContinueWatchingItems();
    if (items.remove(id) != null) {
      await set(hiddenContinueWatchingItems, jsonEncode(items));
    }
  }

  Map<String, String> getHiddenNextUpSeries() {
    try {
      final jsonStr = get(hiddenNextUpSeries);
      final map = jsonDecode(jsonStr) as Map;
      return map.cast<String, String>();
    } catch (_) {
      return {};
    }
  }

  Future<void> hideFromNextUp(String seriesId) async {
    final series = getHiddenNextUpSeries();
    series[seriesId] = DateTime.now().toUtc().toIso8601String();
    await set(hiddenNextUpSeries, jsonEncode(series));
  }

  Future<void> unhideFromNextUp(String seriesId) async {
    final series = getHiddenNextUpSeries();
    if (series.remove(seriesId) != null) {
      await set(hiddenNextUpSeries, jsonEncode(series));
    }
  }

  List<AggregatedItem> filterContinueWatching(List<AggregatedItem> items) {
    final hidden = getHiddenContinueWatchingItems();
    if (hidden.isEmpty) return items;

    final toRemove = <String>{};
    final result = <AggregatedItem>[];

    for (final item in items) {
      final id = item.id;
      final seriesId = item.seriesId;

      String? matchedKey;
      if (hidden.containsKey(id)) {
        matchedKey = id;
      } else if (seriesId != null && hidden.containsKey(seriesId)) {
        matchedKey = seriesId;
      }

      if (matchedKey != null) {
        final lastPlayedStr =
            item.rawData['UserData']?['LastPlayedDate'] as String?;
        if (lastPlayedStr != null && lastPlayedStr.isNotEmpty) {
          final lastPlayed = parseServerDate(lastPlayedStr);
          final hiddenAt = DateTime.tryParse(hidden[matchedKey]!);
          if (lastPlayed != null &&
              hiddenAt != null &&
              lastPlayed.isAfter(hiddenAt)) {
            toRemove.add(matchedKey);
            result.add(item);
            continue;
          }
        }
        continue;
      }
      result.add(item);
    }

    if (toRemove.isNotEmpty) {
      unawaited(() async {
        final current = getHiddenContinueWatchingItems();
        var changed = false;
        for (final k in toRemove) {
          if (current.remove(k) != null) {
            changed = true;
          }
        }
        if (changed) {
          await set(hiddenContinueWatchingItems, jsonEncode(current));
        }
      }());
    }

    return result;
  }

  List<AggregatedItem> filterNextUp(List<AggregatedItem> items) {
    final hidden = getHiddenNextUpSeries();
    if (hidden.isEmpty) return items;

    final toRemove = <String>{};
    final result = <AggregatedItem>[];

    for (final item in items) {
      final seriesId = item.seriesId;

      if (seriesId != null && hidden.containsKey(seriesId)) {
        final lastPlayedStr =
            item.rawData['UserData']?['LastPlayedDate'] as String?;
        if (lastPlayedStr != null && lastPlayedStr.isNotEmpty) {
          final lastPlayed = parseServerDate(lastPlayedStr);
          final hiddenAt = DateTime.tryParse(hidden[seriesId]!);
          if (lastPlayed != null &&
              hiddenAt != null &&
              lastPlayed.isAfter(hiddenAt)) {
            toRemove.add(seriesId);
            result.add(item);
            continue;
          }
        }
        continue;
      }
      result.add(item);
    }

    if (toRemove.isNotEmpty) {
      unawaited(() async {
        final current = getHiddenNextUpSeries();
        var changed = false;
        for (final k in toRemove) {
          if (current.remove(k) != null) {
            changed = true;
          }
        }
        if (changed) {
          await set(hiddenNextUpSeries, jsonEncode(current));
        }
      }());
    }

    return result;
  }
}

/// The ratings settings one surface reads.
class RatingSettings {
  const RatingSettings({
    required this.additionalRatings,
    required this.sources,
    this.episodeRatings,
    required this.labels,
    required this.badges,
  });

  final Preference<bool> additionalRatings;
  final Preference<String> sources;
  final Preference<bool>? episodeRatings;
  final Preference<bool> labels;
  final Preference<bool> badges;

  List<Preference<dynamic>> get all => [
    sources,
    additionalRatings,
    ?episodeRatings,
    labels,
    badges,
  ];
}
