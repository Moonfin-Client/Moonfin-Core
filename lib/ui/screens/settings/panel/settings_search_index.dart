part of '../settings_side_panel.dart';

/// One thing the settings search can surface: a screen or a single setting.
/// Opening a leaf lands on the screen that holds it, so [subtitle] carries the
/// breadcrumb that tells the user where they are about to go.
class _SettingsSearchEntry {
  _SettingsSearchEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onOpen,
    required String matchText,
    this.path = const [],
  }) : titleLower = title.toLowerCase(),
       haystack = matchText.toLowerCase();

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onOpen;

  /// The screen it opens, as a path from its category.
  final List<String> path;
  final String titleLower;
  final String haystack;
}

/// One source screen worth of entries. Every setting on a screen shares its
/// breadcrumb and the screen it opens, so declaring the screen once keeps
/// each setting below down to a title and a few keywords.
class _SearchSection {
  _SearchSection({
    required this.slug,
    required this.path,
    required this.icon,
    required this.open,
  });

  final String slug;

  /// Breadcrumb segments ending with this screen's own title.
  final List<String> path;
  final IconData icon;
  final VoidCallback open;

  _SettingsSearchEntry screen({List<String> keywords = const []}) =>
      _SettingsSearchEntry(
        id: slug,
        title: path.last,
        subtitle: path.length > 1
            ? path.sublist(0, path.length - 1).join(' › ')
            : '',
        icon: icon,
        onOpen: open,
        matchText: [...path, ...keywords].join(' '),
        path: path,
      );

  /// [header] is the section header the setting sits under, worth passing
  /// when a screen uses the same title twice so the results can be told apart.
  _SettingsSearchEntry leaf(
    String id,
    String title, {
    String? subtitle,
    List<String> keywords = const [],
    String? header,
  }) => _SettingsSearchEntry(
    id: '$slug.$id',
    title: title,
    subtitle: header == null
        ? path.join(' › ')
        : '${path.join(' › ')} › $header',
    icon: icon,
    onOpen: open,
    matchText: [title, ?subtitle, ...keywords, ...path].join(' '),
    path: path,
  );
}

/// Ranks [index] against [query]. Every word has to appear somewhere in an
/// entry, and entries whose title starts with or contains the whole query
/// outrank keyword only hits. Ties keep the order the panel lists things in.
List<_SettingsSearchEntry> _filterSettingsIndex(
  List<_SettingsSearchEntry> index,
  String query,
) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  final tokens = q.split(RegExp(r'\s+'));

  final scored = <({int score, int order, _SettingsSearchEntry entry})>[];
  for (var i = 0; i < index.length; i++) {
    final entry = index[i];
    if (!tokens.every(entry.haystack.contains)) continue;
    final score = entry.titleLower.startsWith(q)
        ? 3
        : entry.titleLower.contains(q)
        ? 2
        : 1;
    scored.add((score: score, order: i, entry: entry));
  }
  scored.sort((a, b) {
    final byScore = b.score.compareTo(a.score);
    return byScore != 0 ? byScore : a.order.compareTo(b.order);
  });
  return [for (final match in scored.take(30)) match.entry];
}

