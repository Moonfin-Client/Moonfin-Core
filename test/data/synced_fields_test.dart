import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/synced_fields.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

// The outgoing payload and the incoming apply pass are both built from syncedFields, so the
// two directions can't drift. What the table can't enforce on its own is that each field
// is stored per server and user, and that the set of fields hasn't quietly shrunk, so both
// are checked here.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // Every server key the table is expected to carry. A field disappearing is silent at
  // runtime, it just stops syncing, so the list is pinned.
  const expectedServerKeys = <String>{
    'showCalendarButton',
    'calendarStyle',
    'calendarWeekStart',
    'calendarScope',
    'calendarShowEpisodes',
    'calendarShowMovies',
    'calendarLibraryIds',
    'calendarIncludeUnmonitored',
    'calendarShowSpecials',
    'calendarShowBadges',
    'calendarColorBy',
    'calendarImageType',
    'calendarSpoilerSafe',
    'calendarSelectAction',
    'calendarRequestButton',
    'calendarReminders',
    'calendarRowSeeAll',
    'showNextAirDate',
    'allGenresImageType',
    'assDirectPlay',
    'audioNightMode',
    'audioRowsSortBy',
    'audioRowsSortOrder',
    'audioSortOption',
    'autoDownloadBackgroundRefresh',
    'autoDownloadDeleteAfterHours',
    'autoDownloadEnabled',
    'autoDownloadKeepUnwatched',
    'autoplayNextEpisode',
    'browsingBlur',
    'cardFocusExpansion',
    'cinemaModeEnabled',
    'cinemaModeEpisodesEnabled',
    'cinemaModeSkipEnabled',
    'clockBehavior',
    'collectionsRowShowEpisodes',
    'collectionsRowSortBy',
    'collectionsRowSortOrder',
    'confirmExit',
    'continueWatchingDefaultAction',
    'controlsHideDelay',
    'crashReportsEnabled',
    'customThemeId',
    'dateFormat',
    'defaultAudioLanguage',
    'defaultDownloadQuality',
    'defaultFavoritesFilter',
    'defaultSubtitleLanguage',
    'desktopScrollSensitivity',
    'desktopUiScale',
    'detailButtonOrderDesktop',
    'detailButtonOrderMobile',
    'detailButtonOrderTv',
    'detailButtonsMaxVisible',
    'detailExpandedTabs',
    'detailMetadataOrderDesktop',
    'detailMetadataOrderMobile',
    'detailMetadataOrderTv',
    'detailScreenStyle',
    'detailOriginalTitleMode',
    'libraryOriginalTitleMode',
    'detailShowFullDate',
    'detailShowTechnicalDetails',
    'detailTrailersExternal',
    'detailUseSeriesThumbnails',
    'detailsBackdropEnabled',
    'detailsBackdropIntervalMs',
    'detailsBackdropShuffle',
    'detailsBackdropSize',
    'detailsScreenBlur',
    'diagnosticLoggingEnabled',
    'displayAudioAlbumArtists',
    'displayAudioAlbums',
    'displayAudioArtists',
    'displayAudioFavorites',
    'displayAudioLastPlayed',
    'displayAudioLatest',
    'displayAudioPlaylists',
    'displayAudioRows',
    'displayCollectionsRows',
    'displayFavoritesRows',
    'displayGenresRows',
    'displayStudiosRows',
    'displayPlaylistsRows',
    'displayRewatchRow',
    'displaySinceYouWatchedRows',
    'downloadStorageLimitMb',
    'downloadWifiOnly',
    'enableMultiServerLibraries',
    'mergeLibrariesByType',
    'enableRadarrCalendar',
    'enableSonarrCalendar',
    'epgMobileView',
    'episodePreviewEnabled',
    'fallbackAudioLanguage',
    'fallbackSubtitleLanguage',
    'favoritesRowSortBy',
    'favoritesRowSortOrder',
    'favoritesViewStyle',
    'focusColor',
    'fullScreenRows',
    'genresRowItemFilter',
    'genresRowSortBy',
    'genresRowSortOrder',
    'glassQuality',
    'groupItemsIntoCollections',
    'hdrControlsDimming',
    'hiddenContinueWatchingItems',
    'hiddenDetailButtonsDesktop',
    'hiddenDetailButtonsMobile',
    'hiddenDetailButtonsTv',
    'hiddenDetailMetadataDesktop',
    'hiddenDetailMetadataMobile',
    'hiddenDetailMetadataTv',
    'hiddenDetailSectionsDesktop',
    'hiddenDetailSectionsMobile',
    'hiddenDetailSectionsTv',
    'hiddenNextUpSeries',
    'hiddenOsdButtonsDesktop',
    'hiddenOsdButtonsMobile',
    'hiddenOsdButtonsTv',
    'hideBackdropsInLibraries',
    'hideDetailsMediaDescription',
    'hideDetailsMediaDescriptionMovie',
    'hideDetailsMediaDescriptionShow',
    'hideDetailsMediaDescriptionSeason',
    'hideDetailsMediaDescriptionEpisode',
    'hideDetailsMediaDescriptionBoxSet',
    'hideHomeMediaDescription',
    'hideHomeUnwatchedCount',
    'hideHomeWatchProgress',
    'hideLibraryUnwatchedCount',
    'hideLibraryWatchProgress',
    'hideWatchedInRecentRows',
    'homeBackdropEnabled',
    'homeBackdropStyle',
    'homeImageTypeContinueWatching',
    'homeImageUseSeriesImage',
    'homeRowInfoOverlay',
    'homeRowsImageType',
    'homeRowsImageTypeOverride',
    'homeRowsMdblistEnabled',
    'homeRowsMdblistShowRatingBadges',
    'homeRowsMdblistShowRatingNames',
    'homeRowsTmdbEpisodeRatingsEnabled',
    'homeRowsStyle',
    'homeRowTypes',
    'modernHomeRowsPadding',
    'classicHomeRowsPadding',
    'modernCardsOnMyMediaRow',
    'imdbLowestRatedMoviesEnabled',
    'imdbMostPopularMoviesEnabled',
    'imdbMostPopularTvShowsEnabled',
    'imdbTop250MoviesEnabled',
    'imdbTop250TvShowsEnabled',
    'imdbRowsSortBy',
    'imdbRowsSortOrder',
    'interfaceStyle',
    'keyboardStyle',
    'kidsModeGameIds',
    'kidsModeMovieIds',
    'kidsModeShowIds',
    'languageOverride',
    'libraryCardTitles',
    'libraryPosterSize',
    'libraryStyle',
    'bookLibraryStyle',
    'musicLibraryStyle',
    'loadingAnimationImage',
    'loadingAnimationPosition',
    'loadingAnimationSize',
    'loadingAnimationSpeed',
    'liveTvChannelSortBy',
    'liveTvDirectPlayEnabled',
    'maxBitrate',
    'maxVideoResolution',
    'mdblistApiKey',
    'mdblistEnabled',
    'mdblistShowRatingBadges',
    'mdblistShowRatingNames',
    'mediaBarAutoAdvance',
    'mediaBarMdblistEnabled',
    'mediaBarMdblistShowRatingBadges',
    'mediaBarMdblistShowRatingNames',
    'mediaBarCollectionIds',
    'mediaBarExcludedGenres',
    'mediaBarExternalLists',
    'mediaBarIntervalMs',
    'mediaBarItemCount',
    'mediaBarLibraryIds',
    'mediaBarNewReleaseBanner',
    'mediaBarNewReleaseDays',
    'mediaBarNewReleaseKinds',
    'mediaBarNewMovieDays',
    'mediaBarNewMovieDetail',
    'mediaBarFollowedFirst',
    'mediaBarOpacity',
    'mediaBarOverlayColor',
    'mediaBarRowPeek',
    'mediaBarSortOrder',
    'mediaBarSourceType',
    'mediaBarTrailerAudio',
    'mediaBarTrailerCaptions',
    'mediaBarTrailerPreview',
    'mediaPreviewMode',
    'mediaQueuingEnabled',
    'mediaSegmentActions',
    'mediaSegmentAutoHide',
    'mediaSegmentCountdown',
    'mediaTypeBadgeBehavior',
    'mergeContinueWatchingNextUp',
    'mergeRadarrSonarrCalendars',
    'mergeRecentRowsByType',
    'hideUnwatchedEpisodeSpoilers',
    'minimalistEpisodeDetails',
    'navbarAlwaysExpanded',
    'navbarColor',
    'navbarOpacity',
    'navbarPosition',
    'bottomNavbarStyle',
    'topNavbarStyle',
    'sidebarStyle',
    'bottomNavbarTabs',
    'nextUpBehavior',
    'nextUpMaxDays',
    'nextUpTimeout',
    'oledMode',
    'osdButtonOrderDesktop',
    'osdButtonOrderMobile',
    'osdButtonOrderTv',
    'osdLockEnabled',
    'personPageGroupItems',
    'personPageSortOption',
    'personalRatingStyle',
    'personalRatingIntervals',
    'musicPlaybackTimeDisplay',
    'pgsDirectPlay',
    'playbackTimeAboveCenter',
    'playbackTimeAboveLeft',
    'playbackTimeAboveRight',
    'playbackTimeBelowCenter',
    'playbackTimeBelowLeft',
    'playbackTimeBelowRight',
    'playerSwipeGestures',
    'playerZoomMode',
    'playlistPosterSize',
    'playlistsGroupByType',
    'playlistsRowShowEpisodes',
    'playlistsRowSortBy',
    'playlistsRowSortOrder',
    'posterSize',
    'preferAudioDescription',
    'preferDefaultAudioTrack',
    'preferExternalSubtitles',
    'preferSdhSubtitles',
    'preferTextSubtitles',
    'previewAudioEnabled',
    'previewVolume',
    'quickSubtitleToggle',
    'quickSubtitleToggleToast',
    'radarrCalendarShowCinema',
    'radarrCalendarShowDate',
    'radarrCalendarHideDownloaded',
    'radarrCalendarShowDigital',
    'radarrCalendarShowPhysical',
    'recentlyReleasedSeriesType',
    'recommendationSystemSource',
    'recommendationsApplyParentalRatingCap',
    'replaceSkipOutroWithNextUp',
    'reportDownloadsAsActivity',
    'resumeLastQueueOnPlay',
    'resumeSubtractDuration',
    'rewatchIncludeCollections',
    'rewatchIncludeMovies',
    'rewatchIncludeShows',
    'rewatchSortBy',
    'screensaverBackdrop',
    'screensaverClockMode',
    'screensaverCollectionIds',
    'screensaverComponent',
    'screensaverContentType',
    'screensaverDimming',
    'screensaverDuringAudio',
    'screensaverEnabled',
    'screensaverExcludedGenres',
    'screensaverLibraryIds',
    'screensaverMaxAgeRating',
    'screensaverMode',
    'screensaverMovement',
    'screensaverPosition',
    'screensaverRequireRating',
    'screensaverSize',
    'screensaverTimeout',
    'seasonalDensity',
    'seasonalFollower',
    'seasonalRowAllYear',
    'seasonalRowCountry',
    'seasonalRowEnabled',
    'seasonalRowHiddenHolidays',
    'seasonalSurprise',
    'seerrBadgeStyle',
    'seerrEnabled',
    'seerrShowMissingCollectionItems',
    'seerrRowsSortBy',
    'seerrRowsSortOrder',
    'showBookDiscoverTab',
    'bookFoldersAsSeries',
    'showChapterMarkers',
    'showDescriptionOnPause',
    'showDownloadsButton',
    'showFavoritesButton',
    'showFriendsButton',
    'showGenresButton',
    'showLibrariesIndividually',
    'showLibrariesInToolbar',
    'showLiveTvButton',
    'showLoadingAnimationText',
    'showMediaDetailsOnLibraryPage',
    'showPosterLabels',
    'showSeerrAvailabilityBadges',
    'showSeerrButton',
    'showServerMessagesButton',
    'showShuffleButton',
    'showSyncPlayButton',
    'shuffleContentType',
    'sinceYouWatched1Enabled',
    'sinceYouWatched2Enabled',
    'sinceYouWatched3Enabled',
    'sinceYouWatched4Enabled',
    'sinceYouWatched5Enabled',
    'sinceYouWatchedIncludeWatched',
    'sinceYouWatchedSource',
    'sinceYouWatchedSourceItem',
    'sinceYouWatchedSourceType',
    'skipBackLength',
    'skipForwardLength',
    'sleepAfterIdle',
    'sonarrCalendarHideDownloaded',
    'sonarrCalendarShowDate',
    'sonarrCalendarShowEpisodeInfo',
    'stillWatchingBehavior',
    'studiosRowSelectedIds',
    'studiosRowSortBy',
    'studiosRowSortOrder',
    'subtitleMode',
    'subtitleTextStrokeColor',
    'subtitlesBackgroundColor',
    'subtitlesFont',
    'subtitlesHdrBackgroundColor',
    'subtitlesHdrOffsetPosition',
    'subtitlesHdrSeparate',
    'subtitlesHdrTextColor',
    'subtitlesHdrTextSize',
    'subtitlesHdrTextStrokeColor',
    'subtitlesHdrTextWeight',
    'subtitlesOffsetPosition',
    'subtitlesShadow',
    'subtitlesShadowBlur',
    'subtitlesShadowIntensity',
    'subtitlesShadowOffset',
    'subtitlesStrokeWidth',
    'subtitlesTextColor',
    'subtitlesTextSize',
    'subtitlesTextWeight',
    'subtitlesUseEmbeddedFontSizes',
    'subtitlesUseEmbeddedStyles',
    'syncPlayAdvancedCorrectionEnabled',
    'syncPlayEnableSyncCorrection',
    'syncPlayEnabled',
    'syncPlayExtraTimeOffset',
    'syncPlayMaxDelaySpeedToSync',
    'syncPlayMinDelaySkipToSync',
    'syncPlayMinDelaySpeedToSync',
    'syncPlaySpeedToSyncDuration',
    'syncPlayUseSkipToSync',
    'syncPlayUseSpeedToSync',
    'themeMusicEnabled',
    'themeMusicLoop',
    'themeMusicOnHomeRows',
    'themeMusicVolume',
    'tmdbAiringTodayTvEnabled',
    'tmdbApiKey',
    'tmdbEpisodeRatingsEnabled',
    'tmdbNowPlayingMoviesEnabled',
    'tmdbOnTheAirTvEnabled',
    'tmdbPopularMoviesEnabled',
    'tmdbPopularTvEnabled',
    'tmdbTopRatedMoviesEnabled',
    'tmdbTopRatedTvEnabled',
    'tmdbTrendingAllWeeklyEnabled',
    'mdblistWatchingNowEnabled',
    'tmdbTrendingMovieDailyEnabled',
    'tmdbTrendingMovieWeeklyEnabled',
    'tmdbTrendingTvDailyEnabled',
    'tmdbTrendingTvWeeklyEnabled',
    'tmdbUpcomingMoviesEnabled',
    'tmdbRowsSortBy',
    'tmdbRowsSortOrder',
    'trailerVolume',
    'unpauseRewindDuration',
    'updateNotificationsEnabled',
    'use24HourClock',
    'useDetailedSubHeadings',
    'videoStartDelay',
    'visualTheme',
    'watchPartyAlerts',
    'watchPartyChatOverlay',
    'watchPartyService',
    'watchedIndicator',
  };

  group('synced field table', () {
    test('carries exactly the expected server keys', () {
      final actual = syncedFields.map((f) => f.serverKey).toSet();
      expect(actual.difference(expectedServerKeys), isEmpty,
          reason: 'a field was added without pinning it here');
      expect(expectedServerKeys.difference(actual), isEmpty,
          reason: 'a field stopped syncing');
    });

    test('has no duplicate server keys', () {
      final seen = <String>{};
      final duplicates = <String>[];
      for (final field in syncedFields) {
        if (!seen.add(field.serverKey)) duplicates.add(field.serverKey);
      }
      expect(duplicates, isEmpty);
    });

    test('every enum field offers values to match against', () {
      for (final field in syncedFields) {
        if (field.codec != SyncCodec.enumName) continue;
        expect(field.enumValues, isNotNull, reason: field.serverKey);
        expect(field.enumValues, isNotEmpty, reason: field.serverKey);
      }
    });

    test('the button count travels as the int the other apps send', () {
      final field = syncedFields.singleWhere(
        (f) => f.serverKey == 'detailButtonsMaxVisible',
      );
      expect(field.pref, UserPreferences.detailButtonsMaxVisible);
      expect(field.codec, SyncCodec.integer);
    });

    test('only the API keys and the Kids Mode picks are receive-only', () {
      final receiveOnly = syncedFields
          .where((f) => f.receiveOnly)
          .map((f) => f.serverKey)
          .toSet();
      expect(receiveOnly, {
        'mdblistApiKey',
        'tmdbApiKey',
        'kidsModeShowIds',
        'kidsModeMovieIds',
        'kidsModeGameIds',
      });
    });

    // A synced field that isn't scoped per server and user carries one server's value onto
    // the next one the user signs in to.
    test('every synced field is stored per server and user', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'pref_last_server_id': 'srv1',
        'pref_last_user_id': 'usr1',
      });
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);

      final unscoped = <String>[];
      for (final field in syncedFields) {
        final effective = prefs.getEffectivePreference(field.pref);
        if (effective.key == field.pref.key) unscoped.add(field.serverKey);
      }
      for (final type in HomeSectionType.values) {
        final pref = UserPreferences.homeRowImageType(type);
        if (prefs.getEffectivePreference(pref).key == pref.key) {
          unscoped.add('homeRowImageTypes ${type.serializedName}');
        }
      }

      expect(unscoped, isEmpty,
          reason: 'these would leak across servers: \$unscoped');
    });
  });

  scopeAdoptionTests();
  homeRowImageTypeTests();
}

