import 'dart:async';

import 'package:flutter/gestures.dart' show kTouchSlop;
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import 'settings_section_header.dart';

/// The mock screen the settings live preview draws.
enum SettingsPreviewScene { home, details, player, search, calendar, library }

/// What the focused settings tile tells the preview about itself.
class SettingsPreviewEntry {
  final String? prefKey;
  final String title;
  final String? description;

  /// Labels for a setting picked from a list, in the order the picker shows
  /// them, so the inspector can lay every choice out side by side.
  final List<String> options;
  final int Function()? currentIndex;

  /// Saves the option at an index, for a picker whose [options] say all its
  /// dialog would.
  final void Function(int index)? pick;

  /// Past this many the choices only fit in the picker's own dialog.
  static const maxChips = 8;

  const SettingsPreviewEntry({
    required this.title,
    this.prefKey,
    this.description,
    this.options = const [],
    this.currentIndex,
    this.pick,
  });
}

/// Draws what the preview knows about [entry] under its tile.
typedef SettingsInlineDetail =
    Widget Function(
      BuildContext context,
      SettingsPreviewController controller,
      SettingsPreviewEntry entry,
    );

/// Shared by the settings list, its pickers and the live preview. Tiles report
/// focus here, pickers report the option being looked at, and the preview reads
/// both to decide what to draw.
class SettingsPreviewController extends ChangeNotifier {
  SettingsPreviewController() {
    _prefs?.addListener(notifyListeners);
  }

  // A saved value has to redraw the preview too, not only one a picker tries,
  // or a switch or slider wouldn't show its change until focus moved.
  final UserPreferences? _prefs = GetIt.instance.isRegistered<UserPreferences>()
      ? GetIt.instance<UserPreferences>()
      : null;

  /// How long focus has to rest before the preview redraws. Longer than the
  /// list's own animation and the gap between quick presses on a remote, since
  /// a redraw takes a TV several frames.
  static const focusRest = Duration(milliseconds: 200);

  Timer? _focusTimer;

  @override
  void dispose() {
    _focusTimer?.cancel();
    _focused.dispose();
    _prefs?.removeListener(notifyListeners);
    super.dispose();
  }

