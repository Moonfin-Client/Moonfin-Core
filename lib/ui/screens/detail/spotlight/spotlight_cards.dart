import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/repositories/tmdb_repository.dart';
import '../../../../data/services/seerr/seerr_api_models.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../data/viewmodels/seerr_media_detail_view_model.dart'
    show SeerrMediaDetailState;
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/media_source_summary.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/playback_time_label.dart';
import '../../../../util/seerr_credits.dart';
import '../../../widgets/detail_reviews.dart';
import '../../../widgets/focus/focusable_toolbar_button.dart';
import '../../../widgets/seerr/seerr_collection_banner.dart';
import '../../../widgets/seerr/seerr_facts.dart';
import '../../../widgets/seerr/seerr_item_status.dart'
    show SeerrDetailPieces, seerrItemSeasonStatus, seerrItemTabState;
import '../../../widgets/seerr/seerr_stats_card.dart';
import '../../../widgets/seerr/seerr_tags_dialog.dart' show SeerrTagsContent;
import '../collection_sort_dialog.dart';
import '../detail_extras.dart';
import '../detail_page.dart' show collectionGroups;
import '../detail_selection.dart';
import '../item_detail_screen.dart'
    show DetailTrackList, selectedMediaSourceForItem;
import '../modern/modern_detail_content.dart' show studioLogoIndex;
import 'spotlight_images.dart';
import 'widgets/spotlight_file_details_section.dart';
import 'widgets/spotlight_modal_grids.dart';
import 'widgets/spotlight_section_modal.dart';
import '../../../../preference/seerr_preferences.dart';

/// The item-level actions a Spotlight summary card's modal content can invoke.
/// Every implementation closes the modal before navigating or starting
/// playback, so the dialog route never ends up orphaned under a pushed page.
class SpotlightCardActions {
  final void Function(AggregatedItem item) openItem;
  final void Function(SeerrDiscoverItem item) openSeerrItem;

  /// Seerr browse, filtered by one genre, network or keyword.
  final void Function(
    String filterId,
    String filterName,
    String filterType,
    String mediaType,
  )
  openSeerrBrowse;
  final void Function(String collectionId) openSeerrCollection;
  final void Function(String personId) openPerson;
  final void Function(String studioName) openStudio;
  final void Function(Duration position) playFromChapter;
  final void Function(AggregatedItem extra) playExtra;
  final void Function(int index, {bool fromStart}) playTrack;
  final void Function(int index, {bool fromStart}) playPlaylistTrack;
  final FocusNode Function(String trackId) trackFocusNode;
  final FocusNode? collectionSortFocusNode;

  /// Selecting among the titles of an open collection.
  final DetailSelection? collection;

  const SpotlightCardActions({
    required this.openItem,
    required this.openSeerrItem,
    required this.openSeerrBrowse,
    required this.openSeerrCollection,
    required this.openPerson,
    required this.openStudio,
    required this.playFromChapter,
    required this.playExtra,
    required this.playTrack,
    required this.playPlaylistTrack,
    required this.trackFocusNode,
    this.collectionSortFocusNode,
    this.collection,
  });
}

/// One Spotlight summary card: what it shows on the details screen and the
/// sectioned content of the modal it opens.
class SpotlightCardSpec {
  final String id;
  final String title;
  final String? modalTitle;
  final String subtitle;
  final String? imageUrl;
  final IconData icon;
  final List<SpotlightModalSection> sections;

  const SpotlightCardSpec({
    required this.id,
    required this.title,
    this.modalTitle,
    required this.subtitle,
    required this.imageUrl,
    required this.icon,
    required this.sections,
  });

  String get effectiveModalTitle => modalTitle ?? title;
}

/// Builds the Spotlight summary cards for [item] from the view model's
/// current state. Sections the viewer switched off in the detail sections
/// settings count as empty. Cards whose every section would be empty are
/// omitted, and counts refresh as the view model's lazy loads (episodes,
/// features, similar) fill in, because the caller rebuilds on view-model
/// notifications.
List<SpotlightCardSpec> spotlightCardsFor({
  required ItemDetailViewModel vm,
  required AggregatedItem item,
  required UserPreferences prefs,
  required AppLocalizations l10n,
  required List<StudioCompany> tmdbStudios,
  required SpotlightCardActions actions,
  List<SeerrDiscoverItem> seerrAppearances = const [],
  List<SeerrDiscoverItem> seerrCrewCredits = const [],
  String? fallbackImageUrl,
  String? mainBackdropKey,
  bool seerrAvailable = false,
  Map<String, String?>? personCardBackdrops,
  String? selectedMediaSourceId,
}) {
  final builder = _SpotlightCardsBuilder(
    vm: vm,
    item: item,
    prefs: prefs,
    l10n: l10n,
    tmdbStudios: tmdbStudios,
    actions: actions,
    seerrAppearances: seerrAppearances,
    seerrCrewCredits: seerrCrewCredits,
    fallbackImageUrl: fallbackImageUrl,
    mainBackdropKey: mainBackdropKey,
    seerrAvailable: seerrAvailable,
    personCardBackdrops: personCardBackdrops,
    selectedMediaSourceId: selectedMediaSourceId,
  );
  return builder.build();
}

/// The single card [id] of [item], or null when that card has nothing to show.
/// The modal uses this to refresh what it's showing without rebuilding
/// every other card to find it.
SpotlightCardSpec? spotlightCardFor({
  required String id,
  required ItemDetailViewModel vm,
  required AggregatedItem item,
  required UserPreferences prefs,
  required AppLocalizations l10n,
  required List<StudioCompany> tmdbStudios,
  required SpotlightCardActions actions,
  List<SeerrDiscoverItem> seerrAppearances = const [],
  List<SeerrDiscoverItem> seerrCrewCredits = const [],
  String? fallbackImageUrl,
  String? mainBackdropKey,
  bool seerrAvailable = false,
  Map<String, String?>? personCardBackdrops,
  String? selectedMediaSourceId,
}) {
  final builder = _SpotlightCardsBuilder(
    vm: vm,
    item: item,
    prefs: prefs,
    l10n: l10n,
    tmdbStudios: tmdbStudios,
    actions: actions,
    seerrAppearances: seerrAppearances,
    seerrCrewCredits: seerrCrewCredits,
    fallbackImageUrl: fallbackImageUrl,
    mainBackdropKey: mainBackdropKey,
    seerrAvailable: seerrAvailable,
    personCardBackdrops: personCardBackdrops,
    selectedMediaSourceId: selectedMediaSourceId,
  );
  return builder.buildOne(id);
}

