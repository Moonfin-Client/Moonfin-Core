import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/platform_detection.dart';
import '../../../widgets/top_toolbar.dart';
import '../detail_layout_metrics.dart';

/// The three ways Marquee lays a page out.
enum MarqueeLayout { tv, desktop, phone }

/// TV UI gets the TV layout. A desktop window of 600 or more, a tablet on its
/// side and a phone on its side at 700 or more get the desktop one, as
/// Classic decides. Everything else, a tablet upright included, gets the
/// phone one.
MarqueeLayout marqueeLayoutOf(BuildContext context) {
  if (PlatformDetection.isTV) return MarqueeLayout.tv;
  return useDesktopDetailLayout(context)
      ? MarqueeLayout.desktop
      : MarqueeLayout.phone;
}

/// Every size Marquee draws with, for one layout. Desktop values are at the
/// 1440 wide design and grow with the desktop zoom.
@immutable
class MarqueeMetrics {
  const MarqueeMetrics._({
    required this.layout,
    required this.scale,
    required this.side,
    required this.top,
    required this.contentWidth,
    required this.tabHeight,
    required this.tabMinWidth,
    required this.tabMaxWidth,
    required this.tabFont,
    required this.logoSize,
    required this.compactLogoSize,
    required this.titleFont,
    required this.kickerFont,
    required this.infoFont,
    required this.synopsisLines,
    required this.stripHeight,
    required this.ticketWidth,
    required this.iconCell,
    required this.wideCard,
    required this.posterCard,
    required this.squareCard,
    required this.rowTitleFont,
    required this.personPhoto,
    required this.gap,
    this.tabsPerLine = 0,
  });

  final MarqueeLayout layout;
  final double scale;

  /// Leading inset of the page, and the trailing one on the phone.
  final double side;

  /// Where the tab bar starts, clear of the toolbar.
  final double top;

  /// The width hero, strip and lists keep to on the phone layout: the
  /// screen on a phone, 560 centered on a tablet held upright.
  final double contentWidth;

  final double tabHeight;
  final double tabMinWidth;
  final double tabMaxWidth;
  final double tabFont;
  final Size logoSize;
  final Size compactLogoSize;
  final double titleFont;
  final double kickerFont;
  final double infoFont;
  final int synopsisLines;
  final double stripHeight;
  final double ticketWidth;

  /// A strip button's side: square, as tall as the ticket.
  final double iconCell;

  /// The space between the strip's buttons, the shared row's own
  /// (`DetailActionButtons`' buttonSpacing with `marqueeStyle`).
  double get stripGap => isPhone ? 8 : 8 * scale;

  /// The corners of the ticket and the icon tiles.
  double get stripRadius => stripHeight * 0.3;

  /// The corners of a tab: a full pill.
  double get tabRadius => tabHeight / 2;

  /// Card widths for 16:9, 2:3 and 1:1 art.
  final double wideCard;
  final double posterCard;
  final double squareCard;
  final double rowTitleFont;
  final double personPhoto;

  /// The vertical rhythm between the blocks of the page.
  final double gap;

  /// How many tabs a line holds on the phone layout before the bar wraps to
  /// a second line. Zero on TV and desktop, where the bar is one line.
  final int tabsPerLine;

  bool get isTv => layout == MarqueeLayout.tv;
  bool get isPhone => layout == MarqueeLayout.phone;

  /// How far the hero reaches on TV and desktop: the strip's width, the
  /// ticket and five icons. The synopsis and the tab bar stop there, so the
  /// left column ends on one line. The phone keeps a column of 560 at most.
  double get heroWidth =>
      isPhone ? 560 : ticketWidth + 5 * (iconCell + stripGap);

  /// Whether focus shows, and the lists take it. Down to the input, not the
  /// layout: a narrow browser window gets the phone layout and a keyboard
  /// (a native desktop window never gets that narrow).
  bool get drawsFocus => !PlatformDetection.useMobileUi;

  /// The card width for art of [aspectRatio].
  double cardWidthFor(double aspectRatio) => aspectRatio > 1.2
      ? wideCard
      : (aspectRatio < 0.9 ? posterCard : squareCard);

  static MarqueeMetrics of(BuildContext context, {UserPreferences? prefs}) {
    final layout = marqueeLayoutOf(context);
    final size = MediaQuery.sizeOf(context);
    // On TV the tab bar sits in the toolbar's empty lower band (y 80), where
    // the one-screen page needs it. Desktop has the room to clear it.
    final top =
        MediaQuery.paddingOf(context).top +
        TopToolbar.baseHeightFor(context) +
        switch (layout) {
          MarqueeLayout.tv => -15,
          MarqueeLayout.desktop => 16,
          MarqueeLayout.phone => -4,
        };
    final sidebar =
        prefs?.get(UserPreferences.navbarPosition) == NavbarPosition.left;
    switch (layout) {
      case MarqueeLayout.tv:
        return MarqueeMetrics._(
          layout: layout,
          scale: 1,
          side: sidebar ? 120 : 48,
          top: top,
          contentWidth: size.width,
          tabHeight: 36,
          tabMinWidth: 96,
          tabMaxWidth: 150,
          tabFont: 14,
          logoSize: const Size(220, 54),
          compactLogoSize: const Size(160, 44),
          titleFont: 15,
          kickerFont: 11,
          infoFont: 11,
          synopsisLines: 3,
          stripHeight: 40,
          ticketWidth: 220,
          iconCell: 40,
          wideCard: 168,
          // The share of the width desktop posters take (150 of 1440), so
          // a poster's badges have room.
          posterCard: 100,
          squareCard: 94,
          rowTitleFont: 14,
          personPhoto: 68,
          gap: 10,
        );
      case MarqueeLayout.desktop:
        final s = detailDesktopScale(prefs: prefs);
        return MarqueeMetrics._(
          layout: layout,
          scale: s,
          side: (sidebar ? 120 : 64) * s,
          top: top,
          contentWidth: size.width,
          tabHeight: 40 * s,
          tabMinWidth: 104 * s,
          tabMaxWidth: 160 * s,
          tabFont: 15 * s,
          logoSize: Size(440 * s, 124 * s),
          compactLogoSize: Size(280 * s, 76 * s),
          titleFont: 17 * s,
          kickerFont: 14 * s,
          infoFont: 13 * s,
          synopsisLines: 3,
          stripHeight: 52 * s,
          ticketWidth: 300 * s,
          iconCell: 52 * s,
          wideCard: 280 * s,
          posterCard: 150 * s,
          squareCard: 180 * s,
          rowTitleFont: 17 * s,
          personPhoto: 120 * s,
          gap: 16 * s,
        );
      case MarqueeLayout.phone:
        return MarqueeMetrics._(
          layout: layout,
          scale: 1,
          side: 16,
          top: top,
          contentWidth: math.min(size.width - 32, 560),
          tabHeight: 40,
          tabMinWidth: 80,
          tabMaxWidth: 150,
          tabFont: 15,
          // Every phone tab keeps the full-size logo: the art window above
          // it is the same on every tab.
          logoSize: const Size(240, 64),
          compactLogoSize: const Size(240, 64),
          titleFont: 16,
          kickerFont: 12,
          infoFont: 12,
          synopsisLines: 3,
          stripHeight: 48,
          ticketWidth: 192,
          iconCell: 48,
          wideCard: 200,
          posterCard: 110,
          squareCard: 140,
          rowTitleFont: 16,
          personPhoto: 72,
          gap: 12,
          tabsPerLine: size.width >= 600 ? 6 : 4,
        );
    }
  }
}