  static const _sceneByKey = <String, SettingsPreviewScene>{
    'pref_clock_behavior': SettingsPreviewScene.home,
    'pref_use_24_hour_clock': SettingsPreviewScene.home,
    'pref_navbar_position': SettingsPreviewScene.home,
    'pref_bottom_navbar_style': SettingsPreviewScene.home,
    'pref_top_navbar_style': SettingsPreviewScene.home,
    'pref_sidebar_style': SettingsPreviewScene.home,
    'pref_navbar_always_expanded': SettingsPreviewScene.home,
    'pref_show_shuffle_button': SettingsPreviewScene.home,
    'pref_show_genres_button': SettingsPreviewScene.home,
    'pref_show_favorites_button': SettingsPreviewScene.home,
    'pref_show_live_tv_button': SettingsPreviewScene.home,
    'pref_show_syncplay_button': SettingsPreviewScene.home,
    'pref_syncplay_enabled': SettingsPreviewScene.home,
    'pref_show_seerr_button': SettingsPreviewScene.home,
    'pref_show_calendar_button': SettingsPreviewScene.home,
    'pref_show_libraries_in_toolbar': SettingsPreviewScene.home,
    'pref_show_libraries_individually': SettingsPreviewScene.home,
    'pref_show_downloads_button': SettingsPreviewScene.home,
    'pref_show_friends_button': SettingsPreviewScene.home,
    'pref_show_server_messages_button': SettingsPreviewScene.home,
    'navbarColor': SettingsPreviewScene.home,
    'navbarOpacity': SettingsPreviewScene.home,
    'focus_color': SettingsPreviewScene.home,
    'pref_oled_mode': SettingsPreviewScene.home,
    'browsingBackgroundBlurAmount': SettingsPreviewScene.home,
    'pref_desktop_ui_scale': SettingsPreviewScene.home,
    'pref_home_rows_style': SettingsPreviewScene.home,
    'pref_home_rows_fullscreen': SettingsPreviewScene.home,
    'poster_size': SettingsPreviewScene.home,
    'pref_show_poster_labels': SettingsPreviewScene.home,
    'mediaBarMode': SettingsPreviewScene.home,
    'mediaBarOverlayColor': SettingsPreviewScene.home,
    'mediaBarOverlayOpacity': SettingsPreviewScene.home,
    'mediaBarRowPeek': SettingsPreviewScene.home,
    'mediaBarItemCount': SettingsPreviewScene.home,
    'mediaBarNewReleaseBanner': SettingsPreviewScene.home,
    'mediaBarNewReleaseKinds': SettingsPreviewScene.home,
    'mediaBarNewMovieDetail': SettingsPreviewScene.home,
    'mediaBarEnableAdditionalRatings': SettingsPreviewScene.home,
    'mediaBarEnabledRatings': SettingsPreviewScene.home,
    'mediaBarShowRatingLabels': SettingsPreviewScene.home,
    'mediaBarShowRatingBadges': SettingsPreviewScene.home,
    'homeRowsEnableAdditionalRatings': SettingsPreviewScene.home,
    'homeRowsEnabledRatings': SettingsPreviewScene.home,
    'homeRowsShowRatingLabels': SettingsPreviewScene.home,
    'homeRowsShowRatingBadges': SettingsPreviewScene.home,
    'pref_hide_home_media_description': SettingsPreviewScene.home,
    'pref_show_home_backdrop': SettingsPreviewScene.home,
    'pref_home_backdrop_style': SettingsPreviewScene.home,
    'seasonal_surprise': SettingsPreviewScene.home,
    'seasonal_density': SettingsPreviewScene.home,
    'pref_display_audio_rows': SettingsPreviewScene.home,
    'pref_audio_rows_sort_by': SettingsPreviewScene.home,
    'pref_audio_rows_sort_order': SettingsPreviewScene.home,
    'pref_display_collections_rows': SettingsPreviewScene.home,
    'pref_collections_row_sort_by': SettingsPreviewScene.home,
    'pref_collections_row_sort_order': SettingsPreviewScene.home,
    'pref_collections_row_show_episodes': SettingsPreviewScene.home,
    'pref_display_favorites_rows': SettingsPreviewScene.home,
    'pref_favorites_row_sort_by': SettingsPreviewScene.home,
    'pref_favorites_row_sort_order': SettingsPreviewScene.home,
    'pref_display_genres_rows': SettingsPreviewScene.home,
    'pref_genres_row_sort_by': SettingsPreviewScene.home,
    'pref_genres_row_sort_order': SettingsPreviewScene.home,
    'pref_genres_row_item_filter': SettingsPreviewScene.home,
    'pref_display_playlists_rows': SettingsPreviewScene.home,
    'pref_playlists_row_sort_by': SettingsPreviewScene.home,
    'pref_playlists_row_sort_order': SettingsPreviewScene.home,
    'pref_display_studios_rows': SettingsPreviewScene.home,
    'pref_studios_row_sort_by': SettingsPreviewScene.home,
    'pref_studios_row_sort_order': SettingsPreviewScene.home,
    'home_sections_config': SettingsPreviewScene.home,
    'pref_merge_continue_watching_next_up': SettingsPreviewScene.home,
    'pref_merge_recent_rows_by_type': SettingsPreviewScene.home,
    'pref_next_up_max_days': SettingsPreviewScene.home,
    'pref_hide_watched_in_recent_rows': SettingsPreviewScene.home,
    'recently_released_series_type': SettingsPreviewScene.home,
    'pref_display_rewatch_row': SettingsPreviewScene.home,
    'pref_rewatch_sort_by': SettingsPreviewScene.home,
    'pref_rewatch_include_movies': SettingsPreviewScene.home,
    'pref_rewatch_include_shows': SettingsPreviewScene.home,
    'pref_rewatch_include_collections': SettingsPreviewScene.home,
    'pref_display_since_you_watched_rows': SettingsPreviewScene.home,
    'pref_since_you_watched_source': SettingsPreviewScene.home,
    'pref_since_you_watched_source_type': SettingsPreviewScene.home,
    'pref_since_you_watched_source_item': SettingsPreviewScene.home,
    'pref_since_you_watched_num_rows': SettingsPreviewScene.home,
    'pref_since_you_watched_include_watched': SettingsPreviewScene.home,
    'seasonal_row_enabled': SettingsPreviewScene.home,
    'seasonal_row_country': SettingsPreviewScene.home,
    'seasonal_row_all_year': SettingsPreviewScene.home,
    'seasonal_row_hidden_holidays': SettingsPreviewScene.home,
    'pref_hide_home_watch_progress': SettingsPreviewScene.home,
    'pref_hide_home_unwatched_count': SettingsPreviewScene.home,
    'pref_watched_indicator_behavior': SettingsPreviewScene.home,
    'pref_media_type_badge_behavior': SettingsPreviewScene.home,
    'pref_enable_series_thumbnails': SettingsPreviewScene.home,
    'pref_card_focus_expansion': SettingsPreviewScene.home,
    'pref_classic_home_rows_padding': SettingsPreviewScene.home,
    'pref_modern_home_rows_padding': SettingsPreviewScene.home,
    'pref_home_row_info_overlay': SettingsPreviewScene.home,
    'pref_theme_screen_layouts': SettingsPreviewScene.details,
    'pref_detail_screen_style': SettingsPreviewScene.details,
    'pref_personal_rating_style': SettingsPreviewScene.details,
    'pref_personal_rating_intervals': SettingsPreviewScene.details,
    'pref_hide_details_media_description': SettingsPreviewScene.details,
    'pref_hide_details_media_description_movie': SettingsPreviewScene.details,
    'pref_hide_details_media_description_show': SettingsPreviewScene.details,
    'pref_hide_details_media_description_season': SettingsPreviewScene.details,
    'pref_hide_details_media_description_episode': SettingsPreviewScene.details,
    'pref_hide_details_media_description_box_set': SettingsPreviewScene.details,
    'pref_hide_unwatched_episode_spoilers': SettingsPreviewScene.details,
    'pref_show_details_backdrop': SettingsPreviewScene.details,
    'pref_details_backdrop_size': SettingsPreviewScene.details,
    'detailsBackgroundBlurAmount': SettingsPreviewScene.details,
    'pref_detail_show_technical_details': SettingsPreviewScene.details,
    'pref_detail_show_full_date': SettingsPreviewScene.details,
    'pref_detail_expanded_tabs': SettingsPreviewScene.details,
    'pref_detail_original_title_mode': SettingsPreviewScene.details,
    'hiddenDetailSectionsTv': SettingsPreviewScene.details,
    'hiddenDetailSectionsMobile': SettingsPreviewScene.details,
    'hiddenDetailSectionsDesktop': SettingsPreviewScene.details,
    'detailMetadataOrderTv': SettingsPreviewScene.details,
    'detailMetadataOrderMobile': SettingsPreviewScene.details,
    'detailMetadataOrderDesktop': SettingsPreviewScene.details,
    'hiddenDetailMetadataTv': SettingsPreviewScene.details,
    'hiddenDetailMetadataMobile': SettingsPreviewScene.details,
    'hiddenDetailMetadataDesktop': SettingsPreviewScene.details,
    'detailButtonOrderTv': SettingsPreviewScene.details,
    'detailButtonOrderMobile': SettingsPreviewScene.details,
    'detailButtonOrderDesktop': SettingsPreviewScene.details,
    'hiddenDetailButtonsTv': SettingsPreviewScene.details,
    'hiddenDetailButtonsMobile': SettingsPreviewScene.details,
    'hiddenDetailButtonsDesktop': SettingsPreviewScene.details,
    'detailButtonsMaxVisible': SettingsPreviewScene.details,
    'enableAdditionalRatings': SettingsPreviewScene.details,
    'enabledRatings': SettingsPreviewScene.details,
    'showRatingLabels': SettingsPreviewScene.details,
    'showRatingBadges': SettingsPreviewScene.details,
    'player_zoom_mode': SettingsPreviewScene.player,
    'crop_black_bars': SettingsPreviewScene.player,
    'showDescriptionOnPause': SettingsPreviewScene.player,
    'skipBackLength': SettingsPreviewScene.player,
    'skipForwardLength': SettingsPreviewScene.player,
    'showChapterMarkers': SettingsPreviewScene.player,
    'osdLockEnabled': SettingsPreviewScene.player,
    'pref_player_transport_position': SettingsPreviewScene.player,
    'osdButtonOrderTv': SettingsPreviewScene.player,
    'osdButtonOrderMobile': SettingsPreviewScene.player,
    'osdButtonOrderDesktop': SettingsPreviewScene.player,
    'hiddenOsdButtonsTv': SettingsPreviewScene.player,
    'hiddenOsdButtonsMobile': SettingsPreviewScene.player,
    'hiddenOsdButtonsDesktop': SettingsPreviewScene.player,
    'playback_time_above_left': SettingsPreviewScene.player,
    'playback_time_above_center': SettingsPreviewScene.player,
    'playback_time_above_right': SettingsPreviewScene.player,
    'playback_time_below_left': SettingsPreviewScene.player,
    'playback_time_below_center': SettingsPreviewScene.player,
    'playback_time_below_right': SettingsPreviewScene.player,
    'pref_subtitle_mode': SettingsPreviewScene.player,
    'pref_subtitle_language': SettingsPreviewScene.player,
    'pref_secondary_subtitles_enabled': SettingsPreviewScene.player,
    'pref_secondary_subtitle_language': SettingsPreviewScene.player,
    'subtitles_text_color': SettingsPreviewScene.player,
    'subtitles_text_stroke_color': SettingsPreviewScene.player,
    'subtitles_background_color': SettingsPreviewScene.player,
    'subtitles_text_size': SettingsPreviewScene.player,
    'subtitles_text_weight': SettingsPreviewScene.player,
    'subtitles_offset_position': SettingsPreviewScene.player,
    'subtitles_stroke_width': SettingsPreviewScene.player,
    'subtitles_shadow': SettingsPreviewScene.player,
    'subtitles_shadow_intensity': SettingsPreviewScene.player,
    'subtitles_shadow_offset': SettingsPreviewScene.player,
    'subtitles_shadow_blur': SettingsPreviewScene.player,
    'subtitles_font': SettingsPreviewScene.player,
    'secondary_subtitle_size_adjustment': SettingsPreviewScene.player,
    'secondary_subtitle_offset_adjustment': SettingsPreviewScene.player,
    'secondary_subtitle_text_color': SettingsPreviewScene.player,
    'subtitles_hdr_separate': SettingsPreviewScene.player,
    'subtitles_hdr_text_color': SettingsPreviewScene.player,
    'subtitles_hdr_text_stroke_color': SettingsPreviewScene.player,
    'subtitles_hdr_background_color': SettingsPreviewScene.player,
    'subtitles_hdr_text_size': SettingsPreviewScene.player,
    'subtitles_hdr_text_weight': SettingsPreviewScene.player,
    'subtitles_hdr_offset_position': SettingsPreviewScene.player,
    'subtitles_use_embedded_styles': SettingsPreviewScene.player,
    'subtitles_use_embedded_font_sizes': SettingsPreviewScene.player,
    'media_segment_actions': SettingsPreviewScene.player,
    'pref_media_segment_countdown': SettingsPreviewScene.player,
    'next_up_behavior': SettingsPreviewScene.player,
    'next_up_timeout': SettingsPreviewScene.player,
    'pref_show_next_air_date': SettingsPreviewScene.player,
    'pref_date_format': SettingsPreviewScene.player,
    'replace_skip_outro_with_next_up': SettingsPreviewScene.player,
    'loading_animation_image': SettingsPreviewScene.player,
    'loading_animation_size': SettingsPreviewScene.player,
    'loading_animation_position': SettingsPreviewScene.player,
    'loading_animation_speed': SettingsPreviewScene.player,
    'show_loading_animation_text': SettingsPreviewScene.player,
    'trickplay_mode': SettingsPreviewScene.player,
    'trickplay_preview_scale_percent': SettingsPreviewScene.player,
    'trickplay_vertical_position_percent': SettingsPreviewScene.player,
    'trickplay_follow_scrub_position': SettingsPreviewScene.player,
    'trickplay_pause_while_scrubbing': SettingsPreviewScene.player,
    'pref_keyboard_style': SettingsPreviewScene.search,
    'pref_calendar_style': SettingsPreviewScene.calendar,
    'pref_calendar_week_start': SettingsPreviewScene.calendar,
    'pref_calendar_scope': SettingsPreviewScene.calendar,
    'pref_calendar_show_episodes': SettingsPreviewScene.calendar,
    'pref_calendar_show_movies': SettingsPreviewScene.calendar,
    'pref_calendar_libraries': SettingsPreviewScene.calendar,
    'pref_calendar_unmonitored': SettingsPreviewScene.calendar,
    'pref_calendar_specials': SettingsPreviewScene.calendar,
    'pref_calendar_badges': SettingsPreviewScene.calendar,
    'pref_calendar_color_by': SettingsPreviewScene.calendar,
    'pref_calendar_image_type': SettingsPreviewScene.calendar,
    'pref_calendar_spoiler_safe': SettingsPreviewScene.calendar,
    'pref_calendar_request_button': SettingsPreviewScene.calendar,
    'pref_calendar_reminders': SettingsPreviewScene.calendar,
    'pref_library_style': SettingsPreviewScene.library,
    'pref_group_items_into_collections': SettingsPreviewScene.library,
    'pref_show_media_details_on_library_page': SettingsPreviewScene.library,
    'pref_library_card_titles': SettingsPreviewScene.library,
    'pref_library_original_title_mode': SettingsPreviewScene.library,
    'pref_use_detailed_sub_headings': SettingsPreviewScene.library,
    'pref_hide_backdrops_in_libraries': SettingsPreviewScene.library,
    'pref_hide_library_watch_progress': SettingsPreviewScene.library,
    'pref_hide_library_unwatched_count': SettingsPreviewScene.library,
    'pref_music_library_style': SettingsPreviewScene.library,
    'pref_book_library_style': SettingsPreviewScene.library,
    'pref_show_book_discover_tab': SettingsPreviewScene.library,
  };

