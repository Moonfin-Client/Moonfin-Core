import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../navigation/destinations.dart';
import '../../../widgets/focus/hub_focus_memory.dart';
import '../../../widgets/focus/locked_focus_row.dart';
import '../../../widgets/live_tv/recorded_by.dart';
import '../../../widgets/media_card.dart';
import '../../../widgets/seerr/seerr_image_urls.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/seerr_icons.dart';
import '../detail_layout_metrics.dart';
import 'marquee_layout.dart';
import 'marquee_theme.dart';

/// One card in a Marquee row.
class MarqueeCard {
  final String title;
  final String? subtitle;

  /// Up to two lines under the card, for a row with no hero to show them.
  final String? overview;
  final String? imageUrl;
  final double aspectRatio;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  /// The mouse came over the card: a chance to load it ahead of a click.
  final VoidCallback? onHover;

  /// The card picked for the hero: drawn as focused without taking focus,
  /// so the row stays where it is.
  final bool selected;

  /// Drawn over the whole image, for a card that has none (a chapter).
  final Widget? art;

  /// A button at the bottom left of the image, for the mouse: play an
  /// episode, open a season. Null for none.
  final ({IconData icon, String tooltip, VoidCallback onTap})? action;
  final bool isPlayed;
  final double? playedPercentage;
  final int? unplayedCount;
  final bool isFavorite;
  final String? itemType;

  /// The server item behind the admin's poster badges. Null for Seerr titles.
  final String? badgeItemId;

  /// The episode whose recorder the card shows.
  final AggregatedItem? episode;
  final bool seerr;

  /// A title the library lacks: its Seerr status and type, which the card
  /// draws on the poster.
  final int? seerrStatus;
  final String? seerrMediaType;

  const MarqueeCard({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.overview,
    this.imageUrl,
    this.aspectRatio = 16 / 9,
    this.onLongPress,
    this.onHover,
    this.selected = false,
    this.art,
    this.action,
    this.isPlayed = false,
    this.playedPercentage,
    this.unplayedCount,
    this.isFavorite = false,
    this.itemType,
    this.badgeItemId,
    this.episode,
    this.seerr = false,
    this.seerrStatus,
    this.seerrMediaType,
  });

  /// A library or Seerr title that opens its own page.
  factory MarqueeCard.item(
    BuildContext context,
    AggregatedItem item,
    ImageApi imageApi, {
    String? subtitle,
    String? overview,
    double? aspectRatio,
    VoidCallback? onTap,
    VoidCallback? onHover,
    VoidCallback? onLongPress,
    bool selected = false,
    ({IconData icon, String tooltip, VoidCallback onTap})? action,
    int? seerrStatus,
  }) {
    final seerr = item.id.startsWith('tmdb:') || item.serverId == 'seerr';
    final poster = item.rawData['PosterPath'] as String?;
    return MarqueeCard(
      title: item.name,
      subtitle: subtitle,
      overview: overview,
      imageUrl: item.primaryImageTag != null
          ? imageApi.getPrimaryImageUrl(
              item.id,
              maxHeight: 400,
              tag: item.primaryImageTag,
            )
          : (poster != null && poster.isNotEmpty
                ? seerrImageUrl(seerrPosterBase, poster)
                : null),
      aspectRatio: aspectRatio ?? MediaCard.aspectRatioForType(item.type),
      onTap: onTap ?? () => openMarqueeItem(context, item),
      onHover: onHover,
      onLongPress: onLongPress,
      selected: selected,
      action: action,
      isPlayed: !seerr && item.isPlayed,
      playedPercentage: seerr || item.type == 'Season'
          ? null
          : item.playedPercentage,
      unplayedCount: seerr ? null : item.unplayedItemCount,
      isFavorite: !seerr && item.isFavorite,
      itemType: item.type,
      badgeItemId: seerr ? null : item.id,
      seerr: seerr,
      seerrStatus: seerrStatus ?? item.seerrStatus,
      seerrMediaType: item.seerrMediaType,
    );
  }
}

