import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/item_watch_state.dart';
import 'marquee_layout.dart';
import 'marquee_series.dart';
import 'marquee_theme.dart';

/// The titles a collection lacks, when Seerr may show them (never in Kids
/// Mode, whose rating check they haven't had).
List<AggregatedItem> marqueeMissingFilms(
  ItemDetailViewModel vm,
  UserPreferences prefs,
) =>
    vm.showsMissingCollectionItems(prefs) &&
        !prefs.get(UserPreferences.kidsModeEnabled)
    ? vm.missingCollectionItems
    : const [];

/// Whether the Films row waits for the rest of the collection. A later page
/// can sort in among the titles already on screen or push the missing ones
/// along, so a reordered row reads the whole collection up front instead of
/// paging while it's browsed.
bool marqueeFilmsAwaitPages(ItemDetailViewModel vm, UserPreferences prefs) =>
    vm.collectionPagesPending &&
    (DetailSectionVisibility.of(prefs).shows(DetailSection.playlistOrder) ||
        marqueeMissingFilms(vm, prefs).isNotEmpty);

/// A collection's titles for its Films row. [owned] in the order Play goes
/// through them ([playOrder], the ids Play sorts its queue by) when
/// [followPlayOrder], so the row and Play always agree; a show is placed by
/// its first episode in [playOrder]. Titles the library lacks ([missing])
/// slot in by release date when the row is in release order, and go last
/// otherwise.
List<AggregatedItem> marqueeCollectionFilms({
  required List<AggregatedItem> owned,
  required List<AggregatedItem> missing,
  required bool followPlayOrder,
  required CollectionSortOption sort,
  List<String>? playOrder,
  List<AggregatedItem> playItems = const [],
}) {
  var films = owned;
  final ids = playOrder;
  if (followPlayOrder && ids != null && ids.isNotEmpty) {
    final rank = <String, int>{};
    for (final (i, id) in ids.indexed) {
      rank.putIfAbsent(id, () => i);
    }
    for (final e in playItems) {
      final series = e.seriesId;
      final at = rank[e.id];
      // Its earliest episode in Play's order, whatever order these come in.
      if (series != null && at != null) {
        if (at < (rank[series] ?? at + 1)) rank[series] = at;
      }
    }
    final end = ids.length;
    films = [...owned]
      ..sort((a, b) => (rank[a.id] ?? end).compareTo(rank[b.id] ?? end));
  }
  if (missing.isEmpty) return films;
  final byRelease =
      !followPlayOrder ||
      sort == CollectionSortOption.server ||
      sort == CollectionSortOption.releaseAscending;
  // ponytail: past release order the missing titles go last; slot them by
  // the sort's own key if that reads wrong.
  return byRelease
      ? mergeMissingByReleaseOrder(films, missing)
      : [...films, ...missing];
}

/// An open collection's titles as Marquee shows them, films and shows in one
/// row.
List<(String, String, List<AggregatedItem>)> marqueeCollectionGroup(
  ItemDetailViewModel vm,
  UserPreferences prefs,
  AppLocalizations l10n,
) => [
  (
    'items',
    l10n.items,
    marqueeCollectionFilms(
      owned: vm.collectionItems,
      missing: marqueeMissingFilms(vm, prefs),
      followPlayOrder: DetailSectionVisibility.of(
        prefs,
      ).shows(DetailSection.playlistOrder),
      sort: vm.collectionSort,
      playOrder: vm.flattenedIds,
      playItems: vm.collectionPlaylistItems,
    ),
  ),
];

/// The title Play starts: the latest one being rewatched when all are
/// watched, else the one stopped part way, else the first not watched, else
/// the first. The same rule as the shared Play.
AggregatedItem? marqueeCollectionNext(List<AggregatedItem> films) {
  if (films.isEmpty) return null;
  if (films.every((f) => f.isPlayed)) {
    return latestRewatch(films) ?? films.first;
  }
  return marqueeDefaultPick(films);
}

/// Whether the shared Play reads "Resume" for these titles: some watched or
/// started, not all of them.
bool marqueeCollectionResumes(List<AggregatedItem> films) {
  if (films.isEmpty) return false;
  final allWatched =
      films.every((f) => f.isPlayed) && latestRewatch(films) == null;
  final allUnwatched = films.every(
    (f) =>
        !f.isPlayed &&
        (f.playbackPosition == null || f.playbackPosition == Duration.zero),
  );
  return !allWatched && !allUnwatched;
}

/// The sort control at the end of the Films row's title: the current order,
/// opening the shared sort dialog. A pill like the tabs: focused on TV, lit
/// under the mouse.
class MarqueeSortButton extends StatefulWidget {
  final FocusNode node;
  final String label;
  final MarqueeMetrics metrics;
  final VoidCallback onPressed;
  final VoidCallback onUp;
  final VoidCallback onDown;

  const MarqueeSortButton({
    super.key,
    required this.node,
    required this.label,
    required this.metrics,
    required this.onPressed,
    required this.onUp,
    required this.onDown,
  });

  @override
  State<MarqueeSortButton> createState() => _MarqueeSortButtonState();
}

class _MarqueeSortButtonState extends State<MarqueeSortButton> {
  bool _hovered = false;

  KeyEventResult _onKey(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isSelectKey) {
      widget.onPressed();
    } else if (key == LogicalKeyboardKey.arrowUp) {
      widget.onUp();
    } else if (key == LogicalKeyboardKey.arrowDown) {
      widget.onDown();
    } else if (key != LogicalKeyboardKey.arrowLeft &&
        key != LogicalKeyboardKey.arrowRight) {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    return Focus(
      focusNode: widget.node,
      onKeyEvent: (_, event) => _onKey(event),
      onFocusChange: (_) => setState(() {}),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: Builder(
            builder: (context) {
              final focused = m.drawsFocus && Focus.of(context).hasFocus;
              final ink = focused || _hovered
                  ? MarqueeTheme.text
                  : MarqueeTheme.muted;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                height: m.tabHeight * 0.85,
                padding: EdgeInsets.symmetric(horizontal: 12 * m.scale),
                decoration: BoxDecoration(
                  color: focused
                      ? MarqueeTheme.pillFocusFill
                      : (_hovered
                            ? MarqueeTheme.pillHoverFill
                            : MarqueeTheme.bar),
                  borderRadius: MarqueeTheme.circular(m.tabRadius),
                  border: focused
                      ? Border.all(
                          color: MarqueeTheme.focusRing,
                          width: 1.5,
                        )
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 6,
                  children: [
                    Icon(Icons.sort_rounded, size: m.tabFont + 4, color: ink),
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: m.tabFont - 1,
                        fontWeight: FontWeight.w600,
                        color: ink,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