  /// The screensaver comes on over Home, and each row's type, details and
  /// image type show on Home, so all of those settings show there.
  static SettingsPreviewScene? sceneForKey(String? key) => key == null
      ? null
      : key.startsWith('pref_screensaver_') || key.startsWith('homeRows:')
      ? SettingsPreviewScene.home
      : _sceneByKey[key];

  final _focused = ValueNotifier<SettingsPreviewEntry?>(null);
  List<String>? _focusedPath;
  final Map<String, Object?> _trying = {};
  final Map<String, int> _tryingIndex = {};
  SettingsPreviewScene _scene = SettingsPreviewScene.home;
  SettingsPreviewScene? _manualScene;

  SettingsPreviewEntry? get focused => _focused.value;

  /// Set where the settings lie over the preview with no card to spell the
  /// focused one out, as on a phone. Its tile shows this under itself instead.
  SettingsInlineDetail? inlineDetail;

  /// Whether the choices of the setting saved under [key] are already out
  /// under its tile, so a tap needn't open the dialog for them too.
  bool picksInline(String key) {
    final entry = focused;
    return inlineDetail != null &&
        entry != null &&
        entry.prefKey == key &&
        entry.pick != null &&
        entry.options.length <= SettingsPreviewEntry.maxChips &&
        FocusManager.instance.highlightMode == FocusHighlightMode.touch;
  }

