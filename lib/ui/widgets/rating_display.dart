import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/models/media_bar_slide_item.dart';
import '../../data/repositories/mdblist_repository.dart';
import '../../data/services/rating_icon_provider.dart';
import '../../preference/user_preferences.dart';
import '../../util/detail_trailer.dart';
import '../../util/personal_rating_intervals.dart';
import '../../util/platform_detection.dart';
import '../../util/rating_links.dart';
import '../../util/tv_ui_scale.dart';
import 'focus/focus_theme.dart';
import 'settings/settings_preview_scope.dart';

final _textShadows = [
  Shadow(blurRadius: 4, color: AppColors.black.withValues(alpha: 0.54)),
];

/// The ratings a server sends with an item, which show without the extras.
const coreRatingSources = {'tomatoes', 'stars', 'personal'};

String _normalizeRatingSource(String source) {
  return source == 'popcorn' ? 'tomatoes_audience' : source;
}

/// An episode's TMDB rating keeps its own key because it's scored out of 10
/// rather than 100, but the picker only offers TMDB, so it follows that choice.
String _selectionSource(String source) {
  return source == 'tmdb_episode' ? 'tmdb' : source;
}

/// The sources checked in the picker, in the order it saved them.
List<String> pickedRatingSources(String csv) => [
  for (final source in csv.split(','))
    if (source.trim().isNotEmpty) _normalizeRatingSource(source.trim()),
];

/// Whether [source] draws for a picker that holds [picked].
///
/// With Additional Ratings off only the server's own ratings show, and one
/// the viewer unchecked stays hidden. My Rating isn't in the default list, so
/// with the extras off it shows without being picked.
bool ratingSourceShows(
  String source, {
  required bool additionalRatings,
  required Iterable<String> picked,
}) {
  final key = _selectionSource(source);
  if (additionalRatings) return picked.contains(key);
  return key == 'personal' ||
      (coreRatingSources.contains(key) && picked.contains(key));
}

/// Null for a score outside its scale, since the server returns a zero for an
/// unrated item.
double? ratingInScale(double? rating, double max) =>
    rating == null || !rating.isFinite || rating <= 0 || rating > max
    ? null
    : rating;

class RatingsRow extends StatelessWidget {
  final Map<String, double> ratings;
  final double? communityRating;
  final int? criticRating;

  /// The viewer's own rating for this item, out of 10, shown under the
  /// 'personal' source. Null hides the slot, so an unrated item costs nothing.
  final double? personalRating;
  final bool enableAdditionalRatings;
  final String enabledRatings;
  final bool showLabels;
  final bool showBadges;

  /// Keeps the ratings on one line, scaled down to fit, instead of wrapping.
  final bool singleLine;

  /// The classic home info area's one line chips, with any label inline after
  /// the value. Implies [singleLine].
  final bool inlineChips;

  /// Frost's strip: a column per source, its name small over its score, with
  /// a hairline between them.
  final bool columns;

  /// Grows the strip's text, for a TV where it's read from across the room.
  final double columnTextScale;

  /// Centers each line of a wrapping row under a centered title.
  final bool centered;

  /// The page a tap on each source's rating opens. One that isn't here does
  /// nothing.
  final Map<String, String> links;

  const RatingsRow({
    super.key,
    required this.ratings,
    this.communityRating,
    this.criticRating,
    this.personalRating,
    this.enableAdditionalRatings = false,
    this.enabledRatings = 'stars,imdb,tmdb,tomatoes,metacritic',
    this.showLabels = true,
    this.showBadges = true,
    this.singleLine = false,
    this.inlineChips = false,
    this.columns = false,
    this.columnTextScale = 1,
    this.centered = false,
    this.links = const {},
  });

