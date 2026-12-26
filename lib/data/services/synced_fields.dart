import 'package:custom_tv_text_field/custom_tv_text_field.dart'
    show KeyboardStyle;
import 'package:jellyfin_preference/jellyfin_preference.dart';

import '../../playback/subtitle_fonts.dart';
import '../../preference/home_rows.dart';
import '../../preference/preference_constants.dart' as prefs;
import '../../preference/user_preferences.dart';
import '../../ui/widgets/navigation_layout.dart';
import '../../util/idiom/app_ui_idiom.dart';

/// How a value is carried on the wire relative to how it is stored locally.
enum SyncCodec {
  /// bool on both sides.
  boolean,

  /// int on both sides.
  integer,

  /// String on both sides.
  text,

  /// A local enum, carried as its name.
  enumName,

  /// A local int, carried as a decimal string.
  intAsText,

  /// A local String holding a number, carried as an int.
  textAsInt,

  /// double on both sides.
  decimal,

  /// A local packed ARGB int, carried as a #AARRGGBB string.
  ///
  /// The clients disagree about how a colour is stored, so the wire form is one they can
  /// all read rather than any one side's internal representation.
  colorAsText,

  /// A local comma separated String, carried as a JSON array.
  csvList,
}

/// One synced setting.
///
/// The outgoing payload and the incoming apply pass are both driven from this list, so a
/// field can no longer be wired in one direction and forgotten in the other, which is what
/// happened while those two lived in separate hand-written blocks. A test also checks every
/// entry against the per-server scoped key list, because a synced field that isn't scoped
/// leaks one server's value onto another.
class SyncedField {
  const SyncedField(
    this.serverKey,
    this.pref,
    this.codec, {
    this.enumValues,
    this.receiveOnly = false,
    this.fallbackInt,
    this.normalize,
  });

  /// Key used in the profile JSON. It often differs from the local preference name.
  final String serverKey;

  final Preference<dynamic> pref;

  final SyncCodec codec;

  /// Candidate values for [SyncCodec.enumName]. Some fields deliberately offer a filtered
  /// subset rather than every value of the enum.
  final List<Enum>? enumValues;

  /// Pulled from the server but never sent back. The API keys are administered server side,
  /// and a blank value from an older client must not wipe a stored key.
  final bool receiveOnly;

  /// Used by [SyncCodec.textAsInt] when the stored string won't parse.
  final int? fallbackInt;

  /// Maps an incoming [SyncCodec.text] or [SyncCodec.enumName] value to the stored one. Returning null skips the
  /// value and keeps what is stored, for a value another client wrote that this one doesn't
  /// know.
  final String? Function(String value)? normalize;
}

/// Smart-TV 3.1 sends the snake theme ids, so they map onto the enum names here.
String? visualThemeFromWire(String value) => switch (value) {
  'neon_pulse' => prefs.VisualThemeId.neonPulse.name,
  '8bit_hero' => prefs.VisualThemeId.eightbitHero.name,
  _ => value,
};

/// An empty focus color means "follow the theme".
String? focusColorFromWire(String value) =>
    value.isEmpty ? prefs.AppTheme.themeDefault.name : value;

/// An older word for no preference, which is stored as an empty string.
String? trackLanguageFromWire(String value) =>
    value == 'anyLanguage' ? '' : value;

/// The wire form of an enum field. Theme Default travels as an empty string.
String enumToWire(Enum value) =>
    value == prefs.AppTheme.themeDefault ? '' : value.name;

