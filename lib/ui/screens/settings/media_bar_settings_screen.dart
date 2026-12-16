import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/media_bar_repository.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../preference/media_bar_style.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/device_performance.dart';
import '../../../util/overlay_color_palette.dart';
import '../../../util/platform_detection.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_binding.dart';
import '../../widgets/settings/multi_select_dialog.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import 'home_sections_screen.dart';
import 'ratings_config_screen.dart';
import 'settings_app_bar.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/mediabar/media_bar_layout.dart';

class MediaBarSettingsScreen extends StatefulWidget {
  const MediaBarSettingsScreen({super.key});

  @override
  State<MediaBarSettingsScreen> createState() => _MediaBarSettingsScreenState();
}

class _MediaBarSettingsScreenState extends State<MediaBarSettingsScreen> {
  // Media bar settings are stored per server and user, and only
  // UserPreferences reaches that scoped key. Writing straight to the store
  // lands on a bare key nothing else reads and startup drops.
  final _prefs = GetIt.instance<UserPreferences>();
  static const _collectionFetchLimit = 200;
  bool _selectorOpen = false;
  late final PreferenceBinding<String> _mediaBarModeBinding;

  @override
  void initState() {
    super.initState();
    _mediaBarModeBinding = PreferenceBinding(
      GetIt.instance<PreferenceStore>(),
      UserPreferences.mediaBarMode,
    );
    final current = _prefs.get(UserPreferences.mediaBarMode);
    final normalized = UserPreferences.normalizeMediaBarMode(current);
    if (current != normalized) {
      _prefs.set(UserPreferences.mediaBarMode, normalized);
    }
  }

  @override
  void dispose() {
    _mediaBarModeBinding.dispose();
    super.dispose();
  }

  List<String> _splitCsv(Preference<String> pref) {
    return _prefs.get(pref).split(',').where((s) => s.isNotEmpty).toList();
  }

  void _saveCsv(Preference<String> pref, List<String> values) {
    _prefs.set(pref, values.join(','));
    _pushSync();
    if (mounted) setState(() {});
  }

  void _pushSync() {
    final syncService = GetIt.instance<PluginSyncService>();
    if (syncService.pluginAvailable) {
      final client = GetIt.instance<MediaServerClient>();
      syncService.pushSettings(client);
    }
  }

  /// Offers [options] for [pref], starting from what is stored and writing the
  /// choice back. [truncated] says the fetch was capped, so the dialog is not
  /// showing everything the server has.
  Future<void> _pickSources({
    required Preference<String> pref,
    required String title,
    required Map<String, String> options,
    bool truncated = false,
  }) async {
    final split = reconcileSources(
      stored: _splitCsv(pref).toSet(),
      available: options.keys.toSet(),
      truncated: truncated,
    );
    if (split.stale.isNotEmpty) {
      _saveCsv(pref, split.listed.toList());
    }

    if (!mounted) return;
    final result = await showMultiSelectDialog(
      context: context,
      title: title,
      items: options,
      selected: split.listed,
    );
    if (result != null) {
      // The dialog only knows what it was shown, so anything held back goes
      // in again rather than being lost on confirm.
      _saveCsv(pref, [...result, ...split.unlisted]);
    }
  }

  Future<void> _showLibrarySelector() async {
    if (_selectorOpen) return;
    _selectorOpen = true;
    final l10n = AppLocalizations.of(context);
    final client = GetIt.instance<MediaServerClient>();

    try {
      final response = await client.userViewsApi.getUserViews();
      final items = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>()
          .where(
            (item) =>
                supportsMediaBarLibrary(item, const ['movies', 'tvshows']),
          )
          .toList();

      await _pickSources(
        pref: UserPreferences.mediaBarLibraryIds,
        title: l10n.sourceLibraries,
        options: {
          for (final item in items)
            item['Id']?.toString() ?? '':
                item['Name'] as String? ?? l10n.unknown,
        },
      );
    } catch (_) {
    } finally {
      _selectorOpen = false;
    }
  }