/// The whole settings tree flattened for search. It is built fresh each time
/// so titles follow the language and the gates follow the device, matching
/// what the source screens themselves check. Gates that depend on another
/// preference are left out on purpose. The setting still exists either way,
/// and the screen it lives on decides whether to draw it. The details style
/// is the exception, since a tile it hides does nothing in that style.
List<_SettingsSearchEntry> _buildSettingsSearchIndex({
  required AppLocalizations l10n,
  required bool showAdmin,
  required bool showThemeEditor,
  required void Function(Widget screen) push,
  required VoidCallback openAdmin,
  required VoidCallback openThemeEditor,
}) {
  final prefs = GetIt.instance<UserPreferences>();
  final detailStyle = detailSettingsStyle(prefs);
  final seerrAvailable = GetIt.instance<PluginSyncService>().seerrAvailable;
  final tmdbAvailable = GetIt.instance<PluginSyncService>().tmdbAvailable;
  final pluginAvailable = GetIt.instance<PluginSyncService>().pluginAvailable;
  final calendarAvailable =
      GetIt.instance<PluginSyncService>().calendarAvailable;
  final calendarRemindersAvailable =
      GetIt.instance<PluginSyncService>().calendarRemindersAvailable;
  final liveTvOnAnyServer = liveTvOnAnySignedInServer();
  final musicOnAnyServer = musicOnAnySignedInServer();
  final playlistsOnAnyServer = playlistsOnAnySignedInServer();
  final moonfinPluginOnAnyServer = moonfinPluginOnAnySignedInServer();
  final seerrOnAnyServer = seerrOnAnySignedInServer();
  // Retro games come from the Moonfin plugin's game libraries.
  final gamesOnAnyServer = anySignedInServerSupports(
    (f) => f.supportsRetroGames,
  );
  final friendsAvailable =
      GetIt.instance<AchievementsService>().socialAvailable;

  final account = _SearchSection(
    slug: 'account',
    path: [l10n.account],
    icon: Icons.lock,
    open: () => push(const _AccountScreen()),
  );
  final pin = _SearchSection(
    slug: 'pin',
    path: [l10n.account, l10n.pinCode],
    icon: Icons.pin,
    open: () => push(const PinCodeSettingsScreen()),
  );
  final kidsMode = _SearchSection(
    slug: 'kids-mode',
    path: [l10n.account, l10n.kidsMode],
    icon: Icons.child_care,
    open: () => push(const _AccountScreen()),
  );
  final parental = _SearchSection(
    slug: 'parental',
    path: [l10n.account, l10n.parentalControls],
    icon: Icons.shield,
    open: () => push(const ParentalSettingsScreen()),
  );
  final settingsSync = _SearchSection(
    slug: 'settings-sync',
    path: [l10n.account, l10n.settingsSync],
    icon: Icons.extension,
    open: () => push(const _PluginScreen()),
  );
  final general = _SearchSection(
    slug: 'general',
    path: [l10n.general],
    icon: Icons.tune,
    open: () => push(const _GeneralScreen()),
  );
  final style = _SearchSection(
    slug: 'appearance',
    path: [l10n.appearance],
    icon: Icons.style,
    open: () => push(const _AppearanceScreen()),
  );
  final themes = _SearchSection(
    slug: 'themes',
    path: [l10n.appearance, l10n.settingsAppearanceTheme],
    icon: Icons.color_lens,
    open: () => push(const AppearanceThemeScreen()),
  );
  final themeStore = _SearchSection(
    slug: 'theme-store',
    path: [l10n.appearance, l10n.themeStore],
    icon: Icons.storefront,
    open: () => push(const ThemeStoreScreen()),
  );
  final savedThemes = _SearchSection(
    slug: 'saved-themes',
    path: [l10n.appearance, l10n.savedThemesTitle],
    icon: Icons.bookmark,
    open: () => push(const SavedThemesScreen()),
  );
  final navigation = _SearchSection(
    slug: 'navigation',
    path: [l10n.appearance, l10n.navigationBar],
    icon: Icons.navigation,
    open: () => push(const _NavigationCategoryScreen()),
  );
  final bottomNavTabs = _SearchSection(
    slug: 'bottom-nav-tabs',
    path: [l10n.appearance, l10n.navigationBar, l10n.bottomNavbarTabs],
    icon: Icons.push_pin_outlined,
    open: () => push(const _BottomNavTabsScreen()),
  );
  final screensaver = _SearchSection(
    slug: 'screensaver',
    path: [l10n.appearance, l10n.screensaver],
    icon: Icons.wallpaper,
    open: () => push(const ScreensaverSettingsScreen()),
  );
  final seasonal = _SearchSection(
    slug: 'seasonal',
    path: [l10n.appearance, l10n.seasonalEffects],
    icon: Icons.celebration,
    open: () => push(const _SeasonalEffectsScreen()),
  );
  final loadingAnimation = _SearchSection(
    slug: 'loading-animation',
    path: [l10n.appearance, l10n.loadingAnimation],
    icon: Icons.motion_photos_on_outlined,
    open: () => push(const _LoadingAnimationScreen()),
  );
  final home = _SearchSection(
    slug: 'home',
    path: [l10n.appearance, l10n.homeScreen],
    icon: Icons.home,
    open: () => push(const _HomeScreenCategoryScreen()),
  );
  final homeSections = _SearchSection(
    slug: 'home-sections',
    path: [l10n.appearance, l10n.homeScreen, l10n.homeRows],
    icon: Icons.reorder,
    open: () => push(const HomeSectionsScreen()),
  );
  final rowToggles = _SearchSection(
    slug: 'row-options',
    path: [l10n.appearance, l10n.homeScreen, l10n.rowOptions],
    icon: Icons.toggle_on,
    open: () => push(const HomeRowTogglesScreen()),
  );
  final imdbLists = _SearchSection(
    slug: 'imdb',
    path: [l10n.appearance, l10n.homeScreen, l10n.imdbListsTitle],
    icon: Icons.list_alt,
    open: () => push(const _ImdbListsScreen()),
  );
  final seasonalRow = _SearchSection(
    slug: 'seasonal-row',
    path: [l10n.appearance, l10n.homeScreen, l10n.seasonalRow],
    icon: Icons.celebration_outlined,
    open: () => push(const _SeasonalRowScreen()),
  );
  final tmdbLists = _SearchSection(
    slug: 'tmdb',
    path: [l10n.appearance, l10n.homeScreen, l10n.tmdbListsTitle],
    icon: Icons.list_alt,
    open: () => push(const _TmdbListsScreen()),
  );
  final calendars = _SearchSection(
    slug: 'calendars',
    path: [l10n.appearance, l10n.homeScreen, l10n.upcomingCalendars],
    icon: Icons.calendar_month,
    open: () => push(const _UpcomingCalendarsScreen()),
  );
  final seerrLists = _SearchSection(
    slug: 'seerr-rows',
    path: [l10n.appearance, l10n.homeScreen, l10n.seerrRowsTitle],
    icon: Icons.list_alt,
    open: () => push(const _SeerrListsScreen()),
  );
  final customRows = _SearchSection(
    slug: 'custom-rows',
    path: [l10n.appearance, l10n.homeScreen, l10n.customRowsTitle],
    icon: Icons.dashboard_customize,
    open: () => push(const _CustomListsScreen()),
  );
  final mediaBar = _SearchSection(
    slug: 'media-bar',
    path: [l10n.appearance, l10n.homeScreen, l10n.mediaBar],
    icon: Icons.featured_video,
    open: () => push(const MediaBarSettingsScreen()),
  );
  final libraries = _SearchSection(
    slug: 'libraries',
    path: [l10n.appearance, l10n.libraries],
    icon: Icons.video_library,
    open: () => push(const _LibrariesCategoryScreen()),
  );
  final libraryVisibility = _SearchSection(
    slug: 'library-visibility',
    path: [l10n.appearance, l10n.libraries, l10n.libraryVisibility],
    icon: Icons.visibility,
    open: () => push(const LibraryVisibilityScreen()),
  );
  final libraryOrder = _SearchSection(
    slug: 'library-order',
    path: [l10n.appearance, l10n.libraries, l10n.libraryOrder],
    icon: Icons.swap_vert,
    open: () => push(const LibraryOrderScreen()),
  );
  final details = _SearchSection(
    slug: 'details',
    path: [l10n.appearance, l10n.detailsPage],
    icon: Icons.article,
    open: () => push(const _DetailsScreenSettingsScreen()),
  );
  final detailButtons = _SearchSection(
    slug: 'detail-buttons',
    path: [l10n.appearance, l10n.detailsPage, l10n.detailButtons],
    icon: Icons.smart_button,
    open: () => push(const _DetailButtonsScreen()),
  );
  final detailMetadata = _SearchSection(
    slug: 'detail-metadata',
    path: [l10n.appearance, l10n.detailsPage, l10n.detailMetadata],
    icon: Icons.view_headline_outlined,
    open: () => push(const _DetailMetadataScreen()),
  );
  final detailSections = _SearchSection(
    slug: 'detail-sections',
    path: [l10n.appearance, l10n.detailsPage, l10n.detailSections],
    icon: Icons.dashboard_customize_outlined,
    open: () => push(const _DetailSectionsScreen()),
  );
  final mediaDescriptionVisibility = _SearchSection(
    slug: 'media-description-visibility',
    path: [
      l10n.appearance,
      l10n.detailsPage,
      l10n.toggleMediaDescriptionVisibility,
    ],
    icon: Icons.description_outlined,
    open: () => push(const _MediaDescriptionVisibilityScreen()),
  );
  final ratingSources = _SearchSection(
    slug: 'rating-sources',
    path: [l10n.appearance, l10n.detailsPage, l10n.ratingSources],
    icon: Icons.star_half,
    open: () => push(const RatingsConfigScreen()),
  );
  final playback = _SearchSection(
    slug: 'playback',
    path: [l10n.playback],
    icon: Icons.play_circle,
    open: () => push(const _PlaybackCategoryScreen()),
  );
  final video = _SearchSection(
    slug: 'player',
    path: [l10n.playback, l10n.player],
    icon: Icons.play_circle_outline,
    open: () => push(const _VideoPlaybackScreen()),
  );
  final quality = _SearchSection(
    slug: 'quality',
    path: [l10n.playback, l10n.qualityAndDecoding],
    icon: Icons.high_quality_outlined,
    open: () => push(const _QualityDecodingScreen()),
  );
  final playbackTime = _SearchSection(
    slug: 'playback-time',
    path: [l10n.playback, l10n.player, l10n.playbackTimeDisplay],
    icon: Icons.timer_outlined,
    open: () => push(const _PlaybackTimeLayoutScreen()),
  );
  final osdButtons = _SearchSection(
    slug: 'osd-buttons',
    path: [l10n.playback, l10n.player, l10n.osdButtons],
    icon: Icons.smart_button,
    open: () => push(const _OsdButtonsScreen()),
  );
  final audio = _SearchSection(
    slug: 'audio',
    path: [l10n.playback, l10n.audio],
    icon: Icons.audiotrack,
    open: () => push(const _AudioPreferencesScreen()),
  );
  final subtitles = _SearchSection(
    slug: 'subtitles',
    path: [l10n.playback, l10n.subtitles],
    icon: Icons.subtitles,
    open: () => push(const SubtitleSettingsScreen()),
  );
  final subtitleStyle = _SearchSection(
    slug: 'subtitle-style',
    path: [l10n.playback, l10n.subtitles, l10n.subtitleCustomization],
    icon: Icons.format_color_text,
    open: () => push(const SubtitleCustomizationScreen()),
  );
  final automation = _SearchSection(
    slug: 'automation',
    path: [l10n.playback, l10n.skippingAndAutoplay],
    icon: Icons.queue_play_next,
    open: () => push(const _AutomationQueueScreen()),
  );
  final emulatorCores = _SearchSection(
    slug: 'emulator-cores',
    path: [l10n.playback, l10n.emulatorCores],
    icon: Icons.videogame_asset,
    open: () => push(const EmulatorCoresScreen()),
  );
  final downloadedGames = _SearchSection(
    slug: 'downloaded-games',
    path: [l10n.playback, l10n.downloadedGames],
    icon: Icons.videogame_asset,
    open: () => push(const DownloadedGamesScreen()),
  );
  final syncplay = _SearchSection(
    slug: 'syncplay',
    path: [l10n.playback, l10n.watchParties],
    icon: Icons.groups,
    open: () => push(const _SyncPlaySettingsScreen()),
  );
  final advanced = _SearchSection(
    slug: 'advanced',
    path: [l10n.playback, l10n.advancedPlayback],
    icon: Icons.tune,
    open: () => push(const _AdvancedOptionsScreen()),
  );
  final downloads = _SearchSection(
    slug: 'storage',
    path: [l10n.storage],
    icon: Icons.download_for_offline,
    open: () => push(const DownloadSettingsScreen()),
  );
  final services = _SearchSection(
    slug: 'services',
    path: [l10n.integrations],
    icon: Icons.hub,
    open: () => push(const _ServicesScreen()),
  );
  final calendarSettings = _SearchSection(
    slug: 'calendar-settings',
    path: [l10n.integrations, l10n.calendar],
    icon: Icons.calendar_month,
    open: () => push(const _CalendarSettingsScreen()),
  );
  final notifications = _SearchSection(
    slug: 'notifications',
    path: [l10n.integrations, l10n.notificationsTitle],
    icon: Icons.notifications,
    open: () => push(const NotificationSettingsScreen()),
  );
  final seerr = _SearchSection(
    slug: 'seerr',
    path: [l10n.integrations, seerrBrand(l10n.seerr)],
    icon: Icons.movie_filter,
    open: () => push(const SeerrConfigScreen()),
  );
  final iptvSources = _SearchSection(
    slug: 'iptv-sources',
    path: [l10n.integrations, l10n.iptvSourcesTitle],
    icon: Icons.live_tv,
    open: () => push(const IptvSourcesScreen()),
  );
  final about = _SearchSection(
    slug: 'about',
    path: [l10n.aboutTitle],
    icon: Icons.info_outline,
    open: () => push(const _AboutCategoryScreen()),
  );
  final diagnostics = _SearchSection(
    slug: 'diagnostics',
    path: [l10n.aboutTitle, 'Diagnostics & Logging'],
    icon: Icons.bug_report,
    open: () => push(const DiagnosticsSettingsScreen()),
  );
  final shortcuts = _SearchSection(
    slug: 'keyboard_shortcuts',
    path: [l10n.aboutTitle, l10n.keyboardShortcutsTitle],
    icon: Icons.keyboard_outlined,
    open: () => push(const _KeyboardShortcutsScreen()),
  );

  final entries = <_SettingsSearchEntry>[
    if (showAdmin)
      _SettingsSearchEntry(
        id: 'admin',
        title: l10n.administration,
        subtitle: l10n.settingsAdministrationSubtitle,
        icon: Icons.admin_panel_settings,
        onOpen: openAdmin,
        matchText:
            '${l10n.administration} ${l10n.settingsAdministrationSubtitle} '
            'server dashboard users',
      ),
    if (showThemeEditor)
      _SettingsSearchEntry(
        id: 'theme-editor',
        title: l10n.themeEditor,
        subtitle: l10n.themeEditorSubtitle,
        icon: Icons.brush,
        onOpen: openThemeEditor,
        matchText: '${l10n.themeEditor} ${l10n.themeEditorSubtitle}',
      ),

    account.screen(keywords: ['login', 'password', 'server']),
    account.leaf('pref_auto_login_behavior', l10n.autoLogin, keywords: [
      'startup',
      'remember',
    ]),
    account.leaf(
      'pref_always_authenticate',
      l10n.alwaysAuthenticate,
      subtitle: l10n.requirePasswordWithToken,
      keywords: ['password'],
    ),
    if (!PlatformDetection.isWeb) ...[
      account.leaf('pref_user_sort_by', l10n.settingsSortServersBy, keywords: [
        'server order',
      ]),
      account.leaf(
        'pref_allow_self_signed_certs',
        l10n.settingsAllowSelfSignedCerts,
        subtitle: l10n.settingsAllowSelfSignedCertsSubtitle,
        keywords: ['certificate', 'ssl', 'https', 'insecure'],
      ),
      account.leaf(
        'client_certificates',
        l10n.settingsClientCertificates,
        subtitle: l10n.settingsClientCertificatesSubtitle,
        keywords: ['certificate', 'mtls', 'client certificate', 'p12', 'pfx'],
      ),
    ],
    pin.screen(keywords: ['lock', 'passcode']),
    pin.leaf(
      'enable',
      l10n.enablePinCode,
      subtitle: l10n.requirePinToAccess,
      keywords: ['lock', 'passcode'],
    ),
    pin.leaf('change', l10n.changePin, subtitle: l10n.setNewPinCode),
    pin.leaf('remove', l10n.removePin, subtitle: l10n.removePinProtection),
    kidsMode.screen(
      keywords: ['kids', 'child', 'children', 'simple', 'lock', 'pin'],
    ),
    parental.screen(keywords: [
      'parental controls',
      'age',
      'content rating',
      'block',
      'kids',
    ]),
    parental.leaf(
      'pref_recommendations_apply_parental_rating_cap',
      l10n.recommendationsApplyParentalRatingCap,
      subtitle: l10n.recommendationsApplyParentalRatingCapSubtitle,
    ),


    general.screen(keywords: ['language', 'clock', 'input', 'keyboard']),
    general.leaf('pref_language_override', l10n.interfaceLanguage, keywords: [
      'locale',
      'translation',
    ]),
    general.leaf('pref_clock_behavior', l10n.clockDisplay, keywords: ['time']),
    general.leaf(
      'pref_use_24_hour_clock',
      l10n.settingsTwentyFourHourClock,
      subtitle: l10n.settingsTwentyFourHourClockSubtitle,
      keywords: ['time format', 'am pm'],
    ),
    general.leaf(
      'pref_date_format',
      l10n.settingsDateFormat,
      subtitle: l10n.settingsDateFormatDescription,
      keywords: ['date format', 'calendar date'],
    ),
    if (PlatformDetection.isTV)
      general.leaf(
        'pref_keyboard_style',
        l10n.keyboardStyle,
        subtitle: l10n.keyboardStyleDescription,
        keywords: [
          'keyboard',
          'input',
          'native',
          'system',
          'classic',
          'glass',
          'docked',
        ],
      ),
    if (PlatformDetection.isAppleTV)
      general.leaf(
        'pref_siri_remote_swipe_sensitivity',
        l10n.siriRemoteSwipeSensitivity,
        subtitle: l10n.siriRemoteSwipeSensitivityDescription,
        keywords: ['siri remote', 'touchpad', 'swipe', 'scroll speed'],
      ),
    if (PlatformDetection.useDesktopUi)
      general.leaf(
        'pref_desktop_scroll_sensitivity',
        l10n.scrollSensitivity,
        subtitle: l10n.scrollSensitivitySubtitle,
        keywords: ['mouse', 'wheel', 'speed', 'scrolling'],
      ),
    if (!PlatformDetection.isWeb && !PlatformDetection.isAppleTV)
      general.leaf(
        'confirm_exit',
        l10n.confirmExit,
        subtitle: l10n.showConfirmationBeforeExiting,
        keywords: ['quit', 'close'],
      ),
    if (PlatformDetection.isAndroid && !PlatformDetection.isTV)
      general.leaf(
        'remote_media_notification',
        l10n.remoteMediaNotificationTitle,
        subtitle: l10n.remoteMediaNotificationSubtitle,
        keywords: ['remote', 'notification', 'cast', 'media', 'controls'],
      ),
    if (PlatformDetection.isAndroid)
      general.leaf('pref_performance_mode', l10n.performanceMode, keywords: [
        'memory',
        'low ram',
        'trailers',
        'previews',
        'slow',
      ]),

    style.screen(keywords: ['appearance', 'look']),
    if (GamepadNavigationScope.isConfigurable)
      style.leaf(
        'pref_gamepad_navigation_enabled',
        l10n.gamepadNavigation,
        subtitle: l10n.gamepadNavigationDescription,
        keywords: ['gamepad', 'controller', 'input'],
      ),
    style.leaf('pref_interface_style', l10n.interfaceStyle, keywords: [
      'classic',
      'modern',
    ]),
    if (PlatformDetection.canOverrideInterfaceLayout)
      style.leaf('pref_interface_layout', l10n.interfaceLayout, keywords: [
        'tv mode',
        'leanback',
        'force',
      ]),
    if (AppIconService.isAvailable)
      style.leaf('app_icon', l10n.appIcon, keywords: [
        'home screen',
        'logo',
      ]),
    themes.screen(keywords: ['theme', 'color scheme', 'glass', 'neon']),
    if (AppColorScheme.isGlass ||
        AppColorScheme.navSurface == ThemeNavSurface.glass)
      style.leaf('pref_glass_quality', l10n.glassQuality, keywords: [
        'blur',
        'performance',
      ]),
    themeStore.screen(keywords: ['download themes', 'community']),
    savedThemes.screen(keywords: ['custom themes', 'manage']),
    style.leaf('focus_color', l10n.focusBorderColor, keywords: [
      'highlight',
      'accent',
    ]),
    if (!PlatformDetection.useMobileUi)
      style.leaf(
        'pref_card_focus_expansion',
        l10n.focusExpansionAnimation,
        subtitle: l10n.scaleFocusedCards,
        keywords: ['zoom', 'cards'],
      ),
    style.leaf('pref_desktop_ui_scale', l10n.desktopUiScale, keywords: [
      'size',
      'zoom',
      'scaling',
    ]),
    style.leaf(
      'pref_oled_mode',
      l10n.oledMode,
      subtitle: l10n.oledModeSubtitle,
      keywords: [
        'oled',
        'amoled',
        'true black',
        'pure black',
        'vibrance',
        'saturation',
        'contrast',
      ],
    ),
    style.leaf(
      'browsingBackgroundBlurAmount',
      l10n.browsingBackgroundBlur,
      keywords: ['backdrop'],
    ),
    style.leaf(
      'pref_watched_indicator_behavior',
      l10n.watchedIndicators,
      keywords: ['checkmark', 'seen', 'badge'],
    ),
    if (_posterLabelsAvailable)
      style.leaf(
        'pref_show_poster_labels',
        l10n.showPosterLabels,
        subtitle: l10n.showPosterLabelsSubtitle,
        keywords: ['badge', 'tag', 'quality', '4k', 'hdr'],
      ),
    if (!PlatformDetection.useMobileUi) ...[
      style.leaf(
        'pref_page_transition_speed',
        l10n.pageTransitions,
        subtitle: l10n.pageTransitionsSubtitle,
        keywords: ['animation', 'page', 'transition', 'speed', 'motion'],
      ),
      style.leaf(
        'pref_navigation_animation_speed',
        l10n.navigationSpeed,
        subtitle: l10n.navigationSpeedSubtitle,
        keywords: ['focus', 'scroll', 'speed', 'animation', 'cursor'],
      ),
    ],

    details.screen(keywords: ['movie page', 'show page', 'item page']),
    details.leaf('pref_detail_screen_style', l10n.detailScreenStyle, keywords: [
      'classic',
      'modern',
      'spotlight',
      'nouveau',
      'minimalist',
      'stage',
      'premiere',
      'quick look',
      'frost',
    ]),
    details.leaf(
      'pref_personal_rating_style',
      l10n.personalRatingStyle,
      keywords: ['rating', 'thumbs', 'stars', 'numeric', 'score'],
    ),
    if (GetIt.instance.isRegistered<MediaServerClient>() &&
        GetIt.instance<MediaServerClient>().features.supportsFractionalRatings &&
        prefs.get(UserPreferences.personalRatingStyle) !=
            PersonalRatingStyle.thumbs)
      details.leaf(
        'pref_personal_rating_intervals',
        l10n.personalRatingIntervals,
        keywords: [
          'rating',
          'stars',
          'numeric',
          'steps',
          'half',
          'quarter',
          'precision',
          'granularity',
        ],
      ),
    details.leaf(
      'pref_show_details_backdrop',
      l10n.detailsScreenBackdrop,
      keywords: ['background images'],
    ),
    if (!(GetIt.instance.isRegistered<MediaServerClient>() &&
        GetIt.instance<MediaServerClient>().serverType == ServerType.plex)) ...[
      details.leaf(
        'pref_details_backdrop_shuffle',
        l10n.shuffleBackdrops,
        keywords: ['random', 'randomize', 'order', 'cycle', 'background'],
      ),
      details.leaf(
        'pref_details_backdrop_interval_ms',
        l10n.backdropDuration,
        keywords: ['interval', 'timer', 'cycle', 'slideshow', 'seconds', 'background'],
      ),
    ],
    if (PlatformDetection.useMobileUi &&
        _stylesWithBackdropSize.contains(detailStyle))
      details.leaf(
        'pref_details_backdrop_size',
        l10n.detailsBackdropSize,
        keywords: ['fit', 'zoom', 'crop'],
      ),
    if (_blurSliderBlurs(detailStyle) case final blurs?)
      details.leaf(
        'detailsBackgroundBlurAmount',
        blurs ? l10n.detailsBackgroundBlur : l10n.detailsBackgroundOpacity,
        keywords: ['blur', 'opacity', 'dim'],
      ),
    details.leaf(
      'detailButtonsMaxVisible',
      l10n.actionButtonsOnScreen,
      subtitle: _cappedButtonStyles.contains(detailStyle)
          ? l10n.actionButtonsOnScreenCappedDescription
          : l10n.actionButtonsOnScreenDescription,
      keywords: ['more', 'overflow', 'buttons', 'actions'],
    ),
    if (showsModernTabs(prefs))
      details.leaf(
        'pref_detail_expanded_tabs',
        l10n.expandedTabs,
        subtitle: l10n.expandedTabsSubtitle,
      ),
    details.leaf(
      'pref_detail_show_technical_details',
      l10n.showTechnicalDetails,
      subtitle: l10n.showTechnicalDetailsSubtitle,
      keywords: ['codec', 'bitrate info'],
    ),
    details.leaf(
      'pref_detail_original_title_mode',
      l10n.showOriginalTitle,
      subtitle: l10n.showOriginalTitleDetailsDescription,
      keywords: ['original title', 'localized', 'foreign', 'language'],
    ),
    details.leaf(
      'pref_detail_show_full_date',
      l10n.detailShowFullDate,
      subtitle: l10n.detailShowFullDateSubtitle,
      keywords: ['date', 'release date', 'air date', 'year'],
    ),
    details.leaf(
      'pref_detail_trailers_external',
      l10n.openTrailersExternally,
      subtitle: l10n.openTrailersExternallySubtitle,
      keywords: ['youtube', 'trailer', 'external app'],
    ),
    details.leaf(
      'mediaBarTrailerCaptions',
      l10n.trailerCaptions,
      subtitle: l10n.trailerCaptionsDescription,
      keywords: ['subtitles'],
    ),
    if (_seriesThumbnailStyles.contains(detailStyle))
      details.leaf(
        'pref_detail_use_series_thumbnails',
        l10n.detailUseSeriesThumbnails,
        subtitle: l10n.detailUseSeriesThumbnailsSubtitle,
        keywords: ['spoiler', 'thumbnails', 'series artwork'],
      ),
    if (detailStyle == DetailScreenStyle.minimalist)
      details.leaf(
        'pref_minimalist_episode_details',
        l10n.minimalistEpisodeDetails,
        subtitle: l10n.minimalistEpisodeDetailsSubtitle,
        keywords: ['episodes', 'description', 'runtime', 'progress'],
      ),
    details.leaf(
      'pref_recommendation_system_source',
      l10n.recommendationSystem,
      keywords: ['similar', 'suggestions'],
    ),
    details.leaf(
      'enableAdditionalRatings',
      l10n.additionalRatings,
      subtitle: l10n.showMdbListAndTmdbRatings,
      keywords: ['imdb', 'rotten tomatoes'],
    ),
    details.leaf(
      'enableEpisodeRatings',
      l10n.episodeRatings,
      subtitle: l10n.showRatingsOnEpisodes,
    ),
    details.leaf(
      'showRatingLabels',
      l10n.ratingLabels,
      subtitle: l10n.showLabelsNextToIcons,
    ),
    details.leaf(
      'showRatingBadges',
      l10n.ratingBadges,
      subtitle: l10n.showDecorativeBadges,
    ),
    details.leaf(
      'themeMusicEnabled',
      l10n.themeMusic,
      subtitle: l10n.playThemeMusicOnDetailPages,
    ),
    details.leaf('themeMusicVolume', l10n.themeMusicVolume),
    if (!PlatformDetection.isMobile)
      details.leaf(
        'themeMusicOnHomeRows',
        l10n.themeMusicOnHomeRows,
        subtitle: l10n.playWhenBrowsingHomeScreen,
      ),
    details.leaf(
      'themeMusicLoop',
      l10n.loopThemeMusic,
      subtitle: l10n.loopThemeMusicSubtitle,
      keywords: ['repeat'],
    ),
    detailButtons.screen(keywords: [
      'action buttons',
      'hide',
      'reorder',
      'shuffle',
      'trailer',
      'favorite',
      'playlist',
    ]),
    detailMetadata.screen(keywords: [
      'metadata',
      'release date',
      'upcoming',
      'air date',
      'year',
      'parental rating',
      'runtime',
      'seasons',
      'status',
      'genres',
      'seerr',
      'reorder',
    ]),
    detailSections.screen(keywords: [
      'sections',
      'hide',
      'logo',
      'tagline',
      'cast',
      'crew',
      'studios',
      'chapters',
      'extras',
      'collections',
      'similar',
      'more like this',
      'episodes',
      'media info',
      'seerr',
      'recommendations',
      'reviews',
      'streaming',
      'biography',
      'links',
      'social media',
    ]),
    mediaDescriptionVisibility.screen(keywords: [
      'spoilers',
      'descriptions',
      'overview',
      'synopsis',
      'movie description',
      'show description',
      'episode description',
      'season description',
      'collection description',
    ]),
    mediaDescriptionVisibility.leaf(
      UserPreferences.hideDetailsMediaDescriptionMovie.key,
      l10n.hideMediaDescriptionMovie,
      subtitle: l10n.hideMediaDescriptionMovieSubtitle,
      keywords: ['spoiler', 'movie', 'description', 'overview'],
    ),
    mediaDescriptionVisibility.leaf(
      UserPreferences.hideDetailsMediaDescriptionShow.key,
      l10n.hideMediaDescriptionShow,
      subtitle: l10n.hideMediaDescriptionShowSubtitle,
      keywords: ['spoiler', 'show', 'series', 'tv', 'description', 'overview'],
    ),
    mediaDescriptionVisibility.leaf(
      UserPreferences.hideDetailsMediaDescriptionSeason.key,
      l10n.hideMediaDescriptionSeason,
      subtitle: l10n.hideMediaDescriptionSeasonSubtitle,
      keywords: ['spoiler', 'season', 'description', 'overview'],
    ),
    mediaDescriptionVisibility.leaf(
      UserPreferences.hideDetailsMediaDescriptionEpisode.key,
      l10n.hideMediaDescriptionEpisode,
      subtitle: l10n.hideMediaDescriptionEpisodeSubtitle,
      keywords: ['spoiler', 'episode', 'description', 'overview'],
    ),
    mediaDescriptionVisibility.leaf(
      UserPreferences.hideDetailsMediaDescriptionBoxSet.key,
      l10n.hideMediaDescriptionBoxSet,
      subtitle: l10n.hideMediaDescriptionBoxSetSubtitle,
      keywords: ['spoiler', 'collection', 'boxset', 'description', 'overview'],
    ),

    navigation.screen(keywords: ['navbar', 'toolbar', 'sidebar']),
    navigation.leaf('pref_navbar_position', l10n.navigationStyle, keywords: [
      'navbar position',
      'top',
      'left',
      'bottom',
    ]),
    navigation.leaf(
      'pref_top_navbar_style',
      l10n.topNavbarStyle,
      keywords: ['tabline', 'atlas', 'top bar', 'tabs'],
    ),
    navigation.leaf(
      'pref_sidebar_style',
      l10n.sidebarStyle,
      keywords: ['reel', 'mosaic', 'sidebar', 'tiles', 'wheel'],
    ),
    // Device gate only: the entries stay findable while another position is
    // picked, like every other setting here.
    if (NavigationLayout.allowBottomNavbar) ...[
      navigation.leaf(
        'pref_bottom_navbar_style',
        l10n.bottomNavbarStyle,
        keywords: ['dock', 'split', 'strip', 'bottom bar', 'tab bar'],
      ),
      bottomNavTabs.screen(keywords: [
        'pin',
        'tabs',
        'bottom bar',
        'reorder',
      ]),
    ],
    navigation.leaf('navbarColor', l10n.navbarColor),
    navigation.leaf('navbarOpacity', l10n.navbarOpacity, keywords: [
      'transparency',
    ]),
    navigation.leaf(
      'pref_show_shuffle_button',
      l10n.showShuffleButton,
      subtitle: l10n.settingsShowShuffleButtonInNavigation,
      keywords: ['random'],
    ),
    navigation.leaf(
      'pref_shuffle_content_type',
      l10n.settingsShuffleContentTypeFilter,
      keywords: ['movies', 'shows'],
    ),
    navigation.leaf(
      'pref_show_genres_button',
      l10n.showGenresButton,
      subtitle: l10n.settingsShowGenresButtonInNavigation,
    ),
    navigation.leaf(
      'pref_show_favorites_button',
      l10n.showFavoritesButton,
      subtitle: l10n.settingsShowFavoritesButtonInNavigation,
    ),
    if (liveTvOnAnyServer)
      navigation.leaf(
        'pref_show_live_tv_button',
        l10n.showLiveTvButton,
        subtitle: l10n.settingsShowLiveTvButtonInNavigation,
        keywords: ['guide', 'channels'],
      ),
    navigation.leaf(
      'pref_show_libraries_in_toolbar',
      l10n.showLibrariesInButton,
      subtitle: l10n.settingsShowLibrariesButtonInNavigation,
    ),
    navigation.leaf(
      'pref_show_libraries_individually',
      l10n.showLibrariesIndividually,
      subtitle: l10n.showLibrariesIndividuallySubtitle,
    ),
    navigation.leaf(
      'pref_show_syncplay_button',
      l10n.settingsSyncplayButton,
      subtitle: l10n.settingsSyncplayButtonSubtitle,
    ),
    navigation.leaf(
      'pref_navbar_always_expanded',
      l10n.navbarAlwaysExpanded,
      subtitle: l10n.settingsAlwaysExpandNavbarLabels,
      keywords: ['labels'],
    ),
    if (seerrAvailable)
      navigation.leaf(
        'pref_show_seerr_button',
        seerrBrand(l10n.showSeerrButton),
        subtitle: seerrBrand(l10n.settingsShowSeerrButtonInNavigation),
        keywords: ['requests'],
      ),
    if (calendarAvailable)
      navigation.leaf(
        'pref_show_calendar_button',
        l10n.showCalendarButton,
        subtitle: l10n.showCalendarButtonSubtitle,
        keywords: ['sonarr', 'radarr'],
      ),
    if (friendsAvailable)
      navigation.leaf(
        'pref_show_friends_button',
        l10n.friendsShowButton,
        subtitle: l10n.friendsShowButtonSubtitle,
        keywords: ['chat', 'messages', 'achievements'],
      ),

    if (PlatformDetection.isTV) ...[
      screensaver.screen(keywords: ['idle', 'dim', 'burn in']),
      screensaver.leaf(
        'pref_screensaver_enabled',
        l10n.inAppScreensaver,
        subtitle: l10n.enableBuiltInScreensaver,
      ),
      screensaver.leaf('pref_screensaver_timeout', l10n.timeout, keywords: [
        'screensaver delay',
      ]),
      screensaver.leaf(
        'pref_screensaver_dimming',
        l10n.dimmingLevel,
        keywords: ['brightness'],
      ),
      screensaver.leaf(
        'pref_screensaver_during_audio',
        l10n.screensaverDuringAudio,
        subtitle: l10n.screensaverDuringAudioDescription,
        keywords: ['music', 'audiobook', 'burn in', 'now playing'],
      ),
      if (ScreensaverController.sleepAfterIdleSupported)
        screensaver.leaf(
          'pref_sleep_after_idle',
          l10n.sleepAfterIdle,
          subtitle: PlatformDetection.isAppleTV
              ? l10n.sleepAfterIdleDescriptionAppleTv
              : l10n.sleepAfterIdleDescriptionAndroid,
          keywords: ['close', 'quit', 'idle', 'auto exit', 'power'],
        ),
    ],

    home.screen(keywords: ['home page', 'rows']),
    if (!PlatformDetection.useMobileUi)
      home.leaf(
        'pref_modern_card_transition_speed',
        l10n.modernCardsTransitionSpeed,
        subtitle: l10n.modernCardsTransitionSpeedSubtitle,
        keywords: ['cards', 'modern', 'expansion', 'speed', 'animation'],
      ),
    home.leaf(
      'pref_enable_series_thumbnails',
      l10n.seriesThumbnails,
      subtitle: l10n.seriesThumbnailsDescription,
      keywords: ['episode images'],
    ),
    if (!PlatformDetection.useMobileUi)
      home.leaf(
        'pref_home_rows_fullscreen',
        l10n.fullScreenRows,
        subtitle: l10n.fullScreenRowsDescription,
        keywords: ['immersive'],
      ),
    home.leaf(
      'pref_show_home_backdrop',
      l10n.homeScreenBackdrop,
      keywords: ['background images'],
    ),
    home.leaf(
      'pref_hide_home_media_description',
      l10n.hideHomeMediaDescription,
      subtitle: l10n.hideHomeMediaDescriptionSubtitle,
      keywords: ['spoiler', 'description', 'overview'],
    ),
    home.leaf(
      'pref_hide_home_watch_progress',
      l10n.hideHomeWatchProgress,
      subtitle: l10n.hideHomeWatchProgressSubtitle,
      keywords: ['resume', 'played'],
    ),
    home.leaf(
      'pref_hide_home_unwatched_count',
      l10n.hideHomeUnwatchedCount,
      subtitle: l10n.hideHomeUnwatchedCountSubtitle,
      keywords: ['unplayed'],
    ),
    home.leaf(
      'mediaPreviewMode',
      l10n.mediaPreview,
      subtitle: l10n.mediaPreviewDescription,
      keywords: ['trailer'],
    ),
    home.leaf(
      'previewAudioEnabled',
      l10n.previewAudio,
      subtitle: l10n.enablePreviewAudio,
      keywords: ['mute'],
    ),
    home.leaf(
      'previewVolume',
      l10n.previewVolume,
      subtitle: l10n.previewVolumeDescription,
      keywords: ['loud', 'quiet'],
    ),
    home.leaf('home_rows_padding', l10n.homeRowsPadding, keywords: [
      'spacing',
      'gap',
    ]),
    home.leaf('poster_size', l10n.cardSize, keywords: ['poster size']),
    home.leaf(
      'homeRowsEnableAdditionalRatings',
      l10n.additionalRatings,
      subtitle: l10n.showMdbListAndTmdbRatings,
      keywords: ['imdb', 'rotten tomatoes'],
      header: l10n.ratings,
    ),
    home.leaf(
      'homeRowsEnabledRatings',
      l10n.ratingSources,
      subtitle: l10n.ratingSourcesDescription,
      header: l10n.ratings,
    ),
    home.leaf(
      'homeRowsEnableEpisodeRatings',
      l10n.episodeRatings,
      subtitle: l10n.showRatingsOnEpisodes,
      header: l10n.ratings,
    ),
    home.leaf(
      'homeRowsShowRatingLabels',
      l10n.ratingLabels,
      subtitle: l10n.showLabelsNextToIcons,
      header: l10n.ratings,
    ),
    home.leaf(
      'homeRowsShowRatingBadges',
      l10n.ratingBadges,
      subtitle: l10n.showDecorativeBadges,
      header: l10n.ratings,
    ),
    if (PlatformDetection.isAppleTV)
      home.leaf(
        'pref_top_shelf_content',
        l10n.topShelf,
        subtitle: l10n.topShelfDescription,
        keywords: ['apple tv', 'top shelf', 'banner', 'latest', 'launcher'],
      ),
    homeSections.screen(keywords: [
      'reorder rows',
      'toggle rows',
      'hide rows',
      'continue watching',
      'next up',
      'recently added',
    ]),
    homeSections.leaf(
      'homeRows:all:type',
      l10n.rowsType,
      header: l10n.homeRowsAllRows,
      keywords: ['classic', 'modern rows', 'carousel', 'style'],
    ),
    homeSections.leaf(
      'homeRows:all:details',
      l10n.details,
      header: l10n.homeRowsAllRows,
      keywords: ['info overlay', 'metadata', 'overview', 'ratings'],
    ),
    homeSections.leaf(
      'homeRows:all:imageType',
      l10n.imageType,
      header: l10n.homeRowsAllRows,
      // The old Image Type per Row screen's name still finds it.
      keywords: [
        'poster',
        'thumbnail',
        'banner',
        'per row',
        l10n.imageTypePerRow,
      ],
    ),
    rowToggles.screen(keywords: [
      'audio rows',
      'collections',
      'favorites',
      'genres',
      'playlists',
      'rewatch',
      'since you watched',
    ]),
    rowToggles.leaf(
      'pref_merge_continue_watching_next_up',
      l10n.mergeContinueWatchingAndNextUp,
      subtitle: l10n.combineBothRows,
      keywords: ['continue watching', 'next up'],
    ),
    rowToggles.leaf(
      'pref_continue_watching_default_action',
      l10n.continueWatchingDefaultAction,
      subtitle: l10n.continueWatchingDefaultActionDescription,
      keywords: ['continue watching', 'next up', 'play', 'details'],
    ),
    rowToggles.leaf(
      'pref_next_up_max_days',
      l10n.nextUpMaxDays,
      subtitle: l10n.nextUpMaxDaysDescription,
      keywords: ['next up', 'days', 'cutoff'],
    ),
    rowToggles.leaf(
      'pref_hide_watched_in_recent_rows',
      l10n.hideWatchedInRecentRows,
      subtitle: l10n.hideWatchedInRecentRowsDescription,
      keywords: ['watched', 'played', 'recent', 'recently added', 'recently released'],
    ),
    rowToggles.leaf(
      'pref_merge_recent_rows_by_type',
      l10n.mergeRecentRowsByType,
      subtitle: l10n.mergeRecentRowsByTypeDescription,
      keywords: ['combine', 'homepage', 'rows', 'recent', 'released'],
    ),
    if (musicOnAnyServer)
      rowToggles.leaf(
        'pref_display_audio_rows',
        l10n.displayAudioRows,
        subtitle: l10n.displayAudioRowsSubtitle,
        keywords: ['music'],
      ),
    rowToggles.leaf(
      'pref_display_collections_rows',
      l10n.displayCollectionsRows,
      subtitle: l10n.displayCollectionsRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_favorites_rows',
      l10n.displayFavoritesRows,
      subtitle: l10n.displayFavoritesRowsSubtitle,
    ),
    rowToggles.leaf(
      'pref_display_genres_rows',
      l10n.displayGenresRows,
      subtitle: l10n.displayGenresRowsSubtitle,
    ),
    if (playlistsOnAnyServer)
      rowToggles.leaf(
        'pref_display_playlists_rows',
        l10n.displayPlaylistsRows,
        subtitle: l10n.displayPlaylistsRowsSubtitle,
      ),
    rowToggles.leaf(
      'pref_display_rewatch_row',
      l10n.displayRewatchRow,
      subtitle: l10n.displayRewatchRowSubtitle,
      keywords: ['watch again'],
    ),
    rowToggles.leaf(
      'pref_display_since_you_watched_rows',
      l10n.displaySinceYouWatchedRows,
      subtitle: l10n.displaySinceYouWatchedRowsSubtitle,
      keywords: ['recommendations'],
    ),
    if (pluginAvailable) ...[
      seasonalRow.screen(keywords: ['holiday', 'christmas', 'halloween', 'seasonal']),
      seasonalRow.leaf('seasonal_row_country', l10n.seasonalRowCountry),
      seasonalRow.leaf('seasonal_row_hidden_holidays', l10n.seasonalRowHolidays),
      if (GetIt.instance<MediaServerClient>().itemsApi is! ServerHomeSectionsApi)
        seasonalRow.leaf('seasonal_row_all_year', l10n.seasonalRowAllYear, subtitle: l10n.seasonalRowAllYearDescription),
    ],
    if (pluginAvailable) ...[
      imdbLists.screen(keywords: ['top 250', 'popular', 'charts']),
      imdbLists.leaf('imdb_rows_sort_by', l10n.imdbRowsSorting),
      imdbLists.leaf('imdb_rows_sort_order', l10n.sortOrder),
      if (tmdbAvailable) ...[
        tmdbLists.screen(keywords: ['popular', 'top rated', 'trending']),
        tmdbLists.leaf('tmdb_rows_sort_by', l10n.tmdbRowsSorting),
        tmdbLists.leaf('tmdb_rows_sort_order', l10n.sortOrder),
      ],
      if (seerrAvailable) ...[
        calendars.screen(keywords: ['radarr', 'sonarr', 'upcoming releases']),
        calendars.leaf(
          'merge_radarr_sonarr_calendars',
          l10n.mergeRadarrSonarrCalendars,
        ),
        calendars.leaf(
          'radarr_calendar_show_cinema',
          l10n.radarrCalendarShowCinema,
          header: 'Radarr',
        ),
        calendars.leaf(
          'radarr_calendar_show_digital',
          l10n.radarrCalendarShowDigital,
          header: 'Radarr',
        ),
        calendars.leaf(
          'radarr_calendar_show_physical',
          l10n.radarrCalendarShowPhysical,
          header: 'Radarr',
        ),
        calendars.leaf(
          'radarr_calendar_show_date',
          l10n.calendarShowReleaseDate,
          header: 'Radarr',
        ),
        calendars.leaf(
          'radarr_calendar_hide_downloaded',
          l10n.radarrCalendarHideDownloaded,
          header: 'Radarr',
        ),
        calendars.leaf(
          'sonarr_calendar_show_episode_info',
          l10n.sonarrCalendarShowEpisodeInfo,
          header: 'Sonarr',
        ),
        calendars.leaf(
          'sonarr_calendar_show_date',
          l10n.calendarShowReleaseDate,
          header: 'Sonarr',
        ),
        calendars.leaf(
          'sonarr_calendar_hide_downloaded',
          l10n.sonarrCalendarHideDownloaded,
          header: 'Sonarr',
        ),
        if (calendarAvailable)
          calendars.leaf(
            'pref_calendar_row_see_all',
            l10n.calendarRowSeeAll,
            subtitle: l10n.calendarRowSeeAllSubtitle,
          ),
        seerrLists.screen(keywords: ['discovery rows', 'watchlist', 'trending']),
        seerrLists.leaf('seerr_rows_sort_by', seerrBrand(l10n.seerrRowsSorting)),
        seerrLists.leaf('seerr_rows_sort_order', l10n.sortOrder),
      ],
      customRows.screen(keywords: ['letterboxd', 'mdblist', 'tmdb', 'custom']),
    ],

    libraries.screen(keywords: ['media folders']),
    libraryVisibility.screen(keywords: [
      'hide library',
      'show in navigation',
      'latest media',
    ]),
    libraryOrder.screen(keywords: [
      'reorder libraries',
      'sort libraries',
      'my media',
      'navbar',
    ]),
    libraries.leaf(
      'enable_multi_server_libraries',
      l10n.multiServerLibraries,
      subtitle: l10n.showLibrariesFromAllServers,
    ),
    libraries.leaf(
      'merge_libraries_by_type',
      l10n.mergeLibrariesByType,
      subtitle: l10n.mergeLibrariesByTypeDescription,
      keywords: [
        'multi server',
        'all movies',
        'all series',
        'tv shows',
        'unified',
        'duplicates',
      ],
    ),
    libraries.leaf(
      'pref_show_book_discover_tab',
      l10n.showBookDiscoverTab,
      subtitle: l10n.showBookDiscoverTabDescription,
      keywords: ['books', 'audiobooks', 'open library', 'librivox'],
    ),
    libraries.leaf(
      'pref_book_folders_as_series',
      l10n.bookFoldersAsSeries,
      subtitle: l10n.bookFoldersAsSeriesDescription,
      keywords: ['books', 'series', 'folder'],
    ),
    libraries.leaf('pref_library_style', l10n.libraryStyle, keywords: [
      'classic',
      'modern',
      'docked',
      'header',
      'toolbar',
    ]),
    libraries.leaf('pref_book_library_style', l10n.bookLibraryStyle, keywords: [
      'books',
      'audiobooks',
      'classic',
      'reading room',
      'bookstore',
    ]),
    libraries.leaf('pref_music_library_style', l10n.musicLibraryStyle, keywords: [
      'music',
      'albums',
      'classic',
      'quick access',
      'immersive',
    ]),
    libraries.leaf(
      'pref_group_items_into_collections',
      l10n.groupItemsIntoCollections,
      subtitle: l10n.hideCollectionAssociatedItems,
      keywords: ['boxsets'],
    ),
    libraries.leaf(
      'pref_show_media_details_on_library_page',
      l10n.showMediaDetailsOnLibraryPage,
      subtitle: l10n.showMediaDetailsOnLibraryPageDescription,
    ),
    libraries.leaf(
      'pref_library_card_titles',
      l10n.libraryCardTitles,
      subtitle: l10n.libraryCardTitlesDescription,
      keywords: ['card text', 'names'],
    ),
    libraries.leaf(
      'pref_library_original_title_mode',
      l10n.showOriginalTitle,
      subtitle: l10n.showOriginalTitleLibraryDescription,
      keywords: ['original title', 'localized', 'foreign', 'language'],
    ),
    libraries.leaf(
      'pref_hide_backdrops_in_libraries',
      l10n.libraryBackdrops,
      keywords: ['background images', 'browsing'],
    ),
    libraries.leaf(
      'pref_use_detailed_sub_headings',
      l10n.useDetailedSubHeadings,
      subtitle: l10n.useDetailedSubHeadingsDescription,
    ),
    libraries.leaf(
      'pref_hide_library_watch_progress',
      l10n.hideHomeWatchProgress,
      subtitle: l10n.hideHomeWatchProgressSubtitle,
      keywords: ['resume', 'played'],
    ),
    libraries.leaf(
      'pref_hide_library_unwatched_count',
      l10n.hideHomeUnwatchedCount,
      subtitle: l10n.hideHomeUnwatchedCountSubtitle,
      keywords: ['unplayed'],
    ),

    mediaBar.screen(keywords: ['featured', 'carousel', 'banner', 'hero']),
    mediaBar.leaf('mediaBarMode', l10n.mediaBarMode),
    mediaBar.leaf('mediaBarContentType', l10n.contentType, keywords: [
      'movies',
      'shows',
    ]),
    mediaBar.leaf('mediaBarSourceType', l10n.mediaBarSourceType, keywords: [
      'random',
      'recently added',
      'recently released',
      'newest',
      'new seasons',
      'new episodes',
      'new movies',
    ]),
    mediaBar.leaf(
      'mediaBarNewReleaseBanner',
      l10n.mediaBarNewReleaseBanner,
      subtitle: l10n.mediaBarNewReleaseBannerAllDescription,
      keywords: ['new season', 'new episode', 'new movie', 'badge'],
    ),
    mediaBar.leaf(
      'mediaBarNewReleaseKinds',
      l10n.mediaBarNewReleaseKinds,
      keywords: ['new movie', 'new season', 'new episode', 'new series'],
    ),
    mediaBar.leaf(
      'mediaBarNewReleaseDays',
      l10n.mediaBarNewEpisodeDays,
      subtitle: l10n.mediaBarNewReleaseDaysDescription,
    ),
    mediaBar.leaf(
      'mediaBarNewMovieDays',
      l10n.mediaBarNewMovieDays,
      subtitle: l10n.mediaBarNewMovieDaysDescription,
      keywords: ['new movie'],
    ),
    mediaBar.leaf(
      'mediaBarNewMovieDetail',
      l10n.mediaBarNewMovieDetail,
      subtitle: l10n.mediaBarNewMovieDetailDescription,
      keywords: ['tagline', 'slogan', 'new movie'],
    ),
    // Shown only when the bar can hold series, as on the screen.
    if (prefs.get(UserPreferences.mediaBarContentType) !=
        UserPreferences.mediaBarContentTypeMovies)
      mediaBar.leaf(
        'mediaBarFollowedFirst',
        l10n.mediaBarFollowedFirst,
        subtitle: l10n.mediaBarFollowedFirstDescription,
        keywords: ['started', 'favorite', 'watching', 'series'],
      ),
    if (!PlatformDetection.useMobileUi)
      mediaBar.leaf(
        'mediaBarRowPeek',
        l10n.peekHomeRows,
        subtitle: l10n.peekHomeRowsDescription,
        keywords: ['peek', 'first row'],
      ),
    mediaBar.leaf('mediaBarItemCount', l10n.itemCount),
    mediaBar.leaf(
      'mediaBarSortOrder',
      l10n.mediaBarSortOrder,
      subtitle: l10n.mediaBarSortOrderDescription,
      keywords: [
        'sort',
        'order',
        'random',
        'date added',
        'release date',
        'newest',
        'oldest',
      ],
    ),
    mediaBar.leaf('mediaBarOverlayColor', l10n.mediaBarOverlayColor, keywords: [
      'tint',
    ]),
    mediaBar.leaf(
      'mediaBarOverlayOpacity',
      l10n.mediaBarOverlayOpacity,
      keywords: ['transparency'],
    ),
    mediaBar.leaf(
      'mediaBarEnableAdditionalRatings',
      l10n.additionalRatings,
      subtitle: l10n.showMdbListAndTmdbRatings,
      keywords: ['imdb', 'rotten tomatoes'],
      header: l10n.ratings,
    ),
    mediaBar.leaf(
      'mediaBarEnabledRatings',
      l10n.ratingSources,
      subtitle: l10n.ratingSourcesDescription,
      header: l10n.ratings,
    ),
    mediaBar.leaf(
      'mediaBarShowRatingLabels',
      l10n.ratingLabels,
      subtitle: l10n.showLabelsNextToIcons,
      header: l10n.ratings,
    ),
    mediaBar.leaf(
      'mediaBarShowRatingBadges',
      l10n.ratingBadges,
      subtitle: l10n.showDecorativeBadges,
      header: l10n.ratings,
    ),
    mediaBar.leaf('mediaBarLibraryIds', l10n.sourceLibraries),
    mediaBar.leaf('mediaBarCollectionIds', l10n.sourceCollections),
    mediaBar.leaf('mediaBarExcludedGenres', l10n.excludedGenres),
    mediaBar.leaf(
      'mediaBarAutoAdvance',
      l10n.autoAdvance,
      subtitle: l10n.autoAdvanceSlides,
      keywords: ['rotate', 'slideshow'],
    ),
    mediaBar.leaf('mediaBarIntervalMs', l10n.autoAdvanceInterval),
    mediaBar.leaf(
      'mediaBarTrailerPreview',
      l10n.trailerPreview,
      subtitle: l10n.autoPlayTrailers,
    ),
    mediaBar.leaf(
      'mediaBarTrailerAudio',
      l10n.trailerAudio,
      subtitle: l10n.enableTrailerAudio,
      keywords: ['mute'],
    ),
    mediaBar.leaf(
      'trailerVolume',
      l10n.trailerVolume,
      subtitle: l10n.trailerVolumeDescription,
      keywords: ['loud', 'quiet'],
    ),
    mediaBar.leaf(
      'mediaBarTrailerCaptions',
      l10n.trailerCaptions,
      subtitle: l10n.trailerCaptionsDescription,
      keywords: ['subtitles'],
    ),


    seasonal.screen(
      keywords: [
        'snow',
        'christmas',
        'fireworks',
        'confetti',
        'petals',
        'spring',
        'fireflies',
        'summer',
        'leaves',
        'halloween',
        'bats',
        'holiday',
      ],
    ),
    seasonal.leaf(
      'seasonalDensity',
      l10n.seasonalDensity,
      keywords: ['particles', 'amount', 'light', 'heavy'],
    ),
    if (PlatformDetection.isTV || PlatformDetection.isDesktop)
      seasonal.leaf(
        'seasonalFollower',
        l10n.seasonalFollower,
        subtitle: PlatformDetection.isTV
            ? l10n.seasonalFollowerDescription
            : l10n.seasonalFollowerPointerDescription,
        keywords: ['planchette', 'cursor', 'pointer', 'mouse'],
      ),
    loadingAnimation.screen(keywords: ['spinner', 'runner', 'moon', 'logo', 'loading']),
    loadingAnimation.leaf(
      'loadingAnimationImage',
      l10n.loadingAnimationImage,
    ),
    loadingAnimation.leaf(
      'loadingAnimationSize',
      l10n.loadingAnimationSize,
    ),
    loadingAnimation.leaf(
      'loadingAnimationPosition',
      l10n.loadingAnimationPosition,
    ),
    loadingAnimation.leaf(
      'loadingAnimationSpeed',
      l10n.loadingAnimationSpeed,
    ),
    loadingAnimation.leaf(
      'showLoadingAnimationText',
      l10n.showLoadingAnimationText,
    ),

    playback.screen(keywords: ['video', 'audio', 'subtitles', 'player']),
    video.screen(keywords: ['player', 'playback']),
    if (PlatformDetection.isAndroid)
      video.leaf(
        'playback_engine_preference',
        l10n.settingsPlaybackEngineAndroidTv,
        keywords: ['exoplayer', 'mpv', 'media3', 'engine'],
      ),
    if (offersApplePlayerChoice)
      video.leaf(
        'pref_apple_player_ui',
        l10n.settingsApplePlayerUi,
        keywords: ['native player', 'apple tv player', 'player'],
      ),
    video.leaf(
      'showDescriptionOnPause',
      l10n.showDescriptionOnPause,
      subtitle: l10n.dimVideoShowOverview,
    ),
    video.leaf('player_zoom_mode', l10n.playerZoomMode, keywords: [
      'aspect ratio',
      'fill',
      'stretch',
    ]),
    if (PlatformDetection.isIOS)
      video.leaf(
        'pref_video_clear_of_dynamic_island',
        l10n.keepVideoClearOfDynamicIsland,
        subtitle: l10n.keepVideoClearOfDynamicIslandDescription,
        keywords: ['notch', 'dynamic island', 'camera', 'safe area'],
      ),
    if (letterboxCropSettingVisible()) ...[
      video.leaf(
        'crop_black_bars',
        l10n.cropBlackBars,
        keywords: ['letterbox', 'cropdetect', 'black bars', 'mpv', 'android'],
      ),
      video.leaf(
        'crop_black_bars_interval_seconds',
        l10n.cropBlackBarsRecropInterval,
        keywords: ['letterbox', 'dynamic crop', 'aspect ratio', 'imax'],
      ),
    ],
    playbackTime.screen(keywords: [
      'time left',
      'time remaining',
      'ends at',
      'duration',
      'progress bar',
    ]),
    playbackTime.leaf(
      'playback_time_above_left',
      l10n.playbackTimeAboveBarLeft,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_above_center',
      l10n.playbackTimeAboveBarCenter,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_above_right',
      l10n.playbackTimeAboveBarRight,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_left',
      l10n.playbackTimeBelowBarLeft,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_center',
      l10n.playbackTimeBelowBarCenter,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'playback_time_below_right',
      l10n.playbackTimeBelowBarRight,
      subtitle: l10n.playbackTimeSlotDescription,
    ),
    playbackTime.leaf(
      'music_playback_time_display',
      l10n.playbackTimeMusicSection,
      subtitle: l10n.settingsMusicPlaybackTimeDescription,
      keywords: ['music', 'song', 'track'],
    ),
    video.leaf(
      'trickplay_mode',
      l10n.trickPlay,
      subtitle: l10n.showPreviewThumbnailsWhenSeeking,
      keywords: [
        'scrubbing',
        'seek thumbnails',
        'preview size',
        'distance from seekbar',
        'follow scrub',
      ],
    ),
    if (PlatformDetection.useDesktopUi)
      video.leaf(
        'desktop_scroll_wheel_action',
        l10n.settingsScrollWheelAction,
        keywords: ['mouse', 'volume'],
      ),
    video.leaf('pref_resume_preroll', l10n.resumeRewind, keywords: [
      'rewind on resume',
    ]),
    video.leaf('unpauseRewindDuration', l10n.unpauseRewind),
    video.leaf('skipBackLength', l10n.skipBackLength, keywords: ['seek back']),
    video.leaf('skipForwardLength', l10n.skipForwardLength, keywords: [
      'seek forward',
    ]),
    if (PlatformDetection.isAppleTV)
      video.leaf(
        'appleTvClickpadSeekMode',
        l10n.clickpadSeeking,
        subtitle: l10n.clickpadSeekingDescription,
        keywords: ['remote', 'touchpad', 'accidental skip', 'seek lock'],
      ),
    video.leaf(
      'controlsHideDelay',
      l10n.settingsHideControlsAfter,
      subtitle: l10n.settingsHideControlsAfterDescription,
      keywords: ['osd', 'timeout', 'auto hide', 'player ui'],
    ),
    video.leaf(
      'hdrControlsDimming',
      l10n.settingsHdrControlsDimming,
      subtitle: l10n.settingsHdrControlsDimmingDescription,
      keywords: ['osd', 'brightness', 'dim', 'player ui'],
    ),
    video.leaf(
      'showChapterMarkers',
      l10n.showChapterMarkers,
      subtitle: l10n.showChapterMarkersDescription,
      keywords: ['seek bar', 'seekbar', 'progress bar', 'chapters', 'marks'],
    ),
    if (PlatformDetection.useMobileUi) ...[
      video.leaf(
        'osdLockEnabled',
        l10n.osdLockButton,
        subtitle: l10n.osdLockButtonDescription,
        keywords: ['lock controls'],
      ),
      video.leaf(
        'playerSwipeGestures',
        l10n.playerSwipeGestures,
        subtitle: l10n.playerSwipeGesturesDescription,
        keywords: ['swipe', 'gestures', 'volume', 'brightness'],
      ),
      video.leaf(
        'pref_player_swipe_seek',
        l10n.playerSwipeSeek,
        subtitle: l10n.playerSwipeSeekDescription,
        keywords: ['swipe', 'gestures', 'seek', 'scrub', 'rewind'],
      ),
      video.leaf(
        'pref_gesture_indicator_placement',
        l10n.invertGestureIndicators,
        subtitle: l10n.invertGestureIndicatorsDescription,
        keywords: [
          'gesture',
          'indicator',
          'invert',
          'brightness',
          'volume',
          'swipe',
          'opposite',
        ],
      ),
    ],
    osdButtons.screen(keywords: [
      'player buttons',
      'hide',
      'reorder',
      'quality',
      'zoom',
      'speed',
    ]),
    if (!PlatformDetection.isTV)
      osdButtons.leaf(
        'pref_player_transport_position',
        l10n.playerTransportPosition,
        subtitle: l10n.playerTransportPositionDescription,
        keywords: ['docked', 'on screen', 'play button', 'center', 'controls'],
      ),
    quality.screen(keywords: ['bitrate', 'resolution', 'hdr', 'decoder']),
    quality.leaf('pref_max_bitrate', l10n.maxStreamingBitrate, keywords: [
      'quality',
      'bandwidth',
      'transcode',
    ]),
    quality.leaf('pref_max_video_resolution', l10n.maxResolution, keywords: [
      '4k',
      '1080p',
      'transcode',
    ]),
    if (!PlatformDetection.isWeb)
      quality.leaf(
        'buffer_ahead',
        l10n.bufferAhead,
        subtitle: l10n.bufferAheadDescription,
        keywords: [
          'buffer',
          'buffering',
          'pre-buffer',
          'cache',
          'read ahead',
          'network',
        ],
      ),
    if (liveTvOnAnyServer)
      quality.leaf(
        'pref_live_direct',
        l10n.settingsLiveTvDirect,
        subtitle: l10n.settingsLiveTvDirectSubtitle,
        keywords: ['live tv'],
      ),
    if (!PlatformDetection.isWeb && !PlatformDetection.isAppleTV)
      quality.leaf(
        'hardware_decoding',
        l10n.hardwareDecoding,
        subtitle: l10n.hardwareDecodingSubtitle,
        keywords: ['gpu', 'acceleration'],
      ),
    if (PlatformDetection.offersHevcSoftwareDecode)
      quality.leaf(
        'hevc_software_direct_play',
        l10n.hevcSoftwareDirectPlay,
        subtitle: l10n.hevcSoftwareDirectPlaySubtitle,
        keywords: ['hevc', 'h265', 'x265', 'software decode'],
      ),
    if (PlatformDetection.offersAv1SoftwareUhd)
      quality.leaf(
        'av1_software_uhd_direct_play',
        l10n.av1SoftwareUhdDirectPlay,
        subtitle: l10n.av1SoftwareUhdDirectPlaySubtitle,
        keywords: ['av1', '4k', 'uhd', 'software decode'],
      ),
    if (PlatformDetection.isApple || PlatformDetection.isAppleTV) ...[
      quality.leaf(
        'upscale_low_resolution_video',
        l10n.upscaleLowResolutionVideo,
        subtitle: l10n.upscaleLowResolutionVideoSubtitle,
        keywords: ['upscale', 'sd', '720p', 'sharpen', 'super resolution'],
      ),
      quality.leaf(
        'upscale_full_hd_video',
        l10n.upscaleFullHdVideo,
        subtitle: l10n.upscaleFullHdVideoSubtitle,
        keywords: ['upscale', '1080p', 'full hd', '4k', 'sharpen', 'lanczos'],
      ),
      quality.leaf(
        'upscale_animation_line_art',
        l10n.upscaleAnimationLineArt,
        subtitle: l10n.upscaleAnimationLineArtSubtitle,
        keywords: ['upscale', 'anime', 'animation', 'cartoon', 'anime4k'],
      ),
    ],
    if (PlatformDetection.isAppleTV || PlatformDetection.isMacOS)
      quality.leaf(
        'hdr_tone_map_peak_nits',
        l10n.hdrToneMapping,
        subtitle: l10n.hdrToneMappingDescription,
        keywords: ['hdr', 'hdr10', 'tone mapping', 'nits', 'brightness'],
      ),
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) ...[
      quality.leaf(
        'exoplayer_prefer_ffmpeg',
        l10n.preferSoftwareDecoders,
        subtitle: l10n.preferSoftwareDecodersSubtitle,
        keywords: ['ffmpeg'],
      ),
      quality.leaf(
        'redetect_display',
        l10n.settingsRedetectDisplay,
        subtitle: l10n.settingsRedetectDisplayDescription,
        keywords: ['hdr', 'dolby vision', 'detect', 'edid', 'transcode'],
      ),
      quality.leaf(
        'display_is_sdr',
        l10n.settingsDisplayIsSdr,
        keywords: ['hdr', 'sdr', 'dolby vision'],
      ),
      quality.leaf(
        'dolby_vision_fallback_behavior',
        l10n.settingsDolbyVisionFallback,
        keywords: ['hdr'],
      ),
      quality.leaf(
        'dolby_vision_profile7_direct_play_behavior',
        l10n.settingsDolbyVisionProfile7DirectPlay,
        keywords: ['hdr', 'profile 7'],
      ),
      quality.leaf(
        'refresh_rate_switching_behavior',
        l10n.refreshRateSwitching,
        keywords: ['frame rate', 'hz', '24p'],
      ),
    ],
    if (PlatformDetection.isAppleTV)
      quality.leaf(
        'cadence_slowdown',
        l10n.cadenceSlowdown,
        subtitle: l10n.cadenceSlowdownSubtitle,
        keywords: ['frame rate', 'hz', '24p', 'stutter', 'judder', 'match'],
      ),
    quality.leaf('video_start_delay', l10n.settingsVideoStartDelay),
    if (PlatformDetection.isWindows)
      quality.leaf('auto_hdr_switching_behavior', l10n.autoHdrSwitching),
    if (PlatformDetection.supportsNativeHdrWindow)
      quality.leaf(
        'video_renderer',
        l10n.videoRenderer,
        subtitle: l10n.videoRendererDescription,
        keywords: [
          'native window',
          'hdr10',
          'passthrough',
          'sdr',
          'judder',
          'stutter',
          'compatibility',
        ],
      ),

    audio.screen(keywords: ['sound', 'passthrough']),
    audio.leaf(
      'audio_night_mode',
      l10n.nightMode,
      subtitle: l10n.compressDynamicRange,
      keywords: ['loudness', 'volume leveling'],
    ),
    if (PlatformDetection.isApple || PlatformDetection.isAppleTV)
      audio.leaf(
        'loudness_target_lufs',
        l10n.loudnessTarget,
        subtitle: l10n.loudnessTargetDescription,
        keywords: ['loudness', 'volume', 'quiet', 'lufs', 'normalize'],
      ),
    audio.leaf(
      'pref_audio_language',
      l10n.defaultAudioLanguage,
      keywords: ['track'],
    ),
    audio.leaf('pref_fallback_audio_language', l10n.fallbackAudioLanguage),
    audio.leaf(
      'pref_prefer_default_audio_track',
      l10n.preferDefaultAudioTrack,
      subtitle: l10n.preferFileDefaultAudioTrackDescription,
    ),
    audio.leaf(
      'pref_prefer_audio_description',
      l10n.preferAudioDescription,
      subtitle: l10n.preferAudioDescriptionDescription,
      keywords: ['accessibility'],
    ),
    if (!PlatformDetection.isWeb) ...[
      if (PlatformDetection.systemDecidesPassthrough)
        audio.leaf(
          'passthrough_system_note',
          l10n.passthrough,
          subtitle: l10n.settingsAudioPassthroughSystemNote,
          keywords: ['passthrough', 'bitstream', 'receiver', 'output'],
        )
      else
        audio.leaf(
          'pref_audio_passthrough_mode',
          l10n.settingsAudioPassthroughMode,
          keywords: ['passthrough', 'bitstream', 'receiver', 'output'],
        ),
      if (PlatformDetection.isAndroid && PlatformDetection.isTV)
        audio.leaf(
          'pref_audio_passthrough_output',
          l10n.settingsAudioPassthroughOutput,
          subtitle: l10n.settingsAudioPassthroughOutputDescription,
          keywords: [
            'iec',
            'audiotrack',
            'bitstream',
            'packer',
            'kodi',
            'raw',
            'no sound',
            'silent',
            'silence',
          ],
        ),
      if (PlatformDetection.isLinux)
        audio.leaf(
          'pref_passthrough_silent_fallback',
          l10n.settingsAudioPassthroughFallback,
          subtitle: l10n.settingsAudioPassthroughFallbackDescription,
          keywords: ['bitstream', 'decode', 'no sound', 'silent', 'silence'],
        ),
      audio.leaf(
        'pref_downmix_to_stereo',
        l10n.downmixToStereo,
        keywords: ['stereo', 'downmix', '2.0'],
      ),
      if (PlatformDetection.isIOS || PlatformDetection.isAppleTV)
        audio.leaf(
          'binaural_headphones',
          l10n.binauralHeadphones,
          subtitle: l10n.binauralHeadphonesSubtitle,
          keywords: ['spatial', 'surround', '3d', 'airpods'],
        ),
      if (PlatformDetection.isAppleTV)
        audio.leaf(
          'atmos_speaker_layout',
          l10n.atmosSpeakerLayout,
          subtitle: l10n.atmosSpeakerLayoutDescription,
          keywords: ['atmos', 'dolby', 'height', 'speakers', 'av1'],
        ),
      audio.leaf(
        'pref_max_audio_channels',
        l10n.settingsMaxAudioChannels,
        keywords: ['5.1', '7.1', 'stereo'],
      ),
      audio.leaf('audio_fallback_codec', l10n.settingsAudioFallbackCodec),
      audio.leaf(
        'pref_transcode_audio_codecs',
        l10n.transcodeAudioCodecs,
        keywords: ['transcode', 'convert', 'aac', 'opus', 'pcm', 'direct play'],
      ),
      if (!PlatformDetection.systemDecidesPassthrough) ...[
        audio.leaf(
          'pref_passthrough_ac3',
          l10n.ac3Passthrough,
          keywords: ['dolby digital', 'bitstream'],
        ),
        audio.leaf(
          'pref_passthrough_eac3',
          l10n.settingsAudioEac3Passthrough,
          keywords: ['dolby digital plus', 'atmos', 'bitstream'],
        ),
        audio.leaf(
          'pref_passthrough_dts_core',
          l10n.settingsAudioDtsCorePassthrough,
          keywords: ['dts', 'bitstream'],
        ),
        audio.leaf(
          'pref_passthrough_dts_hd',
          l10n.settingsAudioDtsHdPassthrough,
          keywords: ['dts', 'dts:x', 'bitstream'],
        ),
        audio.leaf(
          'pref_passthrough_truehd',
          l10n.settingsAudioTrueHdPassthrough,
          keywords: ['truehd', 'atmos', 'bitstream'],
        ),
      ],
    ],

    subtitles.screen(keywords: ['captions', 'cc']),
    subtitles.leaf('pref_subtitle_mode', l10n.subtitleMode, keywords: [
      'always',
      'forced',
      'none',
    ]),
    if (!PlatformDetection.isWeb)
      subtitles.leaf(
        'pref_rewind_subtitles',
        l10n.rewindSubtitles,
        subtitle: l10n.rewindSubtitlesDescription,
        keywords: ['rewind', 'skip back', 'captions', 'dialogue'],
      ),
    subtitles.leaf(
      'pref_quick_subtitle_toggle',
      l10n.quickSubtitleToggle,
      subtitle: PlatformDetection.isTV
          ? l10n.quickSubtitleToggleDescriptionTv
          : PlatformDetection.useDesktopUi
          ? l10n.quickSubtitleToggleDescriptionDesktop
          : l10n.quickSubtitleToggleDescriptionMobile,
      keywords: ['quick toggle', 'captions', 'cc', 'dpad', 'shortcut'],
    ),
    if (prefs.get(UserPreferences.quickSubtitleToggle))
      subtitles.leaf(
        'pref_quick_subtitle_toggle_toast',
        l10n.quickSubtitleToggleToast,
        subtitle: l10n.quickSubtitleToggleToastDescription,
        keywords: ['toast', 'notification', 'captions', 'cc'],
      ),
    subtitles.leaf('pref_subtitle_language', l10n.defaultSubtitleLanguage),
    subtitles.leaf(
      'pref_subtitle_download_languages',
      l10n.subtitleDownloadLanguages,
      keywords: ['download', 'opensubtitles'],
    ),
    subtitles.leaf(
      'pref_secondary_subtitles_enabled',
      l10n.secondarySubtitleTrack,
      subtitle: l10n.secondarySubtitlesEnabledSubtitle,
      keywords: ['dual subtitles', 'two subtitles'],
    ),
    subtitles.leaf(
      'pref_secondary_subtitle_language',
      l10n.preferredSecondarySubtitleLanguage,
    ),
    subtitles.leaf(
      'pref_fallback_subtitle_language',
      l10n.fallbackSubtitleLanguage,
    ),
    subtitles.leaf(
      'prefer_sdh_subtitles',
      l10n.preferSdhSubtitles,
      subtitle: l10n.preferSdhSubtitlesSubtitle,
      keywords: ['hearing impaired', 'accessibility'],
    ),
    subtitles.leaf(
      'prefer_text_subtitles',
      l10n.preferTextSubtitles,
      subtitle: l10n.preferTextSubtitlesSubtitle,
      keywords: ['text', 'srt', 'vtt', 'pgs', 'bitmap', 'accessibility'],
    ),
    subtitles.leaf(
      'prefer_external_subtitles',
      l10n.preferExternalSubtitles,
      subtitle: l10n.preferExternalSubtitlesSubtitle,
      keywords: ['external', 'sidecar', 'download'],
    ),
    subtitles.leaf(
      'pgs_enabled',
      l10n.pgsDirectPlay,
      subtitle: l10n.directPlayPgsSubtitles,
    ),
    subtitles.leaf(
      'ass_enabled',
      l10n.assSsaDirectPlay,
      subtitle: l10n.directPlayAssSsaSubtitles,
      keywords: ['anime'],
    ),
    subtitleStyle.screen(keywords: [
      'subtitle size',
      'subtitle color',
      'font',
      'position',
    ]),
    subtitleStyle.leaf('subtitles_text_color', l10n.textFillColor),
    subtitleStyle.leaf(
      'subtitles_text_stroke_color',
      l10n.textStrokeColor,
      keywords: ['outline'],
    ),
    subtitleStyle.leaf('subtitles_background_color', l10n.backgroundColor),
    subtitleStyle.leaf('subtitles_text_size', l10n.subtitleSize, keywords: [
      'font size',
    ]),
    subtitleStyle.leaf(
      'subtitles_offset_position',
      l10n.verticalOffset,
      keywords: ['position', 'height'],
    ),
    subtitleStyle.leaf(
      'subtitles_stroke_width',
      l10n.subtitleStrokeWidth,
      keywords: ['outline', 'border', 'thickness'],
    ),
    subtitleStyle.leaf('subtitles_text_weight', l10n.subtitleBold),
    subtitleStyle.leaf(
      'subtitles_font',
      l10n.subtitleFont,
      subtitle: l10n.subtitleFontDescription,
      keywords: ['typeface', 'font family'],
    ),
    subtitleStyle.leaf(
      'subtitles_shadow',
      l10n.subtitleShadow,
      keywords: ['drop shadow', 'blur'],
    ),
    subtitleStyle.leaf(
      'subtitles_hdr_separate',
      l10n.subtitleHdrSeparate,
      subtitle: l10n.subtitleHdrSeparateSubtitle,
      keywords: ['hdr', 'brightness', 'grey'],
    ),

    automation.screen(keywords: ['skip intro', 'autoplay', 'queue']),
    automation.leaf(
      'pref_enable_cinema_mode',
      l10n.settingsCinemaMode,
      subtitle: l10n.settingsCinemaModeSubtitle,
      keywords: ['trailers before movie'],
    ),
    automation.leaf(
      'pref_enable_cinema_mode_episodes',
      l10n.settingsCinemaModeEpisodes,
      subtitle: l10n.settingsCinemaModeEpisodesSubtitle,
      keywords: ['trailers before episode', 'preroll', 'pre-roll', 'tv'],
    ),
    if (prefs.get(UserPreferences.cinemaModeEnabled) ||
        prefs.get(UserPreferences.cinemaModeEpisodesEnabled))
      automation.leaf(
        'pref_cinema_mode_skip_enabled',
        l10n.cinemaSkipPrerolls,
        subtitle: l10n.cinemaSkipPrerollsDescription,
        keywords: ['cinema mode trailer preroll pre-roll skip'],
      ),
    for (final type in configurableMediaSegmentTypes)
      automation.leaf(
        'media_segment_actions_${type.name}',
        l10n.settingsMediaSegmentTypeAction(type.displayName),
        keywords: [
          'skip',
          'segments',
          type.name,
          if (type == MediaSegmentType.outro) 'credits',
        ],
      ),
    automation.leaf(
      'pref_media_segment_countdown',
      l10n.settingsMediaSegmentCountdown,
    ),
    automation.leaf(
      'pref_media_segment_auto_hide',
      l10n.settingsSkipButtonAutoHide,
      subtitle: l10n.settingsSkipButtonAutoHideDescription,
      keywords: ['auto dismiss', 'skip intro', 'skip button'],
    ),
    automation.leaf(
      'pref_autoplay_next_episode',
      l10n.autoplayNextEpisode,
      subtitle: l10n.autoplayNextEpisodeSubtitle,
      keywords: ['binge'],
    ),
    automation.leaf('next_up_behavior', l10n.nextUpDisplay, keywords: [
      'next episode prompt',
    ]),
    automation.leaf('next_up_timeout', l10n.nextUpTimeout),
    automation.leaf(
      'replace_skip_outro_with_next_up',
      l10n.replaceSkipOutroWithNextUpDisplay,
      subtitle: l10n.replaceSkipOutroWithNextUpDisplaySubtitle,
    ),
    automation.leaf(
      'pref_show_next_air_date',
      l10n.showNextAirDate,
      subtitle: l10n.showNextAirDateSubtitle,
      keywords: ['next episode', 'upcoming', 'sonarr'],
    ),
    automation.leaf(
      'enable_still_watching',
      l10n.stillWatchingPrompt,
      subtitle: l10n.stillWatchingPromptDescription,
      keywords: ['are you still watching'],
    ),

    if (!PlatformDetection.isWeb) ...[
      downloads.screen(keywords: ['offline', 'storage']),
      downloads.leaf('image_cache_limit_mb', l10n.imageCacheLimit, keywords: [
        'storage',
        'disk',
      ]),
      downloads.leaf('clear_image_cache', l10n.clearImageCache),
    ],
    if (PlatformDetection.supportsOfflineDownloads &&
        !PlatformDetection.isWeb) ...[
      downloads.leaf(
        'download_default_quality',
        l10n.defaultDownloadQuality,
        keywords: ['offline quality'],
      ),
      downloads.leaf(
        'download_wifi_only',
        l10n.wifiOnlyDownloads,
        subtitle: l10n.onlyDownloadOnWifi,
        keywords: ['cellular', 'data'],
      ),
      downloads.leaf(
        'download_concurrent_count',
        l10n.settingsConcurrentDownloads,
        subtitle: l10n.settingsConcurrentDownloadsDescription,
        keywords: ['parallel', 'simultaneous'],
      ),
      downloads.leaf('download_storage_limit_mb', l10n.storageLimit),
      downloads.leaf(
        'download_remove_watched_after_hours',
        l10n.removeWatchedDownloads,
        subtitle: l10n.removeWatchedDownloadsSubtitle,
        keywords: ['delete', 'watched', 'automatic', 'cleanup', 'space'],
        header: l10n.storage,
      ),
      if (AutoDownloadService.isSupportedPlatform) ...[
        downloads.leaf(
          'smart_downloads_enabled',
          l10n.smartDownloadsEnable,
          subtitle: l10n.smartDownloadsEnableDescription,
          keywords: ['smart', 'next episode', 'series', 'automatic', 'delete'],
          header: l10n.smartDownloadsSection,
        ),
        downloads.leaf(
          'smart_downloads_keep_ready',
          l10n.smartDownloadsKeepReady,
          keywords: ['smart', 'episodes', 'ahead'],
          header: l10n.smartDownloadsSection,
        ),
        downloads.leaf(
          'auto_download_enabled',
          l10n.autoDownloadEnable,
          subtitle: l10n.autoDownloadEnableSubtitle,
          keywords: ['follow', 'series', 'subscription'],
          header: l10n.autoDownloadSection,
        ),
        downloads.leaf(
          'auto_download_keep_unwatched',
          l10n.autoDownloadKeepUnwatched,
          keywords: ['episodes', 'limit'],
          header: l10n.autoDownloadSection,
        ),
        downloads.leaf(
          'auto_download_delete_after_hours',
          l10n.autoDownloadDelete,
          subtitle: l10n.autoDownloadDeleteFollowedSubtitle,
          keywords: ['watched', 'remove'],
          header: l10n.autoDownloadSection,
        ),
        downloads.leaf(
          'auto_download_background_refresh',
          l10n.autoDownloadBackgroundRefresh,
          subtitle: l10n.autoDownloadBackgroundRefreshSubtitle,
          keywords: ['background', 'periodic'],
          header: l10n.autoDownloadSection,
        ),
      ],
      downloads.leaf('download_custom_path', l10n.downloadLocation, keywords: [
        'folder',
        'path',
      ]),
      downloads.leaf(
        'clear_all_downloads',
        l10n.clearAllDownloads,
        keywords: ['delete downloads'],
      ),
    ],

    if (canToggleGameBackend && gamesOnAnyServer)
      playback.leaf(
        'pref_use_native_emulator',
        l10n.useNativeEmulator,
        subtitle: l10n.useNativeEmulatorSubtitle,
        keywords: ['games', 'retroarch'],
      ),
    if (usesOnScreenControls)
      playback.leaf(
        'pref_game_playback_orientation',
        l10n.gameOrientation,
        subtitle: l10n.gameOrientationSubtitle,
        keywords: ['rotate', 'landscape', 'portrait', 'games'],
      ),
    if (supportsCoreDownloads && usesNativeGameBackend && gamesOnAnyServer)
      emulatorCores.screen(keywords: ['retroarch', 'games', 'systems']),
    if (usesNativeGameBackend)
      downloadedGames.screen(keywords: ['roms', 'storage']),

    syncplay.screen(
      keywords: ['watch together', 'watch party', 'syncplay', 'group', 'sync'],
    ),
    syncplay.leaf(
      'pref_syncplay_enabled',
      l10n.settingsSyncplayEnabled,
      subtitle: l10n.settingsSyncplayEnabledSubtitle,
    ),
    if (anySignedInServerSupports((f) => f.supportsSyncPlay))
      syncplay.leaf(
        'pref_watch_party_service',
        l10n.watchPartyStartWith,
        subtitle: l10n.watchPartyServiceNote,
        keywords: ['syncplay', 'moonbase'],
      ),
    syncplay.leaf(
      'pref_watch_party_chat_overlay',
      l10n.watchPartyChatOverlay,
      subtitle: l10n.watchPartyChatOverlaySubtitle,
    ),
    syncplay.leaf(
      'pref_watch_party_alerts',
      l10n.watchPartyAlerts,
      subtitle: l10n.watchPartyAlertsSubtitle,
      keywords: ['notifications', 'banner'],
    ),

    if (PlatformDetection.isAndroid ||
        (!PlatformDetection.isTV &&
            !PlatformDetection.isIOS &&
            !PlatformDetection.isWeb))
      advanced.screen(keywords: ['mpv', 'tuning', 'external player']),
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) ...[
      advanced.leaf(
        'media3_tunneling_disabled',
        l10n.enableTunnelingTitle,
        subtitle: l10n.enableTunnelingSubtitle,
      ),
    ],
    if (PlatformDetection.isAndroid) ...[
      advanced.leaf(
        'external_player',
        l10n.useExternalPlayer,
        subtitle: l10n.useExternalPlayerSubtitle,
        keywords: ['vlc', 'just player'],
      ),
      advanced.leaf(
        'external_player_live_tv_only',
        l10n.externalPlayerLiveTvOnly,
        subtitle: l10n.externalPlayerLiveTvOnlySubtitle,
        keywords: ['vlc', 'channel'],
      ),
    ],
    if (!PlatformDetection.isTV &&
        !PlatformDetection.isIOS &&
        !PlatformDetection.isWeb)
      advanced.leaf(
        'custom_mpv_conf_enabled',
        l10n.enableCustomMpvConf,
        subtitle: l10n.applyMpvConfBeforePlayback,
        keywords: ['mpv config'],
      ),

    if (_integrationsOffered)
      services.screen(
        keywords: [
          'seerr',
          'calendar',
          'achievements',
          'notifications',
          'services',
        ],
      ),
    if (calendarAvailable) ...[
      calendarSettings.screen(
        keywords: ['sonarr', 'radarr', 'upcoming', 'schedule'],
      ),
      calendarSettings.leaf(
        'pref_calendar_style',
        l10n.calendarSettingsStyle,
        subtitle: l10n.calendarSettingsStyleDescription,
        keywords: [
          l10n.calendarSettingsStyleAgenda,
          l10n.calendarSettingsStyleCountdown,
        ],
      ),
      calendarSettings.leaf(
        'pref_calendar_week_start',
        l10n.calendarSettingsWeekStart,
        keywords: [l10n.adminDaySunday, l10n.adminDayMonday],
      ),
      calendarSettings.leaf(
        'pref_calendar_scope',
        l10n.calendarSettingsScope,
        subtitle: l10n.calendarSettingsScopeDescription,
        keywords: [l10n.calendarSettingsScopeMyShows, 'favorites'],
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'pref_calendar_show_episodes',
        l10n.episodes,
        keywords: ['sonarr'],
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'pref_calendar_show_movies',
        l10n.movies,
        keywords: ['radarr'],
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'radarr_calendar_show_cinema',
        l10n.radarrCalendarShowCinema,
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'radarr_calendar_show_digital',
        l10n.radarrCalendarShowDigital,
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'radarr_calendar_show_physical',
        l10n.radarrCalendarShowPhysical,
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'pref_calendar_libraries',
        l10n.libraries,
        header: l10n.calendarSettingsWhatShows,
      ),
      calendarSettings.leaf(
        'pref_calendar_unmonitored',
        l10n.calendarSettingsUnmonitored,
        subtitle: l10n.calendarSettingsUnmonitoredSubtitle,
      ),
      calendarSettings.leaf(
        'pref_calendar_specials',
        l10n.calendarSettingsSpecials,
        subtitle: l10n.calendarSettingsSpecialsSubtitle,
        keywords: ['season 0'],
      ),
      calendarSettings.leaf(
        'pref_calendar_badges',
        l10n.calendarSettingsBadges,
        subtitle: l10n.calendarSettingsBadgesSubtitle,
      ),
      calendarSettings.leaf(
        'pref_calendar_color_by',
        l10n.calendarSettingsColorBy,
        subtitle: l10n.calendarSettingsColorByDescription,
      ),
      if (prefs.get(UserPreferences.calendarStyle) ==
          CalendarStyle.countdown)
        calendarSettings.leaf(
          'pref_calendar_image_type',
          l10n.calendarSettingsImageType,
          subtitle: l10n.calendarSettingsImageTypeDescription,
          keywords: [l10n.imageTypePoster, l10n.imageTypeThumbnail],
        ),
      calendarSettings.leaf(
        'pref_calendar_spoiler_safe',
        l10n.calendarSettingsSpoilerSafe,
        subtitle: l10n.calendarSettingsSpoilerSafeSubtitle,
        keywords: ['spoilers'],
      ),
      calendarSettings.leaf(
        'pref_calendar_select_action',
        l10n.calendarSettingsSelectAction,
        subtitle: l10n.calendarSettingsSelectActionDescription,
      ),
      if (seerrAvailable)
        calendarSettings.leaf(
          'pref_calendar_request_button',
          l10n.calendarSettingsRequestButton,
          subtitle: seerrBrand(l10n.calendarSettingsRequestButtonSubtitle),
        ),
      if (PlatformDetection.useMobileUi && calendarRemindersAvailable)
        calendarSettings.leaf(
          'pref_calendar_reminders',
          l10n.calendarSettingsReminders,
          subtitle: l10n.calendarSettingsRemindersSubtitle,
          keywords: [l10n.calendarRemindMe, 'notifications'],
        ),
    ],
    if (moonfinPluginOnAnyServer)
      settingsSync.screen(
        keywords: ['moonbase', 'plugin', 'server sync', 'status', 'profile'],
      ),
    ratingSources.screen(keywords: [
      'rotten tomatoes',
      'imdb',
      'metacritic',
      'trakt',
      'letterboxd',
      'reorder',
    ]),
    if (GetIt.instance.isRegistered<IptvSourceService>())
      iptvSources.screen(keywords: [
        'iptv',
        'xtream',
        'm3u',
        'xmltv',
        'epg',
        'tuner',
        'plex',
        'groups',
        'channels',
      ]),
    if (seerrOnAnyServer)
      seerr.screen(keywords: [
        'requests',
        'jellyseerr',
        'overseerr',
        'discover',
        'nsfw',
        'badges',
        'banner',
      ]),

    if (GetIt.instance<PluginSyncService>().notificationsOffered) ...[
      notifications.screen(keywords: ['push', 'alerts']),
      notifications.leaf(
        'new_media',
        l10n.seerrNotifyNewMediaTitle,
        subtitle: l10n.seerrNotifyNewMediaSubtitle,
        keywords: ['episodes', 'movies', 'library'],
      ),
      if (seerrAvailable &&
          (activeServerSupports((f) => f.supportsFullMoonfinPlugin) ||
              GetIt.instance<PluginSyncService>().notificationCenter)) ...[
        notifications.leaf(
          'requests',
          l10n.seerrNotifyLibraryAddedTitle,
          subtitle: l10n.seerrNotifyLibraryAddedSubtitle,
          keywords: ['seerr', 'approved', 'declined'],
        ),
        notifications.leaf(
          'issues',
          l10n.seerrNotifyIssuesTitle,
          subtitle: l10n.seerrNotifyIssuesSubtitle,
        ),
      ],
      if (GetIt.instance<PluginSyncService>().notificationCenter) ...[
        if (activeServerSupports((f) => f.supportsFullMoonfinPlugin))
          notifications.leaf(
            'recordings',
            l10n.notificationsRecordings,
            subtitle: l10n.notificationsRecordingsSubtitle,
            keywords: ['live tv', 'dvr'],
          ),
        notifications.leaf(
          'quiet_hours',
          l10n.quietHours,
          subtitle: l10n.quietHoursSubtitle,
          keywords: ['do not disturb', 'night', 'sleep'],
        ),
        notifications.leaf('history', l10n.notificationHistory),
      ],
      if (activeServerSupports((f) => f.supportsPushNotifications))
        notifications.leaf(
          'test',
          l10n.seerrTestNotification,
          subtitle: l10n.seerrTestNotificationDesc,
        ),
    ],

    about.screen(keywords: ['version', 'update', 'discord', 'license']),
    if (PlatformDetection.useDesktopUi)
      shortcuts.screen(
        keywords: ['keys', 'hotkeys', 'keybind', 'keyboard', 'player'],
      ),
    if (AppDistribution.supportsInAppUpdates)
      about.leaf(
        'check_updates',
        l10n.settingsCheckForUpdates,
        subtitle: l10n.settingsCheckForUpdatesSubtitle,
      ),
    about.leaf(
      'report_issue',
      l10n.settingsReportAnIssue,
      subtitle: l10n.settingsReportAnIssueSubtitle,
      keywords: ['bug', 'github'],
    ),
    about.leaf(
      'run_setup_again',
      l10n.runSetupAgain,
      keywords: ['setup', 'wizard', 'first run', 'onboarding', 'quick start'],
    ),
    diagnostics.screen(keywords: ['logs', 'report', 'debug']),
    diagnostics.leaf(
      'pref_crash_reports_enabled',
      'Send Crash Reports to Server',
      keywords: ['error', 'bug', 'crashes'],
    ),
  ];

  assert(() {
    final ids = <String>{};
    for (final entry in entries) {
      if (!ids.add(entry.id)) {
        throw StateError('duplicate settings search id: ${entry.id}');
      }
    }
    return true;
  }());

  return entries;
}
