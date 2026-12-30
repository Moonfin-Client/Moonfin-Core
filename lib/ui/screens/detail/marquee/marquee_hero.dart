import 'package:flutter/material.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/original_title.dart';
import '../../../../util/overview_text.dart';
import '../../../widgets/live_tv/incomplete_recording.dart';
import '../../../widgets/live_tv/recorded_by.dart';
import '../../../widgets/logo_view.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/rating_display.dart';
import '../detail_logo.dart';
import '../item_detail_screen.dart';
import 'marquee_info_line.dart';
import 'marquee_layout.dart';
import 'marquee_media_line.dart';
import 'marquee_music.dart';
import 'marquee_person.dart';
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
  final String? selectedMediaSourceId;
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

  /// Keeps the same height whatever the item: the ratings line and the
  /// synopsis keep their room even when empty or still loading, so the rows
  /// below don't move as picks change. TV and desktop series pages.
  final bool steady;

  /// Said after NOW SHOWING: a collection's "3 films". A person's kicker
  /// is this alone ("In 42 titles").
  final String? kickerNote;

  /// The pills show elsewhere on the page (after a show's Seasons title),
  /// so the info line keeps its text only.
  final bool pillsElsewhere;

  const MarqueeHero({
    super.key,
    required this.item,
    required this.vm,
    this.selectedMediaSourceId,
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
    this.steady = false,
    this.kickerNote,
    this.pillsElsewhere = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final m = metrics;
    final now = switch (item.type) {
      'Book' => l10n.marqueeNowReading,
      'AudioBook' || 'MusicAlbum' || 'MusicArtist' || 'Playlist' =>
        l10n.nowPlaying,
      'Person' => null,
      _ when marqueeComingSoon(item) => l10n.marqueeComingSoon,
      _ => l10n.marqueeNowShowing,
    };
    final words = [?now, ?kickerNote];
    // A person with no titles here has nothing to say there: no line at all.
    final kicker = words.isEmpty
        ? null
        : Text(
            words.join(' · ').toUpperCase(),
            style: TextStyle(
              fontSize: m.kickerFont,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              color: MarqueeTheme.faint,
            ),
          );
    return compact ? _compact(kicker) : _full(context, kicker);
  }

  /// A book, an audiobook, an album, an artist or a playlist puts its cover
  /// beside a big title instead of a logo, which it rarely has.
  bool get _coverHero => marqueeHasCoverHero(item.type);

  /// The cover, its title, the line under it (author, series), the info
  /// line and on TV and desktop the [synopsis]: beside each other on TV and
  /// desktop, stacked and centered on the phone. Steady, the title and the
  /// line under it keep one line each, so the header keeps its height from
  /// one book to the next.
  Widget _coverHeader(BuildContext context, {Widget? synopsis}) {
    final m = metrics;
    final phone = m.isPhone;
    final l10n = AppLocalizations.of(context);
    // Only a book's cover is upright; a person's photo is round.
    final square = item.type != 'Book';
    final round = item.type == 'Person';
    final height = switch (m.layout) {
      MarqueeLayout.tv => 126.0,
      MarqueeLayout.desktop => 174 * m.scale,
      MarqueeLayout.phone => square ? 170.0 : 186.0,
    };
    final width = square ? height : height * 2 / 3;
    final tag = item.primaryImageTag;
    final cover = ClipRRect(
      borderRadius: round
          ? BorderRadius.circular(height / 2)
          : MarqueeTheme.circular(8 * m.scale),
      child: SizedBox(
        width: width,
        height: height,
        child: tag == null
            ? ColoredBox(
                color: MarqueeTheme.placeholder,
                child: Icon(
                  switch (item.type) {
                    'Book' => Icons.menu_book_rounded,
                    'MusicAlbum' => Icons.album_rounded,
                    'MusicArtist' || 'Person' => Icons.person_rounded,
                    'Playlist' => Icons.queue_music_rounded,
                    _ => Icons.headphones_rounded,
                  },
                  size: width * 0.35,
                  color: MarqueeTheme.faint,
                ),
              )
            : OfflineAwareImage(
                imageUrl: vm.imageApi.getPrimaryImageUrl(
                  item.id,
                  maxHeight: (height * 2).round(),
                  tag: tag,
                ),
                fit: BoxFit.cover,
              ),
      ),
    );
    final byline = item.type == 'Person'
        ? marqueePersonLine(
            item,
            l10n,
            locale: Localizations.localeOf(context).toString(),
            birthplace: sections.shows(DetailSection.birthplace),
          )
        : marqueeByline(item, l10n);
    final align = phone ? TextAlign.center : TextAlign.start;
    final head = Column(
      crossAxisAlignment: phone
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          detailHeading(prefs, item),
          maxLines: steady ? 1 : 2,
          overflow: TextOverflow.ellipsis,
          textAlign: align,
          style: TextStyle(
            fontSize: switch (m.layout) {
              MarqueeLayout.tv => 20.0,
              MarqueeLayout.desktop => 32 * m.scale,
              MarqueeLayout.phone => 24.0,
            },
            height: 1.15,
            fontWeight: FontWeight.w700,
            color: MarqueeTheme.text,
          ),
        ),
        if (byline != null || steady) ...[
          SizedBox(height: m.gap * 0.5),
          Text(
            byline ?? '',
            maxLines: steady ? 1 : 2,
            overflow: TextOverflow.ellipsis,
            textAlign: align,
            style: TextStyle(
              fontSize: m.infoFont + (m.isTv ? 1 : 3),
              fontWeight: FontWeight.w600,
              color: MarqueeTheme.muted,
            ),
          ),
        ],
        // A person's facts are the line above.
        if (item.type != 'Person') ...[
          SizedBox(height: m.gap * 0.6),
          MarqueeInfoLine(
            item: item,
            vm: vm,
            selectedMediaSourceId: selectedMediaSourceId,
            metrics: m,
            parts: _infoParts,
          ),
        ],
        if (synopsis != null) ...[SizedBox(height: m.gap * 0.8), synopsis],
      ],
    );
    if (phone) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [cover, SizedBox(height: m.gap * 1.4), head],
      );
    }
    return Row(
      crossAxisAlignment: synopsis != null
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        cover,
        SizedBox(width: 24 * m.scale),
        Flexible(child: head),
      ],
    );
  }

  /// An episode or a season shows its show's logo and name.
  bool get _partOfShow => item.type == 'Episode' || item.type == 'Season';

  ({String id, String tag})? get _logo => detailLogoRef(item, sections);

  /// A title not in the library has its pills beside the strip.
  MarqueeInfoParts get _infoParts => vm.isSeerrOnly || pillsElsewhere
      ? MarqueeInfoParts.text
      : MarqueeInfoParts.all;

  bool get _hasLogo => _logo != null;

  /// The line under the logo: an episode's number and name, a season's
  /// name, else the tagline.
  String? _titleLineOf(AppLocalizations l10n) {
    if (item.type == 'Episode') {
      return [?item.seasonEpisodeLabel(l10n), item.name].join(' · ');
    }
    if (item.type == 'Season') return item.name;
    // A collection's name, under its logo; without one the name is already
    // the title in the logo's box.
    if (item.type == 'BoxSet' && _hasLogo) return item.name;
    return detailTagline(item, sections);
  }

  /// The logo in its box, or the title as text at the foot of the same box.
  /// With [hug] the box takes the mark's own height, so a short logo leaves
  /// no gap above it.
  Widget _mark(Size size, {bool hug = false}) {
    final m = metrics;
    final align = m.isPhone ? Alignment.bottomCenter : Alignment.bottomLeft;
    final logo = _logo;
    final child = logo != null
        ? LogoView(
            imageUrl: vm.imageApi.getLogoImageUrl(
              logo.id,
              maxWidth: 700,
              tag: logo.tag,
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
    if (hug) {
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

  Widget _full(BuildContext context, Widget? kicker) {
    final m = metrics;
    final phone = m.isPhone;
    final tagline = _titleLineOf(AppLocalizations.of(context));
    final episode = item.type == 'Episode';
    final original = episode
        ? null
        : detailOriginalTitleLine(prefs, item, hasLogo: _hasLogo);
    // An episode has one or two ratings: on TV and desktop they join the
    // info line, which keeps their height whether they are on or not.
    final inlineRatings = episode && !phone;
    final ratingsHeight = m.isTv ? 22.0 : 26.0;
    final ratings = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: vm.ratings,
      ratingPages: vm.ratingPages,
      prefs: prefs,
      centered: phone,
    );
    final overview = this.overview;
    final textAlign = phone ? TextAlign.center : TextAlign.start;
    // A season tab on TV and desktop: two lines, More at the end of the
    // second, so the rows below sit a line higher.
    final synopsisLines = !phone && episode ? 2 : null;
    final synopsis = overview != null || steady
        ? ConstrainedBox(
            // Room for the cut synopsis and its "More".
            constraints: BoxConstraints(
              minHeight: steady
                  ? MediaQuery.textScalerOf(context).scale(m.infoFont + 1) *
                        1.45 *
                        (synopsisLines ?? m.synopsisLines)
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
                    lines: synopsisLines,
                    steady: steady,
                  ),
          )
        : null;
    // A cover hero has the synopsis beside the cover on TV and desktop, so
    // a book without one leaves no hole under the header.
    final beside = _coverHero && !phone;

    final text = <Widget>[
      // Steady, the line keeps its room while empty, so the rows below don't
      // move from one pick to the next. Not on the Series tab: a picked
      // season keeps the show's line, so the row is only there with a
      // tagline.
      if (!_coverHero &&
          ((tagline != null && tagline.isNotEmpty) ||
              (steady && item.type != 'Series'))) ...[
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
                !episode &&
                    item.type != 'Season' &&
                    !(item.type == 'BoxSet' && _hasLogo)
                ? FontStyle.italic
                : FontStyle.normal,
            color: MarqueeTheme.text,
          ),
        ),
      ],
      if (original != null && !_coverHero) ...[
        SizedBox(height: m.gap * 0.4),
        OriginalTitleSubtitle(
          text: original,
          fontSize: m.infoFont + 1,
          textAlign: textAlign,
        ),
      ],
      // The cover hero has its info line beside the cover.
      if (!_coverHero) ...[
        SizedBox(height: m.gap * 0.6),
        if (inlineRatings)
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: ratingsHeight),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 12 * m.scale,
              children: [
                Flexible(
                  child: MarqueeInfoLine(
                    item: item,
                    vm: vm,
                    selectedMediaSourceId: selectedMediaSourceId,
                    metrics: m,
                    parts: _infoParts,
                  ),
                ),
                if (ratings != null)
                  SizedBox(
                    height: ratingsHeight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: ratings,
                    ),
                  ),
              ],
            ),
          )
        else
          MarqueeInfoLine(
            item: item,
            vm: vm,
            selectedMediaSourceId: selectedMediaSourceId,
            metrics: m,
            parts: _infoParts,
          ),
        IncompleteRecordingDetailLine(itemId: item.id, textAlign: textAlign),
        // It would move the rows below between picks; the card has the badge.
        if (!steady) RecordedByDetailLine(item: item, textAlign: textAlign),
      ],
      if (ratings != null && !inlineRatings) ...[
        SizedBox(height: m.gap * 0.6),
        // The shared row is drawn at a fixed size; on TV it reads too
        // large next to the info line, so it is scaled down a little.
        if (m.isTv)
          SizedBox(
            height: ratingsHeight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: ratings,
            ),
          )
        else
          ratings,
      ],
      // On the Series tab a picked season changes the synopsis and nothing
      // else, so it fades on its own. Elsewhere it fades with the rest.
      if (synopsis != null && !beside) ...[
        SizedBox(height: m.gap),
        if (item.type == 'Series')
          _fadeIn(synopsis, key: 'synopsis|${overview ?? ''}')
        else
          synopsis,
      ],
    ];
    final lines = <Widget>[
      // The phone has no kicker: centered over the art it reads as clutter.
      if (!phone && kicker != null) ...[
        kicker,
        SizedBox(height: m.gap * 0.6),
      ],
      if (_coverHero)
        _fadeIn(
          _coverHeader(context, synopsis: beside ? synopsis : null),
        )
      else
        _mark(m.logoSize, hug: true),
      // The text that changes with a pick (a cover hero's is in its header).
      if (steady && !_coverHero)
        _fadeIn(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: text,
          ),
        )
      else
        ...text,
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

  /// Steady, the text that changes with a pick fades in on each new one, as
  /// home's info area does, rather than snapping. [key] says what counts as
  /// new: the item by default.
  Widget _fadeIn(Widget child, {String? key}) {
    if (!steady) return child;
    return TweenAnimationBuilder<double>(
      key: ValueKey(key ?? item.id),
      tween: Tween(begin: 0.25, end: 1),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      builder: (context, opacity, child) =>
          Opacity(opacity: opacity, child: child),
      child: child,
    );
  }

  Widget _compact(Widget? kicker) {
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
              // A file's line goes under the strip; a plain text line (a
              // Seerr title's status, a playlist's kinds) beside it, as on
              // the first tab.
              children: mediaLine is MarqueeTextLine
                  ? [
                      Row(
                        children: [
                          strip,
                          SizedBox(width: 20 * m.scale),
                          Flexible(child: mediaLine),
                        ],
                      ),
                    ]
                  : [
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
        if (!m.isPhone && kicker != null) ...[
          kicker,
          SizedBox(height: m.gap * 0.6),
        ],
        body,
      ],
    );
  }
}

/// Types whose hero is a cover beside a big title rather than a logo.
bool marqueeHasCoverHero(String? type) => switch (type) {
  'Book' ||
  'AudioBook' ||
  'MusicAlbum' ||
  'MusicArtist' ||
  'Playlist' ||
  'Person' => true,
  _ => false,
};

/// The line under a cover hero's title. A book or an audiobook gets its
/// author, then the book an audiobook file is part of, or for a book its
/// series and number in it. An album gets its artist, an artist where they
/// come from and when, and a playlist "Playlist". Null with none.
String? marqueeByline(AggregatedItem item, AppLocalizations l10n) {
  switch (item.type) {
    case 'MusicAlbum':
      return marqueeAlbumArtist(item)?.name;
    case 'MusicArtist':
      return marqueeArtistLine(item);
    case 'Playlist':
      return l10n.playlist;
  }
  final series = item.type == 'Book' ? item.seriesName?.trim() : null;
  final number = item.indexNumber;
  final parts = [
    ?bookAuthorName(item),
    ?item.partOfBook,
    if (series != null && series.isNotEmpty)
      number == null ? series : l10n.marqueeSeriesBook(series, number),
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