/// Every field carried through the generic sync path.
///
/// A few settings are deliberately absent because they can't be described here and stay as
/// bespoke code in PluginSyncService: mediaBarMode (falls back to a legacy bool and writes
/// two preferences), mediaBarContentType (values outside the known set have to be rejected),
/// sinceYouWatchedNumRows (an int on the wire against an enum locally), seerrHideNsfw (kept in
/// SeerrPreferences), mdblistRatingSources and its homeRows and mediaBar copies (rating names
/// are translated in both directions), homeSections and seerrRows (nested structures), and
/// homeRowImageTypes (one preference per row, see [encodeHomeRowImageTypes]).
final List<SyncedField> syncedFields = <SyncedField>[
  SyncedField(
    'hiddenContinueWatchingItems',
    UserPreferences.hiddenContinueWatchingItems,
    SyncCodec.text,
  ),
  SyncedField(
    'hiddenNextUpSeries',
    UserPreferences.hiddenNextUpSeries,
    SyncCodec.text,
  ),
  SyncedField(
    'visualTheme',
    UserPreferences.visualTheme,
    SyncCodec.enumName,
    enumValues: prefs.VisualThemeId.values,
    normalize: visualThemeFromWire,
  ),
  SyncedField('customThemeId', UserPreferences.customThemeId, SyncCodec.text),
  SyncedField(
    'oledMode',
    UserPreferences.oledMode,
    SyncCodec.enumName,
    enumValues: prefs.OledMode.values,
  ),
  SyncedField(
    'navbarPosition',
    UserPreferences.navbarPosition,
    SyncCodec.enumName,
    enumValues: NavigationLayout.availableNavbarPositions,
  ),
  SyncedField(
    'bottomNavbarStyle',
    UserPreferences.bottomNavbarStyle,
    SyncCodec.enumName,
    enumValues: prefs.BottomNavbarStyle.values,
  ),
  SyncedField(
    'topNavbarStyle',
    UserPreferences.topNavbarStyle,
    SyncCodec.enumName,
    enumValues: prefs.TopNavbarStyle.values,
  ),
  SyncedField(
    'sidebarStyle',
    UserPreferences.sidebarStyle,
    SyncCodec.enumName,
    enumValues: prefs.SidebarStyle.values,
  ),
  SyncedField(
    'bottomNavbarTabs',
    UserPreferences.bottomNavbarTabs,
    SyncCodec.csvList,
  ),
  SyncedField(
    'focusColor',
    UserPreferences.focusColor,
    SyncCodec.enumName,
    enumValues: prefs.AppTheme.values,
    normalize: focusColorFromWire,
  ),
  SyncedField(
    'watchedIndicator',
    UserPreferences.watchedIndicatorBehavior,
    SyncCodec.enumName,
    enumValues: prefs.WatchedIndicatorBehavior.values,
  ),
  SyncedField(
    'showPosterLabels',
    UserPreferences.showPosterLabels,
    SyncCodec.boolean,
  ),
  SyncedField(
    'cardFocusExpansion',
    UserPreferences.cardFocusExpansion,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsStyle',
    UserPreferences.homeRowsStyle,
    SyncCodec.enumName,
    enumValues: prefs.HomeRowsStyle.values,
  ),
  // Each row's type, details and image type (pref homeRows). Not "homeRows":
  // Smart-TV syncs its row list under that name. The old fields above and
  // below are worked out from it for older apps, see
  // PluginSyncService._applyHomeRows. A value this app can't read would
  // replace the rows' own choices.
  SyncedField(
    'homeRowTypes',
    UserPreferences.homeRows,
    SyncCodec.text,
    normalize: (v) => HomeRowsSettings.decode(v) == null ? null : v,
  ),
  SyncedField(
    'modernHomeRowsPadding',
    UserPreferences.modernHomeRowsPadding,
    SyncCodec.integer,
  ),
  SyncedField(
    'classicHomeRowsPadding',
    UserPreferences.classicHomeRowsPadding,
    SyncCodec.integer,
  ),
  SyncedField(
    'modernCardsOnMyMediaRow',
    UserPreferences.modernCardsOnMyMediaRow,
    SyncCodec.boolean,
  ),
  SyncedField(
    'recommendationSystemSource',
    UserPreferences.recommendationSystemSource,
    SyncCodec.enumName,
    enumValues: prefs.RecommendationSystemSource.values,
  ),
  SyncedField(
    'detailScreenStyle',
    UserPreferences.detailScreenStyle,
    SyncCodec.enumName,
    enumValues: prefs.DetailScreenStyle.values,
  ),
  SyncedField(
    'detailOriginalTitleMode',
    UserPreferences.detailOriginalTitleMode,
    SyncCodec.enumName,
    enumValues: UserPreferences.detailOriginalTitleMode.values,
  ),
  SyncedField(
    'libraryOriginalTitleMode',
    UserPreferences.libraryOriginalTitleMode,
    SyncCodec.enumName,
    enumValues: UserPreferences.libraryOriginalTitleMode.values,
  ),
  SyncedField(
    'personalRatingStyle',
    UserPreferences.personalRatingStyle,
    SyncCodec.enumName,
    enumValues: prefs.PersonalRatingStyle.values,
  ),
  SyncedField(
    'personalRatingIntervals',
    UserPreferences.personalRatingIntervals,
    SyncCodec.integer,
  ),
  SyncedField(
    'detailExpandedTabs',
    UserPreferences.detailExpandedTabs,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailShowTechnicalDetails',
    UserPreferences.detailShowTechnicalDetails,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailShowFullDate',
    UserPreferences.detailShowFullDate,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailTrailersExternal',
    UserPreferences.detailTrailersExternal,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescription',
    UserPreferences.hideDetailsMediaDescription,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescriptionMovie',
    UserPreferences.hideDetailsMediaDescriptionMovie,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescriptionShow',
    UserPreferences.hideDetailsMediaDescriptionShow,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescriptionSeason',
    UserPreferences.hideDetailsMediaDescriptionSeason,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescriptionEpisode',
    UserPreferences.hideDetailsMediaDescriptionEpisode,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideDetailsMediaDescriptionBoxSet',
    UserPreferences.hideDetailsMediaDescriptionBoxSet,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailUseSeriesThumbnails',
    UserPreferences.detailUseSeriesThumbnails,
    SyncCodec.boolean,
  ),
  SyncedField(
    'minimalistEpisodeDetails',
    UserPreferences.minimalistEpisodeDetails,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideHomeMediaDescription',
    UserPreferences.hideHomeMediaDescription,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideHomeWatchProgress',
    UserPreferences.hideHomeWatchProgress,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideHomeUnwatchedCount',
    UserPreferences.hideHomeUnwatchedCount,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideLibraryWatchProgress',
    UserPreferences.hideLibraryWatchProgress,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideLibraryUnwatchedCount',
    UserPreferences.hideLibraryUnwatchedCount,
    SyncCodec.boolean,
  ),
  SyncedField(
    'fullScreenRows',
    UserPreferences.fullScreenRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeImageTypeContinueWatching',
    UserPreferences.homeRowImageType(prefs.HomeSectionType.resume),
    SyncCodec.enumName,
    enumValues: prefs.ImageType.values,
  ),
  SyncedField(
    'posterSize',
    UserPreferences.posterSize,
    SyncCodec.enumName,
    enumValues: prefs.PosterSize.values,
  ),
  SyncedField(
    'displayFavoritesRows',
    UserPreferences.displayFavoritesRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayCollectionsRows',
    UserPreferences.displayCollectionsRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayGenresRows',
    UserPreferences.displayGenresRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayStudiosRows',
    UserPreferences.displayStudiosRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'studiosRowSortBy',
    UserPreferences.studiosRowSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'studiosRowSortOrder',
    UserPreferences.studiosRowSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'studiosRowSelectedIds',
    UserPreferences.studiosRowSelectedIds,
    SyncCodec.text,
  ),
  SyncedField(
    'displayAudioRows',
    UserPreferences.displayAudioRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displaySinceYouWatchedRows',
    UserPreferences.displaySinceYouWatchedRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatchedSource',
    UserPreferences.sinceYouWatchedSource,
    SyncCodec.enumName,
    enumValues: prefs.SinceYouWatchedSource.values,
  ),
  SyncedField(
    'sinceYouWatchedSourceType',
    UserPreferences.sinceYouWatchedSourceType,
    SyncCodec.enumName,
    enumValues: prefs.SinceYouWatchedSourceType.values,
  ),
  SyncedField(
    'sinceYouWatchedSourceItem',
    UserPreferences.sinceYouWatchedSourceItem,
    SyncCodec.enumName,
    enumValues: prefs.SinceYouWatchedSourceItem.values,
  ),
  SyncedField(
    'sinceYouWatchedIncludeWatched',
    UserPreferences.sinceYouWatchedIncludeWatched,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayPlaylistsRows',
    UserPreferences.displayPlaylistsRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayRewatchRow',
    UserPreferences.displayRewatchRow,
    SyncCodec.boolean,
  ),
  SyncedField(
    'rewatchSortBy',
    UserPreferences.rewatchSortBy,
    SyncCodec.enumName,
    enumValues: prefs.RewatchSortBy.values,
  ),
  SyncedField(
    'rewatchIncludeMovies',
    UserPreferences.rewatchIncludeMovies,
    SyncCodec.boolean,
  ),
  SyncedField(
    'rewatchIncludeShows',
    UserPreferences.rewatchIncludeShows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'rewatchIncludeCollections',
    UserPreferences.rewatchIncludeCollections,
    SyncCodec.boolean,
  ),
  SyncedField(
    'useDetailedSubHeadings',
    UserPreferences.useDetailedSubHeadings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'favoritesRowSortBy',
    UserPreferences.favoritesRowSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'favoritesRowSortOrder',
    UserPreferences.favoritesRowSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'collectionsRowShowEpisodes',
    UserPreferences.collectionsRowShowEpisodes,
    SyncCodec.boolean,
  ),
  SyncedField(
    'collectionsRowSortBy',
    UserPreferences.collectionsRowSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'collectionsRowSortOrder',
    UserPreferences.collectionsRowSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'genresRowSortBy',
    UserPreferences.genresRowSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'genresRowSortOrder',
    UserPreferences.genresRowSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'genresRowItemFilter',
    UserPreferences.genresRowItemFilter,
    SyncCodec.enumName,
    enumValues: prefs.GenresRowItemFilter.values,
  ),
  SyncedField(
    'showShuffleButton',
    UserPreferences.showShuffleButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showGenresButton',
    UserPreferences.showGenresButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showFavoritesButton',
    UserPreferences.showFavoritesButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showLiveTvButton',
    UserPreferences.showLiveTvButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showSyncPlayButton',
    UserPreferences.showSyncPlayButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showDownloadsButton',
    UserPreferences.showDownloadsButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showFriendsButton',
    UserPreferences.showFriendsButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showLibrariesInToolbar',
    UserPreferences.showLibrariesInToolbar,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showLibrariesIndividually',
    UserPreferences.showLibrariesIndividually,
    SyncCodec.boolean,
  ),
  SyncedField(
    'shuffleContentType',
    UserPreferences.shuffleContentType,
    SyncCodec.text,
  ),
  SyncedField(
    'mergeContinueWatchingNextUp',
    UserPreferences.mergeContinueWatchingNextUp,
    SyncCodec.boolean,
  ),
  SyncedField(
    'continueWatchingDefaultAction',
    UserPreferences.continueWatchingDefaultAction,
    SyncCodec.enumName,
    enumValues: prefs.ContinueWatchingDefaultAction.values,
  ),
  SyncedField(
    'mergeRecentRowsByType',
    UserPreferences.mergeRecentRowsByType,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideWatchedInRecentRows',
    UserPreferences.hideWatchedInRecentRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'nextUpMaxDays',
    UserPreferences.nextUpMaxDays,
    SyncCodec.integer,
  ),
  SyncedField(
    'enableMultiServerLibraries',
    UserPreferences.enableMultiServerLibraries,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mergeLibrariesByType',
    UserPreferences.mergeLibrariesByType,
    SyncCodec.boolean,
  ),
  SyncedField(
    'seasonalSurprise',
    UserPreferences.seasonalSurprise,
    SyncCodec.text,
    normalize: UserPreferences.parseSeasonalSurprise,
  ),
  SyncedField(
    'seasonalDensity',
    UserPreferences.seasonalDensity,
    SyncCodec.text,
    normalize: UserPreferences.parseSeasonalDensity,
  ),
  SyncedField(
    'seasonalFollower',
    UserPreferences.seasonalFollower,
    SyncCodec.boolean,
  ),
  SyncedField(
    'seasonalRowEnabled',
    UserPreferences.seasonalRowEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'seasonalRowCountry',
    UserPreferences.seasonalRowCountry,
    SyncCodec.text,
    normalize: UserPreferences.parseSeasonalRowCountry,
  ),
  SyncedField(
    'seasonalRowHiddenHolidays',
    UserPreferences.seasonalRowHiddenHolidays,
    SyncCodec.csvList,
  ),
  SyncedField(
    'seasonalRowAllYear',
    UserPreferences.seasonalRowAllYear,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarItemCount',
    UserPreferences.mediaBarItemCount,
    SyncCodec.textAsInt,
    fallbackInt: 10,
  ),
  SyncedField(
    'mediaBarSourceType',
    UserPreferences.mediaBarSourceType,
    SyncCodec.text,
    normalize: UserPreferences.normalizeMediaBarSourceType,
  ),
  SyncedField(
    'mediaBarSortOrder',
    UserPreferences.mediaBarSortOrder,
    SyncCodec.text,
    normalize: UserPreferences.normalizeMediaBarSortOrder,
  ),
  SyncedField(
    'mediaBarNewReleaseBanner',
    UserPreferences.mediaBarNewReleaseBanner,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarNewReleaseDays',
    UserPreferences.mediaBarNewReleaseDays,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarNewReleaseKinds',
    UserPreferences.mediaBarNewReleaseKinds,
    SyncCodec.text,
  ),
  SyncedField(
    'mediaBarNewMovieDays',
    UserPreferences.mediaBarNewMovieDays,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarNewMovieDetail',
    UserPreferences.mediaBarNewMovieDetail,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarFollowedFirst',
    UserPreferences.mediaBarFollowedFirst,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarOpacity',
    UserPreferences.mediaBarOverlayOpacity,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarOverlayColor',
    UserPreferences.mediaBarOverlayColor,
    SyncCodec.text,
  ),
  SyncedField(
    'navbarOpacity',
    UserPreferences.navbarOpacity,
    SyncCodec.integer,
  ),
  SyncedField('navbarColor', UserPreferences.navbarColor, SyncCodec.text),
  SyncedField(
    'navbarAlwaysExpanded',
    UserPreferences.navbarAlwaysExpanded,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarAutoAdvance',
    UserPreferences.mediaBarAutoAdvance,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarIntervalMs',
    UserPreferences.mediaBarIntervalMs,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarRowPeek',
    UserPreferences.mediaBarRowPeek,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarTrailerPreview',
    UserPreferences.mediaBarTrailerPreview,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarTrailerAudio',
    UserPreferences.mediaBarTrailerAudio,
    SyncCodec.boolean,
  ),
  SyncedField(
    'trailerVolume',
    UserPreferences.trailerVolume,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarTrailerCaptions',
    UserPreferences.mediaBarTrailerCaptions,
    SyncCodec.boolean,
  ),
  SyncedField(
    'episodePreviewEnabled',
    UserPreferences.episodePreviewEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaPreviewMode',
    UserPreferences.mediaPreviewMode,
    SyncCodec.text,
  ),
  SyncedField(
    'previewAudioEnabled',
    UserPreferences.previewAudioEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'previewVolume',
    UserPreferences.previewVolume,
    SyncCodec.integer,
  ),
  SyncedField(
    'mediaBarLibraryIds',
    UserPreferences.mediaBarLibraryIds,
    SyncCodec.csvList,
  ),
  SyncedField(
    'mediaBarCollectionIds',
    UserPreferences.mediaBarCollectionIds,
    SyncCodec.csvList,
  ),
  SyncedField(
    'mediaBarExcludedGenres',
    UserPreferences.mediaBarExcludedGenres,
    SyncCodec.csvList,
  ),
  SyncedField(
    'mediaBarExternalLists',
    UserPreferences.mediaBarExternalLists,
    SyncCodec.csvList,
  ),
  SyncedField(
    'themeMusicEnabled',
    UserPreferences.themeMusicEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'themeMusicVolume',
    UserPreferences.themeMusicVolume,
    SyncCodec.integer,
  ),
  SyncedField(
    'themeMusicOnHomeRows',
    UserPreferences.themeMusicOnHomeRows,
    SyncCodec.boolean,
  ),
  SyncedField(
    'themeMusicLoop',
    UserPreferences.themeMusicLoop,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsImageTypeOverride',
    UserPreferences.homeRowsUniversalOverride,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsImageType',
    UserPreferences.homeRowsUniversalImageType,
    SyncCodec.enumName,
    enumValues: prefs.ImageType.values,
  ),
  SyncedField(
    'homeImageUseSeriesImage',
    UserPreferences.seriesThumbnailsEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaTypeBadgeBehavior',
    UserPreferences.mediaTypeBadgeBehavior,
    SyncCodec.enumName,
    enumValues: prefs.MediaTypeBadgeBehavior.values,
  ),
  SyncedField(
    'homeBackdropEnabled',
    UserPreferences.homeBackdropEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeBackdropStyle',
    UserPreferences.homeBackdropStyle,
    SyncCodec.text,
  ),
  SyncedField(
    'detailsBackdropEnabled',
    UserPreferences.detailsBackdropEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailsBackdropSize',
    UserPreferences.detailsBackdropSize,
    SyncCodec.text,
  ),
  SyncedField(
    'detailsBackdropShuffle',
    UserPreferences.detailsBackdropShuffle,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailsBackdropIntervalMs',
    UserPreferences.detailsBackdropIntervalMs,
    SyncCodec.integer,
  ),
  SyncedField(
    'detailsScreenBlur',
    UserPreferences.detailsBackgroundBlurAmount,
    SyncCodec.intAsText,
  ),
  SyncedField(
    'browsingBlur',
    UserPreferences.browsingBackgroundBlurAmount,
    SyncCodec.intAsText,
  ),
  SyncedField(
    'mdblistEnabled',
    UserPreferences.enableAdditionalRatings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mdblistApiKey',
    UserPreferences.mdblistApiKey,
    SyncCodec.text,
    receiveOnly: true,
  ),
  SyncedField(
    'mdblistShowRatingNames',
    UserPreferences.showRatingLabels,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mdblistShowRatingBadges',
    UserPreferences.showRatingBadges,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbEpisodeRatingsEnabled',
    UserPreferences.enableEpisodeRatings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsMdblistEnabled',
    UserPreferences.homeRowsEnableAdditionalRatings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsMdblistShowRatingNames',
    UserPreferences.homeRowsShowRatingLabels,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsMdblistShowRatingBadges',
    UserPreferences.homeRowsShowRatingBadges,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowsTmdbEpisodeRatingsEnabled',
    UserPreferences.homeRowsEnableEpisodeRatings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarMdblistEnabled',
    UserPreferences.mediaBarEnableAdditionalRatings,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarMdblistShowRatingNames',
    UserPreferences.mediaBarShowRatingLabels,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaBarMdblistShowRatingBadges',
    UserPreferences.mediaBarShowRatingBadges,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbApiKey',
    UserPreferences.tmdbApiKey,
    SyncCodec.text,
    receiveOnly: true,
  ),
  SyncedField('seerrEnabled', UserPreferences.seerrEnabled, SyncCodec.boolean),
  SyncedField(
    'seerrShowMissingCollectionItems',
    UserPreferences.seerrShowMissingCollectionItems,
    SyncCodec.boolean,
  ),
  SyncedField(
    'recentlyReleasedSeriesType',
    UserPreferences.recentlyReleasedSeriesType,
    SyncCodec.enumName,
    enumValues: prefs.RecentlyReleasedSeriesType.values,
  ),

  // Settings that previously stayed on the device. Grouped roughly by the screen they
  // appear on rather than by codec, so a missing one is easier to spot.
  SyncedField(
    'allGenresImageType',
    UserPreferences.allGenresImageType,
    SyncCodec.enumName,
    enumValues: prefs.ImageType.values,
  ),
  SyncedField(
    'assDirectPlay',
    UserPreferences.assDirectPlay,
    SyncCodec.boolean,
  ),
  SyncedField(
    'audioNightMode',
    UserPreferences.audioNightMode,
    SyncCodec.boolean,
  ),
  SyncedField(
    'audioRowsSortBy',
    UserPreferences.audioRowsSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'audioRowsSortOrder',
    UserPreferences.audioRowsSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'audioSortOption',
    UserPreferences.audioSortOption,
    SyncCodec.text,
  ),
  SyncedField(
    'autoDownloadBackgroundRefresh',
    UserPreferences.autoDownloadBackgroundRefresh,
    SyncCodec.boolean,
  ),
  SyncedField(
    'autoDownloadDeleteAfterHours',
    UserPreferences.autoDownloadDeleteAfterHours,
    SyncCodec.integer,
  ),
  SyncedField(
    'autoDownloadEnabled',
    UserPreferences.autoDownloadEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'autoDownloadKeepUnwatched',
    UserPreferences.autoDownloadKeepUnwatched,
    SyncCodec.integer,
  ),
  SyncedField(
    'autoplayNextEpisode',
    UserPreferences.autoplayNextEpisode,
    SyncCodec.boolean,
  ),
  SyncedField(
    'cinemaModeEnabled',
    UserPreferences.cinemaModeEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'cinemaModeEpisodesEnabled',
    UserPreferences.cinemaModeEpisodesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'cinemaModeSkipEnabled',
    UserPreferences.cinemaModeSkipEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'clockBehavior',
    UserPreferences.clockBehavior,
    SyncCodec.enumName,
    enumValues: prefs.ClockBehavior.values,
  ),
  SyncedField('confirmExit', UserPreferences.confirmExit, SyncCodec.boolean),
  SyncedField(
    'controlsHideDelay',
    UserPreferences.controlsHideDelay,
    SyncCodec.integer,
  ),
  SyncedField(
    'hdrControlsDimming',
    UserPreferences.hdrControlsDimming,
    SyncCodec.integer,
  ),
  SyncedField(
    'crashReportsEnabled',
    UserPreferences.crashReportsEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'defaultAudioLanguage',
    UserPreferences.defaultAudioLanguage,
    SyncCodec.text,
  ),
  SyncedField(
    'defaultDownloadQuality',
    UserPreferences.defaultDownloadQuality,
    SyncCodec.text,
  ),
  SyncedField(
    'defaultFavoritesFilter',
    UserPreferences.defaultFavoritesFilter,
    SyncCodec.text,
  ),
  SyncedField(
    'defaultSubtitleLanguage',
    UserPreferences.defaultSubtitleLanguage,
    SyncCodec.text,
    normalize: trackLanguageFromWire,
  ),
  SyncedField(
    'desktopScrollSensitivity',
    UserPreferences.desktopScrollSensitivity,
    SyncCodec.integer,
  ),
  SyncedField(
    'desktopUiScale',
    UserPreferences.desktopUiScale,
    SyncCodec.enumName,
    enumValues: prefs.DesktopUiScale.values,
  ),
  SyncedField(
    'diagnosticLoggingEnabled',
    UserPreferences.diagnosticLoggingEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioAlbumArtists',
    UserPreferences.displayAudioAlbumArtists,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioAlbums',
    UserPreferences.displayAudioAlbums,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioArtists',
    UserPreferences.displayAudioArtists,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioFavorites',
    UserPreferences.displayAudioFavorites,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioLastPlayed',
    UserPreferences.displayAudioLastPlayed,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioLatest',
    UserPreferences.displayAudioLatest,
    SyncCodec.boolean,
  ),
  SyncedField(
    'displayAudioPlaylists',
    UserPreferences.displayAudioPlaylists,
    SyncCodec.boolean,
  ),
  SyncedField(
    'downloadStorageLimitMb',
    UserPreferences.downloadStorageLimitMb,
    SyncCodec.integer,
  ),
  SyncedField(
    'downloadWifiOnly',
    UserPreferences.downloadWifiOnly,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showCalendarButton',
    UserPreferences.showCalendarButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarStyle',
    UserPreferences.calendarStyle,
    SyncCodec.enumName,
    enumValues: prefs.CalendarStyle.values,
  ),
  SyncedField(
    'calendarWeekStart',
    UserPreferences.calendarWeekStart,
    SyncCodec.enumName,
    enumValues: prefs.CalendarWeekStart.values,
  ),
  SyncedField(
    'calendarScope',
    UserPreferences.calendarScope,
    SyncCodec.enumName,
    enumValues: prefs.CalendarScope.values,
  ),
  SyncedField(
    'calendarShowEpisodes',
    UserPreferences.calendarShowEpisodes,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarShowMovies',
    UserPreferences.calendarShowMovies,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarLibraryIds',
    UserPreferences.calendarLibraryIds,
    SyncCodec.csvList,
  ),
  SyncedField(
    'calendarIncludeUnmonitored',
    UserPreferences.calendarIncludeUnmonitored,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarShowSpecials',
    UserPreferences.calendarShowSpecials,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarShowBadges',
    UserPreferences.calendarShowBadges,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarColorBy',
    UserPreferences.calendarColorBy,
    SyncCodec.enumName,
    enumValues: prefs.CalendarColorBy.values,
  ),
  SyncedField(
    'calendarImageType',
    UserPreferences.calendarImageType,
    SyncCodec.enumName,
    enumValues: prefs.CalendarImageType.values,
  ),
  SyncedField(
    'calendarSpoilerSafe',
    UserPreferences.calendarSpoilerSafe,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarSelectAction',
    UserPreferences.calendarSelectAction,
    SyncCodec.enumName,
    enumValues: prefs.CalendarSelectAction.values,
  ),
  SyncedField(
    'calendarRequestButton',
    UserPreferences.calendarRequestButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarReminders',
    UserPreferences.calendarReminders,
    SyncCodec.boolean,
  ),
  SyncedField(
    'calendarRowSeeAll',
    UserPreferences.calendarRowSeeAll,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showNextAirDate',
    UserPreferences.showNextAirDate,
    SyncCodec.boolean,
  ),
  SyncedField(
    'enableRadarrCalendar',
    UserPreferences.enableRadarrCalendar,
    SyncCodec.boolean,
  ),
  SyncedField(
    'enableSonarrCalendar',
    UserPreferences.enableSonarrCalendar,
    SyncCodec.boolean,
  ),
  SyncedField(
    'epgMobileView',
    UserPreferences.epgMobileView,
    SyncCodec.enumName,
    enumValues: prefs.EpgMobileView.values,
  ),
  SyncedField(
    'fallbackAudioLanguage',
    UserPreferences.fallbackAudioLanguage,
    SyncCodec.text,
    normalize: trackLanguageFromWire,
  ),
  SyncedField(
    'fallbackSubtitleLanguage',
    UserPreferences.fallbackSubtitleLanguage,
    SyncCodec.text,
    normalize: trackLanguageFromWire,
  ),
  SyncedField(
    'favoritesViewStyle',
    UserPreferences.favoritesViewStyle,
    SyncCodec.enumName,
    enumValues: prefs.FavoritesViewStyle.values,
  ),
  SyncedField(
    'glassQuality',
    UserPreferences.glassQuality,
    SyncCodec.enumName,
    enumValues: prefs.GlassQualityMode.values,
  ),
  SyncedField(
    'groupItemsIntoCollections',
    UserPreferences.groupItemsIntoCollections,
    SyncCodec.boolean,
  ),
  SyncedField(
    'hideBackdropsInLibraries',
    UserPreferences.hideBackdropsInLibraries,
    SyncCodec.boolean,
  ),
  SyncedField(
    'homeRowInfoOverlay',
    UserPreferences.homeRowInfoOverlay,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbLowestRatedMoviesEnabled',
    UserPreferences.imdbLowestRatedMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbMostPopularMoviesEnabled',
    UserPreferences.imdbMostPopularMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbMostPopularTvShowsEnabled',
    UserPreferences.imdbMostPopularTvShowsEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbTop250MoviesEnabled',
    UserPreferences.imdbTop250MoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbTop250TvShowsEnabled',
    UserPreferences.imdbTop250TvShowsEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'imdbRowsSortBy',
    UserPreferences.imdbRowsSortBy,
    SyncCodec.enumName,
    enumValues: prefs.ExternalRowSortBy.values,
  ),
  SyncedField(
    'imdbRowsSortOrder',
    UserPreferences.imdbRowsSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'interfaceStyle',
    UserPreferences.interfaceStyle,
    SyncCodec.enumName,
    enumValues: InterfaceStyle.values,
  ),
  SyncedField(
    'languageOverride',
    UserPreferences.languageOverride,
    SyncCodec.text,
  ),
  SyncedField(
    'libraryPosterSize',
    UserPreferences.libraryPosterSize,
    SyncCodec.enumName,
    enumValues: prefs.PosterSize.gridValues,
  ),
  SyncedField(
    'libraryStyle',
    UserPreferences.libraryStyle,
    SyncCodec.enumName,
    enumValues: prefs.LibraryStyle.values,
  ),
  SyncedField(
    'bookLibraryStyle',
    UserPreferences.bookLibraryStyle,
    SyncCodec.enumName,
    enumValues: prefs.BookLibraryStyle.values,
  ),
  SyncedField(
    'musicLibraryStyle',
    UserPreferences.musicLibraryStyle,
    SyncCodec.enumName,
    enumValues: prefs.MusicLibraryStyle.values,
  ),
  SyncedField(
    'liveTvChannelSortBy',
    UserPreferences.liveTvChannelSortBy,
    SyncCodec.enumName,
    enumValues: prefs.ChannelSortBy.values,
  ),
  SyncedField(
    'liveTvDirectPlayEnabled',
    UserPreferences.liveTvDirectPlayEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'loadingAnimationImage',
    UserPreferences.loadingAnimationImage,
    SyncCodec.enumName,
    enumValues: prefs.LoadingAnimationImage.values,
  ),
  SyncedField(
    'loadingAnimationPosition',
    UserPreferences.loadingAnimationPosition,
    SyncCodec.enumName,
    enumValues: prefs.LoadingAnimationPosition.values,
  ),
  SyncedField(
    'loadingAnimationSize',
    UserPreferences.loadingAnimationSize,
    SyncCodec.enumName,
    enumValues: prefs.LoadingAnimationSize.values,
  ),
  SyncedField(
    'loadingAnimationSpeed',
    UserPreferences.loadingAnimationSpeed,
    SyncCodec.enumName,
    enumValues: prefs.LoadingAnimationSpeed.values,
  ),
  SyncedField('maxBitrate', UserPreferences.maxBitrate, SyncCodec.text),
  SyncedField(
    'maxVideoResolution',
    UserPreferences.maxVideoResolution,
    SyncCodec.enumName,
    enumValues: prefs.MaxVideoResolution.values,
  ),
  SyncedField(
    'mediaQueuingEnabled',
    UserPreferences.mediaQueuingEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mediaSegmentActions',
    UserPreferences.mediaSegmentActions,
    SyncCodec.text,
  ),
  SyncedField(
    'mediaSegmentAutoHide',
    UserPreferences.mediaSegmentAutoHide,
    SyncCodec.enumName,
    enumValues: prefs.MediaSegmentAutoHide.values,
  ),
  SyncedField(
    'mediaSegmentCountdown',
    UserPreferences.mediaSegmentCountdown,
    SyncCodec.enumName,
    enumValues: prefs.MediaSegmentCountdown.values,
  ),
  SyncedField(
    'mergeRadarrSonarrCalendars',
    UserPreferences.mergeRadarrSonarrCalendars,
    SyncCodec.boolean,
  ),
  SyncedField(
    'nextUpBehavior',
    UserPreferences.nextUpBehavior,
    SyncCodec.enumName,
    enumValues: prefs.NextUpBehavior.values,
  ),
  SyncedField(
    'nextUpTimeout',
    UserPreferences.nextUpTimeout,
    SyncCodec.integer,
  ),
  SyncedField(
    'osdLockEnabled',
    UserPreferences.osdLockEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showChapterMarkers',
    UserPreferences.showChapterMarkers,
    SyncCodec.boolean,
  ),
  SyncedField(
    'playerSwipeGestures',
    UserPreferences.playerSwipeGestures,
    SyncCodec.boolean,
  ),
  SyncedField(
    'detailButtonOrderTv',
    UserPreferences.detailButtonOrderTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'detailButtonOrderMobile',
    UserPreferences.detailButtonOrderMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'detailButtonOrderDesktop',
    UserPreferences.detailButtonOrderDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'osdButtonOrderTv',
    UserPreferences.osdButtonOrderTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'osdButtonOrderMobile',
    UserPreferences.osdButtonOrderMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'osdButtonOrderDesktop',
    UserPreferences.osdButtonOrderDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailButtonsTv',
    UserPreferences.hiddenDetailButtonsTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailButtonsMobile',
    UserPreferences.hiddenDetailButtonsMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailButtonsDesktop',
    UserPreferences.hiddenDetailButtonsDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'detailButtonsMaxVisible',
    UserPreferences.detailButtonsMaxVisible,
    SyncCodec.integer,
  ),
  SyncedField(
    'detailMetadataOrderTv',
    UserPreferences.detailMetadataOrderTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'detailMetadataOrderMobile',
    UserPreferences.detailMetadataOrderMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'detailMetadataOrderDesktop',
    UserPreferences.detailMetadataOrderDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailMetadataTv',
    UserPreferences.hiddenDetailMetadataTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailMetadataMobile',
    UserPreferences.hiddenDetailMetadataMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailMetadataDesktop',
    UserPreferences.hiddenDetailMetadataDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailSectionsTv',
    UserPreferences.hiddenDetailSectionsTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailSectionsMobile',
    UserPreferences.hiddenDetailSectionsMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenDetailSectionsDesktop',
    UserPreferences.hiddenDetailSectionsDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenOsdButtonsTv',
    UserPreferences.hiddenOsdButtonsTv,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenOsdButtonsMobile',
    UserPreferences.hiddenOsdButtonsMobile,
    SyncCodec.csvList,
  ),
  SyncedField(
    'hiddenOsdButtonsDesktop',
    UserPreferences.hiddenOsdButtonsDesktop,
    SyncCodec.csvList,
  ),
  SyncedField(
    'personPageGroupItems',
    UserPreferences.personPageGroupItems,
    SyncCodec.boolean,
  ),
  SyncedField(
    'personPageSortOption',
    UserPreferences.personPageSortOption,
    SyncCodec.text,
  ),
  SyncedField(
    'pgsDirectPlay',
    UserPreferences.pgsDirectPlay,
    SyncCodec.boolean,
  ),
  SyncedField(
    'playbackTimeAboveLeft',
    UserPreferences.playbackTimeAboveLeft,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'playbackTimeAboveCenter',
    UserPreferences.playbackTimeAboveCenter,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'playbackTimeAboveRight',
    UserPreferences.playbackTimeAboveRight,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'playbackTimeBelowLeft',
    UserPreferences.playbackTimeBelowLeft,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'playbackTimeBelowCenter',
    UserPreferences.playbackTimeBelowCenter,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'playbackTimeBelowRight',
    UserPreferences.playbackTimeBelowRight,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeSlot.values,
  ),
  SyncedField(
    'musicPlaybackTimeDisplay',
    UserPreferences.musicPlaybackTimeDisplay,
    SyncCodec.enumName,
    enumValues: prefs.PlaybackTimeDisplay.values,
  ),
  SyncedField(
    'playerZoomMode',
    UserPreferences.playerZoomMode,
    SyncCodec.enumName,
    enumValues: prefs.ZoomMode.values,
  ),
  SyncedField(
    'playlistPosterSize',
    UserPreferences.playlistPosterSize,
    SyncCodec.enumName,
    enumValues: prefs.PosterSize.gridValues,
  ),
  SyncedField(
    'playlistsRowShowEpisodes',
    UserPreferences.playlistsRowShowEpisodes,
    SyncCodec.boolean,
  ),
  SyncedField(
    'playlistsGroupByType',
    UserPreferences.playlistsGroupByType,
    SyncCodec.boolean,
  ),
  SyncedField(
    'playlistsRowSortBy',
    UserPreferences.playlistsRowSortBy,
    SyncCodec.enumName,
    enumValues: prefs.LibrarySortBy.values,
  ),
  SyncedField(
    'playlistsRowSortOrder',
    UserPreferences.playlistsRowSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'preferAudioDescription',
    UserPreferences.preferAudioDescription,
    SyncCodec.boolean,
  ),
  SyncedField(
    'preferDefaultAudioTrack',
    UserPreferences.preferDefaultAudioTrack,
    SyncCodec.boolean,
  ),
  SyncedField(
    'preferSdhSubtitles',
    UserPreferences.preferSdhSubtitles,
    SyncCodec.boolean,
  ),
  SyncedField(
    'preferTextSubtitles',
    UserPreferences.preferTextSubtitles,
    SyncCodec.boolean,
  ),
  SyncedField(
    'preferExternalSubtitles',
    UserPreferences.preferExternalSubtitles,
    SyncCodec.boolean,
  ),
  SyncedField(
    'quickSubtitleToggle',
    UserPreferences.quickSubtitleToggle,
    SyncCodec.boolean,
  ),
  SyncedField(
    'quickSubtitleToggleToast',
    UserPreferences.quickSubtitleToggleToast,
    SyncCodec.boolean,
  ),
  SyncedField(
    'keyboardStyle',
    UserPreferences.keyboardStyle,
    SyncCodec.enumName,
    enumValues: KeyboardStyle.values,
  ),
  // Picked by a server admin. A push from the device would overwrite their pick.
  SyncedField(
    'kidsModeShowIds',
    UserPreferences.kidsModeShowIds,
    SyncCodec.csvList,
    receiveOnly: true,
  ),
  SyncedField(
    'kidsModeMovieIds',
    UserPreferences.kidsModeMovieIds,
    SyncCodec.csvList,
    receiveOnly: true,
  ),
  SyncedField(
    'kidsModeGameIds',
    UserPreferences.kidsModeGameIds,
    SyncCodec.csvList,
    receiveOnly: true,
  ),
  SyncedField(
    'radarrCalendarShowCinema',
    UserPreferences.radarrCalendarShowCinema,
    SyncCodec.boolean,
  ),
  SyncedField(
    'radarrCalendarShowDate',
    UserPreferences.radarrCalendarShowDate,
    SyncCodec.boolean,
  ),
  SyncedField(
    'radarrCalendarHideDownloaded',
    UserPreferences.radarrCalendarHideDownloaded,
    SyncCodec.boolean,
  ),
  SyncedField(
    'radarrCalendarShowDigital',
    UserPreferences.radarrCalendarShowDigital,
    SyncCodec.boolean,
  ),
  SyncedField(
    'radarrCalendarShowPhysical',
    UserPreferences.radarrCalendarShowPhysical,
    SyncCodec.boolean,
  ),
  SyncedField(
    'recommendationsApplyParentalRatingCap',
    UserPreferences.recommendationsApplyParentalRatingCap,
    SyncCodec.boolean,
  ),
  SyncedField(
    'replaceSkipOutroWithNextUp',
    UserPreferences.replaceSkipOutroWithNextUp,
    SyncCodec.boolean,
  ),
  SyncedField(
    'reportDownloadsAsActivity',
    UserPreferences.reportDownloadsAsActivity,
    SyncCodec.boolean,
  ),
  SyncedField(
    'resumeLastQueueOnPlay',
    UserPreferences.resumeLastQueueOnPlay,
    SyncCodec.boolean,
  ),
  SyncedField(
    'resumeSubtractDuration',
    UserPreferences.resumeSubtractDuration,
    SyncCodec.text,
  ),
  SyncedField(
    'screensaverBackdrop',
    UserPreferences.screensaverBackdrop,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverBackdrop.values,
  ),
  SyncedField(
    'screensaverClockMode',
    UserPreferences.screensaverClockMode,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverClockMode.values,
  ),
  SyncedField(
    'screensaverCollectionIds',
    UserPreferences.screensaverCollectionIds,
    SyncCodec.csvList,
  ),
  SyncedField(
    'screensaverComponent',
    UserPreferences.screensaverComponent,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverComponent.values,
  ),
  SyncedField(
    'screensaverContentType',
    UserPreferences.screensaverContentType,
    SyncCodec.text,
  ),
  SyncedField(
    'screensaverDimming',
    UserPreferences.screensaverDimming,
    SyncCodec.integer,
  ),
  SyncedField(
    'screensaverDuringAudio',
    UserPreferences.screensaverDuringAudio,
    SyncCodec.boolean,
  ),
  SyncedField(
    'screensaverEnabled',
    UserPreferences.screensaverEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'screensaverExcludedGenres',
    UserPreferences.screensaverExcludedGenres,
    SyncCodec.csvList,
  ),
  SyncedField(
    'screensaverLibraryIds',
    UserPreferences.screensaverLibraryIds,
    SyncCodec.csvList,
  ),
  SyncedField(
    'screensaverMaxAgeRating',
    UserPreferences.screensaverMaxAgeRating,
    SyncCodec.text,
  ),
  SyncedField(
    'screensaverMode',
    UserPreferences.screensaverMode,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverMode.values,
  ),
  SyncedField(
    'screensaverMovement',
    UserPreferences.screensaverMovement,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverMovement.values,
  ),
  SyncedField(
    'screensaverPosition',
    UserPreferences.screensaverPosition,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverPosition.values,
  ),
  SyncedField(
    'screensaverRequireRating',
    UserPreferences.screensaverRequireRating,
    SyncCodec.boolean,
  ),
  SyncedField(
    'screensaverSize',
    UserPreferences.screensaverSize,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverSize.values,
  ),
  SyncedField(
    'screensaverTimeout',
    UserPreferences.screensaverTimeout,
    SyncCodec.enumName,
    enumValues: prefs.ScreensaverTimeout.values,
  ),
  SyncedField(
    'seerrRowsSortBy',
    UserPreferences.seerrRowsSortBy,
    SyncCodec.enumName,
    enumValues: prefs.ExternalRowSortBy.values,
  ),
  SyncedField(
    'seerrRowsSortOrder',
    UserPreferences.seerrRowsSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'showBookDiscoverTab',
    UserPreferences.showBookDiscoverTab,
    SyncCodec.boolean,
  ),
  SyncedField(
    'bookFoldersAsSeries',
    UserPreferences.bookFoldersAsSeries,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showDescriptionOnPause',
    UserPreferences.showDescriptionOnPause,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showLoadingAnimationText',
    UserPreferences.showLoadingAnimationText,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showMediaDetailsOnLibraryPage',
    UserPreferences.showMediaDetailsOnLibraryPage,
    SyncCodec.boolean,
  ),
  SyncedField(
    'libraryCardTitles',
    UserPreferences.libraryCardTitles,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showSeerrAvailabilityBadges',
    UserPreferences.showSeerrAvailabilityBadges,
    SyncCodec.boolean,
  ),
  SyncedField(
    'seerrBadgeStyle',
    UserPreferences.seerrBadgeStyle,
    SyncCodec.enumName,
    enumValues: prefs.SeerrBadgeStyle.values,
  ),
  SyncedField(
    'showSeerrButton',
    UserPreferences.showSeerrButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'showServerMessagesButton',
    UserPreferences.showServerMessagesButton,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatched1Enabled',
    UserPreferences.sinceYouWatched1Enabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatched2Enabled',
    UserPreferences.sinceYouWatched2Enabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatched3Enabled',
    UserPreferences.sinceYouWatched3Enabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatched4Enabled',
    UserPreferences.sinceYouWatched4Enabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sinceYouWatched5Enabled',
    UserPreferences.sinceYouWatched5Enabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'skipBackLength',
    UserPreferences.skipBackLength,
    SyncCodec.integer,
  ),
  SyncedField(
    'skipForwardLength',
    UserPreferences.skipForwardLength,
    SyncCodec.integer,
  ),
  SyncedField(
    'sleepAfterIdle',
    UserPreferences.sleepAfterIdle,
    SyncCodec.integer,
  ),
  SyncedField(
    'sonarrCalendarHideDownloaded',
    UserPreferences.sonarrCalendarHideDownloaded,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sonarrCalendarShowDate',
    UserPreferences.sonarrCalendarShowDate,
    SyncCodec.boolean,
  ),
  SyncedField(
    'sonarrCalendarShowEpisodeInfo',
    UserPreferences.sonarrCalendarShowEpisodeInfo,
    SyncCodec.boolean,
  ),
  SyncedField(
    'stillWatchingBehavior',
    UserPreferences.stillWatchingBehavior,
    SyncCodec.enumName,
    enumValues: prefs.StillWatchingBehavior.values,
  ),
  SyncedField(
    'subtitleMode',
    UserPreferences.subtitleMode,
    SyncCodec.enumName,
    enumValues: prefs.SubtitleMode.values,
  ),
  SyncedField(
    'subtitleTextStrokeColor',
    UserPreferences.subtitleTextStrokeColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesBackgroundColor',
    UserPreferences.subtitlesBackgroundColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesFont',
    UserPreferences.subtitlesFont,
    SyncCodec.text,
    normalize: knownSubtitleFont,
  ),
  SyncedField(
    'subtitlesHdrBackgroundColor',
    UserPreferences.subtitlesHdrBackgroundColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesHdrOffsetPosition',
    UserPreferences.subtitlesHdrOffsetPosition,
    SyncCodec.decimal,
  ),
  SyncedField(
    'subtitlesHdrSeparate',
    UserPreferences.subtitlesHdrSeparate,
    SyncCodec.boolean,
  ),
  SyncedField(
    'subtitlesHdrTextColor',
    UserPreferences.subtitlesHdrTextColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesHdrTextSize',
    UserPreferences.subtitlesHdrTextSize,
    SyncCodec.decimal,
  ),
  SyncedField(
    'subtitlesHdrTextStrokeColor',
    UserPreferences.subtitlesHdrTextStrokeColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesHdrTextWeight',
    UserPreferences.subtitlesHdrTextWeight,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesOffsetPosition',
    UserPreferences.subtitlesOffsetPosition,
    SyncCodec.decimal,
  ),
  SyncedField(
    'subtitlesShadow',
    UserPreferences.subtitlesShadow,
    SyncCodec.boolean,
  ),
  SyncedField(
    'subtitlesShadowBlur',
    UserPreferences.subtitlesShadowBlur,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesShadowIntensity',
    UserPreferences.subtitlesShadowIntensity,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesShadowOffset',
    UserPreferences.subtitlesShadowOffset,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesStrokeWidth',
    UserPreferences.subtitlesStrokeWidth,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesTextColor',
    UserPreferences.subtitlesTextColor,
    SyncCodec.colorAsText,
  ),
  SyncedField(
    'subtitlesTextSize',
    UserPreferences.subtitlesTextSize,
    SyncCodec.decimal,
  ),
  SyncedField(
    'subtitlesTextWeight',
    UserPreferences.subtitlesTextWeight,
    SyncCodec.integer,
  ),
  SyncedField(
    'subtitlesUseEmbeddedFontSizes',
    UserPreferences.subtitlesUseEmbeddedFontSizes,
    SyncCodec.boolean,
  ),
  SyncedField(
    'subtitlesUseEmbeddedStyles',
    UserPreferences.subtitlesUseEmbeddedStyles,
    SyncCodec.boolean,
  ),
  SyncedField(
    'syncPlayAdvancedCorrectionEnabled',
    UserPreferences.syncPlayAdvancedCorrectionEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'syncPlayEnableSyncCorrection',
    UserPreferences.syncPlayEnableSyncCorrection,
    SyncCodec.boolean,
  ),
  SyncedField(
    'syncPlayEnabled',
    UserPreferences.syncPlayEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'syncPlayExtraTimeOffset',
    UserPreferences.syncPlayExtraTimeOffset,
    SyncCodec.decimal,
  ),
  SyncedField(
    'syncPlayMaxDelaySpeedToSync',
    UserPreferences.syncPlayMaxDelaySpeedToSync,
    SyncCodec.decimal,
  ),
  SyncedField(
    'syncPlayMinDelaySkipToSync',
    UserPreferences.syncPlayMinDelaySkipToSync,
    SyncCodec.decimal,
  ),
  SyncedField(
    'syncPlayMinDelaySpeedToSync',
    UserPreferences.syncPlayMinDelaySpeedToSync,
    SyncCodec.decimal,
  ),
  SyncedField(
    'syncPlaySpeedToSyncDuration',
    UserPreferences.syncPlaySpeedToSyncDuration,
    SyncCodec.decimal,
  ),
  SyncedField(
    'syncPlayUseSkipToSync',
    UserPreferences.syncPlayUseSkipToSync,
    SyncCodec.boolean,
  ),
  SyncedField(
    'syncPlayUseSpeedToSync',
    UserPreferences.syncPlayUseSpeedToSync,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbAiringTodayTvEnabled',
    UserPreferences.tmdbAiringTodayTvEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbNowPlayingMoviesEnabled',
    UserPreferences.tmdbNowPlayingMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbOnTheAirTvEnabled',
    UserPreferences.tmdbOnTheAirTvEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbPopularMoviesEnabled',
    UserPreferences.tmdbPopularMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbPopularTvEnabled',
    UserPreferences.tmdbPopularTvEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTopRatedMoviesEnabled',
    UserPreferences.tmdbTopRatedMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTopRatedTvEnabled',
    UserPreferences.tmdbTopRatedTvEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTrendingAllWeeklyEnabled',
    UserPreferences.tmdbTrendingAllWeeklyEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'mdblistWatchingNowEnabled',
    UserPreferences.mdblistWatchingNowEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTrendingMovieDailyEnabled',
    UserPreferences.tmdbTrendingMovieDailyEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTrendingMovieWeeklyEnabled',
    UserPreferences.tmdbTrendingMovieWeeklyEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTrendingTvDailyEnabled',
    UserPreferences.tmdbTrendingTvDailyEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbTrendingTvWeeklyEnabled',
    UserPreferences.tmdbTrendingTvWeeklyEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbUpcomingMoviesEnabled',
    UserPreferences.tmdbUpcomingMoviesEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'tmdbRowsSortBy',
    UserPreferences.tmdbRowsSortBy,
    SyncCodec.enumName,
    enumValues: prefs.ExternalRowSortBy.values,
  ),
  SyncedField(
    'tmdbRowsSortOrder',
    UserPreferences.tmdbRowsSortOrder,
    SyncCodec.enumName,
    enumValues: prefs.SortDirection.values,
  ),
  SyncedField(
    'unpauseRewindDuration',
    UserPreferences.unpauseRewindDuration,
    SyncCodec.integer,
  ),
  SyncedField(
    'updateNotificationsEnabled',
    UserPreferences.updateNotificationsEnabled,
    SyncCodec.boolean,
  ),
  SyncedField(
    'use24HourClock',
    UserPreferences.use24HourClock,
    SyncCodec.boolean,
  ),
  SyncedField(
    'dateFormat',
    UserPreferences.dateFormat,
    SyncCodec.enumName,
    enumValues: prefs.DateFormatSetting.values,
  ),
  SyncedField(
    'videoStartDelay',
    UserPreferences.videoStartDelay,
    SyncCodec.integer,
  ),
  SyncedField(
    'watchPartyAlerts',
    UserPreferences.watchPartyAlerts,
    SyncCodec.boolean,
  ),
  SyncedField(
    'watchPartyChatOverlay',
    UserPreferences.watchPartyChatOverlay,
    SyncCodec.boolean,
  ),
  SyncedField(
    'watchPartyService',
    UserPreferences.watchPartyService,
    SyncCodec.enumName,
    enumValues: prefs.WatchPartyServiceChoice.values,
  ),
];

