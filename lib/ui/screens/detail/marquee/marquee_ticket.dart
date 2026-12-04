import 'package:flutter/material.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/adaptive/sf_symbol.dart';
import 'marquee_layout.dart';
import 'marquee_series.dart';
import 'marquee_theme.dart';

/// What the ticket's stub says for [item], or null for no stub.
///
/// A film or an audiobook shows its runtime (an audiobook being listened to
/// shows its chapter instead, set by the page), an episode its number, a
/// show or a season the
/// episode Play starts ([next], the first one when everything is watched), a
/// book how far in the reader is.
String? marqueeStub(
  AggregatedItem item,
  AppLocalizations l10n, {
  AggregatedItem? next,
}) {
  switch (item.type) {
    case 'Episode':
      if (marqueeEpisodeCode(item, l10n) case final code?) return code;
      final runtime = item.runtime;
      return runtime == null || runtime <= Duration.zero
          ? null
          : formatRuntimeShort(runtime);
    case 'Movie' || 'Video' || 'MusicVideo' || 'AudioBook':
      final runtime = item.runtime;
      return runtime == null || runtime <= Duration.zero
          ? null
          : formatRuntimeShort(runtime);
    case 'Series' || 'Season':
      return next == null ? null : marqueeEpisodeCode(next, l10n);
    case 'Book':
      final percent = item.playedPercentage;
      if (percent == null || percent <= 0 || percent >= 100) return null;
      // Rounding must not read 0% or 100% on a book still in progress.
      return '${percent.round().clamp(1, 99)}%';
    default:
      // A collection's, music's and a playlist's stubs are set by the page,
      // which has what they count.
      return null;
  }
}

/// One button of the Marquee strip, drawn for [DetailActionButtons] when it
/// runs with `marqueeStyle`. Play is the ticket, with a perforation and the
/// stub; every other button is a square icon tile beside it.
class MarqueeButtonFace extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final bool isPrimary;
  final bool isActive;
  final Color? activeColor;
  final bool focused;
  final String? stub;

  const MarqueeButtonFace({
    super.key,
    required this.label,
    required this.icon,
    required this.iconBuilder,
    required this.isPrimary,
    required this.isActive,
    required this.activeColor,
    required this.focused,
    required this.stub,
  });

  @override
  Widget build(BuildContext context) {
    final m = MarqueeMetrics.of(context);
    return isPrimary && !MarqueeIconsOnly.of(context)
        ? _ticket(context, m)
        : _cell(m);
  }

  Widget _glyph(double size, Color color) {
    final builder = iconBuilder;
    if (builder != null) return builder(size, color);
    return AdaptiveIcon(
      icon ?? Icons.play_arrow_rounded,
      size: size,
      color: color,
    );
  }

  /// In the focused button colors (white in the default theme), so focus
  /// grows it a little instead of changing its color. TV, with no pointer,
  /// needs more: there it rests lighter than the other buttons and turns
  /// white with focus.
  /// On TV and desktop it widens for a long label, the phone keeps its width.
  Widget _ticket(BuildContext context, MarqueeMetrics m) {
    // "Play" on a watched episode reads "Replay", the word the shared row
    // gives a watched season.
    final l10n = AppLocalizations.of(context);
    final label = this.label == l10n.play && MarqueeReplay.of(context)
        ? l10n.replay
        : this.label;
    final resting = m.isTv && !focused;
    final fill = resting
        ? MarqueeTheme.ticketResting
        : MarqueeTheme.ticketFocused;
    final ink = resting ? MarqueeTheme.text : MarqueeTheme.onTicketFocused;
    final font = (m.isTv ? 13.0 : 15.0) * m.scale;
    final stub = this.stub;
    final body = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      height: m.stripHeight,
      constraints: m.isPhone
          ? BoxConstraints.tightFor(width: m.ticketWidth)
          : BoxConstraints(
              minWidth: m.ticketWidth,
              maxWidth: m.ticketWidth * 1.6,
            ),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: MarqueeTheme.circular(m.stripRadius),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10 * m.scale),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _glyph(font + 8, ink),
                  SizedBox(width: 6 * m.scale),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: font,
                        fontWeight: FontWeight.w600,
                        color: ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (stub != null) ...[
            _Perforation(color: ink, height: m.stripHeight * 0.7),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12 * m.scale),
              child: Text(
                stub,
                maxLines: 1,
                style: TextStyle(
                  fontSize: font - 2,
                  fontWeight: FontWeight.w700,
                  color: ink,
                ),
              ),
            ),
          ],
        ],
      ),
    );
    return Semantics(
      button: true,
      label: stub == null ? label : '$label, $stub',
      child: AnimatedScale(
        scale: focused && !m.isPhone ? 1.06 : 1,
        duration: const Duration(milliseconds: 120),
        child: m.isPhone ? body : IntrinsicWidth(child: body),
      ),
    );
  }

  Widget _cell(MarqueeMetrics m) {
    final color = focused
        ? MarqueeTheme.onTicketFocused
        : (isActive && activeColor != null ? activeColor! : MarqueeTheme.text);
    final cell = AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      width: m.iconCell,
      height: m.stripHeight,
      decoration: BoxDecoration(
        color: focused ? MarqueeTheme.ticketFocused : MarqueeTheme.bar,
        borderRadius: MarqueeTheme.circular(m.stripRadius),
        border: Border.all(color: MarqueeTheme.barBorder),
      ),
      alignment: Alignment.center,
      child: _glyph((m.isTv ? 20.0 : 22.0) * m.scale, color),
    );
    return Semantics(
      button: true,
      label: label,
      child: m.isTv ? cell : Tooltip(message: label, child: cell),
    );
  }
}

/// The dotted tear line between the ticket and its stub.
class _Perforation extends StatelessWidget {
  final Color color;
  final double height;

  const _Perforation({required this.color, required this.height});

  @override
  Widget build(BuildContext context) {
    const dot = 3.0;
    final count = (height / (dot * 2)).floor().clamp(3, 12);
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (var i = 0; i < count; i++)
            Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(
                color: color,
                shape: MarqueeTheme.pixel
                    ? BoxShape.rectangle
                    : BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}

/// Marks the strip below as a watched episode's, so its "Play" reads
/// "Replay". Kept on Marquee's side: the shared row says "Play" for any
/// episode.
class MarqueeReplay extends InheritedWidget {
  const MarqueeReplay({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MarqueeReplay>() != null;

  @override
  bool updateShouldNotify(MarqueeReplay oldWidget) => false;
}

/// Marks the strip below as waiting for a new pick while focus may still be
/// on it: its buttons take no Select until [holding] is false. Always in the
/// tree, so the strip keeps its state when it stops waiting.
class MarqueeHold extends InheritedWidget {
  final bool holding;

  const MarqueeHold({super.key, required this.holding, required super.child});

  /// Read from a key handler, so without a dependency.
  static bool of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<MarqueeHold>()?.holding ?? false;

  @override
  bool updateShouldNotify(MarqueeHold oldWidget) =>
      holding != oldWidget.holding;
}

/// Marks the strip below as one with no ticket, every button a square icon
/// tile: a person's page, whose shared row leads with Favorite.
class MarqueeIconsOnly extends InheritedWidget {
  const MarqueeIconsOnly({super.key, required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<MarqueeIconsOnly>() != null;

  @override
  bool updateShouldNotify(MarqueeIconsOnly oldWidget) => false;
}