class _SpotlightCardsBuilder {
  final ItemDetailViewModel vm;
  final AggregatedItem item;
  final UserPreferences prefs;
  final AppLocalizations l10n;
  final List<StudioCompany> tmdbStudios;
  final SpotlightCardActions actions;
  final List<SeerrDiscoverItem> seerrAppearances;
  final List<SeerrDiscoverItem> seerrCrewCredits;
  final String? fallbackImageUrl;
  final String? mainBackdropKey;
  final bool seerrAvailable;
  final Map<String, String?>? personCardBackdrops;
  final String? selectedMediaSourceId;

  _SpotlightCardsBuilder({
    required this.vm,
    required this.item,
    required this.prefs,
    required this.l10n,
    required this.tmdbStudios,
    required this.actions,
    required this.seerrAppearances,
    required this.seerrCrewCredits,
    required this.fallbackImageUrl,
    this.mainBackdropKey,
    this.seerrAvailable = false,
    this.personCardBackdrops,
    this.selectedMediaSourceId,
  });

  ImageApi get _imageApi => vm.imageApi;

  /// Read once per builder, so every card in one build agrees on what's hidden.
  late final DetailSectionVisibility _visibility = DetailSectionVisibility.of(
    prefs,
  );

  bool _shows(DetailSection section) => _visibility.shows(section);

  String get _personSortOption =>
      prefs.get(UserPreferences.personPageSortOption);

  List<AggregatedItem> _sortJellyfin(List<AggregatedItem> list) =>
      sortJellyfinFilmography(list, _personSortOption);

  late final SeerrMediaDetailState? _seerrState = seerrItemTabState(vm);

  /// The Seerr parts that have data and that the viewer left on.
  late final SeerrDetailPieces _seerrPieces = SeerrDetailPieces.resolve(
    _seerrState,
    _visibility,
    l10n,
  );

  // The pieces only turn chips and stats on once Seerr has answered.
  late final int _seerrTagCount = _seerrPieces.chips
      ? SeerrTagsContent.chipCount(_seerrState!)
      : 0;
  late final int _seerrFactCount = _seerrPieces.stats
      ? SeerrStatsCard.factCount(_seerrState!, l10n)
      : 0;

  /// Which cards this item gets and in what order, each still unbuilt so a
  /// caller after one card doesn't pay for the rest.
  Map<String, SpotlightCardSpec? Function()> _cardFactories() {
    if (vm.isSeerrOnly) {
      return {
        if (item.type == 'BoxSet') 'boxset_items': _boxSetItemsCard,
        if (item.type == 'Series') 'seasons': _seasonsCard,
        'seerr_details': _seerrDetailsCard,
        'people': _peopleCard,
        'similar': _similarCard,
        'reviews': _reviewsCard,
      };
    }
    return switch (item.type) {
      'Series' => {
        'seasons': _seasonsCard,
        'people': _peopleCard,
        'chapters_extras': _chaptersExtrasCard,
        'similar': _similarCard,
        'reviews': _reviewsCard,
        'collections': _collectionsCard,
      },
      'Season' => {
        'episodes': _seasonEpisodesCard,
        'people': _peopleCard,
        'chapters_extras': _chaptersExtrasCard,
        'similar': _similarCard,
      },
      'Episode' => {
        'episodes': _episodeMoreEpisodesCard,
        'people': _peopleCard,
        'chapters_extras': _chaptersExtrasCard,
        'file_details': _fileDetailsCard,
        'similar': _similarCard,
      },
      'MusicAlbum' || 'AudioBook' || 'Book' => {
        'tracks': _tracksCard,
        'similar': _similarCard,
      },
      'Playlist' => {'playlist': _playlistCard},
      'MusicArtist' => {'albums': _albumsCard, 'similar': _similarCard},
      'Person' => {
        'filmography': _personFilmographyCard,
        if (seerrAvailable) ...{
          'appearances': _personAppearancesCard,
          'crew': _personCrewCard,
        },
      },
      'BoxSet' => {
        'boxset_items': _boxSetItemsCard,
        'people': _boxSetPeopleCard,
        'playlist_order': _boxSetPlaylistOrderCard,
      },
      'BookSeries' => {
        'books': _booksCard,
      },
      _ => {
        'people': _peopleCard,
        'chapters_extras': _chaptersExtrasCard,
        'file_details': _fileDetailsCard,
        'similar': _similarCard,
        'reviews': _reviewsCard,
        'collections': _collectionsCard,
      },
    };
  }

  List<SpotlightCardSpec> build() => [
    for (final make in _cardFactories().values) ?_reachable(make()),
  ];

  SpotlightCardSpec? buildOne(String id) =>
      _reachable(_cardFactories()[id]?.call());

  /// Drops a card whose modal would hold nothing the remote can land on, such
  /// as the Seerr facts on their own. The modal's Back handler only hears keys
  /// while something inside it has focus.
  SpotlightCardSpec? _reachable(SpotlightCardSpec? card) =>
      card != null && card.sections.any((section) => section.focusable)
      ? card
      : null;

  // ---------------------------------------------------------------------------
  // Shared section builders

  SpotlightModalSection _peopleSection(
    String title,
    List<Map<String, dynamic>> people,
  ) {
    return SpotlightModalSection(
      title: title,
      count: people.length,
      builder: (context, firstFocusNode) => SpotlightPeopleGridSection(
        people: people,
        imageApi: _imageApi,
        firstFocusNode: firstFocusNode,
        onPersonTap: actions.openPerson,
      ),
    );
  }

  SpotlightModalSection _mediaSection(
    String title,
    List<AggregatedItem> items, {
    double aspectRatio = 2 / 3,
    bool landscapeCells = false,
    ValueChanged<AggregatedItem>? onTap,
    Map<int, int>? seerrSeasonStatus,
    bool creditLabels = false,
  }) {
    return SpotlightModalSection(
      title: title,
      count: items.length,
      builder: (context, firstFocusNode) => SpotlightMediaGridSection(
        items: items,
        imageApi: _imageApi,
        prefs: prefs,
        aspectRatio: aspectRatio,
        landscapeCells: landscapeCells,
        firstFocusNode: firstFocusNode,
        onItemTap: onTap ?? actions.openItem,
        seerrSeasonStatus: seerrSeasonStatus,
        creditLabels: creditLabels,
      ),
    );
  }