/// Opens [item]'s own page, Seerr's for a title the library doesn't have.
void openMarqueeItem(BuildContext context, AggregatedItem item) {
  if (item.serverId == 'seerr') {
    final tmdbId = item.tmdbId;
    context.push(
      Destinations.seerrMedia(
        tmdbId != null && tmdbId.isNotEmpty
            ? tmdbId
            : item.id.replaceAll(RegExp(r'^tmdb:(?:movie:|tv:)?'), ''),
        mediaType:
            item.seerrMediaType ?? (item.type == 'Series' ? 'tv' : 'movie'),
        title: item.name,
      ),
    );
    return;
  }
  context.push(
    Destinations.itemOrPhoto(
      item.id,
      serverId: item.serverId,
      type: item.type,
      channelId: item.channelId,
    ),
  );
}

/// The gap between the cards of a row. They never grow on focus, so it
/// doesn't depend on their size.
double marqueeCardGap(MarqueeMetrics m) => switch (m.layout) {
  MarqueeLayout.tv => 12,
  MarqueeLayout.desktop => 20 * m.scale,
  MarqueeLayout.phone => 12,
};

/// A row title in Marquee's style: "Chapters · 12". Given the row's
/// [controller], it ends with the arrows that page the row on desktop.
class MarqueeRowTitle extends StatelessWidget {
  final String title;
  final int? count;
  final MarqueeMetrics metrics;
  final ScrollController? controller;

  /// A control at the end of the line, before the arrows (a sort button).
  final Widget? trailing;

  /// Right after the title, on its line (a show's pills after "Seasons").
  final Widget? after;

  const MarqueeRowTitle({
    super.key,
    required this.title,
    required this.metrics,
    this.count,
    this.controller,
    this.trailing,
    this.after,
  });

  @override
  Widget build(BuildContext context) {
    final text = Text(
      count == null ? title : '$title · $count',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: metrics.rowTitleFont,
        fontWeight: FontWeight.w700,
        color: MarqueeTheme.text,
      ),
    );
    final controller = this.controller;
    final arrows = controller != null && metrics.layout == MarqueeLayout.desktop;
    final trailing = this.trailing;
    final after = this.after;
    if (!arrows && trailing == null && after == null) return text;
    return Row(
      spacing: 12 * metrics.scale,
      children: [
        if (after == null)
          Expanded(child: text)
        else ...[
          // The title stays whole; the rest of the line goes to [after],
          // which wraps there rather than running past the edge.
          text,
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: after,
            ),
          ),
        ],
        ?trailing,
        if (arrows) _RowArrows(controller: controller, metrics: metrics),
      ],
    );
  }
}

/// Owns a row's scroll, for a row whose title carries the arrows.
class MarqueeScrollHost extends StatefulWidget {
  final Widget Function(BuildContext context, ScrollController controller)
  builder;

  const MarqueeScrollHost({super.key, required this.builder});

  @override
  State<MarqueeScrollHost> createState() => _MarqueeScrollHostState();
}

class _MarqueeScrollHostState extends State<MarqueeScrollHost> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _scroll);
}

/// A titled row of cards that scrolls sideways, focused as one stop. On
/// desktop, arrows at the end of the title line page it for the mouse.
class MarqueeCardRow extends StatefulWidget {
  final String title;
  final int? count;
  final List<MarqueeCard> cards;
  final MarqueeMetrics metrics;
  final FocusNode node;
  final String hubKey;

  /// Up or Down out of the row. Returns whether it went anywhere.
  final bool Function(bool isUp) onVertical;

  /// Called as focus moves along the row.
  final void Function(int index)? onFocusIndex;

  /// The card the row opens on the first time, when it has no memory yet.
  final int? startIndex;

  /// A control at the end of the title line.
  final Widget? trailing;

  /// Right after the title, on its line.
  final Widget? titleAfter;

  /// The cards' width, when not the layout's own for their shape.
  final double? cardWidth;

