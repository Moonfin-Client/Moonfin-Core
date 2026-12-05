import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart' hide ImageType;

import '../../../data/services/plugin_sync_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/home_rows.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../home/home_view_model.dart';
import 'live_preview/preview_row_options_home.dart';
import 'settings_app_bar.dart';

String homeRowKindLabel(HomeRowKind kind, AppLocalizations l10n) =>
    switch (kind) {
      HomeRowKind.carousel => l10n.homeRowsStyleCarousel,
      HomeRowKind.modern => l10n.homeRowsStyleModern,
      HomeRowKind.classic => l10n.homeRowsStyleClassic,
    };

String _imageTypeLabel(ImageType type, AppLocalizations l10n) => switch (type) {
  ImageType.poster => l10n.posterLabel,
  ImageType.thumb => l10n.thumbnailLabel,
  ImageType.banner => l10n.bannerLabel,
};

/// Whether a row of [kind] in [section] offers the Details switch. Music and
/// My Media never do, wide artwork rows only on Classic, and phones never
/// show Classic's details.
bool _offersDetails(HomeSectionConfig? section, HomeRowKind kind) =>
    !homeRowsSectionSkipsCarousel(section?.type) &&
    (kind == HomeRowKind.classic
        ? !PlatformDetection.useMobileUi
        : !homeRowsWideArtworkSections.contains(section?.type));

/// Rows that draw the same artwork whatever image type is picked.
const _fixedArtworkSections = {
  HomeSectionType.seerrShortcuts,
  HomeSectionType.seerrMovieGenres,
  HomeSectionType.seerrSeriesGenres,
  HomeSectionType.seerrStudios,
  HomeSectionType.seerrNetworks,
  HomeSectionType.mdblistWatchingNow,
};

bool _offersImageType(HomeSectionConfig? section, HomeRowKind kind) =>
    kind == HomeRowKind.classic &&
    !homeRowsSectionSkipsCarousel(section?.type) &&
    !_fixedArtworkSections.contains(section?.type);

/// Whether [section] is Next Up merged into Continue Watching's row, which
/// Home draws with Continue Watching's look.
bool homeRowMergedNextUp(HomeSectionConfig section) =>
    section.type == HomeSectionType.nextUp &&
    GetIt.instance<UserPreferences>().effectiveMergeContinueWatchingNextUp;

/// The line under [section] in the Rows list, such as "Carousel · Details on"
/// or "Follow All rows (Carousel)".
String homeRowTypeLine(
  HomeSectionConfig section,
  HomeRowsSettings rows,
  AppLocalizations l10n,
) {
  if (homeRowMergedNextUp(section)) return l10n.homeRowMergedNextUpNote;
  final kind = rows.kindFor(section);
  if (rows.followsAll(section)) {
    return l10n.homeRowFollowAllRowsLine(homeRowKindLabel(kind, l10n));
  }
  return [
    homeRowKindLabel(kind, l10n),
    if (_offersImageType(section, kind))
      _imageTypeLabel(rows.imageTypeFor(section), l10n),
    if (_offersDetails(section, kind))
      rows.detailsFor(section) ? l10n.homeRowDetailsOn : l10n.homeRowDetailsOff,
  ].join(' · ');
}

String _detailsDescription(HomeRowKind kind, AppLocalizations l10n) =>
    switch (kind) {
      HomeRowKind.carousel => l10n.homeRowDetailsCarouselDescription,
      HomeRowKind.modern => l10n.homeRowDetailsModernDescription,
      HomeRowKind.classic => l10n.homeRowDetailsClassicDescription,
    };

/// Saves [next], sends it to the server and lets Home lay its rows out again.
Future<void> _save(HomeRowsSettings next) async {
  final prefs = GetIt.instance<UserPreferences>();
  if (next == prefs.homeRowsSettings) return;
  await prefs.setHomeRows(next);
  if (GetIt.instance.isRegistered<HomeViewModel>()) {
    GetIt.instance<HomeViewModel>().load(preserveExisting: true);
  }
  final sync = GetIt.instance<PluginSyncService>();
  if (sync.pluginAvailable &&
      GetIt.instance.isRegistered<MediaServerClient>()) {
    unawaited(sync.pushSettings(GetIt.instance<MediaServerClient>()));
  }
}

/// Rebuilds [builder] whenever the saved settings change.
class _RowsBuilder extends StatefulWidget {
  const _RowsBuilder({required this.builder});

  final Widget Function(BuildContext context, HomeRowsSettings rows) builder;