  Future<void> _showCollectionSelector() async {
    if (_selectorOpen) return;
    _selectorOpen = true;
    final l10n = AppLocalizations.of(context);
    final client = GetIt.instance<MediaServerClient>();

    try {
      final response = await client.itemsApi.getItems(
        includeItemTypes: ['BoxSet'],
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        recursive: true,
        limit: _collectionFetchLimit,
      );
      final items = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>();

      await _pickSources(
        pref: UserPreferences.mediaBarCollectionIds,
        title: l10n.sourceCollections,
        options: {
          for (final item in items)
            item['Id']?.toString() ?? '':
                item['Name'] as String? ?? l10n.unknown,
        },
        // A full page back means there are probably more collections than the
        // dialog is showing.
        truncated: items.length >= _collectionFetchLimit,
      );
    } catch (_) {
    } finally {
      _selectorOpen = false;
    }
  }

  Future<void> _showGenreSelector() async {
    if (_selectorOpen) return;
    _selectorOpen = true;
    final l10n = AppLocalizations.of(context);
    final client = GetIt.instance<MediaServerClient>();

    try {
      final response = await client.itemsApi.getGenres(
        sortBy: 'SortName',
        sortOrder: 'Ascending',
      );
      final names = (response['Items'] as List? ?? [])
          .cast<Map<String, dynamic>>()
          .map((item) => (item['Name'] as String? ?? '').trim())
          .where((name) => name.isNotEmpty)
          .toSet();

      await _pickSources(
        pref: UserPreferences.mediaBarExcludedGenres,
        title: l10n.excludedGenres,
        options: {for (final name in names) name: name},
      );
    } catch (_) {
    } finally {
      _selectorOpen = false;
    }
  }

  Future<void> _showExternalListSelector() async {
    if (_selectorOpen) return;
    _selectorOpen = true;
    final l10n = AppLocalizations.of(context);

    try {
      final lists = mediaBarExternalLists(
        _prefs.homeSectionsConfig,
        tmdbAvailable: GetIt.instance<PluginSyncService>().tmdbAvailable,
      );
      await _pickSources(
        pref: UserPreferences.mediaBarExternalLists,
        title: l10n.homeRowsExternalLists,
        options: {
          for (final MapEntry(:key, value: config) in lists.entries)
            key: switch (HomeSectionType.fromSerialized(key)) {
              HomeSectionType.none => config.pluginDisplayText ?? key,
              final chart => homeSectionTypeLabel(chart, l10n),
            },
        },
      );
    } finally {
      _selectorOpen = false;
    }
  }

  Map<String, String> _newReleaseKindNames(AppLocalizations l10n) => {
    UserPreferences.mediaBarNewSeries: l10n.mediaBarNewSeries,
    UserPreferences.mediaBarNewSeason: l10n.mediaBarNewSeason,
    UserPreferences.mediaBarNewEpisodes: l10n.mediaBarNewEpisodes,
    UserPreferences.mediaBarNewMovie: l10n.mediaBarNewMovie,
  };

  Future<void> _showNewReleaseKindSelector() async {
    if (_selectorOpen) return;
    _selectorOpen = true;
    try {
      final names = _newReleaseKindNames(AppLocalizations.of(context));
      final result = await showMultiSelectDialog(
        context: context,
        title: AppLocalizations.of(context).mediaBarNewReleaseKinds,
        items: names,
        sortByLabel: false,
        selected: _splitCsv(
          UserPreferences.mediaBarNewReleaseKinds,
        ).where(names.containsKey).toSet(),
      );
      // Kept in the dialog's order, so the stored list reads the same
      // whatever order the boxes were ticked in.
      if (result != null) {
        _saveCsv(UserPreferences.mediaBarNewReleaseKinds, [
          for (final kind in names.keys)
            if (result.contains(kind)) kind,
        ]);
      }
    } finally {
      _selectorOpen = false;
    }
  }

