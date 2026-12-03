import 'package:flutter/material.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/original_title.dart';
import '../../../widgets/logo_view.dart';
import '../../../widgets/rating_display.dart';
import 'marquee_info_line.dart';
import 'marquee_layout.dart';
import 'marquee_series.dart';
import 'marquee_synopsis.dart';
import 'marquee_theme.dart';

/// Everything above the content: the kicker (not on the phone), the logo,
/// the lines under it
/// and the ticket strip. The first tab gets it in full; every other tab gets
/// the compact header, which keeps the kicker, a small logo, the strip and
/// the media line.
class MarqueeHero extends StatelessWidget {
  final AggregatedItem item;
  final ItemDetailViewModel vm;
  final UserPreferences prefs;
  final MarqueeMetrics metrics;
  final DetailSectionVisibility sections;
  final bool compact;

  /// The button row, with the ticket first.
  final Widget strip;
  final Widget mediaLine;

  /// The synopsis, or null when there is none or the viewer hid it.
  final String? overview;

  /// Focus for a synopsis that is cut, and where Up and Down leave it to.
  final FocusNode synopsisNode;
  final VoidCallback onSynopsisUp;
  final VoidCallback onSynopsisDown;

  /// The line under the logo in place of the item's own: a picked season's
  /// name on the Series tab.
  final String? titleLine;

  /// Keeps the same height whatever the item: the ratings line and the
  /// synopsis keep their room even when empty or still loading, so the rows
  /// below don't move as picks change. TV and desktop series pages.
  final bool steady;

  /// Said after NOW SHOWING: a collection's "3 films".
  final String? kickerNote;