  /// Keyed by [hubKey]: a row taking another's place (season 1 for season
  /// 2, the seasons for the episodes) starts fresh, rather than keeping the
  /// other one's focus and place.
  MarqueeCardRow({
    Key? key,
    required this.title,
    required this.cards,
    required this.metrics,
    required this.node,
    required this.hubKey,
    required this.onVertical,
    this.count,
    this.onFocusIndex,
    this.startIndex,
    this.trailing,
    this.titleAfter,
    this.cardWidth,
  }) : super(key: key ?? ValueKey(hubKey));

  @override
  State<MarqueeCardRow> createState() => _MarqueeCardRowState();
}

class _MarqueeCardRowState extends State<MarqueeCardRow> {
  final _scroll = ScrollController();

  /// The card focus last reported, while the row has focus. The row
  /// reports its focused card again on every rebuild; only a move counts,
  /// or a rebuild would pick that card over one just clicked.
  int? _reported;

  final _rowKey = GlobalKey<LockedFocusRowState<MarqueeCard>>();

  /// Focus after a click: it stands on the clicked card without moving the
  /// row (the row's own focus brings its card to the start). The arrows go
  /// on from that card, and Select acts on it.
  final _clickNode = FocusNode(debugLabel: 'marquee-row-click');

  /// Whether the row itself has focus (the remote or the keyboard).
  bool _rowFocused = false;
  int _clicked = 0;

  /// A card loads once the mouse rests on it, not as it sweeps past.
  Timer? _hover;

  /// Whether the row has been brought to its start card.
  bool _placed = false;

  @override
  void dispose() {
    _hover?.cancel();
    _scroll.dispose();
    _clickNode.dispose();
    super.dispose();
  }

