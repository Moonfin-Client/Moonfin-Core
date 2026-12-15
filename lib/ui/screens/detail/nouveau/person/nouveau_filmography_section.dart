import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart';

import '../../../../../data/models/aggregated_item.dart';
import '../../../../../preference/preference_constants.dart';
import '../../../../../preference/user_preferences.dart';
import '../../../../../util/overview_text.dart';
import '../../../../../util/platform_detection.dart';
import '../../../../widgets/navigation_layout.dart';
import '../../../../widgets/focus/locked_focus_row.dart';
import '../../detail_layout_metrics.dart';
import '../shared/nouveau_spacing.dart';
import 'nouveau_filmography_card.dart';

class NouveauFilmographySection extends StatefulWidget {
  final String title;
  final List<AggregatedItem> items;

  final ImageApi imageApi;
  final UserPreferences prefs;

  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final ValueChanged<AggregatedItem>? onLongPress;

  /// Return false when nothing moved, so the key bubbles.
  final bool Function()? onNavigateUp;
  final bool Function()? onNavigateDown;

  const NouveauFilmographySection({
    super.key,
    required this.title,
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.onBackdropItemFocused,
    this.onLongPress,
    this.onNavigateUp,
    this.onNavigateDown,
  });

  @override
  State<NouveauFilmographySection> createState() =>
      NouveauFilmographySectionState();
}