  List<Map<String, dynamic>> _mergedCrew() {
    final Map<String, Map<String, dynamic>> merged = {};
    void add(Map<String, dynamic> person, String fallbackRole) {
      final id = person['Id']?.toString() ?? person['Name']?.toString() ?? '';
      if (id.isEmpty) return;
      final roleStr = person['Role']?.toString().trim();
      final role = (roleStr != null && roleStr.isNotEmpty)
          ? roleStr
          : fallbackRole;
      if (merged.containsKey(id)) {
        (merged[id]!['Roles'] as Set<String>).add(role);
      } else {
        merged[id] = {...person, 'Roles': <String>{role}};
      }
    }

    final isEpisode = item.type == 'Episode';
    final fallbackDirector = isEpisode ? l10n.episodeDirector : l10n.director;
    final fallbackWriter = isEpisode ? l10n.episodeWriter : l10n.writer;
    for (final d in vm.directors) {
      add(d, fallbackDirector);
    }
    for (final w in vm.writers) {
      add(w, fallbackWriter);
    }
    return merged.values
        .map(
          (person) => {
            ...person,
            'Role': (person['Roles'] as Set<String>).join('\n'),
          },
        )
        .toList();
  }

  // ---------------------------------------------------------------------------
  // Cards

  SpotlightCardSpec? _peopleCard() {
    final cast = _shows(DetailSection.cast)
        ? vm.actors
        : const <Map<String, dynamic>>[];
    final crew = _shows(DetailSection.crew)
        ? _mergedCrew()
        : const <Map<String, dynamic>>[];
    final studios = _studios;
    if (cast.isEmpty && crew.isEmpty && studios.isEmpty) return null;

    final peopleCount = {
      ...cast.map((p) => p['Id']?.toString() ?? p['Name'].toString()),
      ...crew.map((p) => p['Id']?.toString() ?? p['Name'].toString()),
    }.length;
    final subtitle = [
      if (peopleCount > 0) l10n.spotlightPeopleCount(peopleCount),
      if (studios.isNotEmpty) l10n.spotlightStudiosCount(studios.length),
    ].join(' · ');

    final tags = item.backdropImageTags;
    final String? imageUrl;
    if (tags.length > 1) {
      imageUrl = _imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: 960,
        index: 1,
        tag: tags[1],
      );
    } else {
      imageUrl = fallbackImageUrl;
    }