  @override
  State<_RowsBuilder> createState() => _RowsBuilderState();
}

class _RowsBuilderState extends State<_RowsBuilder> {
  final _prefs = GetIt.instance<UserPreferences>();

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_changed);
  }

  @override
  void dispose() {
    _prefs.removeListener(_changed);
    super.dispose();
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _prefs.homeRowsSettings);
}

/// A tile that shows its value in a bubble and picks a new one from a list.
/// Each option is drawn in the live preview while it has focus.
class _PickerTile<T> extends StatefulWidget {
  const _PickerTile({
    required this.previewKey,
    required this.title,
    required this.description,
    required this.icon,
    required this.values,
    required this.current,
    required this.labelOf,
    required this.settingsFor,
    this.subtitleOf,
    this.autofocus = false,
  });

  final String previewKey;
  final String title;
  final String description;
  final IconData icon;
  final List<T> values;
  final T current;
  final String Function(T value) labelOf;
  final String? Function(T value)? subtitleOf;

  /// The settings saved when [value] is picked.
  final HomeRowsSettings Function(T value) settingsFor;
  final bool autofocus;

  @override
  State<_PickerTile<T>> createState() => _PickerTileState<T>();
}

class _PickerTileState<T> extends State<_PickerTile<T>> {
  final _focusNode = FocusNode();
  bool _pickerOpen = false;

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _pick(BuildContext context) async {
    if (_pickerOpen) return;
    _pickerOpen = true;
    final preview = SettingsPreviewScope.maybeOf(context);
    final key = widget.previewKey;
    final result = await showSettingsPicker<T>(
      context,
      title: widget.title,
      values: widget.values,
      current: widget.current,
      labelOf: widget.labelOf,
      subtitleOf: widget.subtitleOf,
      onTry: preview == null
          ? null
          : (value, index) =>
                preview.tryValue(key, widget.settingsFor(value), index: index),
    );
    preview?.clearTry(key);
    _pickerOpen = false;
    // Picking the shown value still clears what rows that follow All rows
    // picked, and _save skips a pick that changes nothing.
    if (result == null) return;
    await _save(widget.settingsFor(result));
    if (mounted && !_focusNode.hasFocus) _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPreviewReporter(
      describe: () => SettingsPreviewEntry(
        prefKey: widget.previewKey,
        title: widget.title,
        description: widget.description,
        options: [for (final v in widget.values) widget.labelOf(v)],
        currentIndex: () => widget.values.indexOf(widget.current),
      ),
      child: TvFocusHighlight(
        builder: (context, focused) => ListTile(
          focusNode: _focusNode,
          autofocus: widget.autofocus,
          leading: buildSettingsLeadingIconShell(
            context,
            icon: Icon(widget.icon),
            focused: focused,
            iconColor: focused && settingsTileInvertsOnFocus
                ? AppColors.black.withValues(alpha: 0.54)
                : AppColorScheme.onSurface.withValues(alpha: 0.78),
          ),
          title: Text(
            widget.title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            widget.description,
            style: const TextStyle(fontSize: 11),
          ),
          trailing: buildSettingsSelectionBubble(
            context,
            widget.labelOf(widget.current),
            focused,
          ),
          titleAlignment: ListTileTitleAlignment.center,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          onTap: () => _pick(context),
        ),
      ),
    );
  }
}