  /// Changes on every move, so the inspector keeps up with focus while the
  /// preview waits for it to rest.
  Listenable get focusedListenable => _focused;

  /// Where the focused setting lives, from its category down to the section
  /// it sits in. Null for an entry that isn't a setting, such as a category.
  List<String>? get focusedPath => _focusedPath;

  /// The scene picked by hand from the chips, else the last scene a focused
  /// setting asked for. Settings with nothing to show keep the previous scene
  /// rather than blanking the preview.
  SettingsPreviewScene get scene => _manualScene ?? _scene;

  bool isTrying(String key) => _trying.containsKey(key);
  Object? tryingValue(String key) => _trying[key];
  int? tryingIndex(String key) => _tryingIndex[key];

  void focus(SettingsPreviewEntry entry, {List<String>? path}) {
    _focusedPath = path;
    _manualScene = null;
    final scene = sceneForKey(entry.prefKey);
    if (scene != null) _scene = scene;
    _focused.value = entry;
    _focusTimer?.cancel();
    _focusTimer = Timer(focusRest, () {
      if (_drawn != _drawing) notifyListeners();
    });
  }

  /// What the preview last drew. Settings it doesn't show all look the same in
  /// it, so moving between them leaves it alone.
  (SettingsPreviewScene, String?)? _drawn;

