part of '../settings_side_panel.dart';

class _DetailsScreenSettingsScreen extends StatefulWidget {
  const _DetailsScreenSettingsScreen();

  @override
  State<_DetailsScreenSettingsScreen> createState() =>
      _DetailsScreenSettingsScreenState();
}

class _DetailsScreenSettingsScreenState
    extends State<_DetailsScreenSettingsScreen> {
  final _detailsScreenScope = FocusScopeNode(
    debugLabel: 'DetailsScreenSettingsScope',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );

  @override
  void dispose() {
    _detailsScreenScope.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad =
        (PlatformDetection.isTV ? 96.0 : 24.0) +
        MediaQuery.paddingOf(context).bottom;
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    // Read inside the builder, so the tiles follow a style picked here.
    DetailScreenStyle style() => detailSettingsStyle(prefs);
    final theme = ThemeRegistry.active;
    return Scaffold(
      appBar: buildSettingsAppBar(context, Text(l10n.detailsPage)),
      body: FocusScope(
        node: _detailsScreenScope,
        child: ListenableBuilder(
          listenable: prefs,
          builder: (context, _) => ListView(
            padding: EdgeInsets.only(bottom: bottomPad),
            children: [
              _SectionHeader(l10n.display),
              adaptiveListSection(
                children: [
                  EnumPreferenceTile<DetailScreenStyle>(
                    key: const ValueKey('pref_detail_screen_style'),
                    autofocus: true,
                    preference: UserPreferences.detailScreenStyle,
                    title: l10n.detailScreenStyle,
                    description: activeDetailsLayout(prefs) != null
                        ? l10n.detailScreenStyleTreeDescription(
                            theme.displayName,
                          )
                        : l10n.detailScreenStyleSubtitle,
                    icon: Icons.movie_outlined,
                    labelOf: (v) => switch (v) {
                      DetailScreenStyle.classic =>
                        l10n.detailScreenStyleMoonfin,
                      DetailScreenStyle.modern =>
                        l10n.detailScreenStyleModern,
                      DetailScreenStyle.spotlight =>
                        l10n.detailScreenStyleSpotlight,
                      DetailScreenStyle.nouveau =>
                        l10n.detailScreenStyleNouveau,
                      DetailScreenStyle.minimalist =>
                        l10n.detailScreenStyleMinimalist,
                      DetailScreenStyle.stage => l10n.detailScreenStyleStage,
                      DetailScreenStyle.premiere =>
                        l10n.detailScreenStylePremiere,
                      DetailScreenStyle.quickLook =>
                        l10n.detailScreenStyleQuickLook,
                      DetailScreenStyle.frost => l10n.detailScreenStyleFrost,
                      DetailScreenStyle.marquee =>
                        l10n.detailScreenStyleMarquee,
                    },
                  ),
                  if (detailsScreen.active != null ||
                      personScreen.active != null)
                    SwitchPreferenceTile(
                      key: const ValueKey('pref_theme_screen_layouts'),
                      preference: UserPreferences.themeScreenLayouts,
                      title: l10n.themeScreenLayouts,
                      subtitle: l10n.themeScreenLayoutsSubtitle(
                        theme.displayName,
                      ),
                      icon: Icons.dashboard_outlined,
                    ),
                  EnumPreferenceTile<PersonalRatingStyle>(
                    preference: UserPreferences.personalRatingStyle,
                    title: l10n.personalRatingStyle,
                    icon: Icons.rate_review,
                    values: GetIt.instance<MediaServerClient>()
                            .userLibraryApi
                            .supportsNumericUserRatings
                        ? PersonalRatingStyle.values
                        : const [PersonalRatingStyle.thumbs],
                    labelOf: (style) => switch (style) {
                      PersonalRatingStyle.thumbs => l10n.personalRatingThumbs,
                      PersonalRatingStyle.stars => l10n.personalRatingStars,
                      PersonalRatingStyle.numeric => l10n.personalRatingNumeric,
                    },
                    onChangedValue: (style) {
                      final current = prefs.get(
                        UserPreferences.personalRatingIntervals,
                      );
                      final normalized = effectivePersonalRatingIntervals(
                        style,
                        current,
                      );
                      if (style != PersonalRatingStyle.thumbs &&
                          normalized != current) {
                        prefs.set(
                          UserPreferences.personalRatingIntervals,
                          normalized,
                        );
                      }
                      _pushPersonalizationSync();
                    },
                  ),
                  if (prefs.get(UserPreferences.personalRatingStyle)
                          case final ratingStyle
                      when ratingStyle != PersonalRatingStyle.thumbs &&
                          GetIt.instance<MediaServerClient>()
                              .features
                              .supportsFractionalRatings)
                    IntPickerPreferenceTile(
                      key: ValueKey(
                        'pref_personal_rating_intervals_${ratingStyle.name}',
                      ),
                      preference: UserPreferences.personalRatingIntervals,
                      title: l10n.personalRatingIntervals,
                      icon: Icons.tune,
                      options: ratingStyle == PersonalRatingStyle.stars
                          ? {
                              6: l10n.personalRatingIntervalWhole,
                              11: l10n.personalRatingIntervalHalf,
                              21: l10n.personalRatingIntervalQuarter,
                            }
                          : {
                              11: l10n.personalRatingIntervalWhole,
                              21: l10n.personalRatingIntervalHalf,
                              41: l10n.personalRatingIntervalQuarter,
                            },
                      onChanged: _pushPersonalizationSync,
                    ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.detailsBackdropEnabled,
                    title: l10n.detailsScreenBackdrop,
                    icon: Icons.photo,
                    onChanged: _pushPersonalizationSync,
                  ),
                  if (prefs.get(UserPreferences.detailsBackdropEnabled) &&
                      GetIt.instance<MediaServerClient>().serverType !=
                          ServerType.plex) ...[
                    SwitchPreferenceTile(
                      preference: UserPreferences.detailsBackdropShuffle,
                      title: l10n.shuffleBackdrops,
                      subtitle: l10n.shuffleBackdropsDescription,
                      icon: Icons.shuffle,
                      onChanged: _pushPersonalizationSync,
                    ),
                    IntPickerPreferenceTile(
                      preference: UserPreferences.detailsBackdropIntervalMs,
                      title: l10n.backdropDuration,
                      icon: Icons.timer,
                      options: {
                        5000: l10n.fiveSeconds,
                        10000: l10n.tenSeconds,
                        15000: l10n.fifteenSeconds,
                        30000: l10n.thirtySeconds,
                      },
                      onChanged: _pushPersonalizationSync,
                    ),
                  ],
                  if (PlatformDetection.useMobileUi &&
                      _stylesWithBackdropSize.contains(style()))
                    StringPickerPreferenceTile(
                      preference: UserPreferences.detailsBackdropSize,
                      title: l10n.detailsBackdropSize,
                      icon: Icons.fit_screen,
                      options: {
                        UserPreferences.detailsBackdropFullScreen:
                            l10n.detailsBackdropFullScreen,
                        UserPreferences.detailsBackdropFit:
                            l10n.detailsBackdropFit,
                      },
                      onChanged: _pushPersonalizationSync,
                    ),
                  if (_blurSliderBlurs(style()) case final blurs?)
                    SliderPreferenceTile(
                      preference: UserPreferences.detailsBackgroundBlurAmount,
                      title: blurs
                          ? l10n.detailsBackgroundBlur
                          : l10n.detailsBackgroundOpacity,
                      icon: blurs ? Icons.blur_on : Icons.opacity,
                      min: 0,
                      max: 25,
                      divisions: 25,
                      labelOf: (v) => '$v',
                      onChangeEnd: _pushPersonalizationSync,
                    ),
                  _TvSettingsListTile(
                    previewKey: detailButtonLayout.orderPreference.key,
                    leading: const Icon(Icons.smart_button_outlined),
                    title: Text(l10n.detailButtons),
                    subtitle: Text(l10n.detailButtonsDescription),
                    onTap: () => context.pushSettingsScreen(
                      const _DetailButtonsScreen(),
                    ),
                  ),
                  IntPickerPreferenceTile(
                    preference: UserPreferences.detailButtonsMaxVisible,
                    title: l10n.actionButtonsOnScreen,
                    description: _cappedButtonStyles.contains(style())
                        ? l10n.actionButtonsOnScreenCappedDescription
                        : l10n.actionButtonsOnScreenDescription,
                    icon: Icons.more_horiz,
                    options: {
                      0: l10n.actionButtonsOnScreenAuto,
                      1: l10n.actionButtonsOnScreenPlayOnly,
                      2: '2',
                      3: '3',
                      4: '4',
                      5: '5',
                      6: '6',
                      7: '7',
                      8: '8',
                      9: '9',
                      10: '10',
                      -1: l10n.actionButtonsOnScreenAll,
                    },
                    onChanged: _pushPersonalizationSync,
                  ),
                ],
              ),
              _SectionHeader(l10n.mediaDetailsAndSpoilers),
              adaptiveListSection(
                children: [
                  _TvSettingsListTile(
                    previewKey: detailMetadataLayout.orderPreference.key,
                    leading: const Icon(Icons.view_headline_outlined),
                    title: Text(l10n.detailMetadata),
                    subtitle: Text(l10n.detailMetadataDescription),
                    onTap: () => context.pushSettingsScreen(
                      const _DetailMetadataScreen(),
                    ),
                  ),
                  _TvSettingsListTile(
                    previewKey: detailSectionLayout.hiddenPreference.key,
                    leading: const Icon(Icons.dashboard_customize_outlined),
                    title: Text(l10n.detailSections),
                    subtitle: Text(l10n.detailSectionsDescription),
                    onTap: () => context.pushSettingsScreen(
                      const _DetailSectionsScreen(),
                    ),
                  ),
                  if (showsModernTabs(prefs))
                    SwitchPreferenceTile(
                      preference: UserPreferences.detailExpandedTabs,
                      title: l10n.expandedTabs,
                      subtitle: l10n.expandedTabsSubtitle,
                      icon: Icons.tab,
                      onChanged: _pushPersonalizationSync,
                    ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.detailShowTechnicalDetails,
                    title: l10n.showTechnicalDetails,
                    subtitle: l10n.showTechnicalDetailsSubtitle,
                    icon: Icons.info_outline,
                    onChanged: _pushPersonalizationSync,
                  ),
                  EnumPreferenceTile<OriginalTitleDisplay>(
                    key: const ValueKey('pref_detail_original_title_mode'),
                    preference: UserPreferences.detailOriginalTitleMode,
                    title: l10n.showOriginalTitle,
                    description: l10n.showOriginalTitleDetailsDescription,
                    icon: Icons.translate_outlined,
                    labelOf: (mode) => originalTitleModeLabel(l10n, mode),
                    onChanged: _pushPersonalizationSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.detailShowFullDate,
                    title: l10n.detailShowFullDate,
                    subtitle: l10n.detailShowFullDateSubtitle,
                    icon: Icons.calendar_today_outlined,
                    onChanged: _pushPersonalizationSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.detailTrailersExternal,
                    title: l10n.openTrailersExternally,
                    subtitle: l10n.openTrailersExternallySubtitle,
                    icon: Icons.open_in_new,
                    onChanged: _pushPersonalizationSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.mediaBarTrailerCaptions,
                    title: l10n.trailerCaptions,
                    subtitle: l10n.trailerCaptionsDescription,
                    icon: Icons.closed_caption_outlined,
                    onChanged: _pushPersonalizationSync,
                  ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.hideUnwatchedEpisodeSpoilers,
                    title: l10n.hideUnwatchedEpisodeSpoilers,
                    subtitle: l10n.hideUnwatchedEpisodeSpoilersSubtitle,
                    icon: Icons.visibility_off_outlined,
                  ),
                  _TvSettingsListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(l10n.toggleMediaDescriptionVisibility),
                    subtitle: Text(l10n.toggleMediaDescriptionVisibilityDescription),
                    onTap: () => context.pushSettingsScreen(
                      const _MediaDescriptionVisibilityScreen(),
                    ),
                  ),
                  if (_seriesThumbnailStyles.contains(style()))
                    SwitchPreferenceTile(
                      preference: UserPreferences.detailUseSeriesThumbnails,
                      title: l10n.detailUseSeriesThumbnails,
                      subtitle: l10n.detailUseSeriesThumbnailsSubtitle,
                      icon: Icons.image_outlined,
                      onChanged: _pushPersonalizationSync,
                    ),
                  if (style() == DetailScreenStyle.minimalist)
                    SwitchPreferenceTile(
                      preference: UserPreferences.minimalistEpisodeDetails,
                      title: l10n.minimalistEpisodeDetails,
                      subtitle: l10n.minimalistEpisodeDetailsSubtitle,
                      icon: Icons.subject,
                      onChanged: _pushPersonalizationSync,
                    ),
                ],
              ),
              _SectionHeader(l10n.recommendations),
              adaptiveListSection(
                children: [
                  EnumPreferenceTile<RecommendationSystemSource>(
                    preference: UserPreferences.recommendationSystemSource,
                    title: l10n.recommendationSystem,
                    description: seerrBrand(l10n.recommendationSystemSubtitle),
                    icon: Icons.auto_awesome,
                    labelOf: (v) => switch (v) {
                      RecommendationSystemSource.local =>
                        l10n.recommendationSystemMoonfin,
                      RecommendationSystemSource.server =>
                        l10n.recommendationSystemJellyfin,
                      RecommendationSystemSource.online =>
                        l10n.recommendationSystemTmdb,
                      RecommendationSystemSource.hybrid =>
                        l10n.recommendationSystemHybrid,
                    },
                    onChanged: _pushPersonalizationSync,
                  ),
                ],
              ),
              _SectionHeader(l10n.ratings),
              adaptiveListSection(
                children: _ratingsSettingsTiles(
                  context,
                  l10n,
                  UserPreferences.detailsRatings,
                ),
              ),
              _SectionHeader(l10n.themeMusic),
              adaptiveListSection(
                children: [
                  SwitchPreferenceTile(
                    preference: UserPreferences.themeMusicEnabled,
                    title: l10n.themeMusic,
                    subtitle: l10n.playThemeMusicOnDetailPages,
                    icon: Icons.music_note,
                    onChanged: _pushPersonalizationSync,
                  ),
                  SliderPreferenceTile(
                    preference: UserPreferences.themeMusicVolume,
                    title: l10n.themeMusicVolume,
                    icon: Icons.volume_down,
                    min: 0,
                    max: 100,
                    divisions: 20,
                    labelOf: (v) => '$v%',
                    onChangeEnd: _pushPersonalizationSync,
                  ),
                  if (!PlatformDetection.isMobile)
                    SwitchPreferenceTile(
                      preference: UserPreferences.themeMusicOnHomeRows,
                      title: l10n.themeMusicOnHomeRows,
                      subtitle: l10n.playWhenBrowsingHomeScreen,
                      icon: Icons.queue_music,
                      onChanged: _pushPersonalizationSync,
                    ),
                  SwitchPreferenceTile(
                    preference: UserPreferences.themeMusicLoop,
                    title: l10n.loopThemeMusic,
                    subtitle: l10n.loopThemeMusicSubtitle,
                    icon: Icons.repeat,
                    onChanged: _pushPersonalizationSync,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stage, Quick Look and Frost fit only so many buttons, whatever the count
/// setting says.
const _cappedButtonStyles = {
  DetailScreenStyle.stage,
  DetailScreenStyle.quickLook,
  DetailScreenStyle.frost,
};

/// The styles that size their backdrop to fit a phone. Premiere, Quick Look
/// and Frost always fill the screen with it.
const _stylesWithBackdropSize = {
  DetailScreenStyle.classic,
  DetailScreenStyle.modern,
  DetailScreenStyle.spotlight,
  DetailScreenStyle.nouveau,
  DetailScreenStyle.minimalist,
  DetailScreenStyle.stage,
};

/// The styles that swap an episode's still for the series artwork.
const _seriesThumbnailStyles = {
  DetailScreenStyle.classic,
  DetailScreenStyle.modern,
  DetailScreenStyle.quickLook,
  DetailScreenStyle.frost,
  DetailScreenStyle.nouveau,
  DetailScreenStyle.minimalist,
  DetailScreenStyle.stage,
  DetailScreenStyle.premiere,
  DetailScreenStyle.marquee,
};

/// Whether the blur slider blurs the backdrop (true) or darkens it (false), or
/// null for a style that ignores it.
bool? _blurSliderBlurs(DetailScreenStyle style) => switch (style) {
  DetailScreenStyle.classic || DetailScreenStyle.stage => true,
  DetailScreenStyle.quickLook || DetailScreenStyle.frost => null,
  _ => false,
};

List<Widget> _ratingsSettingsTiles(
  BuildContext context,
  AppLocalizations l10n,
  RatingSettings settings,
) => [
  SwitchPreferenceTile(
    preference: settings.additionalRatings,
    title: l10n.additionalRatings,
    subtitle: l10n.showMdbListAndTmdbRatings,
    icon: Icons.star,
    onChanged: _pushPersonalizationSync,
  ),
  _TvSettingsListTile(
    previewKey: settings.sources.key,
    leading: const Icon(Icons.reorder),
    title: Text(l10n.ratingSources),
    subtitle: Text(l10n.ratingSourcesDescription),
    onTap: () =>
        context.pushSettingsScreen(RatingsConfigScreen(settings: settings)),
  ),
  if (settings.episodeRatings case final episodeRatings?)
    SwitchPreferenceTile(
      preference: episodeRatings,
      title: l10n.episodeRatings,
      subtitle: l10n.showRatingsOnEpisodes,
      icon: Icons.stars,
      onChanged: _pushPersonalizationSync,
    ),
  SwitchPreferenceTile(
    preference: settings.labels,
    title: l10n.ratingLabels,
    subtitle: l10n.showLabelsNextToIcons,
    icon: Icons.label,
    onChanged: _pushPersonalizationSync,
  ),
  SwitchPreferenceTile(
    preference: settings.badges,
    title: l10n.ratingBadges,
    subtitle: l10n.showDecorativeBadges,
    icon: Icons.style,
    onChanged: _pushPersonalizationSync,
  ),
];
