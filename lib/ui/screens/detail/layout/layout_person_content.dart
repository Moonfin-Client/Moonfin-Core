import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/seerr_preferences.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/overview_text.dart';
import '../../../../util/seerr_credits.dart';
import '../../../widgets/horizontal_scroll_section.dart';
import '../detail_layout_metrics.dart';
import '../detail_page.dart';
import '../item_detail_screen.dart';
import '../marquee/marquee_person.dart';
import '../person_links_row.dart';
import 'layout_detail_content.dart';

/// A person's page laid out by the theme's person tree: who they are, the
/// library's titles they're in, and what Seerr knows they worked on.
class LayoutPersonContent extends LayoutDetailContent {
  const LayoutPersonContent({
    super.key,
    required super.root,
    required super.viewModel,
    required super.prefs,
    required super.backdropUrl,
    required super.onSelectedMediaSourceChanged,
    super.initialFocusNode,
    required super.actionsExpanded,
    required super.onActionsExpandedChanged,
    super.onToggleNavbar,
    super.onCollapseBiography,
  });

  @override
  State<LayoutPersonContent> createState() => _LayoutPersonContentState();
}

class _LayoutPersonContentState extends LayoutPageState<LayoutPersonContent> {
  @override
  Widget build(BuildContext context) {
    final item = widget.viewModel.item;
    if (item == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final landscape = detailUsesLandscapeLayout(context);
    final sections = DetailSectionVisibility.of(widget.prefs);
    final placed = widget.root.blockIds;
    // Favorite's row carries the links, and someone only in Seerr gets the
    // links alone, since no app gives them a button.
    final inLibrary = !item.id.startsWith('tmdb:');
    final linksNode = pageNode('person-links');
    final linksRow = PersonLinksRow(
      item: item,
      accounts: widget.viewModel.personAccounts,
      alignment: WrapAlignment.start,
      firstFocusNode: linksNode,
    );
    final linksAlone = !inLibrary && linksRow.links.isNotEmpty;

    final overview = detailBiography(item, sections);
    final line = marqueePersonLine(
      item,
      l10n,
      locale: Localizations.localeOf(context).toString(),
      birthplace: sections.shows(DetailSection.birthplace),
    );

    final focusable = <String, List<DetailPageSection>>{
      'filmography': _filmography(sections, l10n),
      'appearances': [?_seerrRow(sections, l10n, crew: false)],
      'crew': [?_seerrRow(sections, l10n, crew: true)],
    }..removeWhere((_, s) => s.isEmpty);

    final blocks = <String, Widget>{
      if (placed.contains('backdrop'))
        'backdrop': placedBackdrop(item, landscape),
      if (placed.contains('poster')) 'poster': poster(item, landscape),
      'title': brandingFor(item, landscape: landscape, sections: sections),
      if (line != null)
        'info': Text(
          line,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColorScheme.onBackground.withValues(alpha: 0.82),
          ),
        ),
      if (overview != null)
        'overview': focusBlock(
          'overview',
          Align(
            alignment: AlignmentDirectional.topStart,
            child: stageOverview(
              overview,
              landscape: landscape,
              onArrowLeft: () =>
                  leaveBlock('overview', TraversalDirection.left),
              onArrowRight: () =>
                  leaveBlock('overview', TraversalDirection.right),
            ),
          ),
        ),
      if (inLibrary)
        'actions': focusBlock('actions', actions(landscape))
      else if (linksAlone)
        'actions': focusBlock('actions', linksRow),
      ...sectionBlocks(focusable, landscape),
    };
    final stops = {
      if (inLibrary) 'actions': [?widget.initialFocusNode],
      if (linksAlone) 'actions': [linksNode],
      if (overview != null) 'overview': [pageNode('overview')],
      ...sectionStops(focusable),
    };
    focusFirstStopWithoutButtons(stops);

    return treePage(item, blocks, stops, landscape: landscape);
  }

  /// The library's titles the person is in, a row for each kind.
  List<DetailPageSection> _filmography(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final vm = widget.viewModel;
    final sort = widget.prefs.get(UserPreferences.personPageSortOption);
    List<AggregatedItem> sorted(List<AggregatedItem> list) =>
        sortJellyfinFilmography(list, sort);

    final series = vm.filmographySeries;
    final shows = {for (final s in series) s.id};
    final guest = sections.shows(DetailSection.guestAppearances)
        ? vm.filmographyEpisodes
              .where((e) => !shows.contains(e.seriesId))
              .toList()
        : const <AggregatedItem>[];
    final musicVideos = sections.shows(DetailSection.musicVideos)
        ? vm.filmographyMusicVideos
        : const <AggregatedItem>[];

    DetailPageSection row(String id, String title, List<AggregatedItem> items) {
      final node = pageNode(id);
      return DetailPageSection(
        node: node,
        child: HorizontalScrollSection(
          title: sectionTitle(title),
          titleStyle: sectionTitleStyle,
          contentSpacing: detailRowHeadingGap,
          builder: (context, controller) => FilmographyRow(
            items: items,
            imageApi: vm.imageApi,
            prefs: widget.prefs,
            scrollController: controller,
            firstFocusNode: node,
            onItemKeyEvent: rowKeys(node, items.length),
          ),
        ),
      );
    }

    return [
      for (final (id, title, items) in [
        ('person-movies', l10n.movies, vm.filmographyMovies),
        ('person-series', l10n.series, series),
        ('person-guest', l10n.guestAppearances, guest),
        ('person-music-videos', l10n.musicVideos, musicVideos),
      ])
        if (items.isNotEmpty) row(id, title, sorted(items)),
    ];
  }

  /// What Seerr says the person acted in, or with [crew] worked on behind
  /// the camera.
  DetailPageSection? _seerrRow(
    DetailSectionVisibility sections,
    AppLocalizations l10n, {
    required bool crew,
  }) {
    final credits = widget.viewModel.seerrCredits;
    final section = crew
        ? DetailSection.seerrPersonCrew
        : DetailSection.seerrPersonAppearances;
    if (credits == null || !sections.shows(section)) return null;
    final raw = crew ? credits.crew : credits.cast;
    final items = arrangeSeerrCredits(raw, widget.prefs, isCrew: crew);
    if (items.isEmpty) return null;
    final node = pageNode(crew ? 'person-crew' : 'person-appearances');
    final keys = rowKeys(node, items.length);
    return DetailPageSection(
      node: node,
      child: HorizontalScrollSection(
        title: sectionTitle(
          seerrBrand(
            crew ? l10n.crewContributionsSeerr : l10n.appearancesSeerr,
          ),
        ),
        titleStyle: sectionTitleStyle,
        contentSpacing: detailRowHeadingGap,
        builder: (context, controller) => crew
            ? SeerrCrewCreditsRow(
                items: items,
                prefs: widget.prefs,
                scrollController: controller,
                firstFocusNode: node,
                onItemKeyEvent: keys,
              )
            : SeerrAppearancesRow(
                items: items,
                prefs: widget.prefs,
                scrollController: controller,
                firstFocusNode: node,
                onItemKeyEvent: keys,
              ),
      ),
    );
  }
}