/// The per-row image types travel as one list of row:type pairs, for example
/// "genres:thumb,nextup:poster", because Moonbase keeps its admin defaults in XML, which
/// can't hold a map. Continue Watching is left out since it syncs on its own key.
String? encodeHomeRowImageTypes(
  Map<prefs.HomeSectionType, prefs.ImageType> types,
) {
  final pairs = [
    for (final entry in types.entries)
      if (_carriesHomeRowImageType(entry.key))
        '${entry.key.serializedName}:${entry.value.name}',
  ];
  return pairs.isEmpty ? null : pairs.join(',');
}

/// Skips any pair whose row or type isn't known. The admin page and the other clients
/// write this list too, so case is ignored.
Map<prefs.HomeSectionType, prefs.ImageType> decodeHomeRowImageTypes(
  String value,
) {
  final imageTypes = prefs.ImageType.values.asNameMap();
  final types = <prefs.HomeSectionType, prefs.ImageType>{};
  for (final part in value.split(',')) {
    final pair = part.split(':');
    if (pair.length != 2) continue;
    final type = prefs.HomeSectionType.fromSerialized(
      pair[0].trim().toLowerCase(),
    );
    if (!_carriesHomeRowImageType(type)) continue;
    final imageType = imageTypes[pair[1].trim().toLowerCase()];
    if (imageType != null) types[type] = imageType;
  }
  return types;
}

bool _carriesHomeRowImageType(prefs.HomeSectionType type) =>
    type != prefs.HomeSectionType.none && type != prefs.HomeSectionType.resume;