void homeRowImageTypeTests() {
  group('home row image types', () {
    test('round-trip through the wire format', () {
      final types = {
        HomeSectionType.genres: ImageType.thumb,
        HomeSectionType.nextUp: ImageType.banner,
        HomeSectionType.seerrTrending: ImageType.poster,
      };
      final encoded = encodeHomeRowImageTypes(types)!;

      expect(encoded, 'genres:thumb,nextup:banner,seerr_trending:poster');
      expect(decodeHomeRowImageTypes(encoded), types);
    });

    test('Continue Watching stays on its own key', () {
      expect(
        encodeHomeRowImageTypes({
          HomeSectionType.resume: ImageType.thumb,
          HomeSectionType.genres: ImageType.thumb,
        }),
        'genres:thumb',
      );
      expect(decodeHomeRowImageTypes('resume:thumb,genres:thumb'), {
        HomeSectionType.genres: ImageType.thumb,
      });
    });

    test('sends nothing when no row has a type', () {
      expect(encodeHomeRowImageTypes({}), isNull);
      expect(
        encodeHomeRowImageTypes({HomeSectionType.resume: ImageType.thumb}),
        isNull,
      );
    });

    test("skips pairs it doesn't recognize and ignores case", () {
      expect(
        decodeHomeRowImageTypes(
          'Genres:Thumb,nosuchrow:poster,nextup:square,latestmedia,,rewatch:banner:x, livetv : BANNER ',
        ),
        {
          HomeSectionType.genres: ImageType.thumb,
          HomeSectionType.liveTv: ImageType.banner,
        },
      );
      expect(decodeHomeRowImageTypes(''), isEmpty);
    });
  });
}

