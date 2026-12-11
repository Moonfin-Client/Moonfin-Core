import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../data/services/plugin_sync_service.dart';
import '../l10n/app_localizations.dart';
import '../util/platform_detection.dart';
import 'button_layout.dart';
import 'preference_constants.dart';
import 'user_preferences.dart';

const _classic = DetailScreenStyle.classic;
const _modern = DetailScreenStyle.modern;
const _spotlight = DetailScreenStyle.spotlight;
const _nouveau = DetailScreenStyle.nouveau;
const _minimalist = DetailScreenStyle.minimalist;
const _stage = DetailScreenStyle.stage;
const _premiere = DetailScreenStyle.premiere;
const _frost = DetailScreenStyle.frost;
const _marquee = DetailScreenStyle.marquee;

/// Where a [DetailSection] sits on the settings screen.
enum DetailSectionGroup { header, sections, seerr, person, collection, other }

/// A part of the Details screen a user can switch off. Each style draws only
/// some of these, in its own way: the cast is a row on Classic, a tab on
/// Modern, a card on Spotlight and a rail on Nouveau, and one switch covers
/// every one of them.
///
/// Ids are what gets stored, so renaming one brings back whatever the user had
/// hidden with it.
enum DetailSection {
  logo('logo', Icons.branding_watermark_outlined, DetailSectionGroup.header, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _minimalist,
    _stage,
    _premiere,
    _marquee,
  }),
  tagline('tagline', Icons.format_quote, DetailSectionGroup.header, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _minimalist,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  poster('poster', Icons.image_outlined, DetailSectionGroup.header, {_classic}),
  versionBadge(
    'versionBadge',
    Icons.video_file_outlined,
    DetailSectionGroup.header,
    {_modern, _spotlight, _marquee},
  ),
  upNext('upNext', Icons.skip_next_outlined, DetailSectionGroup.header, {
    _classic,
    _modern,
  }),
  lyrics('lyrics', Icons.lyrics, DetailSectionGroup.header, {_classic}),
  cast('cast', Icons.people_outline, DetailSectionGroup.sections, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  crew('crew', Icons.movie_creation_outlined, DetailSectionGroup.sections, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  studios('studios', Icons.business_outlined, DetailSectionGroup.sections, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  chapters('chapters', Icons.bookmarks_outlined, DetailSectionGroup.sections, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  extras('extras', Icons.video_library_outlined, DetailSectionGroup.sections, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _minimalist,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  collections(
    'collections',
    Icons.collections_bookmark_outlined,
    DetailSectionGroup.sections,
    {_classic, _modern, _spotlight, _nouveau, _stage, _premiere, _marquee},
  ),
  moreLikeThis(
    'moreLikeThis',
    Icons.recommend_outlined,
    DetailSectionGroup.sections,
    {
      _classic,
      _modern,
      _spotlight,
      _nouveau,
      _stage,
      _premiere,
      _frost,
      _marquee,
    },
  ),
  reviews(
    'reviews',
    Icons.rate_review_outlined,
    DetailSectionGroup.sections,
    {_classic, _modern, _spotlight, _nouveau, _marquee},
  ),
  moreEpisodes(
    'moreEpisodes',
    Icons.view_list_outlined,
    DetailSectionGroup.sections,
    {_classic, _modern, _spotlight, _stage, _premiere, _frost},
  ),
  mediaInfo('mediaInfo', Icons.info_outline, DetailSectionGroup.sections, {
    _modern,
    _nouveau,
    _spotlight,
    _frost,
    _marquee,
  }),
  seerrGenresTags(
    'seerrGenresTags',
    Icons.sell_outlined,
    DetailSectionGroup.seerr,
    {
      _classic,
      _modern,
      _spotlight,
      _nouveau,
      _stage,
      _premiere,
      _frost,
      _marquee,
    },
  ),
  seerrStats('seerrStats', Icons.bar_chart, DetailSectionGroup.seerr, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _stage,
    _premiere,
    _frost,
    _marquee,
  }),
  seerrStreaming(
    'seerrStreaming',
    Icons.live_tv_outlined,
    DetailSectionGroup.seerr,
    {
      _classic,
      _modern,
      _spotlight,
      _nouveau,
      _stage,
      _premiere,
      _frost,
      _marquee,
    },
  ),
  seerrRecommendations(
    'seerrRecommendations',
    Icons.auto_awesome_outlined,
    DetailSectionGroup.seerr,
    {
      _classic,
      _modern,
      _spotlight,
      _nouveau,
      _stage,
      _premiere,
      _frost,
      _marquee,
    },
  ),
  seerrSimilar(
    'seerrSimilar',
    Icons.grid_view_outlined,
    DetailSectionGroup.seerr,
    {
      _classic,
      _modern,
      _spotlight,
      _nouveau,
      _stage,
      _premiere,
      _frost,
      _marquee,
    },
  ),
  seerrCollection(
    'seerrCollection',
    Icons.collections_outlined,
    DetailSectionGroup.seerr,
    {_classic, _modern, _spotlight, _marquee},
  ),
  seerrPersonAppearances(
    'seerrPersonAppearances',
    Icons.theaters_outlined,
    DetailSectionGroup.seerr,
    {_classic, _modern, _spotlight, _nouveau, _marquee},
  ),
  seerrPersonCrew(
    'seerrPersonCrew',
    Icons.engineering_outlined,
    DetailSectionGroup.seerr,
    {_classic, _modern, _spotlight, _nouveau, _marquee},
  ),
  biography('biography', Icons.article_outlined, DetailSectionGroup.person, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _marquee,
  }),
  birthplace('birthplace', Icons.place_outlined, DetailSectionGroup.person, {
    _classic,
    _modern,
    _nouveau,
    _marquee,
  }),
  personLinks('personLinks', Icons.link, DetailSectionGroup.person, {
    _classic,
    _modern,
    _spotlight,
    _nouveau,
    _marquee,
  }),
  guestAppearances(
    'guestAppearances',
    Icons.person_add_alt_outlined,
    DetailSectionGroup.person,
    {_classic, _nouveau, _marquee},
  ),
  musicVideos(
    'musicVideos',
    Icons.music_video_outlined,
    DetailSectionGroup.person,
    {_classic, _nouveau, _marquee},
  ),
  playlistOrder(
    'playlistOrder',
    Icons.format_list_numbered,
    DetailSectionGroup.collection,
    {_modern, _spotlight, _nouveau, _marquee},
  ),
  bookGenres('bookGenres', Icons.category_outlined, DetailSectionGroup.other, {
    _classic,
  }),
  photoExif('photoExif', Icons.camera_alt_outlined, DetailSectionGroup.other, {
    _classic,
  });

  const DetailSection(this.id, this.icon, this.group, this.styles);

  final String id;
  final IconData icon;
  final DetailSectionGroup group;

  /// The styles that draw this section themselves.
  final Set<DetailScreenStyle> styles;

  /// Whether picking [style] can put this section on screen. Minimalist only
  /// draws video and collection pages and hands every other page to
  /// Spotlight, so it also shows whatever Spotlight does on those. Stage,
  /// Premiere and Frost hand people to Modern the same way, and Quick Look's
  /// full page is Modern.
  bool isAvailableIn(DetailScreenStyle style) =>
      styles.contains(style) ||
      (style == DetailScreenStyle.minimalist &&
          this != DetailSection.playlistOrder &&
          this != DetailSection.seerrCollection &&
          styles.contains(DetailScreenStyle.spotlight)) ||
      (style == DetailScreenStyle.quickLook &&
          styles.contains(DetailScreenStyle.modern)) ||
      ((style == DetailScreenStyle.stage ||
              style == DetailScreenStyle.premiere ||
              style == DetailScreenStyle.frost) &&
          _drawnByModern &&
          styles.contains(DetailScreenStyle.modern));

  bool get _drawnByModern =>
      group == DetailSectionGroup.person ||
      this == DetailSection.seerrPersonAppearances ||
      this == DetailSection.seerrPersonCrew;

  /// Whether this device and server can show it at all. A TV has no browser
  /// to open a person's links in, and reviews need a plugin that serves them.
  bool get isOffered => switch (this) {
    DetailSection.personLinks => !PlatformDetection.isTV,
    DetailSection.reviews =>
      GetIt.instance.isRegistered<PluginSyncService>() &&
          GetIt.instance<PluginSyncService>().tmdbReviewsAvailable,
    _ when group == DetailSectionGroup.seerr =>
      GetIt.instance.isRegistered<PluginSyncService>() &&
          GetIt.instance<PluginSyncService>().seerrAvailable,
    _ => true,
  };

  String label(AppLocalizations l10n) => switch (this) {
    DetailSection.logo => l10n.detailSectionLogo,
    DetailSection.tagline => l10n.detailSectionTagline,
    DetailSection.poster => l10n.detailSectionPoster,
    DetailSection.versionBadge => l10n.detailSectionVersionBadge,
    DetailSection.upNext => l10n.detailSectionUpNext,
    DetailSection.lyrics => l10n.detailSectionLyrics,
    DetailSection.cast => l10n.detailSectionCast,
    DetailSection.crew => l10n.detailSectionCrew,
    DetailSection.studios => l10n.detailSectionStudios,
    DetailSection.chapters => l10n.detailSectionChapters,
    DetailSection.extras => l10n.detailSectionExtras,
    DetailSection.collections => l10n.detailSectionCollections,
    DetailSection.moreLikeThis => l10n.detailSectionMoreLikeThis,
    DetailSection.reviews => l10n.detailSectionReviews,
    DetailSection.moreEpisodes => l10n.detailSectionMoreEpisodes,
    DetailSection.mediaInfo => l10n.detailSectionMediaInfo,
    DetailSection.seerrGenresTags => l10n.detailSectionSeerrGenresTags,
    DetailSection.seerrStats => l10n.detailSectionSeerrStats,
    DetailSection.seerrStreaming => l10n.detailSectionSeerrStreaming,
    DetailSection.seerrRecommendations =>
      l10n.detailSectionSeerrRecommendations,
    DetailSection.seerrSimilar => l10n.detailSectionSeerrSimilar,
    DetailSection.seerrCollection => l10n.detailSectionSeerrCollection,
    DetailSection.seerrPersonAppearances =>
      l10n.detailSectionSeerrPersonAppearances,
    DetailSection.seerrPersonCrew => l10n.detailSectionSeerrPersonCrew,
    DetailSection.biography => l10n.detailSectionBiography,
    DetailSection.birthplace => l10n.detailSectionBirthplace,
    DetailSection.personLinks => l10n.detailSectionPersonLinks,
    DetailSection.guestAppearances => l10n.detailSectionGuestAppearances,
    DetailSection.musicVideos => l10n.detailSectionMusicVideos,
    DetailSection.playlistOrder => l10n.detailSectionPlaylistOrder,
    DetailSection.bookGenres => l10n.detailSectionBookGenres,
    DetailSection.photoExif => l10n.detailSectionPhotoExif,
  };

  String? subtitle(AppLocalizations l10n) => switch (this) {
    DetailSection.logo => l10n.detailSectionLogoSubtitle,
    DetailSection.cast => l10n.detailSectionCastSubtitle,
    DetailSection.moreLikeThis => l10n.detailSectionMoreLikeThisSubtitle,
    DetailSection.moreEpisodes => l10n.detailSectionMoreEpisodesSubtitle,
    DetailSection.mediaInfo => l10n.detailSectionMediaInfoSubtitle,
    DetailSection.seerrPersonAppearances ||
    DetailSection.seerrPersonCrew => l10n.detailSectionPersonPagesSubtitle,
    DetailSection.personLinks => l10n.detailSectionPersonLinksSubtitle,
    _ => null,
  };
}

/// Which [DetailSection]s the Details screen draws, read once per build.
@immutable
class DetailSectionVisibility {
  const DetailSectionVisibility(this._hidden);

  factory DetailSectionVisibility.of(UserPreferences prefs) =>
      DetailSectionVisibility(detailSectionLayout.hidden(prefs));

  /// Everything on, for callers with no preferences to read.
  static const all = DetailSectionVisibility({});

  final Set<String> _hidden;

  bool shows(DetailSection section) => !_hidden.contains(section.id);

  @override
  bool operator ==(Object other) =>
      other is DetailSectionVisibility && setEquals(other._hidden, _hidden);

  @override
  int get hashCode => Object.hashAllUnordered(_hidden);
}

/// The hidden Details screen sections, kept per kind of device like the
/// metadata row. There's no order: each style lays its sections out itself.
final detailSectionLayout = ButtonLayout(
  hiddenTv: UserPreferences.hiddenDetailSectionsTv,
  hiddenMobile: UserPreferences.hiddenDetailSectionsMobile,
  hiddenDesktop: UserPreferences.hiddenDetailSectionsDesktop,
);
