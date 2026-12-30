import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:path_provider/path_provider.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:url_launcher/url_launcher.dart';

import '../../../data/repositories/poster_badge_repository.dart';
import '../../../data/services/achievements_service.dart';
import '../../../data/services/auto_download_service.dart';
import '../../../data/services/moonbase_endpoint.dart';
import '../../../data/services/kids_ask.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/custom_external_lists_service.dart';
import '../../../data/services/topshelf_service.dart';
import '../../../data/services/app_icon_service.dart';
import '../../../data/models/media_segment.dart';
import '../../../data/utils/media_segment_actions.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../../data/services/seerr/seerr_discover_sliders.dart';
import '../../../di/providers.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../../platform/web_runtime_config.dart';
import '../../../playback/apple_player_ui.dart';
import '../../../playback/display_hdr_probe.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/gamepad/gamepad_navigation_scope.dart';
import '../../../util/language_codes.dart';
import '../../../util/live_tv_library.dart';
import '../../../util/locale_names.dart';
import '../../../util/original_title.dart';
import '../../util/home_row_title_localizer.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../../util/overlay_color_palette.dart';
import '../../../util/trace.dart';
import '../../../util/game_cores.dart';
import '../../../util/device_hinge.dart';
import '../../../util/platform_detection.dart';
import '../../../util/app_beta.dart';
import '../../../util/app_distribution.dart';
import '../../../util/pin_code_util.dart';
import '../../../util/personal_rating_intervals.dart';
import '../../../util/signed_in_server_features.dart';
import '../../widgets/vertical_bar_column.dart';
import '../../widgets/pin_entry_dialog.dart';
import '../../widgets/scroll_gutter.dart';
import '../../widgets/kids_ask_dialog.dart';
import '../../widgets/app_update_dialog.dart';

import '../../../auth/store/authentication_preferences.dart';
import '../../../auth/store/client_certificate_store.dart';
import '../../../auth/repositories/server_repository.dart';
import '../../../data/services/client_certificate_service.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/server_url.dart';
import '../../../auth/repositories/session_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../../playback/audio_capability_profile.dart';
import '../../../playback/audio_capability_probe.dart';
import '../../../playback/device_profile_builder.dart';
import '../../../playback/external_player_service.dart';
import '../../../playback/known_defects.dart';
import '../../../playback/letterbox_croppers.dart';
import '../../../preference/bottom_nav_tabs.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/home_rows.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/seerr_row_config.dart';
import '../../navigation/destinations.dart';
import '../admin/admin_nav.dart';
import '../after_hours/after_hours_trigger.dart';
import '../setup/setup_wizard_gate.dart';
import '../setup/setup_wizard_previews.dart' show SetupPreviewData;
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/keyboard_shortcuts/keyboard_shortcut_reference.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/client_certificate_dialog.dart';
import '../../widgets/settings/preference_binding.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/button_layout_list.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_category_row.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import '../../widgets/settings/settings_sheet.dart';
import '../../widgets/shuffle_options_dialog.dart';
import '../../widgets/sliding_pill_tabs.dart';
import '../../widgets/staggered_build.dart';
import 'live_preview/settings_live_preview.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../../widgets/bottom_nav/bottom_nav_destinations.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/nav_styles/nav_style_labels.dart';
import '../../widgets/downloads_nav_slot.dart';
import '../../widgets/support_dialog.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../home/home_row_look.dart';
import '../home/home_view_model.dart';
import 'appearance_theme_screen.dart';
import 'diagnostics_settings_screen.dart';
import 'download_settings_screen.dart';
import 'saved_themes_screen.dart';
import 'theme_store_screen.dart';
import 'home_sections_screen.dart';
import 'home_row_toggles_screen.dart';
import 'emulator_cores_screen.dart';
import 'achievements_screen.dart';
import 'downloaded_games_screen.dart';
import 'library_order_screen.dart';
import 'library_settings_screen.dart';
import 'media_bar_settings_screen.dart';
import 'notification_settings_screen.dart';
import 'screensaver_settings_screen.dart';
import 'parental_settings_screen.dart';
import 'pin_code_settings_screen.dart';
import 'plugin_settings_screen.dart';
import 'ratings_config_screen.dart';
import 'seerr_config_screen.dart';
import 'settings_app_bar.dart';
import 'subtitle_customization_screen.dart';
import 'subtitle_settings_screen.dart';
import '../../../preference/detail_metadata_layout.dart';
import '../../../preference/detail_section_layout.dart';
import '../detail/detail_buttons.dart';
import '../detail/layout/detail_layout.dart';
import '../detail/playlist_sort_filter_bar.dart';
import '../playback/osd_buttons.dart';
import '../watch_party/watch_together_route.dart';
import '../../../watch_party/silo_watch_party_manager.dart';

part 'panel/settings_panel_infra.dart';
part 'panel/settings_panel_layout.dart';
part 'panel/settings_search_field.dart';
part 'panel/settings_search_index.dart';
part 'panel/account_screen.dart';
part 'panel/general_screen.dart';
part 'panel/appearance_screen.dart';
part 'panel/details_screen_settings_screen.dart';
part 'panel/navigation_category_screen.dart';
part 'panel/bottom_nav_tabs_screen.dart';
part 'panel/home_screen_category_screen.dart';
part 'panel/libraries_category_screen.dart';
part 'panel/seasonal_effects_screen.dart';
part 'panel/loading_animation_screen.dart';
part 'panel/services_screen.dart';
part 'panel/calendar_settings_screen.dart';
part 'panel/external_lists_screen.dart';
part 'panel/plugin_screen.dart';
part 'panel/about_category_screen.dart';
part 'panel/keyboard_shortcuts_screen.dart';
part 'panel/playback_category_screen.dart';
part 'panel/video_playback_screen.dart';
part 'panel/quality_decoding_screen.dart';
part 'panel/playback_time_layout_screen.dart';
part 'panel/osd_buttons_screen.dart';
part 'panel/detail_buttons_screen.dart';
part 'panel/detail_metadata_screen.dart';
part 'panel/detail_sections_screen.dart';
part 'panel/media_description_visibility_screen.dart';
part 'panel/audio_preferences_screen.dart';
part 'panel/automation_queue_screen.dart';
part 'panel/advanced_options_screen.dart';
part 'panel/syncplay_settings_screen.dart';
part 'panel/settings_panel_tiles.dart';