    return SpotlightCardSpec(
      id: 'people',
      title: l10n.spotlightCastCrewStudios,
      subtitle: subtitle,
      imageUrl: imageUrl ?? fallbackImageUrl,
      icon: Icons.people_outline,
      sections: [
        if (cast.isNotEmpty) _peopleSection(l10n.castMembers, cast),
        if (crew.isNotEmpty) _peopleSection(l10n.crewSection, crew),
        if (studios.isNotEmpty) _studiosSection(studios),
      ],
    );
  }

  SpotlightCardSpec? _chaptersExtrasCard() {
    final chapters = _shows(DetailSection.chapters)
        ? item.chapters
        : const <Map<String, dynamic>>[];
    if (_shows(DetailSection.extras)) vm.pickSeason(vm.nextUpSeason);
    final extras = _shows(DetailSection.extras)
        ? vm.extras
        : const <AggregatedItem>[];
    if (chapters.isEmpty && extras.isEmpty) return null;

    final subtitle = [
      if (chapters.isNotEmpty) l10n.spotlightChaptersCount(chapters.length),
      if (extras.isNotEmpty) l10n.spotlightExtrasCount(extras.length),
    ].join(' · ');

    return SpotlightCardSpec(
      id: 'chapters_extras',
      title: l10n.spotlightChaptersExtras,
      subtitle: subtitle,
      imageUrl:
          (chapters.isNotEmpty ? _firstChapterImage() : null) ??
          (extras.isNotEmpty
              ? spotlightLandscapeImageUrl(
                  _imageApi,
                  extras.first,
                  fallbackUrl: fallbackImageUrl,
                )
              : null) ??
          fallbackImageUrl,
      icon: Icons.video_library_outlined,
      sections: [
        if (chapters.isNotEmpty)
          SpotlightModalSection(
            title: l10n.chapters,
            count: chapters.length,
            builder: (context, firstFocusNode) => SpotlightChaptersGridSection(
              item: item,
              imageApi: _imageApi,
              firstFocusNode: firstFocusNode,
              onChapterTap: actions.playFromChapter,
            ),
          ),
        for (final group in groupExtras(extras, l10n))
          _mediaSection(
            group.label,
            group.items,
            aspectRatio: 16 / 9,
            landscapeCells: true,
            onTap: actions.playExtra,
          ),
      ],
    );
  }

  SpotlightCardSpec? _fileDetailsCard() {
    if (!_shows(DetailSection.mediaInfo)) return null;
    final mediaSource = selectedMediaSourceForItem(item, selectedMediaSourceId);
    if (mediaSource == null) return null;

    final formattedSize =
        formatMediaSourceSize(mediaSource['Size'] as int? ?? 0);
    final String container =
        mediaSource['Container']?.toString().toUpperCase() ?? '';

    final subtitle = [
      if (container.isNotEmpty) container,
      ?formattedSize,
    ].join(' · ');

    final imageUrl = _fileDetailsImage();

    return SpotlightCardSpec(
      id: 'file_details',
      title: l10n.spotlightFileDetails,
      modalTitle: l10n.fileInformation,
      subtitle: subtitle.isNotEmpty ? subtitle : l10n.details,
      imageUrl: imageUrl,
      icon: Icons.info_outline,
      sections: [
        SpotlightModalSection(
          builder: (context, firstFocusNode) => SpotlightFileDetailsSection(
            item: item,
            mediaSource: mediaSource,
            vm: vm,
            prefs: prefs,
            firstFocusNode: firstFocusNode,
          ),
        ),
      ],
    );
  }

  /// The item's studios, or none when the viewer hid them.
  List<Map<String, dynamic>> get _studios => _shows(DetailSection.studios)
      ? item.studios
      : const <Map<String, dynamic>>[];

  SpotlightModalSection _studiosSection(List<Map<String, dynamic>> studios) {
    return SpotlightModalSection(
      title: l10n.studios,
      count: studios.length,
      builder: (context, firstFocusNode) => SpotlightStudiosGridSection(
        studios: studios,
        logoIndex: studioLogoIndex(tmdbStudios),
        firstFocusNode: firstFocusNode,
        onStudioTap: actions.openStudio,
      ),
    );
  }

  SpotlightModalSection _seerrSection(
    String title,
    List<SeerrDiscoverItem> items, {
    bool showCredit = false,
  }) {
    return SpotlightModalSection(
      title: title,
      count: items.length,
      builder: (context, firstFocusNode) => SpotlightSeerrGridSection(
        items: items,
        prefs: prefs,
        firstFocusNode: firstFocusNode,
        showCredit: showCredit,
        onItemTap: actions.openSeerrItem,
      ),
    );
  }

  /// What Seerr knows about a title the library doesn't have: what it is filed
  /// under, the facts behind it, and the collection it belongs to.
  ///
  /// It gets a card rather than a place in the hero because inline content
  /// above the action row has no d-pad path into it.
  SpotlightCardSpec? _seerrDetailsCard() {
    final state = _seerrState;
    if (state == null) return null;

    final pieces = _seerrPieces;
    final collection = pieces.collection ? state.movie?.collection : null;
    if (_seerrTagCount == 0 &&
        _seerrFactCount == 0 &&
        !pieces.streaming &&
        collection == null) {
      return null;
    }

    return SpotlightCardSpec(
      id: 'seerr_details',
      title: l10n.details,
      subtitle: _seerrFactsSubtitle,
      imageUrl: fallbackImageUrl,
      icon: Icons.info_outline,
      sections: [
        // The modal hands its opening d-pad focus to the first section that
        // can take it. That's the chips, or the banner once the chips are
        // hidden, since the stats in between have nothing to focus.
        if (_seerrTagCount > 0) _seerrTagsSection(state),
        for (final part in SeerrFacts.shown(pieces, const {
          SeerrFactsPart.facts,
          SeerrFactsPart.streaming,
        }))
          if (part != SeerrFactsPart.facts || _seerrFactCount > 0)
            _seerrFactSection(state, part),
        if (collection != null)
          SpotlightModalSection(
            builder: (context, firstFocusNode) => SeerrCollectionBanner(
              collection: collection,
              focusNode: firstFocusNode,
              onOpen: () =>
                  actions.openSeerrCollection(collection.id.toString()),
            ),
          ),
      ],
    );
  }

  String get _seerrFactsSubtitle {
    final counted = [
      if (_seerrFactCount > 0) l10n.spotlightFactsCount(_seerrFactCount),
      if (_seerrTagCount > 0) l10n.spotlightTagsCount(_seerrTagCount),
    ];
    if (counted.isNotEmpty) return counted.join(' · ');
    // The card can show for its streaming services alone.
    if (_seerrPieces.streaming) return l10n.streaming;
    return '';
  }

  /// What Seerr files a title under. A tap closes the card before Seerr's
  /// browse opens.
  SpotlightModalSection _seerrTagsSection(SeerrMediaDetailState state) =>
      SpotlightModalSection(
        title: l10n.genresAndTags,
        count: _seerrTagCount,
        builder: (context, firstFocusNode) => SeerrTagsContent(
          state: state,
          firstFocusNode: firstFocusNode,
          onTagTap: actions.openSeerrBrowse,
        ),
      );

  SpotlightModalSection _seerrFactSection(
    SeerrMediaDetailState state,
    SeerrFactsPart part,
  ) => SpotlightModalSection(
    focusable: false,
    builder: (context, _) =>
        SeerrFacts(state: state, pieces: _seerrPieces, parts: {part}),
  );

  SpotlightCardSpec? _similarCard() {
    final similar = _shows(DetailSection.moreLikeThis)
        ? vm.similar
        : const <AggregatedItem>[];
    final seerrState = _seerrState;
    final pieces = _seerrPieces;
    final seerrRecommendations = pieces.recommendations
        ? seerrState!.recommendations
        : const <SeerrDiscoverItem>[];
    final seerrSimilar = pieces.similarItems;
    // What Seerr knows about the title itself, ahead of the lists. A
    // Seerr-only title carries these on its own Details card, so folding
    // them in here too would show them twice.
    final facts = !vm.isSeerrOnly && seerrState != null
        ? SeerrFacts.shown(pieces)
        : const <SeerrFactsPart>{};
    final titleCount =
        similar.length + seerrRecommendations.length + seerrSimilar.length;
    if (titleCount == 0 && facts.isEmpty) return null;
    final imageUrl = similar.isNotEmpty
        ? spotlightLandscapeImageUrl(
            _imageApi,
            similar.first,
            fallbackUrl: fallbackImageUrl,
          )
        : (_firstSeerrBackdrop(
                seerrRecommendations.isNotEmpty
                    ? seerrRecommendations
                    : seerrSimilar,
              ) ??
            fallbackImageUrl);
    // Named for where the list actually came from. The recommendation source
    // preference only applies to movies and series, and even then the view
    // model falls back to Jellyfin's own similar items when the chosen
    // source has nothing, so the preference alone would mislabel those.
    final librarySectionTitle = switch (vm.similarSource) {
      SimilarSource.jellyfin => l10n.similar,
      SimilarSource.moonfin => l10n.recommendationSystemMoonfin,
      SimilarSource.tmdb => l10n.recommendationSystemTmdb,
    };
    // With every list hidden, Seerr's facts are all that's left.
    final factsOnly = titleCount == 0;
    return SpotlightCardSpec(
      id: 'similar',
      title: factsOnly ? l10n.details : l10n.recommendations,
      subtitle: factsOnly
          ? _seerrFactsSubtitle
          : l10n.spotlightTitlesCount(titleCount),
      imageUrl: imageUrl ?? fallbackImageUrl,
      icon: factsOnly ? Icons.info_outline : Icons.auto_awesome_outlined,
      sections: [
        for (final part in facts)
          if (part == SeerrFactsPart.tags)
            _seerrTagsSection(seerrState!)
          else
            _seerrFactSection(seerrState!, part),
        if (similar.isNotEmpty) _mediaSection(librarySectionTitle, similar),
        if (seerrRecommendations.isNotEmpty)
          _seerrSection(
            seerrBrand(l10n.spotlightRecommendationsSeerr),
            seerrRecommendations,
          ),
        if (seerrSimilar.isNotEmpty)
          _seerrSection(
            similar.isEmpty ? l10n.similar : seerrBrand(l10n.spotlightSimilarSeerr),
            seerrSimilar,
          ),
      ],
    );
  }

  SpotlightCardSpec? _reviewsCard() {
    if (!_shows(DetailSection.reviews)) return null;
    final reviews = vm.reviews;
    if (reviews.isEmpty) return null;
    return SpotlightCardSpec(
      id: 'reviews',
      title: l10n.reviews,
      subtitle: l10n.spotlightReviewsCount(reviews.length),
      imageUrl: fallbackImageUrl,
      icon: Icons.rate_review_outlined,
      sections: [
        SpotlightModalSection(
          builder: (context, firstFocusNode) => DetailReviewsGrid(
            reviews: reviews,
            firstFocusNode: firstFocusNode,
          ),
        ),
      ],
    );
  }

  SpotlightCardSpec? _collectionsCard() {
    if (!_shows(DetailSection.collections)) return null;
    final collections = vm.parentCollections;
    if (collections.isEmpty) return null;
    final imageUrl = _firstCollectionImage(collections) ?? fallbackImageUrl;
    final showMissing = vm.showsMissingCollectionItems(prefs);
    return SpotlightCardSpec(
      id: 'collections',
      title: l10n.spotlightCollectionsCard,
      subtitle: l10n.spotlightCollectionsCount(collections.length),
      imageUrl: imageUrl,
      icon: Icons.collections_bookmark_outlined,
      sections: [
        for (final collection in collections)
          _mediaSection(collection.name, [
            collection.boxSetItem,
            ...(showMissing ? collection.itemsWithMissing : collection.items),
          ]),
      ],
    );
  }

  SpotlightCardSpec? _seasonsCard() {
    final seasons = vm.seasons;
    if (seasons.isEmpty) return null;
    final episodeCount = vm.seriesEpisodes.isNotEmpty
        ? vm.seriesEpisodes.length
        : (item.recursiveItemCount ?? 0);
    final subtitle = [
      l10n.spotlightSeasonsCount(seasons.length),
      if (episodeCount > 0) l10n.spotlightEpisodesCount(episodeCount),
    ].join(' · ');
    final modalTitle =
        item.name.trim().isNotEmpty ? item.name.trim() : l10n.seasons;
    return SpotlightCardSpec(
      id: 'seasons',
      title: l10n.seasons,
      modalTitle: modalTitle,
      subtitle: subtitle,
      imageUrl:
          _firstEpisodeThumb([
            if (vm.nextUp != null) vm.nextUp!,
            ...vm.seriesEpisodes,
          ]) ??
          fallbackImageUrl,
      icon: Icons.video_collection_outlined,
      sections: [
        _mediaSection(
          l10n.seasons,
          seasons,
          seerrSeasonStatus: seerrItemSeasonStatus(vm),
        ),
      ],
    );
  }

  SpotlightCardSpec? _seasonEpisodesCard() {
    final episodes = vm.episodes;
    if (episodes.isEmpty) return null;
    final series = item.seriesName?.trim();
    final modalTitle = (series != null && series.isNotEmpty)
        ? '$series - ${item.name}'
        : item.name;
    return SpotlightCardSpec(
      id: 'episodes',
      title: l10n.episodes,
      modalTitle: modalTitle,
      subtitle: l10n.spotlightEpisodesCount(episodes.length),
      imageUrl: _firstEpisodeThumb(episodes) ?? fallbackImageUrl,
      icon: Icons.video_collection_outlined,
      sections: [
        _mediaSection(
          l10n.episodes,
          episodes,
          aspectRatio: 16 / 9,
          landscapeCells: true,
        ),
      ],
    );
  }

  SpotlightCardSpec? _episodeMoreEpisodesCard() {
    // Checked ahead of the load, so a hidden card doesn't fetch every season.
    if (!_shows(DetailSection.moreEpisodes)) return null;
    if (item.seriesId != null && !vm.seriesEpisodesLoaded) {
      vm.loadAllSeriesEpisodes();
    }
    final allEpisodes = vm.seriesEpisodes;
    final episodes = allEpisodes.isNotEmpty ? allEpisodes : vm.episodes;
    if (episodes.isEmpty) return null;

    final defaultSeason =
        allEpisodes.isNotEmpty ? 0 : (item.parentIndexNumber ?? 1);
    final sorted = [...episodes]..sort((a, b) {
      final sa = a.parentIndexNumber ?? defaultSeason;
      final sb = b.parentIndexNumber ?? defaultSeason;
      if (sa != sb) return sa.compareTo(sb);
      final ea = a.indexNumber ?? 0;
      final eb = b.indexNumber ?? 0;
      if (ea != eb) return ea.compareTo(eb);
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });

    final Map<int, List<AggregatedItem>> seasonGroups = {};
    for (final ep in sorted) {
      final s = ep.parentIndexNumber ?? defaultSeason;
      seasonGroups.putIfAbsent(s, () => []).add(ep);
    }

    final currentSeasonNumber = item.parentIndexNumber;
    final sections = <SpotlightModalSection>[];
    for (final entry in seasonGroups.entries) {
      final seasonNum = entry.key;
      final seasonEpisodes = entry.value;
      final isCurrent = currentSeasonNumber != null
          ? seasonNum == currentSeasonNumber
          : seasonEpisodes.any(
              (e) =>
                  e.id == item.id ||
                  (item.seasonId != null && e.seasonId == item.seasonId),
            );
      final seasonTitle = seasonNum == 0
          ? l10n.specials
          : l10n.seasonNumber(seasonNum);
      sections.add(
        SpotlightModalSection(
          id: 'season_$seasonNum',
          title: seasonTitle,
          count: seasonEpisodes.length,
          collapsible: true,
          initiallyExpanded: isCurrent,
          builder: (context, firstFocusNode) => SpotlightMediaGridSection(
            items: seasonEpisodes,
            imageApi: _imageApi,
            prefs: prefs,
            aspectRatio: 16 / 9,
            landscapeCells: true,
            firstFocusNode: firstFocusNode,
            onItemTap: actions.openItem,
            currentItemId: item.id,
          ),
        ),
      );
    }

    final subtitle = seasonGroups.length > 1
        ? [
            l10n.spotlightSeasonsCount(seasonGroups.length),
            l10n.spotlightEpisodesCount(episodes.length),
          ].join(' · ')
        : l10n.spotlightEpisodesCount(episodes.length);

    return SpotlightCardSpec(
      id: 'episodes',
      title: l10n.spotlightMoreEpisodes,
      modalTitle: l10n.spotlightMoreEpisodes,
      subtitle: subtitle,
      imageUrl: _firstEpisodeThumb(episodes) ?? fallbackImageUrl,
      icon: Icons.video_collection_outlined,
      sections: sections,
    );
  }

  SpotlightCardSpec? _tracksCard() {
    final tracks = vm.tracks;
    if (tracks.isEmpty) return null;
    var totalMs = 0;
    for (final t in tracks) {
      totalMs += t.runtime?.inMilliseconds ?? 0;
    }
    final durationLabel = formatRuntimeShort(Duration(milliseconds: totalMs));
    return SpotlightCardSpec(
      id: 'tracks',
      title: l10n.trackList,
      subtitle: [
        l10n.spotlightTracksCount(tracks.length),
        if (totalMs > 0) durationLabel,
      ].join(' · '),
      imageUrl: spotlightItemImageUrl(_imageApi, item) ?? fallbackImageUrl,
      icon: Icons.queue_music,
      sections: [
        SpotlightModalSection(
          title: l10n.trackList,
          count: tracks.length,
          builder: (context, firstFocusNode) => DetailTrackList(
            tracks: tracks,
            imageApi: _imageApi,
            isAudiobook: item.type == 'AudioBook' || item.type == 'Book',
            groupByDisc: item.type == 'MusicAlbum',
            getFocusNode: actions.trackFocusNode,
            onPlayTrack: actions.playTrack,
            onPlayTrackFromStart: (index) =>
                actions.playTrack(index, fromStart: true),
          ),
        ),
      ],
    );
  }

  SpotlightCardSpec? _playlistCard() {
    final tracks = vm.tracks;
    if (tracks.isEmpty) return null;
    final canManage = vm.canManagePlaylistTracks;
    return SpotlightCardSpec(
      id: 'playlist',
      title: l10n.playlist,
      subtitle: l10n.spotlightItemsCount(tracks.length),
      imageUrl:
          spotlightItemImageUrl(_imageApi, tracks.first) ?? fallbackImageUrl,
      icon: Icons.playlist_play,
      sections: [
        SpotlightModalSection(
          title: l10n.playlist,
          count: tracks.length,
          builder: (context, firstFocusNode) => DetailTrackList(
            tracks: tracks,
            imageApi: _imageApi,
            isPlaylist: true,
            showAlbum: true,
            getFocusNode: actions.trackFocusNode,
            onPlayTrack: actions.playTrack,
            onPlayTrackFromStart: (index) =>
                actions.playTrack(index, fromStart: true),
            reorderable: canManage,
            onReorder: canManage
                ? (oldIndex, newIndex) => vm.reorderPlaylistTrack(
                    oldIndex,
                    newIndex > oldIndex ? newIndex - 1 : newIndex,
                  )
                : null,
            onRemoveFromPlaylist: canManage
                ? (track) => vm.removeTrackFromPlaylist(track)
                : null,
            onMoveUp: canManage
                ? (index) => vm.reorderPlaylistTrack(index, index - 1)
                : null,
            onMoveDown: canManage
                ? (index) => vm.reorderPlaylistTrack(index, index + 1)
                : null,
          ),
        ),
      ],
    );
  }

  SpotlightCardSpec? _albumsCard() {
    final albums = vm.albums;
    if (albums.isEmpty) return null;
    final title = artistAlbumsTitle(l10n, albums);
    return SpotlightCardSpec(
      id: 'albums',
      title: title,
      subtitle: artistAlbumsCount(l10n, albums),
      imageUrl:
          spotlightItemImageUrl(_imageApi, albums.first) ?? fallbackImageUrl,
      icon: Icons.album_outlined,
      sections: [_mediaSection(title, albums, aspectRatio: 1.0)],
    );
  }

  /// The page picks these once and passes them down so they hold still, and
  /// picking here covers a build that runs before it has an item to pick from.
  late final Map<String, String?> _personCardBackdrops =
      personCardBackdrops?.isNotEmpty == true
      ? personCardBackdrops!
      : personCardBackdropsFor(
          local: collectPersonLocalBackdrops(vm),
          appearances: collectPersonSeerrBackdrops(seerrAppearances),
          crew: collectPersonSeerrBackdrops(seerrCrewCredits),
          mainBackdropKey: mainBackdropKey,
        );

  SpotlightCardSpec? _personFilmographyCard() {
    final movies = _sortJellyfin(vm.filmographyMovies);
    final series = _sortJellyfin(vm.filmographySeries);
    final other = _sortJellyfin(vm.filmography);
    final hasLibrary = movies.isNotEmpty || series.isNotEmpty;
    if (!hasLibrary && other.isEmpty) {
      return null;
    }
    final subtitle = [
      if (movies.isNotEmpty) l10n.spotlightMoviesCount(movies.length),
      if (series.isNotEmpty) l10n.spotlightShowsCount(series.length),
      if (!hasLibrary && other.isNotEmpty)
        l10n.spotlightItemsCount(other.length),
    ].join(' · ');

    final imageUrl = _personCardBackdrops['filmography'] ??
        _firstItemLandscape(movies) ??
        _firstItemLandscape(series) ??
        (other.isNotEmpty ? _firstItemLandscape(other) : null) ??
        fallbackImageUrl;

    return SpotlightCardSpec(
      id: 'filmography',
      title: l10n.spotlightFilmography,
      subtitle: subtitle,
      imageUrl: imageUrl,
      icon: Icons.movie_outlined,
      sections: [
        if (movies.isNotEmpty) _mediaSection(l10n.movies, movies),
        if (series.isNotEmpty) _mediaSection(l10n.series, series),
        if (!hasLibrary && other.isNotEmpty)
          _mediaSection(l10n.spotlightFilmography, other, creditLabels: true),
      ],
    );
  }

  SpotlightCardSpec? _personAppearancesCard() {
    if (!_shows(DetailSection.seerrPersonAppearances)) return null;
    final items = arrangeSeerrCredits(seerrAppearances, prefs, isCrew: false);
    if (items.isEmpty) return null;

    final imageUrl = _personCardBackdrops['appearances'] ??
        _firstSeerrPoster(items) ??
        fallbackImageUrl;

    return SpotlightCardSpec(
      id: 'appearances',
      title: seerrBrand(l10n.appearancesSeerr),
      subtitle: l10n.spotlightItemsCount(items.length),
      imageUrl: imageUrl,
      icon: Icons.star_outline,
      sections: [
        _seerrSection(
          seerrBrand(l10n.appearancesSeerr),
          items,
          showCredit: true,
        ),
      ],
    );
  }

  SpotlightCardSpec? _personCrewCard() {
    if (!_shows(DetailSection.seerrPersonCrew)) return null;
    final items = arrangeSeerrCredits(seerrCrewCredits, prefs, isCrew: true);
    if (items.isEmpty) return null;

    final imageUrl = _personCardBackdrops['crew'] ??
        _firstSeerrPoster(items) ??
        fallbackImageUrl;

    return SpotlightCardSpec(
      id: 'crew',
      title: seerrBrand(l10n.crewContributionsSeerr),
      subtitle: l10n.spotlightItemsCount(items.length),
      imageUrl: imageUrl,
      icon: Icons.movie_creation_outlined,
      sections: [
        _seerrSection(
          seerrBrand(l10n.crewContributionsSeerr),
          items,
          showCredit: true,
        ),
      ],
    );
  }

  String? _firstSeerrPoster(List<SeerrDiscoverItem> items) {
    for (final item in items) {
      final url = spotlightSeerrPosterUrl(item.posterPath);
      if (url != null) return url;
    }
    return null;
  }

  SpotlightCardSpec? _booksCard() {
    final books = vm.seriesBooks;
    if (books.isEmpty) return null;
    return SpotlightCardSpec(
      id: 'books',
      title: l10n.books,
      subtitle: l10n.spotlightTitlesCount(books.length),
      imageUrl:
          spotlightLandscapeImageUrl(
            _imageApi,
            item,
            fallbackUrl: fallbackImageUrl,
          ) ??
          spotlightLandscapeImageUrl(
            _imageApi,
            books[0],
            fallbackUrl: fallbackImageUrl,
          ) ??
          fallbackImageUrl ??
          _firstItemLandscape(books),
      icon: Icons.book,
      sections: [
        _mediaSection(l10n.books, books),
      ],
    );
  }

  SpotlightCardSpec? _boxSetItemsCard() {
    final groups = collectionGroups(vm, prefs, l10n);
    if (groups.isEmpty) return null;
    final items = [for (final (_, _, items) in groups) ...items];
    int count(String group) =>
        groups.where((entry) => entry.$1 == group).firstOrNull?.$3.length ?? 0;
    final movies = count('movies');
    final series = count('series');
    final subtitle = [
      if (movies > 0) l10n.spotlightMoviesCount(movies),
      if (series > 0) l10n.spotlightShowsCount(series),
      if (movies == 0 && series == 0) l10n.spotlightItemsCount(items.length),
    ].join(' · ');
    return SpotlightCardSpec(
      id: 'boxset_items',
      title: l10n.spotlightMoviesAndShows,
      subtitle: subtitle,
      imageUrl:
          spotlightLandscapeImageUrl(
            _imageApi,
            item,
            fallbackUrl: fallbackImageUrl,
          ) ??
          fallbackImageUrl ??
          _firstItemLandscape(vm.collectionItems) ??
          _firstItemLandscape(items),
      icon: Icons.collections_bookmark_outlined,
      sections: collectionTitleSections(
        [
          for (final (id, title, items) in groups)
            (id, id == 'other' ? l10n.spotlightMoviesAndShows : title, items),
        ],
        imageApi: _imageApi,
        prefs: prefs,
        collection: actions.collection,
        onItemTap: actions.openItem,
      ),
    );
  }

  SpotlightCardSpec? _boxSetPeopleCard() {
    // Aggregate the people of every item in the collection, deduped by id,
    // actors ahead of crew.
    final cast = <String, Map<String, dynamic>>{};
    final crew = <String, Map<String, dynamic>>{};
    final showCast = _shows(DetailSection.cast);
    final showCrew = _shows(DetailSection.crew);
    for (final child in vm.collectionItems) {
      final people = child.rawData['People'] as List?;
      if (people == null) continue;
      for (final p in people) {
        if (p is! Map) continue;
        final person = Map<String, dynamic>.from(p);
        final id =
            person['Id']?.toString() ?? person['Name']?.toString() ?? '';
        if (id.isEmpty) continue;
        if (person['Type']?.toString() == 'Actor') {
          if (showCast) cast.putIfAbsent(id, () => person);
        } else if (showCrew) {
          crew.putIfAbsent(id, () => person);
        }
      }
    }
    final studios = _studios;
    if (cast.isEmpty && crew.isEmpty && studios.isEmpty) return null;
    final peopleCount = {...cast.keys, ...crew.keys}.length;
    return SpotlightCardSpec(
      id: 'people',
      title: l10n.spotlightCastCrewStudios,
      subtitle: [
        if (peopleCount > 0) l10n.spotlightPeopleCount(peopleCount),
        if (studios.isNotEmpty) l10n.spotlightStudiosCount(studios.length),
      ].join(' · '),
      imageUrl: fallbackImageUrl,
      icon: Icons.people_outline,
      sections: [
        if (cast.isNotEmpty)
          _peopleSection(l10n.castMembers, cast.values.toList()),
        if (crew.isNotEmpty)
          _peopleSection(l10n.crewSection, crew.values.toList()),
        if (studios.isNotEmpty) _studiosSection(studios),
      ],
    );
  }

  SpotlightCardSpec? _boxSetPlaylistOrderCard() {
    if (!_shows(DetailSection.playlistOrder)) return null;
    final hasPlaylistItems = vm.playlistItems.isNotEmpty;
    final tracks = vm.collectionPlaylistItems;
    final collectionImageUrl =
        spotlightLandscapeImageUrl(
          _imageApi,
          item,
          fallbackUrl: fallbackImageUrl,
        ) ??
        fallbackImageUrl;
    final trackImageUrls = tracks
        .map((t) => spotlightLandscapeImageUrl(_imageApi, t))
        .whereType<String>();

    return SpotlightCardSpec(
      id: 'playlist_order',
      title: l10n.spotlightPlaylistOrder,
      subtitle: l10n.spotlightItemsCount(tracks.length),
      // Prefers art that differs from the Movies & Shows card beside it.
      imageUrl:
          trackImageUrls.where((url) => url != collectionImageUrl).firstOrNull ??
          trackImageUrls.firstOrNull ??
          fallbackImageUrl,
      icon: Icons.format_list_numbered,
      sections: [
        SpotlightModalSection(
          title: l10n.spotlightPlaylistOrder,
          count: tracks.length,
          headerActionBuilder: (context) {
            final firstTrackId = tracks.firstOrNull?.id;
            return Focus(
              canRequestFocus: false,
              onKeyEvent: (_, event) {
                if (firstTrackId != null &&
                    event is KeyDownEvent &&
                    event.logicalKey.isDownKey) {
                  actions.trackFocusNode(firstTrackId).requestFocus();
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
              child: InkWell(
                canRequestFocus: false,
                onTap: () => showCollectionSortDialog(context, vm: vm),
                borderRadius: AppRadius.circular(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FocusableToolbarButton(
                      icon: Icons.sort_rounded,
                      focusNode: actions.collectionSortFocusNode,
                      size: 30,
                      iconSize: 18,
                      tooltip: l10n.playlistSortOptions,
                      onTap: () => showCollectionSortDialog(context, vm: vm),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.sortCurrent(
                        getCollectionSortLabel(vm.collectionSort, l10n),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            );
          },
          builder: (context, firstFocusNode) {
            if (vm.playlistSortRefreshing ||
                (vm.playlistIndexBuilding && !hasPlaylistItems)) {
              return const Center(child: CircularProgressIndicator());
            }
            return DetailTrackList(
              tracks: tracks,
              imageApi: _imageApi,
              isPlaylist: true,
              showAlbum: true,
              getFocusNode: actions.trackFocusNode,
              onPlayTrack: (index) => hasPlaylistItems
                  ? actions.playPlaylistTrack(index)
                  : actions.openItem(tracks[index]),
              onPlayTrackFromStart: hasPlaylistItems
                  ? (index) => actions.playPlaylistTrack(index, fromStart: true)
                  : null,
              reorderable: hasPlaylistItems && vm.collectionSort == CollectionSortOption.custom,
              onReorder: hasPlaylistItems
                  ? (oldIndex, newIndex) {
                      var target = newIndex;
                      if (target > oldIndex) {
                        target -= 1;
                      }
                      vm.reorderCollectionPlaylistItem(oldIndex, target);
                    }
                  : null,
              onMoveUp: hasPlaylistItems
                  ? (index) =>
                      vm.reorderCollectionPlaylistItem(index, index - 1)
                  : null,
              onMoveDown: hasPlaylistItems
                  ? (index) =>
                      vm.reorderCollectionPlaylistItem(index, index + 1)
                  : null,
              onFirstTrackUp: () => actions.collectionSortFocusNode?.requestFocus(),
            );
          },
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Card imagery

  String? _firstItemLandscape(List<AggregatedItem> items) {
    for (final child in items) {
      final url = spotlightLandscapeImageUrl(_imageApi, child);
      if (url != null) return url;
    }
    return null;
  }

  String? _firstSeerrBackdrop(List<SeerrDiscoverItem> items) {
    for (final item in items) {
      final url = spotlightSeerrBackdropUrl(item.backdropPath);
      if (url != null) return url;
    }
    return null;
  }

  String? _firstCollectionImage(List<ParentCollection> collections) {
    for (final col in collections) {
      for (final child in col.items) {
        final url = spotlightLandscapeImageUrl(_imageApi, child);
        if (url != null) return url;
      }
    }
    return null;
  }

  String? _firstChapterImage() {
    final chapters = item.chapters;
    for (var i = 0; i < chapters.length; i++) {
      final chapter = chapters[i];
      final tag = chapter['ImageTag'] as String?;
      if (tag != null) {
        return _imageApi.getChapterImageUrl(
          item.id,
          index: i,
          maxWidth: 480,
          tag: tag,
        );
      }
    }
    return null;
  }

  String? _firstEpisodeThumb(List<AggregatedItem> episodes) {
    for (final episode in episodes) {
      final url = spotlightItemImageUrl(_imageApi, episode);
      if (url != null) return url;
    }
    return null;
  }

  String? _fileDetailsImage() {
    final tags = item.backdropImageTags;
    if (tags.length > 2) {
      return _imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: 960,
        index: 2,
        tag: tags[2],
      );
    }
    if (tags.length == 2) {
      final seerrState = seerrItemTabState(vm);
      final seerrBackdrop = spotlightSeerrBackdropUrl(
        seerrState?.movie?.backdropPath ?? seerrState?.tv?.backdropPath,
      );
      if (seerrBackdrop != null) return seerrBackdrop;
      return _imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: 960,
        index: 1,
        tag: tags[1],
      );
    }
    if (item.parentBackdropItemId != null &&
        item.parentBackdropImageTags.isNotEmpty) {
      final pTags = item.parentBackdropImageTags;
      final idx = pTags.length > 2 ? 2 : (pTags.length > 1 ? 1 : 0);
      return _imageApi.getBackdropImageUrl(
        item.parentBackdropItemId!,
        maxWidth: 960,
        index: idx,
        tag: pTags[idx],
      );
    }
    if (item.thumbImageTag != null) {
      return _imageApi.getThumbImageUrl(
        item.id,
        maxWidth: 960,
        tag: item.thumbImageTag,
      );
    }
    final seerrState = seerrItemTabState(vm);
    final seerrBackdrop = spotlightSeerrBackdropUrl(
      seerrState?.movie?.backdropPath ?? seerrState?.tv?.backdropPath,
    );
    if (seerrBackdrop != null) return seerrBackdrop;

    return fallbackImageUrl;
  }
}