/// A switch tile for a value kept in the Rows settings.
class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.previewKey,
    required this.title,
    required this.description,
    required this.icon,
    required this.value,
    required this.onChanged,
    this.autofocus = false,
  });

  final String previewKey;
  final String title;
  final String description;
  final IconData icon;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return SettingsPreviewReporter(
      describe: () => SettingsPreviewEntry(
        prefKey: previewKey,
        title: title,
        description: description,
      ),
      child: TvFocusHighlight(
        enabled: onChanged != null,
        builder: (context, focused) => SwitchListTile.adaptive(
          autofocus: autofocus,
          secondary: buildSettingsLeadingIconShell(
            context,
            icon: Icon(icon),
            focused: focused,
            iconColor: focused && settingsTileInvertsOnFocus
                ? AppColors.black.withValues(alpha: 0.54)
                : AppColorScheme.onSurface.withValues(alpha: 0.78),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          subtitle: Text(description, style: const TextStyle(fontSize: 12)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          value: value,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

/// The All rows settings at the top of the Rows screen: the type every row
/// that follows All rows uses, its details and, for Classic, its image type.
class HomeRowsAllTiles extends StatelessWidget {
  const HomeRowsAllTiles({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _RowsBuilder(
      builder: (context, rows) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SettingsSectionHeader(l10n.homeRowsAllRows),
          adaptiveListSection(
            children: [
              _PickerTile<HomeRowKind>(
                previewKey: homeRowsPreviewKey(null, 'type'),
                title: l10n.rowsType,
                description: l10n.homeRowsAllRowsTypeDescription,
                icon: Icons.view_carousel,
                values: HomeRowKind.values,
                current: rows.allType,
                labelOf: (kind) => homeRowKindLabel(kind, l10n),
                subtitleOf: (kind) => switch (kind) {
                  HomeRowKind.carousel => l10n.homeRowTypeCarouselDescription,
                  HomeRowKind.modern => l10n.homeRowTypeModernDescription,
                  HomeRowKind.classic => l10n.homeRowTypeClassicDescription,
                },
                // Carousel without details draws like Modern, so it brings
                // its panel with it.
                settingsFor: (kind) => rows.withAll(
                  type: kind,
                  details: kind == HomeRowKind.carousel ? true : null,
                ),
              ),
              if (_offersDetails(null, rows.allType))
                _SwitchTile(
                  previewKey: homeRowsPreviewKey(null, 'details'),
                  title: l10n.details,
                  description: _detailsDescription(rows.allType, l10n),
                  icon: Icons.subtitles_outlined,
                  value: rows.allDetails,
                  onChanged: (value) => _save(rows.withAll(details: value)),
                ),
              if (_offersImageType(null, rows.allType))
                _PickerTile<ImageType>(
                  previewKey: homeRowsPreviewKey(null, 'imageType'),
                  title: l10n.imageType,
                  description: l10n.homeRowsAllRowsImageTypeDescription,
                  icon: Icons.image_outlined,
                  values: ImageType.values,
                  // Rows keep their own defaults until one is picked here,
                  // which is a poster for nearly all of them.
                  current: rows.allImageType ?? ImageType.poster,
                  labelOf: (type) => _imageTypeLabel(type, l10n),
                  settingsFor: (type) => rows.withAll(imageType: type),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One Home row's settings: its type, and its details and image type when
/// the type is its own. On TV, where the Rows list opens this page on
/// select, it also turns the row on or off.
class HomeRowSettingsScreen extends StatefulWidget {
  const HomeRowSettingsScreen({
    super.key,
    required this.section,
    required this.title,
    this.shownOnHome,
    this.onShownOnHomeChanged,
  });

  final HomeSectionConfig section;
  final String title;

  /// Whether the row is on Home. Null leaves the switch out.
  final bool? shownOnHome;
  final ValueChanged<bool>? onShownOnHomeChanged;

  @override
  State<HomeRowSettingsScreen> createState() => _HomeRowSettingsScreenState();
}

class _HomeRowSettingsScreenState extends State<HomeRowSettingsScreen> {
  late bool? _shown = widget.shownOnHome;
  SettingsPreviewController? _preview;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preview = SettingsPreviewScope.maybeOf(context);
  }

  @override
  void dispose() {
    // The type last looked at stays tried while the page is open, like a
    // picker's, and goes with it.
    _preview?.clearTry(homeRowsPreviewKey(widget.section, 'type'));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final section = widget.section;
    final skipsCarousel = homeRowsSectionSkipsCarousel(section.type);
    final noCarousel =
        skipsCarousel || homeRowsWideArtworkSections.contains(section.type);
    final merged = homeRowMergedNextUp(section);
    final typeKey = homeRowsPreviewKey(section, 'type');
    return withCleanSettingsTypography(
      context,
      Scaffold(
        appBar: buildSettingsAppBar(context, Text(widget.title)),
        body: _RowsBuilder(
          builder: (context, rows) {
            final own = rows.entryFor(section);
            final kind = rows.kindFor(section);
            final choices = <HomeRowKind?>[
              null,
              for (final k in HomeRowKind.values)
                if (!(noCarousel && k == HomeRowKind.carousel)) k,
            ];
            String label(HomeRowKind? k) => k == null
                ? l10n.homeRowFollowAllRows
                : homeRowKindLabel(k, l10n);
            String description(HomeRowKind? k) => switch (k) {
              null => l10n.homeRowFollowAllRowsNow(
                homeRowKindLabel(rows.followedKindFor(section), l10n),
              ),
              HomeRowKind.carousel => l10n.homeRowTypeCarouselDescription,
              HomeRowKind.modern => l10n.homeRowTypeModernDescription,
              HomeRowKind.classic when skipsCarousel =>
                l10n.homeRowTypeClassicPlainDescription,
              HomeRowKind.classic => l10n.homeRowTypeClassicDescription,
            };
            // Carousel without details draws like Modern, so it brings its
            // panel with it.
            HomeRowEntry entryFor(HomeRowKind? k) => HomeRowEntry(
              type: k,
              details: k == HomeRowKind.carousel
                  ? true
                  : (k == null ? null : own.details),
              imageType: own.imageType,
            );
            final entry = SettingsPreviewEntry(
              prefKey: typeKey,
              title: l10n.rowsType,
              options: [for (final k in choices) label(k)],
              // Read when asked, as focus stays on the option just saved.
              currentIndex: () => choices.indexOf(
                GetIt.instance<UserPreferences>().homeRowsSettings
                    .entryFor(section)
                    .type,
              ),
            );
            return ListView(
              children: [
                if (_shown case final shown?)
                  adaptiveListSection(
                    children: [
                      _SwitchTile(
                        previewKey: homeRowsPreviewKey(section),
                        title: l10n.homeRowShowOnHome,
                        description: widget.title,
                        icon: Icons.visibility_outlined,
                        value: shown,
                        // The type list below can't take focus while merged.
                        autofocus: merged,
                        onChanged: switch (widget.onShownOnHomeChanged) {
                          final changed? => (value) {
                            setState(() => _shown = value);
                            changed(value);
                          },
                          null => null,
                        },
                      ),
                    ],
                  ),
                if (merged)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                    child: Text(
                      l10n.homeRowMergedNextUpNote,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                // Greyed out and skipped by focus while merged, since Home
                // doesn't use them.
                ExcludeFocus(
                  excluding: merged,
                  child: IgnorePointer(
                    ignoring: merged,
                    child: Opacity(
                      opacity: merged ? 0.45 : 1.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SettingsSectionHeader(l10n.rowsType),
                          adaptiveListSection(
                            children: [
                              for (final (i, k) in choices.indexed)
                                SettingsPreviewReporter(
                                  describe: () => entry,
                                  child: settingsPreviewOption(
                                    onTry: _preview == null
                                        ? null
                                        : () => _preview!.tryValue(
                                            typeKey,
                                            rows.withRow(section, entryFor(k)),
                                            index: i,
                                          ),
                                    child: SettingsPickerOption(
                                      label: label(k),
                                      subtitle: description(k),
                                      selected: own.type == k,
                                      autofocus: own.type == k,
                                      onTap: () => _save(
                                        rows.withRow(section, entryFor(k)),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          if (skipsCarousel)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                              child: Text(
                                homeRowsMusicSections.contains(section.type)
                                    ? l10n.homeRowMusicNote
                                    : l10n.homeRowMyMediaNote,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColorScheme.onSurface.withValues(
                                    alpha: 0.7,
                                  ),
                                ),
                              ),
                            ),
                          if (_offersImageType(section, kind) ||
                              (own.type != null &&
                                  _offersDetails(section, kind))) ...[
                            SettingsSectionHeader(l10n.homeRowOptions),
                            adaptiveListSection(
                              children: [
                                if (_offersImageType(section, kind))
                                  _PickerTile<ImageType>(
                                    previewKey: homeRowsPreviewKey(
                                      section,
                                      'imageType',
                                    ),
                                    title: l10n.imageType,
                                    description:
                                        l10n.homeRowImageTypeDescription,
                                    icon: Icons.image_outlined,
                                    values: ImageType.values,
                                    current: rows.imageTypeFor(section),
                                    labelOf: (type) =>
                                        _imageTypeLabel(type, l10n),
                                    settingsFor: (type) => rows.withRow(
                                      section,
                                      HomeRowEntry(
                                        type: own.type,
                                        details: own.details,
                                        imageType: type,
                                      ),
                                    ),
                                  ),
                                if (own.type != null &&
                                    _offersDetails(section, kind))
                                  _SwitchTile(
                                    previewKey: homeRowsPreviewKey(
                                      section,
                                      'details',
                                    ),
                                    title: l10n.details,
                                    description: _detailsDescription(
                                      kind,
                                      l10n,
                                    ),
                                    icon: Icons.subtitles_outlined,
                                    value: rows.detailsFor(section),
                                    onChanged: (value) => _save(
                                      rows.withRow(
                                        section,
                                        HomeRowEntry(
                                          type: own.type,
                                          details: value,
                                          imageType: own.imageType,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