  KeyEventResult _onClickKey(KeyEvent event) {
    if (!_clickNode.hasPrimaryFocus) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    final last = widget.cards.length - 1;
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.arrowLeft) {
      final step = key == LogicalKeyboardKey.arrowRight ? 1 : -1;
      _rowKey.currentState?.requestFocusAt((_clicked + step).clamp(0, last));
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.arrowDown) {
      widget.onVertical(key == LogicalKeyboardKey.arrowUp);
      return KeyEventResult.handled;
    }
    if (key.isSelectKey && event is KeyDownEvent && _clicked <= last) {
      widget.cards[_clicked].onTap();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final MarqueeCardRow(
      :cards,
      :title,
      :count,
      :startIndex,
      :hubKey,
      :node,
      :onVertical,
      :onFocusIndex,
    ) = widget;
    if (cards.isEmpty) return const SizedBox.shrink();
    final start = startIndex;
    if (start != null && HubFocusMemory.peek(hubKey) == null) {
      HubFocusMemory.set(hubKey, start);
    }
    if (start != null && !_placed) {
      _placed = true;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _rowKey.currentState?.showFromMemory(),
      );
    }
    final m = widget.metrics;
    final prefs = GetIt.instance<UserPreferences>();
    final aspect = cards.first.aspectRatio;
    final width = widget.cardWidth ?? m.cardWidthFor(aspect);
    final gap = marqueeCardGap(m);
    final hasSubtitle = cards.any((c) => c.subtitle?.isNotEmpty ?? false);
    final overviewStyle = TextStyle(
      fontSize: m.infoFont,
      height: 1.35,
      color: MarqueeTheme.muted,
    );
    final overviewGap = 6 * m.scale;
    final cardHeight =
        MediaCard.layoutHeight(
          context,
          width: width,
          aspectRatio: aspect,
          hasSubtitle: hasSubtitle,
        ) +
        (cards.any((c) => c.overview != null)
            ? overviewGap +
                  MediaQuery.textScalerOf(context).scale(m.infoFont) * 1.35 * 2
            : 0);
    final focusColor = MarqueeTheme.focusRing;
    final watched = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final sidebar =
        prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(right: m.side),
          child: MarqueeRowTitle(
            title: title,
            count: count,
            metrics: m,
            controller: _scroll,
            trailing: widget.trailing,
            after: widget.titleAfter,
          ),
        ),
        SizedBox(height: detailRowHeadingGap * m.scale),
        SizedBox(
          height: cardHeight + 2 * detailRowRingRoom,
          child: Focus(
            focusNode: _clickNode,
            skipTraversal: true,
            onKeyEvent: (_, event) => _onClickKey(event),
            child: LockedFocusRow<MarqueeCard>(
              key: _rowKey,
              items: cards,
              controller: _scroll,
              hubKey: hubKey,
              focusNode: node,
              height: cardHeight + 2 * detailRowRingRoom,
              itemExtent: width,
              itemSpacing: gap,
              // The last card stops at the page margin.
              padding: EdgeInsets.only(top: detailRowRingRoom, right: m.side),
              clipBehavior: Clip.none,
              onTap: (_, card) => card.onTap(),
              onLongPress: (_, card) => card.onLongPress?.call(),
              onVerticalNavigation: onVertical,
              onFocusChange: (has) {
                if (!has) _reported = null;
                if (has != _rowFocused) setState(() => _rowFocused = has);
              },
              onIndexChanged: onFocusIndex == null
                  ? null
                  : (index, _) {
                      if (index == _reported) return;
                      _reported = index;
                      onFocusIndex(index);
                    },
              onLeftEdge: sidebar
                  ? () => NavigationLayout.focusNavbarNotifier.value?.call()
                  : null,
              // MediaCard takes the width its parent hands it.
              itemBuilder: (context, card, index, focused) {
                // The pick, while focus is elsewhere: a faint ring, so it
                // reads as "in the hero" rather than as focus.
                // While the row has focus, focus alone is lit: the pick lags
                // focus by a moment, and two boxes would show as it moves.
                final picked = card.selected && !_rowFocused && !focused;
                return Align(
                alignment: AlignmentDirectional.topStart,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  onEnter: card.onHover == null
                      ? null
                      : (_) {
                          _hover?.cancel();
                          _hover = Timer(
                            const Duration(milliseconds: 150),
                            card.onHover!,
                          );
                        },
                  onExit: (_) => _hover?.cancel(),
                  child: SizedBox(
                    width: width,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MediaCard(
                          width: width,
                          aspectRatio: aspect,
                          seerrStatus: card.seerrStatus,
                          seerrMediaType: card.seerrMediaType,
                          title: card.title,
                          subtitle: card.subtitle,
                          imageUrl: card.imageUrl,
                          externalIsFocused:
                              (focused || picked) && m.drawsFocus,
                          focusColor: picked
                              ? focusColor.withValues(alpha: 0.45)
                              : focusColor,
                          cardFocusExpansion: detailCardFocusExpansion,
                          isPlayed: card.isPlayed,
                          playedPercentage: card.playedPercentage,
                          unplayedCount: card.unplayedCount,
                          isFavorite: card.isFavorite,
                          watchedBehavior: card.seerr
                              ? WatchedIndicatorBehavior.never
                              : watched,
                          itemType: card.itemType,
                          posterBadgeItemId: card.badgeItemId,
                          imageOverlays: [
                            if (card.art case final art?)
                              Positioned.fill(child: art),
                            if (card.seerr)
                              const Positioned(
                                top: 4,
                                right: 4,
                                child: SeerrBadge(size: 18),
                              ),
                            if (card.episode case final episode?)
                              Positioned(
                                right: 8,
                                bottom: (card.playedPercentage ?? 0) > 0
                                    ? 18
                                    : 8,
                                child: RecordedByBadge(
                                  item: episode,
                                  cardWidth: width,
                                ),
                              ),
                            if (card.action case final action?)
                              Positioned(
                                left: 10 * m.scale,
                                bottom: 12 * m.scale,
                                child: _CardAction(action: action, metrics: m),
                              ),
                          ],
                          // A click takes over from the remote: focus stands on
                          // the clicked card without sliding the row.
                          onTap: () {
                            _clicked = index;
                            _clickNode.requestFocus();
                            card.onTap();
                          },
                          onLongPress: card.onLongPress,
                        ),
                        if (card.overview case final overview?)
                          Padding(
                            padding: EdgeInsets.only(top: overviewGap),
                            child: Text(
                              overview,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: overviewStyle,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Back and forward buttons that page a row, dimmed when it can't go that
/// way and gone when it all fits.
class _RowArrows extends StatefulWidget {
  final ScrollController controller;
  final MarqueeMetrics metrics;

  const _RowArrows({required this.controller, required this.metrics});

  @override
  State<_RowArrows> createState() => _RowArrowsState();
}

class _RowArrowsState extends State<_RowArrows> {
  @override
  void initState() {
    super.initState();
    _refresh();
  }

  @override
  void didUpdateWidget(_RowArrows oldWidget) {
    super.didUpdateWidget(oldWidget);
    // New cards or a new width: the row has its new extent once laid out.
    _refresh();
  }

  // The controller only tells of scrolling, not of the row's extent.
  void _refresh() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (mounted) setState(() {});
  });

  void _page(ScrollPosition p, int direction) => p.animateTo(
    (p.pixels + direction * p.viewportDimension * 0.8).clamp(
      p.minScrollExtent,
      p.maxScrollExtent,
    ),
    duration: const Duration(milliseconds: 380),
    curve: Curves.easeInOut,
  );

  Widget _arrow(IconData icon, bool enabled, VoidCallback onTap) {
    final size = 32 * widget.metrics.scale;
    return Opacity(
      opacity: enabled ? 1 : 0.35,
      child: Material(
        color: MarqueeTheme.bar,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          canRequestFocus: false,
          child: SizedBox.square(
            dimension: size,
            child: Icon(icon, size: size * 0.7, color: MarqueeTheme.text),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.controller,
    builder: (context, _) {
      final p = widget.controller.positions.singleOrNull;
      if (p == null || !p.hasContentDimensions || p.maxScrollExtent <= 0) {
        return const SizedBox.shrink();
      }
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _arrow(Icons.chevron_left, p.extentBefore > 1, () => _page(p, -1)),
          SizedBox(width: 8 * widget.metrics.scale),
          _arrow(Icons.chevron_right, p.extentAfter > 1, () => _page(p, 1)),
        ],
      );
    },
  );
}

/// The round button at the bottom left of a card's image.
class _CardAction extends StatelessWidget {
  final ({IconData icon, String tooltip, VoidCallback onTap}) action;
  final MarqueeMetrics metrics;

  const _CardAction({required this.action, required this.metrics});

  @override
  Widget build(BuildContext context) {
    final size = 36 * metrics.scale;
    return Tooltip(
      message: action.tooltip,
      child: Material(
        // Opaque enough to read over any still.
        color: MarqueeTheme.background.withValues(alpha: 0.85),
        shape: CircleBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.35)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: action.onTap,
          mouseCursor: SystemMouseCursors.click,
          hoverColor: Colors.white.withValues(alpha: 0.2),
          canRequestFocus: false,
          child: SizedBox.square(
            dimension: size,
            child: Icon(
              action.icon,
              size: size * 0.62,
              color: MarqueeTheme.text,
            ),
          ),
        ),
      ),
    );
  }
}

/// The face of a chapter's card, which has no image: a check when done and
/// its own progress along the foot. The card itself writes the chapter's
/// name across it.
class MarqueeChapterTile extends StatelessWidget {
  final bool done;

  /// How far through it, 0 to 1.
  final double progress;
  final MarqueeMetrics metrics;

  const MarqueeChapterTile({
    super.key,
    required this.done,
    required this.progress,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    final fill = progress.clamp(0.0, 1.0);
    return ColoredBox(
      color: MarqueeTheme.placeholder,
      child: Stack(
        children: [
          if (done)
            Positioned(
              right: 8 * m.scale,
              top: 8 * m.scale,
              child: Icon(
                Icons.check_rounded,
                size: 18 * m.scale,
                color: MarqueeTheme.faint,
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 4,
            child: Stack(
              children: [
                Positioned.fill(child: ColoredBox(color: MarqueeTheme.bar)),
                if (fill > 0)
                  FractionallySizedBox(
                    widthFactor: fill,
                    heightFactor: 1,
                    child: ColoredBox(
                      color: done ? MarqueeTheme.faint : MarqueeTheme.accent,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