/// The Navigation Bar screen on its own, which the panel otherwise only opens
/// from inside its private navigator.
@visibleForTesting
Widget navigationSettingsScreenForTesting() =>
    const _NavigationCategoryScreen();

@visibleForTesting
Widget watchPartySettingsScreenForTesting() => const _SyncPlaySettingsScreen();

@visibleForTesting
Widget playerSettingsScreenForTesting() => const _VideoPlaybackScreen();

@visibleForTesting
Widget detailsScreenSettingsScreenForTesting() =>
    const _DetailsScreenSettingsScreen();

bool get _showThemeEditorEntry =>
    PlatformDetection.isWeb && webRuntimeConfig.pluginMode;

/// Whether Integrations has anything to show: Seerr, which a signed-in server
/// with the Moonfin plugin could offer, or the calendar, notifications and
/// achievements, which the active server's plugin answered for.
bool get _integrationsOffered =>
    seerrOnAnySignedInServer() ||
    (GetIt.instance.isRegistered<PluginSyncService>() &&
        (GetIt.instance<PluginSyncService>().calendarAvailable ||
            GetIt.instance<PluginSyncService>().notificationsOffered)) ||
    (GetIt.instance.isRegistered<AchievementsService>() &&
        GetIt.instance<AchievementsService>().available);

Uri _resolveThemeEditorUri() {
  final base = Uri.base;
  final path = base.path;
  final markerIndex = path.toLowerCase().indexOf('/moonfin/web');

  final prefix = markerIndex >= 0 ? path.substring(0, markerIndex) : '';

  return Uri(
    scheme: base.scheme,
    userInfo: base.userInfo,
    host: base.host,
    port: base.hasPort ? base.port : null,
    path: '$prefix/Moonfin/Web/theme/index.html',
  );
}

Future<void> _openThemeEditor(BuildContext context) async {
  final uri = _resolveThemeEditorUri();
  final ok = await launchUrl(
    uri,
    mode: PlatformDetection.isWeb
        ? LaunchMode.platformDefault
        : LaunchMode.externalApplication,
    webOnlyWindowName: '_blank',
  );

  if (!ok && context.mounted) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.adminCouldNotOpenUrl('$uri'))),
    );
  }
}

const _pageRest = Duration(milliseconds: 150);

/// One category of Settings and the page it opens in the list.
class _SettingsCategory {
  final String title;
  final String subtitle;
  final Widget Function() screen;

  const _SettingsCategory(this.title, this.subtitle, this.screen);
}

/// A category page that is a short list of entries rather than settings:
/// Administration, and the way out of Kids Mode.
class _SettingsEntryListScreen extends StatelessWidget {
  final String title;
  final List<_PanelEntry> entries;

  const _SettingsEntryListScreen({required this.title, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(title)),
      body: ListView(
        children: [
          adaptiveListSection(
            children: [for (final entry in entries) _PanelEntryTile(entry: entry)],
          ),
        ],
      ),
    );
  }
}

/// Settings over its live preview. The preview fills the window with the
/// screen the focused setting changes, and the settings float over it on a
/// panel, or a sheet on an upright phone. The categories sit in one row and the
/// chosen one's screens run in their own navigator under them.
class SettingsSidePanel extends ConsumerStatefulWidget
    with FullScreenSettingsContent {
  const SettingsSidePanel({super.key});

  @override
  ConsumerState<SettingsSidePanel> createState() => _SettingsSidePanelState();
}