  String _newReleaseKindsSubtitle(AppLocalizations l10n) {
    final names = _newReleaseKindNames(l10n);
    final kinds = _splitCsv(UserPreferences.mediaBarNewReleaseKinds);
    return kinds.isEmpty
        ? l10n.noneSelected
        : [for (final kind in kinds) ?names[kind]].join(', ');
  }

  void _pushSyncAndRebuild() {
    _pushSync();
    if (mounted) setState(() {});
  }

  String _sourceSubtitle(
    Preference<String> pref,
    String noneLabel,
    AppLocalizations l10n,
  ) {
    final items = _splitCsv(pref);
    if (items.isEmpty) return noneLabel;
    return l10n.itemsSelected(items.length);
  }

  /// The picker's lengths, sorted with the stored one. A length synced from
  /// another app that this list doesn't offer is kept as is.
  Map<int, String> _intervalOptions(AppLocalizations l10n) {
    final named = {
      5000: l10n.fiveSeconds,
      10000: l10n.tenSeconds,
      15000: l10n.fifteenSeconds,
      30000: l10n.thirtySeconds,
    };
    final stored = _prefs.get(UserPreferences.mediaBarIntervalMs);
    return {
      for (final ms in {...named.keys, stored}.toList()..sort())
        ms: named[ms] ?? l10n.secondsCount((ms / 1000).round()),
    };
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(child: _buildContent(context));

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final trailersHeldBack =
        GetIt.instance<UserPreferences>().resolveDevicePerformanceTier() ==
        DevicePerformanceTier.reduced;
    // What the rows below offer follows the bar as it's drawn, so a theme's
    // tree shows the Moonfin options.
    final style = drawnMediaBarStyle(_prefs);
    final theme = ThemeRegistry.active;
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(l10n.mediaBar)),
        body: ListView(
          children: [
            SettingsSectionHeader(l10n.general),
            adaptiveListSection(
              children: [
                StringPickerPreferenceTile(
                  preference: UserPreferences.mediaBarMode,
                  title: l10n.mediaBarMode,
                  description: l10n.mediaBarModeDescription,
                  icon: Icons.featured_play_list,
                  options: {
                    for (final option in MediaBarStyle.values)
                      option.name: option.label(l10n),
                  },
                  onChanged: () {
                    _pushSync();
                    setState(() {});
                  },
                ),
                if (mediaBarScreen.active != null)
                  SwitchPreferenceTile(
                    key: const ValueKey('pref_theme_media_bar_layout'),
                    preference: UserPreferences.themeMediaBarLayout,
                    title: l10n.themeScreenLayouts,
                    subtitle: l10n.themeMediaBarLayoutSubtitle(
                      theme.displayName,
                    ),
                    icon: Icons.dashboard_outlined,
                    onChanged: () => setState(() {}),
                  ),
                if (!PlatformDetection.useMobileUi &&
                    style.allowsRowPeek)
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarRowPeek,
                    title: l10n.peekHomeRows,
                    subtitle: l10n.peekHomeRowsDescription,
                    icon: Icons.view_day_outlined,
                    onChanged: _pushSync,
                  ),
                StringPickerPreferenceTile(
                  preference: UserPreferences.mediaBarContentType,
                  title: l10n.contentType,
                  icon: Icons.category,
                  options: {
                    'both': l10n.moviesAndTvShows,
                    'movies': l10n.moviesOnly,
                    'tvshows': l10n.tvShowsOnly,
                  },
                  onChanged: _pushSyncAndRebuild,
                ),
                StringPickerPreferenceTile(
                  preference: UserPreferences.mediaBarSourceType,
                  title: l10n.mediaBarSourceType,
                  icon: Icons.auto_awesome_motion,
                  options: {
                    UserPreferences.mediaBarSourceRandom:
                        l10n.mediaBarSourceRandom,
                    UserPreferences.mediaBarSourceRecentlyAdded:
                        l10n.recentlyAdded,
                    UserPreferences.mediaBarSourceRecentlyReleased:
                        l10n.recentlyReleased,
                    UserPreferences.mediaBarSourceNewReleases:
                        l10n.mediaBarSourceNewReleasesAll,
                  },
                  onChanged: _pushSync,
                ),
                StringPickerPreferenceTile(
                  preference: UserPreferences.mediaBarItemCount,
                  title: l10n.itemCount,
                  icon: Icons.format_list_numbered,
                  options: const {
                    '5': '5',
                    '10': '10',
                    '15': '15',
                    '20': '20',
                    '25': '25',
                    '30': '30',
                  },
                  onChanged: _pushSync,
                ),
                StringPickerPreferenceTile(
                  preference: UserPreferences.mediaBarSortOrder,
                  title: l10n.mediaBarSortOrder,
                  description: l10n.mediaBarSortOrderDescription,
                  icon: Icons.sort,
                  options: {
                    UserPreferences.mediaBarSortDefault:
                        l10n.mediaBarSortDefault,
                    UserPreferences.mediaBarSortRandom: l10n.mediaBarSortRandom,
                    UserPreferences.mediaBarSortDateAddedDesc:
                        l10n.mediaBarSortDateAddedNewest,
                    UserPreferences.mediaBarSortDateAddedAsc:
                        l10n.mediaBarSortDateAddedOldest,
                    UserPreferences.mediaBarSortReleaseDateDesc:
                        l10n.mediaBarSortReleaseDateNewest,
                    UserPreferences.mediaBarSortReleaseDateAsc:
                        l10n.mediaBarSortReleaseDateOldest,
                  },
                  onChanged: _pushSync,
                ),
                if (style == MediaBarStyle.moonfin ||
                    style == MediaBarStyle.makd) ...[
                  StringPickerPreferenceTile(
                    preference: UserPreferences.mediaBarOverlayColor,
                    title: l10n.mediaBarOverlayColor,
                    icon: Icons.palette,
                    options: OverlayColorPalette.localizedOptions(l10n),
                    onChanged: _pushSync,
                  ),
                  SliderPreferenceTile(
                    preference: UserPreferences.mediaBarOverlayOpacity,
                    title: l10n.mediaBarOverlayOpacity,
                    icon: Icons.opacity,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    labelOf: (v) => '$v%',
                    onChangeEnd: _pushSync,
                  ),
                ],
              ],
            ),

            SettingsSectionHeader(l10n.mediaBarNewReleasesSection),
            adaptiveListSection(
              children: [
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarNewReleaseBanner,
                  title: l10n.mediaBarNewReleaseBanner,
                  subtitle: l10n.mediaBarNewReleaseBannerAllDescription,
                  icon: Icons.new_releases_outlined,
                  onChanged: _pushSyncAndRebuild,
                ),
                if (_prefs.get(UserPreferences.mediaBarNewReleaseBanner))
                  _MediaBarActionTile(
                    icon: const Icon(Icons.label_outline),
                    title: Text(l10n.mediaBarNewReleaseKinds),
                    subtitle: Text(_newReleaseKindsSubtitle(l10n)),
                    onTap: _showNewReleaseKindSelector,
                  ),
                IntPickerPreferenceTile(
                  preference: UserPreferences.mediaBarNewReleaseDays,
                  title: l10n.mediaBarNewEpisodeDays,
                  description: l10n.mediaBarNewReleaseDaysDescription,
                  icon: Icons.date_range,
                  options: {
                    for (final days in const [7, 14, 30, 60, 90])
                      days: l10n.daysValue(days),
                  },
                  onChanged: _pushSync,
                ),
                IntPickerPreferenceTile(
                  preference: UserPreferences.mediaBarNewMovieDays,
                  title: l10n.mediaBarNewMovieDays,
                  description: l10n.mediaBarNewMovieDaysDescription,
                  icon: Icons.event_outlined,
                  options: {
                    for (final days in const [30, 60, 90, 120, 180, 365])
                      days: l10n.daysValue(days),
                  },
                  onChanged: _pushSync,
                ),
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarNewMovieDetail,
                  title: l10n.mediaBarNewMovieDetail,
                  subtitle: l10n.mediaBarNewMovieDetailDescription,
                  icon: Icons.format_quote_outlined,
                  onChanged: _pushSync,
                ),
                // A movies only bar has no series to put first.
                if (_prefs.get(UserPreferences.mediaBarContentType) !=
                    UserPreferences.mediaBarContentTypeMovies)
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarFollowedFirst,
                    title: l10n.mediaBarFollowedFirst,
                    subtitle: l10n.mediaBarFollowedFirstDescription,
                    icon: Icons.playlist_play,
                    onChanged: _pushSync,
                  ),
              ],
            ),

            if (style.drawsRatings) ...[
              SettingsSectionHeader(l10n.ratings),
              adaptiveListSection(
                children: [
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarEnableAdditionalRatings,
                    title: l10n.additionalRatings,
                    subtitle: l10n.showMdbListAndTmdbRatings,
                    icon: Icons.star,
                    onChanged: _pushSync,
                  ),
                  SettingsPreviewReporter(
                    describe: () => SettingsPreviewEntry(
                      prefKey: UserPreferences.mediaBarRatings.sources.key,
                      title: l10n.ratingSources,
                      description: l10n.ratingSourcesDescription,
                    ),
                    child: _MediaBarActionTile(
                      icon: const Icon(Icons.reorder),
                      title: Text(l10n.ratingSources),
                      subtitle: Text(l10n.ratingSourcesDescription),
                      onTap: () => context.pushSettingsScreen(
                        RatingsConfigScreen(
                          settings: UserPreferences.mediaBarRatings,
                        ),
                      ),
                    ),
                  ),
                  // Banner and MakD draw their ratings bare and Gallery
                  // without badges, so those switches would do nothing there.
                  if (style != MediaBarStyle.banner &&
                      style != MediaBarStyle.makd)
                    SwitchPreferenceTile(
                      preference: UserPreferences.mediaBarShowRatingLabels,
                      title: l10n.ratingLabels,
                      subtitle: l10n.showLabelsNextToIcons,
                      icon: Icons.label,
                      onChanged: _pushSync,
                    ),
                  if (style != MediaBarStyle.banner &&
                      style != MediaBarStyle.makd &&
                      style != MediaBarStyle.gallery)
                    SwitchPreferenceTile(
                      preference: UserPreferences.mediaBarShowRatingBadges,
                      title: l10n.ratingBadges,
                      subtitle: l10n.showDecorativeBadges,
                      icon: Icons.style,
                      onChanged: _pushSync,
                    ),
                ],
              ),
            ],

            SettingsSectionHeader(l10n.mediaSources),
            adaptiveListSection(
              children: [
                _MediaBarActionTile(
                  icon: const ImageIcon(
                    AssetImage('assets/icons/clapperboard.png'),
                  ),
                  title: Text(l10n.sourceLibraries),
                  subtitle: Text(
                    _sourceSubtitle(
                      UserPreferences.mediaBarLibraryIds,
                      l10n.noneSelected,
                      l10n,
                    ),
                  ),
                  onTap: _showLibrarySelector,
                ),
                _MediaBarActionTile(
                  icon: const Icon(Icons.collections_bookmark),
                  title: Text(l10n.sourceCollections),
                  subtitle: Text(
                    _sourceSubtitle(
                      UserPreferences.mediaBarCollectionIds,
                      l10n.noneSelected,
                      l10n,
                    ),
                  ),
                  onTap: _showCollectionSelector,
                ),
                // Outside lists come through Moonbase, the same as their
                // Home rows.
                if (GetIt.instance<PluginSyncService>().pluginAvailable)
                  _MediaBarActionTile(
                    icon: const Icon(Icons.public),
                    title: Text(l10n.homeRowsExternalLists),
                    subtitle: Text(
                      _sourceSubtitle(
                        UserPreferences.mediaBarExternalLists,
                        l10n.noneSelected,
                        l10n,
                      ),
                    ),
                    onTap: _showExternalListSelector,
                  ),
                _MediaBarActionTile(
                  icon: const Icon(Icons.label_off),
                  title: Text(l10n.excludedGenres),
                  subtitle: Text(
                    _sourceSubtitle(
                      UserPreferences.mediaBarExcludedGenres,
                      l10n.noneExcluded,
                      l10n,
                    ),
                  ),
                  onTap: _showGenreSelector,
                ),
              ],
            ),

            SettingsSectionHeader(l10n.behavior),
            adaptiveListSection(
              children: [
                SwitchPreferenceTile(
                  preference: UserPreferences.mediaBarAutoAdvance,
                  title: l10n.autoAdvance,
                  subtitle: l10n.autoAdvanceSlides,
                  icon: Icons.skip_next,
                ),
                IntPickerPreferenceTile(
                  preference: UserPreferences.mediaBarIntervalMs,
                  title: l10n.autoAdvanceInterval,
                  icon: Icons.timer,
                  options: _intervalOptions(l10n),
                  onChanged: _pushSync,
                ),
              ],
            ),

            if (mediaBarPlaysTrailers(_prefs)) ...[
              SettingsSectionHeader(l10n.trailers),
              adaptiveListSection(
                children: [
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarTrailerPreview,
                    title: l10n.trailerPreview,
                    // The switch would otherwise read as on while nothing
                    // plays, so say why.
                    subtitle: trailersHeldBack
                        ? l10n.trailerPreviewHeldBack
                        : l10n.autoPlayTrailers,
                    icon: Icons.movie_outlined,
                    onChanged: _pushSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarTrailerAudio,
                    title: l10n.trailerAudio,
                    subtitle: l10n.enableTrailerAudio,
                    icon: Icons.volume_up,
                    onChanged: _pushSync,
                  ),
                  SliderPreferenceTile(
                    preference: UserPreferences.trailerVolume,
                    title: l10n.trailerVolume,
                    description: l10n.trailerVolumeDescription,
                    icon: Icons.volume_down,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    labelOf: (v) => '$v%',
                    onChangeEnd: _pushSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarTrailerCaptions,
                    title: l10n.trailerCaptions,
                    subtitle: l10n.trailerCaptionsDescription,
                    icon: Icons.closed_caption_outlined,
                    onChanged: _pushSync,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MediaBarActionTile extends StatelessWidget {
  final Widget icon;
  final Widget title;
  final Widget subtitle;
  final VoidCallback? onTap;

  const _MediaBarActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (ctx, focused) => ListTile(
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        leading: buildSettingsLeadingIconShell(
          context,
          icon: icon,
          focused: focused,
          iconColor: focused && settingsTileInvertsOnFocus
              ? AppColors.black.withValues(alpha: 0.54)
              : AppColorScheme.onSurface.withValues(alpha: 0.78),
        ),
        title: title,
        subtitle: subtitle,
        onTap: onTap,
      ),
    );
  }
}

/// Splits stored source ids against the ones the server just listed.
///
/// An id the server did not list is gone, so the picker forgets it. A capped
/// fetch proves nothing about what it left out, so those ids are held back and
/// stored again instead.
@visibleForTesting
({Set<String> listed, Set<String> unlisted, Set<String> stale})
reconcileSources({
  required Set<String> stored,
  required Set<String> available,
  required bool truncated,
}) {
  final missing = stored.difference(available);
  return (
    listed: stored.intersection(available),
    unlisted: truncated ? missing : const <String>{},
    stale: truncated ? const <String>{} : missing,
  );
}