// Moving a preference to per-server storage changes which key reads consult, so an existing
// value has to be handed to the server the user is on or the setting looks like it reset.
void scopeAdoptionTests() {
  group('adopting newly scoped preferences', () {
    test('an existing value moves to the active server scope', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'pref_last_server_id': 'srv1',
        'pref_last_user_id': 'usr1',
        'pref_rewatch_include_movies': false,
        'pref_detail_screen_style': 'classic',
      });
      final store = PreferenceStore();
      await store.init();

      UserPreferences(store);

      expect(store.getBool('pref_rewatch_include_movies_srv1_usr1'), isFalse);
      expect(store.getString('pref_detail_screen_style_srv1_usr1'), 'classic');
      // The bare key goes, so another server starts from its own defaults rather than
      // inheriting a value that was never chosen for it.
      expect(store.containsKey('pref_rewatch_include_movies'), isFalse);
      expect(store.containsKey('pref_detail_screen_style'), isFalse);
    });

    test('an existing scoped value is not overwritten', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'pref_last_server_id': 'srv1',
        'pref_last_user_id': 'usr1',
        'pref_rewatch_include_movies': false,
        'pref_rewatch_include_movies_srv1_usr1': true,
      });
      final store = PreferenceStore();
      await store.init();

      UserPreferences(store);

      expect(store.getBool('pref_rewatch_include_movies_srv1_usr1'), isTrue);
    });

    test('nothing happens before a server and user are known', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'pref_rewatch_include_movies': false,
      });
      final store = PreferenceStore();
      await store.init();

      UserPreferences(store);

      expect(store.getBool('pref_rewatch_include_movies'), isFalse);
    });
  });
}