  const MarqueeHero({
    super.key,
    required this.item,
    required this.vm,
    required this.prefs,
    required this.metrics,
    required this.sections,
    required this.compact,
    required this.strip,
    required this.mediaLine,
    required this.overview,
    required this.synopsisNode,
    required this.onSynopsisUp,
    required this.onSynopsisDown,
    this.titleLine,
    this.steady = false,
    this.kickerNote,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final m = metrics;
    final kicker = Text(
      [l10n.marqueeNowShowing, ?kickerNote].join(' · ').toUpperCase(),
      style: TextStyle(
        fontSize: m.kickerFont,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
        color: MarqueeTheme.faint,
      ),
    );
    return compact ? _compact(kicker) : _full(context, kicker);
  }

  /// An episode or a season shows its show's logo and name.
  bool get _partOfShow => item.type == 'Episode' || item.type == 'Season';

  String? get _logoTag => sections.shows(DetailSection.logo)
      ? item.logoImageTag ?? (_partOfShow ? item.seriesLogoImageTag : null)
      : null;

  String? get _logoId => item.logoImageTag != null
      ? item.id
      : (_partOfShow ? item.seriesId : null);

  bool get _hasLogo => _logoTag != null && (_logoId?.isNotEmpty ?? false);

  /// The line under the logo: an episode's number and name, a season's
  /// name, else the tagline.
  String? get _titleLine {
    if (titleLine != null) return titleLine;
    if (item.type == 'Episode') {
      return [?marqueeEpisodeCode(item), item.name].join(' · ');
    }
    if (item.type == 'Season') return item.name;
    // A collection's name, under its logo; without one the name is already
    // the title in the logo's box.
    if (item.type == 'BoxSet' && _hasLogo) return item.name;
    return sections.shows(DetailSection.tagline) ? item.tagline : null;
  }

  /// The logo in its box, or the title as text at the foot of the same box.
  /// With [hug] the box takes the mark's own height, so a short logo leaves
  /// no gap above it.
  Widget _mark(Size size, {bool hug = false}) {
    final m = metrics;
    final align = m.isPhone ? Alignment.bottomCenter : Alignment.bottomLeft;
    final child = _hasLogo
        ? LogoView(
            imageUrl: vm.imageApi.getLogoImageUrl(
              _logoId!,
              maxWidth: 700,
              tag: _logoTag,
            ),
            maxWidth: size.width,
            maxHeight: size.height,
          )
        : Text(
            detailHeading(
              prefs,
              item,
              title: _partOfShow ? item.seriesName ?? item.name : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: m.isPhone ? TextAlign.center : TextAlign.start,
            style: TextStyle(
              fontSize: size.height * 0.36,
              height: 1.1,
              fontWeight: FontWeight.w700,
              color: MarqueeTheme.text,
            ),
          );
    // Only a logo hugs: the title as text keeps the box's height, at its
    // foot, so a page without a logo keeps the same air.
    if (hug && _hasLogo) {
      return SizedBox(
        width: size.width,
        child: Align(alignment: align, child: child),
      );
    }
    return SizedBox.fromSize(
      size: size,
      child: Align(alignment: align, child: child),
    );
  }

  Widget _full(BuildContext context, Widget kicker) {
    final m = metrics;
    final phone = m.isPhone;
    final tagline = _titleLine;
    final episode = item.type == 'Episode';
    final original = episode
        ? null
        : detailOriginalTitleLine(prefs, item, hasLogo: _hasLogo);
    // Only an episode's TMDB rating arrives after the episode, so only then
    // does the line keep its room while empty. Otherwise the ratings are
    // there with the item, or never.
    final ratingsSlot =
        steady &&
        item.type == 'Episode' &&
        prefs.effectiveShowDetailRatings &&
        prefs.canFetchEpisodeRatings;
    final ratings = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: vm.ratings,
      prefs: prefs,
      centered: phone,
    );
    final overview = this.overview;
    final textAlign = phone ? TextAlign.center : TextAlign.start;

    final lines = <Widget>[
      // The phone has no kicker: centered over the art it reads as clutter.
      if (!phone) ...[kicker, SizedBox(height: m.gap * 0.6)],
      _mark(m.logoSize, hug: true),
      // Steady, the line keeps its room while empty: a show with no tagline
      // gets a season's name once a poster is picked, and the rows below
      // must not move.
      if ((tagline != null && tagline.isNotEmpty) || steady) ...[
        SizedBox(height: m.gap),
        Text(
          tagline ?? '',
          maxLines: phone ? 2 : 1,
          overflow: TextOverflow.ellipsis,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: m.titleFont,
            fontWeight: FontWeight.w700,
            // A tagline in italic; a name (episode, season, collection)
            // upright.
            fontStyle:
                titleLine == null &&
                    !episode &&
                    item.type != 'Season' &&
                    !(item.type == 'BoxSet' && _hasLogo)
                ? FontStyle.italic
                : FontStyle.normal,
            color: MarqueeTheme.text,
          ),
        ),
      ],
      if (original != null) ...[
        SizedBox(height: m.gap * 0.4),
        OriginalTitleSubtitle(
          text: original,
          fontSize: m.infoFont + 1,
          textAlign: textAlign,
        ),
      ],
      SizedBox(height: m.gap * 0.6),
      MarqueeInfoLine(item: item, vm: vm, metrics: m),
      if (ratings != null || ratingsSlot) ...[
        SizedBox(height: m.gap * 0.6),
        // The shared row is drawn at a fixed size; on TV it reads too
        // large next to the info line, so it is scaled down a little.
        if (m.isTv || ratingsSlot)
          SizedBox(
            height: m.isTv ? 22 : 26,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: ratings,
            ),
          )
        else
          ratings!,
      ],
      if (overview != null || steady) ...[
        SizedBox(height: m.gap),
        ConstrainedBox(
          // Room for the cut synopsis and its "More".
          constraints: BoxConstraints(
            minHeight: steady
                ? MediaQuery.textScalerOf(context).scale(m.infoFont + 1) *
                      1.45 *
                      m.synopsisLines
                : 0,
          ),
          child: overview == null
              ? const SizedBox.shrink()
              : MarqueeSynopsis(
                  text: overview,
                  metrics: m,
                  node: synopsisNode,
                  onUp: onSynopsisUp,
                  onDown: onSynopsisDown,
                  steady: steady,
                ),
        ),
      ],
      SizedBox(height: m.gap * 1.4),
      if (phone) ...[
        strip,
        SizedBox(height: m.gap),
        mediaLine,
      ] else
        // The strip is laid out at its own width, so the media line sits
        // right after it.
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            strip,
            SizedBox(width: 20 * m.scale),
            Flexible(child: mediaLine),
          ],
        ),
    ];
    return Column(
      crossAxisAlignment: phone
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: lines,
    );
  }

  Widget _compact(Widget kicker) {
    final m = metrics;
    final logo = _mark(m.compactLogoSize);
    final Widget body = switch (m.layout) {
      MarqueeLayout.phone => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          logo,
          SizedBox(height: m.gap),
          strip,
          SizedBox(height: m.gap * 0.8),
          mediaLine,
        ],
      ),
      MarqueeLayout.tv => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          logo,
          SizedBox(width: 16 * m.scale),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(mainAxisSize: MainAxisSize.min, children: [strip]),
                SizedBox(height: m.gap),
                mediaLine,
              ],
            ),
          ),
        ],
      ),
      MarqueeLayout.desktop => Row(
        children: [
          logo,
          SizedBox(width: 24 * m.scale),
          strip,
          SizedBox(width: 20 * m.scale),
          Flexible(child: mediaLine),
        ],
      ),
    };
    return Column(
      crossAxisAlignment: m.isPhone
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!m.isPhone) ...[kicker, SizedBox(height: m.gap * 0.6)],
        body,
      ],
    );
  }
}