  /// Null when there is nothing to draw, so the caller skips its spacing too.
  ///
  /// Drops scores outside their scale and draws nothing at all in Kids Mode. A
  /// screen with no room for the sources' names passes [labels] false. Each
  /// rating opens its own page, except on a TV, which has no browser for it.
  static Widget? forDetailScreen({
    required AggregatedItem item,
    required Map<String, double> extraRatings,
    required UserPreferences prefs,
    bool labels = true,
    bool columns = false,
    double columnTextScale = 1,
    bool centered = false,
  }) {
    if (!prefs.effectiveShowDetailRatings) return null;

    return RatingsRow(
      ratings: extraRatings,
      communityRating: ratingInScale(item.communityRating, 10),
      criticRating: ratingInScale(item.criticRating?.toDouble(), 100)?.round(),
      personalRating: item.personalRating,
      enableAdditionalRatings: prefs.get(
        UserPreferences.enableAdditionalRatings,
      ),
      enabledRatings: prefs.get(UserPreferences.enabledRatings),
      showLabels: labels && prefs.get(UserPreferences.showRatingLabels),
      showBadges: prefs.get(UserPreferences.showRatingBadges),
      columns: columns,
      columnTextScale: columnTextScale,
      centered: centered,
      links: PlatformDetection.isTV
          ? const {}
          : ratingLinksFor(
              item,
              GetIt.instance.isRegistered<MdbListRepository>()
                  ? GetIt.instance<MdbListRepository>().ratingPagesFor(item)
                  : const {},
            ),
    ).orNull;
  }

  /// A media bar slide's ratings by the media bar's settings, or null when
  /// there's nothing to draw. Scores outside their scale drop, as in
  /// [forDetailScreen].
  static RatingsRow? forMediaBar({
    required MediaBarSlideItem item,
    required Map<String, double> ratings,
    required UserPreferences prefs,
    bool? showLabels,
    bool? showBadges,
  }) {
    return RatingsRow(
      ratings: ratings,
      communityRating: ratingInScale(item.communityRating, 10),
      criticRating: ratingInScale(item.criticRating?.toDouble(), 100)?.round(),
      enableAdditionalRatings: prefs.get(
        UserPreferences.mediaBarEnableAdditionalRatings,
      ),
      enabledRatings: prefs.get(UserPreferences.mediaBarEnabledRatings),
      showLabels:
          showLabels ?? prefs.get(UserPreferences.mediaBarShowRatingLabels),
      showBadges:
          showBadges ?? prefs.get(UserPreferences.mediaBarShowRatingBadges),
    ).orNull;
  }

  /// This row, or null when it draws nothing, so the caller skips its spacing
  /// too.
  RatingsRow? get orNull => _shown.isEmpty ? null : this;

  /// The ratings to draw, in the picker's order.
  List<MapEntry<String, double>> get _shown {
    final picked = pickedRatingSources(enabledRatings);
    final all = <String, double>{
      'personal': ?personalRating,
      'stars': ?communityRating,
      'tomatoes': ?criticRating?.toDouble(),
    };
    for (final entry in ratings.entries) {
      final source = _normalizeRatingSource(entry.key);
      // The server's own rating wins over a fetched one for the same slot.
      if (source == 'tomatoes' && criticRating != null) continue;
      if (source == 'stars' && communityRating != null) continue;
      all[source] = entry.value;
    }

    // An unpicked personal rating sorts first, since the viewer's own score is
    // the one they chose to set.
    int orderOf(String key) => picked.indexOf(_selectionSource(key));

    return [
      for (final entry in all.entries)
        if (ratingSourceShows(
          entry.key,
          additionalRatings: enableAdditionalRatings,
          picked: picked,
        ))
          entry,
    ]..sort((a, b) => orderOf(a.key).compareTo(orderOf(b.key)));
  }