class _SettingsSidePanelState extends ConsumerState<SettingsSidePanel>
    with TickerProviderStateMixin, HingeAware {
  final _preview = SettingsPreviewController();
  final _listNavKey = GlobalKey<NavigatorState>();
  final _listScope = FocusScopeNode(debugLabel: 'SettingsListColumn');
  final _categoryFocus = FocusNode(debugLabel: 'SettingsCategories');
  final _searchController = TextEditingController();
  final _searchFieldFocus = FocusNode(debugLabel: 'SettingsSearchField');
  final _searchTvFieldKey = GlobalKey<CustomTVTextFieldState>();
  final _scenesFocus = FocusNode(debugLabel: 'SettingsPreviewScenes');
  final _hideFocus = FocusNode(debugLabel: 'SettingsHideButton');

  /// What focus crossed to the scenes from, for Left and Back to return to.
  FocusNode? _scenesReturnFocus;
  String _query = '';

  /// Whether the settings are out of the way of the preview.
  bool _hidden = false;

  /// Whether a phone has its search field open in place of the header.
  bool _searchOpen = false;

  late final _sheetHeight = AnimationController.unbounded(vsync: this);

  /// Where the sheet goes back to once the search closes.
  double? _sheetBeforeSearch;

  /// Kept while the panel rebuilds for a category, the search or where focus
  /// is, none of which the preview shows, and built anew for a new layout.
  Widget? _stage;
  Object? _stageLayout;

  Timer? _pageTimer;
  List<_SettingsCategory> _categories = const [];
  int _categoryIndex = 0;
  String? _shownCategory;

  /// On a TV the list can't take focus while the categories or search have it,
  /// so a category screen's own initial focus doesn't pull the D-pad off them
  /// while categories are being browsed.
  bool _topBarFocused = PlatformDetection.useLeanbackUi;

  bool get _tv => PlatformDetection.useLeanbackUi;
  bool get _phone => PlatformDetection.useMobileUi;

  /// The status bar column the header's buttons move into, set each build.
  Rect? _barSlot;

  /// Turns Kids Mode off once the PIN checks out. The PIN is the whole
  /// boundary, so a missing one leaves the mode on rather than opening it up.
  Future<void> _exitKidsMode(BuildContext context) async {
    final userId = GetIt.instance<SessionRepository>().activeUserId ?? '';
    final pin = PinCodeUtil.kidsMode(GetIt.instance<PreferenceStore>(), userId);

    if (!pin.isPinEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).kidsModeNoPin)),
      );
      return;
    }
    final verified = await PinEntryDialog.show(
      context,
      mode: PinEntryMode.verify,
      onVerify: pin.verifyPin,
      onFailedAttempt: pin.registerFailedAttempt,
      lockoutRemaining: () => pin.lockoutRemaining,
    );
    if (!verified) return;
    await _turnOffKidsMode(pin);
  }

  Future<void> _turnOffKidsMode(PinCodeUtil pin) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.kidsModeEnabled,
      false,
    );
    // The PIN belonged to this stretch of the mode. Clearing it means the next
    // time Kids Mode goes on, someone picks a code for it rather than a
    // forgotten one still quietly being the way out.
    await pin.removePin();
  }

  /// The grown-ups a child can ask, on a server that can notify them.
  List<String> _kidsAskTitles() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<PluginSyncService>() ||
        !getIt<PluginSyncService>().notificationCenter) {
      return const [];
    }
    return kidsGrownUpTitles(
      getIt<UserPreferences>().get(UserPreferences.kidsModeGrownUps),
    );
  }

  Future<void> _askGrownUps(BuildContext context, List<String> titles) async {
    final getIt = GetIt.instance;
    final approvedBy = await KidsAskDialog.show(
      context,
      api: KidsAskApi(getIt<MediaServerClient>()),
      profile: getIt<PluginSyncService>().syncProfile,
      titles: titles,
    );
    if (approvedBy == null) return;
    final userId = getIt<SessionRepository>().activeUserId ?? '';
    await _turnOffKidsMode(
      PinCodeUtil.kidsMode(getIt<PreferenceStore>(), userId),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).kidsModeAskYes(approvedBy)),
      ),
    );
  }

  void _closeSettingsPanel() {
    final rootNavigator = Navigator.of(context, rootNavigator: true);
    if (rootNavigator.canPop()) {
      rootNavigator.pop();
    }
  }

  @override
  void initState() {
    super.initState();
    SettingsPanel.backHandlers.add(_handleBack);
    _searchController.addListener(_onSearchChanged);
    _categoryFocus.addListener(_onCategoryFocusChanged);
    if (PlatformDetection.useDesktopUi) {
      // Attached to the node so it runs before the text field consumes the
      // key. Down leaves the field for the list, left and right stay caret
      // moves.
      _searchFieldFocus.onKeyEvent = _onDesktopSearchKey;
    }
    if (_phone) {
      _preview.inlineDetail = settingsPreviewInlineDetail;
    } else {
      _focusRowAfterPage();
    }
  }

  /// A page's first tile asks for focus as the page builds and wins over any
  /// request made in the same frame, so the row asks once that is settled.
  void _focusRowAfterPage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scheduleMicrotask(() {
        if (mounted) _categoryFocus.requestFocus();
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _stage = null;
    // An upright phone has a sheet to lower and no button to show them with.
    if (_phone && MediaQuery.orientationOf(context) == Orientation.portrait) {
      _hidden = false;
    }
  }

  @override
  void dispose() {
    SettingsPanel.backHandlers.remove(_handleBack);
    _pageTimer?.cancel();
    _preview.dispose();
    _listScope.dispose();
    _categoryFocus.dispose();
    _scenesFocus.dispose();
    _hideFocus.dispose();
    _sheetHeight.dispose();
    _searchController.dispose();
    _searchFieldFocus.dispose();
    super.dispose();
  }

  /// Back shows hidden settings again, leaves the scenes for what they were
  /// reached from, clears the search, pops the list, then (on a TV or desktop)
  /// returns to the categories, and only then lets the panel close.
  bool _handleBack() {
    if (_hidden) {
      _toggleHidden();
      return true;
    }
    if (_scenesFocus.hasFocus || _hideFocus.hasFocus) {
      _leaveScenes();
      return true;
    }
    if (_searchOpen) {
      _closeSearch();
      return true;
    }
    if (_query.isNotEmpty) {
      _searchController.clear();
      _searchFieldFocus.requestFocus();
      return true;
    }
    final navigator = _listNavKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return true;
    }
    if (!_phone && !_categoryFocus.hasFocus) {
      _categoryFocus.requestFocus();
      return true;
    }
    return false;
  }

  void _toggleHidden() => setState(() => _hidden = !_hidden);

  double get _sheetMaxHeight =>
      MediaQuery.sizeOf(context).height - MediaQuery.paddingOf(context).top - 8;

  void _openSearch() {
    _sheetBeforeSearch = _sheetHeight.value;
    setState(() => _searchOpen = true);
    _slideSheet(_sheetMaxHeight);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _searchFieldFocus.requestFocus();
    });
  }

  void _closeSearch() {
    _searchFieldFocus.unfocus();
    _searchController.clear();
    setState(() => _searchOpen = false);
    if (_sheetBeforeSearch case final height?) _slideSheet(height);
    _sheetBeforeSearch = null;
  }

  void _slideSheet(double height) => _sheetHeight.animateTo(
    height,
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutCubic,
  );

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    if (query == _query) return;
    setState(() => _query = query);
    if (_phone) return;
    // If the focused result just filtered away, fall back to the field so the
    // d-pad is never stranded on a dead node. Skipped while the TV keyboard
    // is up so it cannot pull key events away from the keyboard grid.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (CustomTVTextField.isKeyboardVisibleNotifier.value) return;
      final primary = FocusManager.instance.primaryFocus;
      if (primary == null || primary.context == null) {
        _searchFieldFocus.requestFocus();
      }
    });
  }

  /// Down leaves the field for what was found, or the categories under it
  /// while there's nothing to find.
  void _leaveSearch() =>
      _query.isEmpty ? _categoryFocus.requestFocus() : _enterList();

  KeyEventResult _onDesktopSearchKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey.isDownKey) {
      _leaveSearch();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _onTvSearchKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isDownKey) {
      _leaveSearch();
      return KeyEventResult.handled;
    }
    if (_rtl ? key.isLeftKey : key.isRightKey) {
      if (event is KeyDownEvent) _enterScenes(_searchFieldFocus);
      return KeyEventResult.handled;
    }
    // Nothing is above the field or before it.
    return key.isUpKey || key.isLeftKey || key.isRightKey
        ? KeyEventResult.handled
        : KeyEventResult.ignored;
  }

  /// The Hide settings button ends the scenes' row.
  KeyEventResult _onHideKey(FocusNode node, KeyEvent event) {
    final key = event.logicalKey;
    if (!key.isUpKey && !key.isDownKey && !key.isLeftKey && !key.isRightKey) {
      return KeyEventResult.ignored;
    }
    if (event is KeyDownEvent && (_rtl ? key.isRightKey : key.isLeftKey)) {
      _scenesFocus.requestFocus();
    }
    return KeyEventResult.handled;
  }

  /// The panes mirror right to left, which puts the scenes on the left of the
  /// screen.
  bool get _rtl => Directionality.of(context) == TextDirection.rtl;

  /// Up past the top of a settings page climbs to the categories, and the key
  /// pointing at the preview crosses to its scenes once past a setting's own
  /// controls. Pickers open over the list keep their own keys.
  KeyEventResult _onListKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final up = key.isUpKey;
    final rtl = _rtl;
    // Only a fresh press crosses, so holding the key along a row stops at its
    // end instead of running on into the scenes.
    final across =
        (rtl ? key.isLeftKey : key.isRightKey) && event is KeyDownEvent;
    if (!up && !across) return KeyEventResult.ignored;
    final primary = FocusManager.instance.primaryFocus;
    final primaryContext = primary?.context;
    if (primary == null || primaryContext == null) {
      return KeyEventResult.ignored;
    }
    // A page with nothing to focus holds focus itself, and would say it moved.
    final empty =
        primary is FocusScopeNode && primary.traversalDescendants.isEmpty;
    if (!empty && ModalRoute.of(primaryContext) is! PageRoute) {
      return KeyEventResult.ignored;
    }
    // A text field moves its caret with these.
    if (primaryContext.findAncestorWidgetOfExactType<EditableText>() != null) {
      return KeyEventResult.ignored;
    }
    if (!empty &&
        primary.focusInDirection(
          up
              ? TraversalDirection.up
              : rtl
              ? TraversalDirection.left
              : TraversalDirection.right,
        )) {
      return KeyEventResult.handled;
    }
    if (up) {
      _query.isEmpty
          ? _categoryFocus.requestFocus()
          : _searchFieldFocus.requestFocus();
    } else {
      _enterScenes(primary);
    }
    return KeyEventResult.handled;
  }

  void _enterScenes(FocusNode from) {
    _scenesReturnFocus = from;
    _scenesFocus.requestFocus();
  }

  void _leaveScenes() {
    if (_hidden) return;
    final back = _scenesReturnFocus;
    if (back != null && back.context?.mounted == true) {
      back.requestFocus();
    } else {
      _enterList();
    }
  }

  /// The inspector speaks for the category while the row has focus, since
  /// nothing else on screen says what the category holds.
  void _onCategoryFocusChanged() {
    if (_categoryFocus.hasFocus && _categoryIndex < _categories.length) {
      _describeCategory(_categories[_categoryIndex]);
    }
  }

  void _enterList() {
    if (_pageTimer?.isActive ?? false) _showCategory(keepRow: false);
    if (_tv && _topBarFocused) setState(() => _topBarFocused = false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _listScope.requestFocus();
      // A page that hasn't been focused yet has nothing to restore, so step
      // onto its first tile.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final primary = FocusManager.instance.primaryFocus;
        if (primary is FocusScopeNode && _listScope.hasFocus) {
          primary.nextFocus();
        }
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    });
    // On a still screen no frame is due, and the key would seem dead.
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _selectCategory(int index) {
    if (index < 0 || index >= _categories.length) return;
    final category = _categories[index];
    if (index == _categoryIndex && _shownCategory == category.title) return;
    setState(() => _categoryIndex = index);
    _shownCategory = category.title;
    _describeCategory(category);
    _pageTimer?.cancel();
    // A page takes a TV several frames to build, so stepping along the row
    // skips the ones in between.
    if (_tv && _categoryFocus.hasFocus) {
      _pageTimer = Timer(_pageRest, _showCategory);
    } else {
      _showCategory();
    }
  }

  void _showCategory({bool keepRow = true}) {
    _pageTimer?.cancel();
    traceNextFrame('mf.settings.open');
    final inRow = keepRow && _categoryFocus.hasFocus;
    final category = _categories[_categoryIndex];
    final screen = category.screen();
    _listNavKey.currentState?.pushAndRemoveUntil(
      _categoryRoute(category, screen),
      (_) => false,
    );
    if (inRow) _focusRowAfterPage();
  }

  /// It comes and goes at once, and only moves for a page opened over it.
  Route<void> _categoryRoute(_SettingsCategory category, Widget screen) =>
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => SettingsPreviewPath(
          path: [category.title],
          child: SettingsCategoryRoot(child: screen),
        ),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        transitionsBuilder: settingsPageTransition,
      );

  /// The inspector speaks for the category until a setting takes focus.
  void _describeCategory(_SettingsCategory category) {
    _preview.focus(
      SettingsPreviewEntry(title: category.title, description: category.subtitle),
    );
  }

  List<_SettingsCategory> _buildCategories(
    AppLocalizations l10n, {
    required bool kidsMode,
    required bool showAdmin,
  }) {
    // Kids Mode leaves one entry standing. Hiding settings outright would
    // leave no way back, and a hidden gesture is worse than an obvious tile.
    if (kidsMode) {
      final askTitles = _kidsAskTitles();
      return [
        _SettingsCategory(
          l10n.kidsMode,
          l10n.kidsModeExitSubtitle,
          () => _SettingsEntryListScreen(
            title: l10n.kidsMode,
            entries: [
              if (askTitles.isNotEmpty)
                _PanelEntry(
                  icon: Icons.front_hand_outlined,
                  title: l10n.kidsModeAsk(kidsGrownUpNames(askTitles, l10n)),
                  subtitle: l10n.kidsModeAskSubtitle,
                  onTap: () => unawaited(_askGrownUps(context, askTitles)),
                ),
              _PanelEntry(
                icon: Icons.lock_open,
                title: l10n.kidsModeExit,
                subtitle: l10n.kidsModeExitSubtitle,
                onTap: () => unawaited(_exitKidsMode(context)),
              ),
            ],
          ),
        ),
      ];
    }
    return [
      if (showAdmin)
        _SettingsCategory(
          l10n.administration,
          l10n.settingsAdministrationSubtitle,
          () => _SettingsEntryListScreen(
            title: l10n.administration,
            entries: [
              _PanelEntry(
                icon: Icons.admin_panel_settings,
                title: l10n.administration,
                subtitle: l10n.settingsAdministrationSubtitle,
                onTap: () {
                  _closeSettingsPanel();
                  context.navigateTopLevel(Destinations.admin);
                },
              ),
            ],
          ),
        ),
      _SettingsCategory(
        l10n.account,
        l10n.settingsAccountSubtitle,
        () => const _AccountScreen(),
      ),
      _SettingsCategory(
        l10n.general,
        l10n.settingsGeneralSubtitle,
        () => const _GeneralScreen(),
      ),
      _SettingsCategory(
        l10n.appearance,
        l10n.settingsAppearanceSubtitle,
        () => const _AppearanceScreen(),
      ),
      _SettingsCategory(
        l10n.playback,
        l10n.settingsPlaybackSubtitle,
        () => const _PlaybackCategoryScreen(),
      ),
      // The image cache lives here, so the entry stays on every native
      // platform. The download sections inside gate themselves.
      if (!PlatformDetection.isWeb)
        _SettingsCategory(
          l10n.storage,
          l10n.settingsStorageSubtitle,
          () => const DownloadSettingsScreen(),
        ),
      if (_integrationsOffered)
        _SettingsCategory(
          l10n.integrations,
          seerrBrand(l10n.settingsServicesSubtitle),
          () => const _ServicesScreen(),
        ),
      _SettingsCategory(
        l10n.aboutTitle,
        l10n.settingsAboutSubtitle,
        () => const _AboutCategoryScreen(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final kidsMode = ref.watch(kidsModeProvider);
    // Not for a server Moonfin can't administer (Silo has its own web app).
    final showAdmin =
        !kidsMode &&
        !PlatformDetection.isTV &&
        ref.watch(isAdminProvider) &&
        adminServerSupported() &&
        activeServerSupports((f) => f.supportsAdmin);

    final previous = _shownCategory;
    _categories = _buildCategories(
      l10n,
      kidsMode: kidsMode,
      showAdmin: showAdmin,
    );
    // Keep the open category when the set changes around it, and swap the
    // page when the category itself went away (Kids Mode turning on or off).
    final kept = previous == null
        ? -1
        : _categories.indexWhere((c) => c.title == previous);
    if (kept >= 0) {
      _categoryIndex = kept;
    } else {
      _categoryIndex = _categoryIndex.clamp(0, _categories.length - 1);
      if (previous != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _selectCategory(_categoryIndex);
        });
      }
    }

    final searching = _query.isNotEmpty && !kidsMode;
    final list = _buildListColumn(context, l10n, showAdmin, searching);
    final search = _SettingsSearchField(
      controller: _searchController,
      focusNode: _searchFieldFocus,
      tvFieldKey: _searchTvFieldKey,
      hint: l10n.settingsSearchHint,
      onClear: _searchController.clear,
    );

    _barSlot = _phone ? DeviceHinge.verticalBarSlot(context) : null;
    return SettingsPreviewScope(
      controller: _preview,
      child: Material(
        // Solid, so the GPU can skip everything behind it.
        color: AppColorScheme.background.withValues(alpha: 1),
        child: Stack(
          children: [
            _phone
                ? _buildTouch(context, l10n, search, list)
                : _buildWide(context, l10n, search, list),
            if (_barSlot case final slot?)
              VerticalBarColumn(
                slot: slot,
                children: [
                  _closeButton(context),
                  if (!_searchOpen && !_hidden) _searchButton(l10n),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildListColumn(
    BuildContext context,
    AppLocalizations l10n,
    bool showAdmin,
    bool searching,
  ) {
    Widget body = Stack(
      children: [
        Visibility(
          visible: !searching,
          maintainState: true,
          child: Navigator(
            key: _listNavKey,
            onGenerateRoute: (_) {
              final category = _categories[_categoryIndex];
              _shownCategory = category.title;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted && _preview.focused == null) {
                  _describeCategory(category);
                }
              });
              return _categoryRoute(category, category.screen());
            },
          ),
        ),
        if (searching)
          Positioned.fill(child: _buildSearchResults(context, l10n, showAdmin)),
      ],
    );
    body = FocusScope(node: _listScope, child: body);
    if (!_phone) {
      body = ExcludeFocus(
        excluding: _tv && _topBarFocused,
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: _onListKey,
          child: body,
        ),
      );
    }
    // The pages lie on the pane, which already has their background.
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        scaffoldBackgroundColor: Colors.transparent,
        appBarTheme: theme.appBarTheme.copyWith(
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      // From where the list ends up, since the panel it goes in may already
      // have dealt with the keyboard.
      child: Builder(
        builder: (context) => MediaQuery.removePadding(
          context: context,
          removeLeft: true,
          removeTop: true,
          removeRight: true,
          removeBottom: !_phone,
          child: body,
        ),
      ),
    );
  }

  /// The live preview, with its screen fitted into what [room] leaves it.
  /// [layout] is everything [room] works from.
  Widget _stageFor(
    Object layout,
    Rect Function(Size display, SettingsPreviewScene scene)? room,
  ) {
    if (_stage == null || _stageLayout != layout) {
      _stageLayout = layout;
      // A frame after the list, so opening Settings doesn't wait on both.
      _stage = StaggeredBuild(
        builder: (_) => ExcludeSemantics(child: SettingsLivePreview(room: room)),
      );
    }
    return _stage!;
  }

  Widget _buildWide(
    BuildContext context,
    AppLocalizations l10n,
    Widget search,
    Widget list,
  ) {
    final window = MediaQuery.sizeOf(context);
    final margin = _panelMargin + MediaQuery.paddingOf(context);
    final panelWidth = _panelWidth(window.width);
    final cardHeight =
        MediaQuery.textScalerOf(context).scale(_cardHeight) + _panelGap;
    final rtl = _rtl;
    final startInset = rtl ? margin.right : margin.left;
    final endInset = rtl ? margin.left : margin.right;
    // Everything beside the panel starts here, counted from the panel's side.
    final beside = startInset + panelWidth + _panelGap;
    final hidden = _hidden;

    Rect room(Size display, SettingsPreviewScene scene) {
      if (hidden) return Offset.zero & display;
      var top = margin.top + _sceneBarHeight + _panelGap;
      var bottom = display.height - margin.bottom - cardHeight;
      if (bottom - top < _minStageHeight) {
        top = 0;
        bottom = display.height;
      }
      return rtl
          ? Rect.fromLTRB(0, top, display.width - beside, bottom)
          : Rect.fromLTRB(beside, top, display.width, bottom);
    }

    final header = Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) {
        if (_tv && focused != _topBarFocused) {
          setState(() => _topBarFocused = focused);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 8),
            child: Row(
              children: [
                // A TV leaves with its remote's Back, but desktop needs a way
                // out.
                if (!_tv)
                  CloseButton(
                    color: AppColorScheme.onSurface,
                    onPressed: _closeSettingsPanel,
                  ),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: panelWidth * 0.4),
                  child: _title(l10n, 21),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: SizedBox(
                      width: panelWidth * 0.54,
                      child: _tv
                          ? Focus(
                              canRequestFocus: false,
                              skipTraversal: true,
                              onKeyEvent: _onTvSearchKey,
                              child: search,
                            )
                          : search,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(9, 0, 9, 8),
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: settingsStripMaxTextScale,
              child: SettingsCategoryRow(
                labels: [for (final category in _categories) category.title],
                selectedIndex: _categoryIndex,
                onChanged: _selectCategory,
                focusNode: _categoryFocus,
                onExitEnd: () => _enterScenes(_categoryFocus),
                onVerticalNavigation: (isUp) =>
                    isUp ? _searchFieldFocus.requestFocus() : _enterList(),
              ),
            ),
          ),
        ],
      ),
    );

    return Stack(
      children: [
        Positioned.fill(
          child: _stageFor((window, margin, rtl, hidden), room),
        ),
        PositionedDirectional(
          start: startInset,
          top: margin.top,
          bottom: margin.bottom,
          width: panelWidth,
          child: _Hideable(
            hidden: hidden,
            child: _FloatingPane(
              borderRadius: BorderRadius.circular(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  header,
                  Expanded(child: list),
                ],
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: beside,
          end: endInset,
          top: margin.top,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: _buildSceneBar(),
          ),
        ),
        PositionedDirectional(
          start: beside,
          end: endInset,
          bottom: margin.bottom,
          child: _Hideable(
            hidden: hidden,
            child: _FloatingPane(
              borderRadius: BorderRadius.circular(18),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: SettingsPreviewInspector(),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// The scenes and Hide settings, as wide as they are or as there's room for.
  Widget _buildSceneBar() => MediaQuery.withClampedTextScaling(
    maxScaleFactor: settingsStripMaxTextScale,
    child: ListenableBuilder(
      listenable: Listenable.merge([?SetupPreviewData.listenable]),
      builder: (context, _) => LayoutBuilder(
        builder: (context, box) => SizedBox(
          width: math.min(
            box.maxWidth,
            SettingsPreviewScenes.widthOf(context) +
                _HideButton.widthOf(context) +
                32,
          ),
          height: _sceneBarHeight,
          child: _FloatingPane(
            borderRadius: BorderRadius.circular(_sceneBarHeight / 2),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(18, 4, 4, 4),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: SettingsPreviewScenes(
                      controller: _preview,
                      focusNode: _scenesFocus,
                      onExitStart: _leaveScenes,
                      onExitEnd: _hideFocus.requestFocus,
                      onVerticalNavigation: (_) => true,
                    ),
                  ),
                  _HideButton(
                    hidden: _hidden,
                    focusNode: _hideFocus,
                    onPressed: _toggleHidden,
                    onKeyEvent: _onHideKey,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildTouch(
    BuildContext context,
    AppLocalizations l10n,
    Widget search,
    Widget list,
  ) {
    final window = MediaQuery.sizeOf(context);
    if (DeviceHinge.isLaptopPosture(context)) {
      return _buildLaptop(context, l10n, search, list);
    }
    return window.width > window.height
        ? _buildTouchPanel(context, l10n, search, list)
        : _buildSheet(context, l10n, search, list);
  }

  Widget _closeButton(BuildContext context) => _RoundButton(
    icon: Icons.close,
    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
    onPressed: _closeSettingsPanel,
  );

  /// The open search field and its way out, which take the header's place.
  Widget _searchRow(BuildContext context, Widget search) => Row(
    spacing: 8,
    children: [
      Expanded(child: search),
      _RoundButton(
        icon: Icons.keyboard_arrow_up,
        tooltip: MaterialLocalizations.of(context).cancelButtonLabel,
        onPressed: _closeSearch,
      ),
    ],
  );

  Widget _searchButton(AppLocalizations l10n) => _RoundButton(
    icon: Icons.search,
    tooltip: l10n.settingsSearchHint,
    onPressed: _openSearch,
  );

  Widget _touchHeader(BuildContext context, AppLocalizations l10n) => Row(
    spacing: 8,
    children: [
      if (_barSlot == null) _closeButton(context),
      Expanded(child: SettingsPreviewScenes(controller: _preview)),
      if (_barSlot == null) _searchButton(l10n),
    ],
  );

  Widget _categoryStrip() => MediaQuery.withClampedTextScaling(
    maxScaleFactor: settingsStripMaxTextScale,
    child: SettingsCategoryStrip(
      labels: [for (final category in _categories) category.title],
      selectedIndex: _categoryIndex,
      onChanged: _selectCategory,
    ),
  );

  /// Where [scene]'s screen goes on a phone: across the display between its
  /// side insets, from under the status bar down.
  static Rect _phoneRoom(
    Size display,
    EdgeInsets safe,
    SettingsPreviewScene scene,
  ) {
    final width = display.width - safe.horizontal;
    final height = width / settingsPreviewAspect(scene);
    // The player lies on its side, so it goes in the middle.
    final top = scene == SettingsPreviewScene.player
        ? safe.top + (display.height - safe.top - height) / 2
        : safe.top;
    return Rect.fromLTWH(safe.left, top, width, height);
  }

  /// Whether the preview should show the foot of its screen: where a details
  /// page has everything but its backdrop, and Home a bar at the bottom.
  bool _showsFoot() {
    if (_preview.scene == SettingsPreviewScene.details) return true;
    final key = _preview.focused?.prefKey;
    return _preview.scene == SettingsPreviewScene.home &&
        key != null &&
        _drawnInNavbar(key) &&
        previewNavbarPosition(_preview) == NavbarPosition.bottom;
  }

  /// An upright phone: the preview fills the screen and the settings lie on a
  /// sheet that slides over it.
  Widget _buildSheet(
    BuildContext context,
    AppLocalizations l10n,
    Widget search,
    Widget list,
  ) {
    final window = MediaQuery.sizeOf(context);
    final safe = MediaQuery.paddingOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final prefs = GetIt.instance<UserPreferences>();
    final maxHeight = _sheetMaxHeight;
    if (_sheetHeight.value == 0) {
      _sheetHeight.value =
          window.height * prefs.get(UserPreferences.settingsSheetShare);
    }
    final foot =
        safe.top +
        (window.width - safe.horizontal) /
            settingsPreviewAspect(SettingsPreviewScene.home);
    // The sheet's round corners let what's behind them show.
    final stageHeight = math.max(window.height, foot) + 24;

    final header = Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
      child: _searchOpen
          ? _searchRow(context, search)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _touchHeader(context, l10n),
                if (_categories.length > 1) _categoryStrip(),
              ],
            ),
    );

    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: stageHeight,
          // Slid rather than laid out again, so the preview keeps up with the
          // finger.
          child: ListenableBuilder(
            listenable: _preview,
            builder: (context, child) {
              final player = _preview.scene == SettingsPreviewScene.player;
              return TweenAnimationBuilder<double>(
                tween: Tween(end: _showsFoot() ? 1 : 0),
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: child,
                builder: (context, toFoot, child) => AnimatedBuilder(
                  animation: _sheetHeight,
                  child: child,
                  builder: (context, child) {
                    final sheet = _sheetHeight.value.clamp(0.0, maxHeight);
                    return Transform.translate(
                      offset: Offset(
                        0,
                        player
                            ? -sheet / 2
                            : toFoot * (window.height - sheet - foot),
                      ),
                      child: child,
                    );
                  },
                ),
              );
            },
            child: RepaintBoundary(
              child: _stageFor(
                (window, safe),
                (display, scene) => _phoneRoom(window, safe, scene),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: _FloatingPane(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: SettingsSheet(
              height: _sheetHeight,
              maxHeight: maxHeight,
              bottomInset: safe.bottom,
              header: header,
              body: Padding(
                padding: EdgeInsets.only(bottom: keyboard),
                child: MediaQuery.removeViewInsets(
                  context: context,
                  removeBottom: true,
                  child: list,
                ),
              ),
              lowered: const Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: SettingsPreviewInspector(compact: true),
              ),
              onRest: (height) {
                if (_searchOpen || height < SettingsSheet.listHeight) return;
                unawaited(
                  prefs.set(
                    UserPreferences.settingsSheetShare,
                    height / window.height,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  /// Everything but the scenes on a touch panel that doesn't slide.
  Widget _buildTouchSettings(Widget header, Widget list) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 0), child: header),
      if (!_searchOpen && _categories.length > 1)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: _categoryStrip(),
        ),
      Expanded(child: list),
    ],
  );

  /// A phone or tablet on its side: the settings float beside the preview.
  Widget _buildTouchPanel(
    BuildContext context,
    AppLocalizations l10n,
    Widget search,
    Widget list,
  ) {
    final window = MediaQuery.sizeOf(context);
    final safe = MediaQuery.paddingOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final width = _panelWidth(window.width);
    final rtl = _rtl;
    final hidden = _hidden;
    const margin = 12.0;
    final start = (rtl ? safe.right : safe.left) + margin;
    final hide = _HideButton(hidden: hidden, onPressed: _toggleHidden);
    // A phone on its side has no height to spare for more than one row.
    final short = window.height < 480;

    Rect room(Size display, SettingsPreviewScene scene) {
      if (hidden) return safe.deflateRect(Offset.zero & display);
      final from = start + width + margin;
      return rtl
          ? Rect.fromLTRB(
              safe.left,
              safe.top,
              display.width - from,
              display.height - safe.bottom,
            )
          : Rect.fromLTRB(
              from,
              safe.top,
              display.width - safe.right,
              display.height - safe.bottom,
            );
    }

    return Stack(
      children: [
        Positioned.fill(child: _stageFor((window, safe, rtl, hidden), room)),
        PositionedDirectional(
          start: start,
          top: safe.top + margin,
          bottom: math.max(safe.bottom, keyboard) + margin,
          width: width,
          child: _Hideable(
            hidden: hidden,
            child: _FloatingPane(
              borderRadius: BorderRadius.circular(24),
              child: MediaQuery.removeViewInsets(
                context: context,
                removeBottom: true,
                child: MediaQuery.removePadding(
                  context: context,
                  removeBottom: true,
                  child: _buildTouchSettings(
                    _searchOpen
                        ? _searchRow(context, search)
                        : short
                        ? _touchHeader(context, l10n)
                        : Column(
                            spacing: 8,
                            children: [
                              Row(
                                spacing: 8,
                                children: [
                                  if (_barSlot == null) _closeButton(context),
                                  Expanded(child: _title(l10n, 19)),
                                  if (_barSlot == null) _searchButton(l10n),
                                  hide,
                                ],
                              ),
                              SettingsPreviewScenes(controller: _preview),
                            ],
                          ),
                    list,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (hidden || short)
          PositionedDirectional(
            end: (rtl ? safe.left : safe.right) + margin,
            top: safe.top + margin,
            child: _FloatingPane(
              borderRadius: BorderRadius.circular(SlidingPillTabs.height / 2),
              child: hide,
            ),
          ),
      ],
    );
  }

  Widget _title(AppLocalizations l10n, double size) => Text(
    l10n.settings,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: AppColorScheme.onSurface,
    ),
  );

  /// Half open like a laptop, the preview stands on the upper half and the
  /// settings lie on the lower one.
  Widget _buildLaptop(
    BuildContext context,
    AppLocalizations l10n,
    Widget search,
    Widget list,
  ) {
    final safe = MediaQuery.paddingOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    return DeviceHinge.splitAtFold(
      context,
      topOffset: 0,
      upper: ListenableBuilder(
        listenable: _preview,
        builder: (context, _) {
          final foot = _showsFoot();
          return _stageFor((MediaQuery.sizeOf(context), safe, foot), (
            display,
            scene,
          ) {
            final room = _phoneRoom(display, safe, scene);
            return foot ? room.translate(0, display.height - room.bottom) : room;
          });
        },
      ),
      lower: ScrollGutterSafeArea(
        top: false,
        bottom: false,
        child: Padding(
          padding: EdgeInsets.only(bottom: keyboard),
          child: MediaQuery.removeViewInsets(
            context: context,
            removeBottom: true,
            child: _buildTouchSettings(
              _searchOpen
                  ? _searchRow(context, search)
                  : Row(
                      spacing: 10,
                      children: [
                        if (_barSlot == null) _closeButton(context),
                        _title(l10n, 19),
                        Expanded(
                          child: SettingsPreviewScenes(controller: _preview),
                        ),
                        if (_barSlot == null) _searchButton(l10n),
                      ],
                    ),
              list,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    AppLocalizations l10n,
    bool showAdmin,
  ) {
    // Set by the result being opened, so its screen keeps its real place in
    // Settings rather than the category it was searched from.
    List<String>? openingPath;
    final index = _buildSettingsSearchIndex(
      l10n: l10n,
      showAdmin: showAdmin,
      showThemeEditor: _showThemeEditorEntry,
      push: (screen) {
        final navigatorContext = _listNavKey.currentContext;
        _searchOpen ? _closeSearch() : _searchController.clear();
        if (navigatorContext == null) return;
        unawaited(
          navigatorContext.pushSettingsScreen(
            screen,
            returnFocus: _phone ? null : _categoryFocus,
            previewPath: openingPath,
          ),
        );
      },
      openAdmin: () {
        _closeSettingsPanel();
        context.navigateTopLevel(Destinations.admin);
      },
      openThemeEditor: () => unawaited(_openThemeEditor(context)),
    );
    final results = _filterSettingsIndex(index, _query);
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l10n.noResultsForQuery(_query)),
        ),
      );
    }
    return ListView(
      children: [
        adaptiveListSection(
          children: [
            for (final result in results)
              _TvSettingsListTile(
                key: ValueKey(result.id),
                leading: Icon(result.icon),
                title: Text(result.title),
                subtitle: result.subtitle.isEmpty
                    ? null
                    : Text(result.subtitle),
                onTap: () {
                  if (_phone) {
                    _searchFieldFocus.unfocus();
                  }
                  openingPath = result.path;
                  result.onOpen();
                },
              ),
          ],
        ),
      ],
    );
  }
}