class NouveauFilmographySectionState
    extends State<NouveauFilmographySection> {
  static const int _fullVisibleEpisodeCards = 4;
  static const int _fullVisiblePosterCards = 6;

  static const double _compactCaptionGap = 9;
  static const double _compactCaptionHeight = 42;

  static int _hubSession = 0;

  late final String _hubKey;

  final ScrollController _scrollController = ScrollController();

  final GlobalKey<LockedFocusRowState<AggregatedItem>> _rowKey =
      GlobalKey<LockedFocusRowState<AggregatedItem>>();

  bool get _isEpisodeRow =>
      widget.items.isNotEmpty && widget.items.first.type == 'Episode';

  double get _aspectRatio => _isEpisodeRow ? 16 / 9 : 2 / 3;

  String? _description(AggregatedItem item) =>
      _isEpisodeRow ? detailOverview(item, widget.prefs) ?? '' : null;

  bool get _navbarIsLeft =>
      widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;

  void _handleLeftEdge() {
    NavigationLayout.focusNavbarNotifier.value?.call();
  }

  @override
  void initState() {
    super.initState();

    _hubKey = 'nouveau-filmography-${_hubSession++}';
  }

  @override
  void dispose() {
    _scrollController.dispose();

    super.dispose();
  }

  bool _isCompactMobile(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return !PlatformDetection.isTV && size.shortestSide < 600;
  }

  bool requestFocus() {
    final row = _rowKey.currentState;

    if (widget.items.isEmpty || row == null) {
      return false;
    }

    row.requestFocusFromMemory();

    return true;
  }

  GlobalKey get revealKey => _rowKey;

  _FilmographyLayout _layoutFor(BuildContext context, double availableWidth) {
    final compact = _isCompactMobile(context);
    final hasDescriptions =
        _isEpisodeRow && widget.items.any((i) => _description(i)!.isNotEmpty);
    final captionHeight = hasDescriptions
        ? MediaQuery.textScalerOf(context).scale(_compactCaptionHeight)
        : _compactCaptionHeight;

    if (compact) {
      final metrics = _isEpisodeRow
          ? NouveauSpacing.compactEpisodes
          : NouveauSpacing.compactFilmography;

      final cardWidth = metrics.itemWidth(availableWidth);
      final posterHeight = cardWidth / _aspectRatio;

      final showCaption = !_isEpisodeRow || hasDescriptions;

      final railHeight = showCaption
          ? posterHeight + _compactCaptionGap + captionHeight
          : posterHeight;

      return _FilmographyLayout(
        viewportWidth: availableWidth,
        cardWidth: cardWidth,
        posterHeight: posterHeight,
        railHeight: railHeight,
        cardSpacing: metrics.gap,
        compact: true,
        showCaption: showCaption,
        captionHeight: captionHeight,
      );
    }

    final cardSpacing = PlatformDetection.isTV
        ? NouveauSpacing.tvRailItemGap
        : NouveauSpacing.railItemGap;

    final visibleCards = _isEpisodeRow
        ? _fullVisibleEpisodeCards
        : _fullVisiblePosterCards;

    final cardWidth =
        (availableWidth - ((visibleCards - 1) * cardSpacing)) / visibleCards;

    final posterHeight = cardWidth / _aspectRatio;

    return _FilmographyLayout(
      viewportWidth: availableWidth,
      cardWidth: cardWidth,
      posterHeight: posterHeight,
      railHeight: hasDescriptions
          ? posterHeight + _compactCaptionGap + captionHeight
          : posterHeight,
      cardSpacing: cardSpacing,
      compact: false,
      showCaption: hasDescriptions,
      captionHeight: captionHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) {
      return const SizedBox.shrink();
    }

    final textTheme = Theme.of(context).textTheme;
    final hasTitle = widget.title.trim().isNotEmpty;

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;

        final layout = _layoutFor(context, availableWidth);

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasTitle) ...[
              Text(
                widget.title,
                style: layout.compact
                    ? textTheme.titleLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      )
                    : textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
              ),

              const SizedBox(height: detailRowHeadingGap + detailRowRingRoom),
            ],

            _buildRail(context, layout),
          ],
        );
      },
    );
  }

  Widget _buildRail(BuildContext context, _FilmographyLayout layout) {
    return SizedBox(
      width: double.infinity,
      height: layout.railHeight,
      child: OverflowBox(
        alignment: Alignment.topLeft,
        minWidth: layout.viewportWidth,
        maxWidth: layout.viewportWidth,
        minHeight: layout.railHeight,
        maxHeight: layout.railHeight,
        child: SizedBox(
          width: layout.viewportWidth,
          height: layout.railHeight,
          child: LockedFocusRow<AggregatedItem>(
            key: _rowKey,
            items: widget.items,
            hubKey: _hubKey,
            controller: _scrollController,
            height: layout.railHeight,
            itemExtent: layout.itemExtent,
            clipBehavior: Clip.none,
            onLeftEdge: _navbarIsLeft ? _handleLeftEdge : null,
            onTap: (_, item) {
              NouveauFilmographyCard.openItem(context, item);
            },
            onIndexChanged: (_, item) {
              widget.onBackdropItemFocused?.call(item);
            },
            onVerticalNavigation: (isUp) {
              final callback = isUp
                  ? widget.onNavigateUp
                  : widget.onNavigateDown;

              return callback?.call() ?? false;
            },
            itemBuilder: (context, item, index, isFocused) {
              final hasNext = index < widget.items.length - 1;

              return Padding(
                padding: EdgeInsets.only(
                  right: hasNext ? layout.cardSpacing : 0,
                ),
                child: NouveauFilmographyCard(
                  item: item,
                  imageApi: widget.imageApi,
                  prefs: widget.prefs,
                  width: layout.cardWidth,
                  height: layout.posterHeight,
                  isFocused: isFocused,
                  showCaption: layout.showCaption,
                  captionGap: _compactCaptionGap,
                  captionHeight: layout.captionHeight,
                  description: _description(item),
                  onLongPress: widget.onLongPress,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FilmographyLayout {
  final double viewportWidth;
  final double cardWidth;
  final double posterHeight;
  final double railHeight;
  final double cardSpacing;
  final bool compact;
  final bool showCaption;
  final double captionHeight;

  const _FilmographyLayout({
    required this.viewportWidth,
    required this.cardWidth,
    required this.posterHeight,
    required this.railHeight,
    required this.cardSpacing,
    required this.compact,
    required this.showCaption,
    required this.captionHeight,
  });

  double get itemExtent => cardWidth + cardSpacing;
}