  /// The viewer picked how ratings read on the detail screen, so the row
  /// speaks the same dialect and precision.
  static String _formatPersonal(BuildContext context, double value) {
    final style = previewValue(context, UserPreferences.personalRatingStyle);
    final intervals = previewValue(
      context,
      UserPreferences.personalRatingIntervals,
    );
    return formatPersonalRatingBadge(value, style, intervals);
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _shown;
    if (filtered.isEmpty) return const SizedBox.shrink();

    if (columns) return _columns(filtered.take(7), columnTextScale, links);

    final children = [
      for (final item in filtered)
        _RatingLink(
          url: links[item.key],
          child: _SingleRating(
            source: item.key,
            value: item.value,
            valueText: item.key == 'personal'
                ? _formatPersonal(context, item.value)
                : null,
            showLabel: showLabels,
            showBadge: showBadges,
            inline: inlineChips,
          ),
        ),
    ];

    if (singleLine || inlineChips) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: inlineChips ? tvPx(10) : 6,
          children: children,
        ),
      );
    }

    return Wrap(
      alignment: centered ? WrapAlignment.center : WrapAlignment.start,
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

/// One column per source. With no width to share, as in a row that
/// scrolls, each column is as wide as its text.
Widget _columns(
  Iterable<MapEntry<String, double>> ratings,
  double scale,
  Map<String, String> links,
) =>
    LayoutBuilder(
      builder: (context, constraints) {
        final share = constraints.hasBoundedWidth;
        final muted = AppColorScheme.onBackground.withValues(alpha: 0.6);
        return IntrinsicHeight(
          child: Row(
            mainAxisSize: share ? MainAxisSize.max : MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, entry) in ratings.indexed)
                _ratingCell(
                  share,
                  links[entry.key],
                  DecoratedBox(
                    decoration: BoxDecoration(
                      border: index == 0
                          ? null
                          : Border(
                              left: BorderSide(
                                color: AppColorScheme.onBackground.withValues(
                                  alpha: 0.14,
                                ),
                              ),
                            ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: share ? 4 : 14),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            RatingIconProvider.sourceDisplayName(entry.key)
                                .toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: muted,
                              fontSize: 10 * scale,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            entry.key == 'personal'
                                ? RatingsRow._formatPersonal(
                                    context,
                                    entry.value,
                                  )
                                : RatingIconProvider.formatRating(
                                    entry.key,
                                    entry.value,
                                  ),
                            maxLines: 1,
                            style: TextStyle(
                              color: AppColorScheme.onBackground.withValues(
                                alpha: 0.92,
                              ),
                              fontSize: 22 * scale,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );

Widget _ratingCell(bool share, String? url, Widget child) {
  final cell = _RatingLink(url: url, child: child);
  return share ? Expanded(child: cell) : cell;
}

/// A rating that opens the page it comes from, or just [child] without one.
class _RatingLink extends StatefulWidget {
  final String? url;
  final Widget child;

  const _RatingLink({required this.url, required this.child});

  @override
  State<_RatingLink> createState() => _RatingLinkState();
}

class _RatingLinkState extends State<_RatingLink> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final url = widget.url;
    if (url == null) return widget.child;
    final radius = AppRadius.circular(4);
    return Tooltip(
      // The site rather than the source, since the server's own rating has
      // none of its own.
      message: Uri.parse(url).host.replaceFirst('www.', ''),
      excludeFromSemantics: true,
      child: Semantics(
        link: true,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            // InkWell keeps the arrow on desktop; a link shows the hand.
            mouseCursor: SystemMouseCursors.click,
            onTap: () => launchTrailerExternally(url),
            onFocusChange: (value) => setState(() => _focused = value),
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              // Drawn around the rating, so nothing moves when focus lands.
              decoration: BoxDecoration(
                borderRadius: radius,
                border: _focused
                    ? Border.fromBorderSide(
                        ThemeRegistry.active.borders.focusBorder.copyWith(
                          color: FocusTheme.resolveColor(context, null),
                          strokeAlign: BorderSide.strokeAlignOutside,
                        ),
                      )
                    : null,
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

class _SingleRating extends StatelessWidget {
  final String source;
  final double value;

  /// Pre-formatted display text, for sources whose format depends on more
  /// than the value. Null falls back to the standard per-source format.
  final String? valueText;
  final bool showLabel;
  final bool showBadge;
  final bool inline;

  const _SingleRating({
    required this.source,
    required this.value,
    this.valueText,
    this.showLabel = true,
    this.showBadge = true,
    this.inline = false,
  });

  Widget _buildInline() {
    final valueText =
        this.valueText ?? RatingIconProvider.formatRating(source, value);
    final shadows = showBadge ? null : _textShadows;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      spacing: tvPx(8),
      children: [
        if (source == 'stars' || source == 'personal')
          Text(
            '\u2605',
            style: TextStyle(
              color: source == 'personal'
                  ? AppColorScheme.accent
                  : const Color(0xFFFFC107),
              fontSize: tvPx(28),
              height: 1,
              shadows: shadows,
            ),
          )
        else
          _RatingIcon(source: source, value: value, height: tvPx(28)),
        Text(
          valueText,
          style: TextStyle(
            color: AppColorScheme.onSurface,
            fontSize: tvPx(24),
            fontWeight: FontWeight.w700,
            height: 1,
            shadows: shadows,
          ),
        ),
        if (showLabel)
          Text(
            RatingIconProvider.sourceDisplayName(source),
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontSize: tvPx(18),
              fontWeight: FontWeight.w500,
              height: 1,
              shadows: shadows,
            ),
          ),
      ],
    );
    if (!showBadge) return content;

    final chipBorder = ThemeRegistry.active.borders.chipBorder;
    return Container(
      height: tvPx(40),
      padding: EdgeInsets.symmetric(horizontal: tvPx(12)),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(tvPx(8)),
        border: chipBorder.color.a > 0.5
            ? Border.fromBorderSide(
                chipBorder.copyWith(color: AppColorScheme.accent),
              )
            : null,
      ),
      child: content,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (inline) return _buildInline();
    final media = MediaQuery.of(context);
    final isLargeLayout = media.size.width >= 1000 ||
        (media.orientation == Orientation.landscape && media.size.width >= 700);
    final valueText =
        this.valueText ?? RatingIconProvider.formatRating(source, value);
    final labelText = RatingIconProvider.sourceDisplayName(source);
    final valueFontSize = 14.0;
    final labelFontSize = isLargeLayout ? 9.0 : 8.0;
    final iconHeight = isLargeLayout ? 18.0 : 15.0;
    final starSize = isLargeLayout ? 16.0 : 14.0;

    final ratingContent = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (source == 'stars' || source == 'personal') ...[
              Text(
                '\u2605',
                style: TextStyle(
                  // The viewer's own star wears the accent so it never reads
                  // as another community score.
                  color: source == 'personal'
                      ? AppColorScheme.accent
                      : const Color(0xFFFFC107),
                  fontSize: starSize,
                  height: 1,
                  shadows: _textShadows,
                ),
              ),
              const SizedBox(width: 4),
            ] else ...[
              _RatingIcon(source: source, value: value, height: iconHeight),
              const SizedBox(width: 5),
            ],
            Text(
              valueText,
              style: TextStyle(
                color: AppColorScheme.onSurface,
                fontSize: valueFontSize,
                fontWeight: FontWeight.w700,
                height: 1,
                shadows: _textShadows,
              ),
            ),
          ],
        ),
        if (showLabel)
          Text(
            labelText,
            style: TextStyle(
              color: AppColorScheme.onSurface,
              fontSize: labelFontSize,
              fontWeight: FontWeight.w500,
              height: 1.1,
              shadows: _textShadows,
            ),
          ),
      ],
    );

    if (!showBadge) {
      return ratingContent;
    }

    final chipBorder = ThemeRegistry.active.borders.chipBorder;
    final badgeBorder = chipBorder.color.a > 0.5
        ? Border.fromBorderSide(chipBorder.copyWith(color: AppColorScheme.accent))
        : null;
    final badge = Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLargeLayout ? 8 : 6,
        vertical: isLargeLayout ? 4 : 3,
      ),
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.45),
        borderRadius: AppRadius.circular(4),
        border: badgeBorder,
      ),
      child: ratingContent,
    );
    return ClipRRect(borderRadius: AppRadius.circular(4), child: badge);
  }
}

class _RatingIcon extends StatelessWidget {
  final String source;
  final double value;
  final double height;

  const _RatingIcon({
    required this.source,
    required this.value,
    this.height = 20,
  });

  @override
  Widget build(BuildContext context) {
    final assetPath = RatingIconProvider.getIconAssetPath(
      source,
      value.toInt(),
    );

    if (assetPath == null) return const SizedBox.shrink();

    return Image.asset(
      assetPath,
      height: height,
      width: height * RatingIconProvider.aspectRatio(assetPath),
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  }
}