  (SettingsPreviewScene, String?) get _drawing {
    final key = focused?.prefKey;
    return (scene, sceneForKey(key) == null ? null : key);
  }

  void markDrawn() => _drawn = _drawing;

  /// The option a picker has in focus, drawn in the preview before it's saved.
  void tryValue(String key, Object? value, {int? index}) {
    _trying[key] = value;
    if (index != null) _tryingIndex[key] = index;
    final scene = sceneForKey(key);
    if (scene != null) _scene = scene;
    notifyListeners();
  }

  void clearTry(String key) {
    if (!_trying.containsKey(key) && !_tryingIndex.containsKey(key)) return;
    _trying.remove(key);
    _tryingIndex.remove(key);
    notifyListeners();
  }

  void showScene(SettingsPreviewScene scene) {
    _manualScene = scene;
    notifyListeners();
  }
}

/// Whether [context] is a screen drawn inside the settings live preview,
/// which leaves focus, the navbar and the app's backdrop to the real one.
bool inSettingsPreview(BuildContext context) =>
    SettingsPreviewScope.maybeOf(context) != null;

class SettingsPreviewScope
    extends InheritedNotifier<SettingsPreviewController> {
  const SettingsPreviewScope({
    super.key,
    required SettingsPreviewController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller without registering a rebuild dependency, for tiles that
  /// only report into it.
  static SettingsPreviewController? maybeOf(BuildContext context) => context
      .getInheritedWidgetOfExactType<SettingsPreviewScope>()
      ?.notifier;
}

/// The way to a settings screen: its category, then the title of each tile
/// opened on the way there.
class SettingsPreviewPath extends InheritedWidget {
  final List<String> path;

  const SettingsPreviewPath({
    super.key,
    required this.path,
    required super.child,
  });

  static List<String> of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<SettingsPreviewPath>()?.path ??
      const [];

  @override
  bool updateShouldNotify(SettingsPreviewPath oldWidget) =>
      oldWidget.path != path;
}

/// Where a setting titled [title] at [context] lives: its screen's path and
/// the section header above it, leaving out a header that only repeats the
/// setting's own name.
List<String> settingsPreviewPathAt(BuildContext context, String title) {
  final header = settingsSectionAbove(context);
  return [
    ...SettingsPreviewPath.of(context),
    if (header != null && header != title) header,
  ];
}

/// A preference as the preview should draw it: the option a picker is trying,
/// else the saved value. Registers a dependency, so a preview rebuilds when a
/// picker tries a value or a saved one changes.
T previewValue<T>(BuildContext context, Preference<T> preference) {
  final controller = context
      .dependOnInheritedWidgetOfExactType<SettingsPreviewScope>()
      ?.notifier;
  if (controller != null && controller.isTrying(preference.key)) {
    final value = controller.tryingValue(preference.key);
    if (value is T) return value;
  }
  if (GetIt.instance.isRegistered<UserPreferences>()) {
    return GetIt.instance<UserPreferences>().get(preference);
  }
  return preference.defaultValue;
}

/// Where the preview draws the navbar: the position being tried, else the
/// saved one.
NavbarPosition previewNavbarPosition(SettingsPreviewController controller) =>
    switch (controller.tryingValue(UserPreferences.navbarPosition.key)) {
      final NavbarPosition tried => tried,
      _ => GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
    };

/// Tells the live preview which setting has focus, hover or the last tap.
/// Outside a settings preview it's just its child.
class SettingsPreviewReporter extends StatefulWidget {
  final SettingsPreviewEntry Function() describe;

  /// Whether [child] is one setting's tile, which can open up to show
  /// [SettingsPreviewController.inlineDetail] under itself.
  final bool tile;
  final Widget child;

  const SettingsPreviewReporter({
    super.key,
    required this.describe,
    this.tile = false,
    required this.child,
  });

  /// Whether [context] is in the tile that's open, for it to mark itself.
  static bool isOpen(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_OpenTile>()?.open ?? false;

  @override
  State<SettingsPreviewReporter> createState() =>
      _SettingsPreviewReporterState();
}

class _SettingsPreviewReporterState extends State<SettingsPreviewReporter> {
  Offset? _down;

  void _report(SettingsPreviewController controller) {
    final entry = widget.describe();
    controller.focus(entry, path: settingsPreviewPathAt(context, entry.title));
  }

  @override
  Widget build(BuildContext context) {
    final controller = SettingsPreviewScope.maybeOf(context);
    if (controller == null) return widget.child;
    final reporter = Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) {
        // A page focuses its first tile as it opens, which on a phone would
        // open that tile up before anybody touched it.
        final asked =
            controller.inlineDetail == null ||
            FocusManager.instance.highlightMode ==
                FocusHighlightMode.traditional;
        if (focused && asked) _report(controller);
      },
      child: MouseRegion(
        onEnter: (_) => _report(controller),
        // Reported as the finger lifts and only if it stayed put, since a
        // tile that opens up under a finger that scrolls would move the list.
        child: Listener(
          onPointerDown: (event) => _down = event.position,
          onPointerMove: (event) {
            final moved = event.position - (_down ?? event.position);
            if (moved.distance <= kTouchSlop) return;
            _down = null;
            // Sideways is a slider being dragged.
            if (moved.dx.abs() > moved.dy.abs()) _report(controller);
          },
          onPointerUp: (_) {
            if (_down != null) _report(controller);
          },
          child: widget.child,
        ),
      ),
    );
    final detail = controller.inlineDetail;
    if (detail == null || !widget.tile) return reporter;
    return ListenableBuilder(
      listenable: controller.focusedListenable,
      child: reporter,
      builder: (context, child) {
        final entry = widget.describe();
        final focused = controller.focused;
        final open =
            entry.prefKey != null &&
            focused?.prefKey == entry.prefKey &&
            focused?.title == entry.title;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _OpenTile(open: open, child: child!),
            if (open) detail(context, controller, entry),
          ],
        );
      },
    );
  }
}

class _OpenTile extends InheritedWidget {
  final bool open;

  const _OpenTile({required this.open, required super.child});

  @override
  bool updateShouldNotify(_OpenTile oldWidget) => open != oldWidget.open;
}

/// Wraps one picker option so focusing or hovering it previews [onTry].
Widget settingsPreviewOption({
  required VoidCallback? onTry,
  required Widget child,
}) {
  if (onTry == null) return child;
  return Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onFocusChange: (focused) {
      if (focused) onTry();
    },
    child: MouseRegion(onEnter: (_) => onTry(), child: child),
  );
}
