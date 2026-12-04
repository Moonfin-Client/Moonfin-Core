import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/media_card.dart';
import '../../../widgets/skeleton/skeleton_shimmer.dart';
import 'marquee_layout.dart';
import 'marquee_rows.dart';
import 'marquee_theme.dart';

UserPreferences? get _prefs => GetIt.instance.isRegistered<UserPreferences>()
    ? GetIt.instance<UserPreferences>()
    : null;

/// A grey bar as tall as one line of text in [fontSize], so the line it
/// stands for takes its place without moving what's under it.
Widget _line(
  double fontSize,
  double width, {
  double? height,
  bool center = false,
}) => Stack(
  alignment: center
      ? AlignmentDirectional.center
      : AlignmentDirectional.centerStart,
  children: [
    // ponytail: an invisible line of the real size, so the bar's room
    // follows the font; a line height per layout if this ever shows.
    Opacity(
      opacity: 0,
      child: Text(' ', style: TextStyle(fontSize: fontSize, height: height)),
    ),
    SkeletonBox(
      width: width,
      height: fontSize * 0.7,
      borderRadius: BorderRadius.circular(fontSize),
    ),
  ],
);

/// Grey stand-ins for the Marquee page while the item loads, where a film's
/// page puts them: tab bar, kicker, logo, tagline, info line, ratings,
/// synopsis, the strip and a row of cards. No backdrop until it loads.
class MarqueeSkeleton extends StatelessWidget {
  const MarqueeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final m = MarqueeMetrics.of(context, prefs: _prefs);
    final s = m.scale;
    final phone = m.isPhone;
    final width = phone ? m.contentWidth : m.heroWidth;
    final synopsis = TextStyle(fontSize: m.infoFont + 1, height: 1.45);
    final hero = Column(
      crossAxisAlignment: phone
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!phone) ...[
          _line(m.kickerFont, 140 * s),
          SizedBox(height: m.gap * 0.6),
        ],
        SkeletonBox(
          width: m.logoSize.width,
          height: m.logoSize.height,
          borderRadius: MarqueeTheme.circular(8 * s),
        ),
        SizedBox(height: m.gap),
        _line(m.titleFont, 300 * s, center: phone),
        SizedBox(height: m.gap * 0.6),
        _line(m.infoFont, math.min(420 * s, width), center: phone),
        SizedBox(height: m.gap * 0.6),
        SizedBox(
          height: m.isTv ? 22 : 26,
          child: Center(
            widthFactor: phone ? null : 1,
            child: SkeletonBox(width: 260 * s, height: 14 * s),
          ),
        ),
        SizedBox(height: m.gap),
        for (var i = 0; i < m.synopsisLines; i++)
          _line(
            synopsis.fontSize!,
            i == m.synopsisLines - 1 ? width * 0.75 : width,
            height: synopsis.height,
            center: phone,
          ),
        _line(synopsis.fontSize!, 40 * s, height: synopsis.height),
        SizedBox(height: m.gap * 1.4),
        // Wraps like the real strip, so a narrow phone doesn't overflow.
        Wrap(
          spacing: m.stripGap,
          runSpacing: m.stripGap,
          alignment: phone ? WrapAlignment.center : WrapAlignment.start,
          children: [
            SkeletonBox(
              width: m.ticketWidth,
              height: m.stripHeight,
              borderRadius: MarqueeTheme.circular(m.stripRadius),
            ),
            for (var i = 0; i < (phone ? 3 : 5); i++)
              SkeletonBox(
                width: m.iconCell,
                height: m.stripHeight,
                borderRadius: MarqueeTheme.circular(m.stripRadius),
              ),
          ],
        ),
        if (phone) ...[
          SizedBox(height: m.gap),
          _line(m.infoFont, 200, center: true),
        ],
      ],
    );
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(left: m.side, top: m.top),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: m.side),
            child: Align(
              alignment: phone
                  ? Alignment.center
                  : AlignmentDirectional.centerStart,
              child: SkeletonBox(
                width: math.min(4 * m.tabMinWidth, m.contentWidth),
                height: m.tabHeight,
                borderRadius: MarqueeTheme.circular(m.tabRadius),
              ),
            ),
          ),
          SizedBox(
            height: phone
                ? MediaQuery.sizeOf(context).height * 0.2
                : m.gap * 1.6,
          ),
          if (phone)
            Padding(
              padding: EdgeInsets.only(right: m.side),
              child: Center(child: hero),
            )
          else
            hero,
          SizedBox(height: m.gap * 2),
          MarqueeLoadingRow(metrics: m),
        ],
      ),
    );
  }
}

/// A row of grey cards the size the row's real ones will be, under [title]
/// (or a grey bar for it): a tab whose content is still on its way.
class MarqueeLoadingRow extends StatelessWidget {
  final String? title;
  final MarqueeMetrics metrics;

  const MarqueeLoadingRow({super.key, this.title, required this.metrics});

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    const aspect = 16 / 9;
    final width = m.cardWidthFor(aspect);
    final gap = marqueeCardGap(m, width);
    final headroom = MediaCard.focusHeadroom(
      width / aspect,
      expansion: _prefs?.get(UserPreferences.cardFocusExpansion) ?? false,
    );
    final height =
        MediaCard.layoutHeight(
          context,
          width: width,
          aspectRatio: aspect,
          hasSubtitle: true,
        ) +
        headroom +
        4;
    final title = this.title;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title != null)
          MarqueeRowTitle(title: title, metrics: m)
        else
          _line(m.rowTitleFont, 160 * m.scale),
        SizedBox(height: (m.isTv ? 10 : 12) * m.scale),
        SizedBox(
          height: height,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(top: headroom, right: m.side),
            itemCount: 8,
            separatorBuilder: (_, _) => SizedBox(width: gap),
            itemBuilder: (_, _) => SizedBox(
              width: width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SkeletonBox(width: width, height: width / aspect),
                  const SizedBox(height: 10),
                  SkeletonBox(width: width * 0.6, height: 10),
                  const SizedBox(height: 8),
                  SkeletonBox(width: width * 0.3, height: 8),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// The phone's season list while its episodes load: grey rows the shape of
/// the episode rows, under [title].
class MarqueeLoadingList extends StatelessWidget {
  final String title;
  final MarqueeMetrics metrics;

  const MarqueeLoadingList({
    super.key,
    required this.title,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      MarqueeRowTitle(title: title, metrics: metrics),
      const SizedBox(height: 14),
      for (var i = 0; i < 4; i++) ...[
        if (i > 0) const SizedBox(height: 20),
        Row(
          children: [
            const SkeletonBox(width: 136, height: 76.5),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  SkeletonBox(width: 140, height: 12),
                  SizedBox(height: 10),
                  SkeletonBox(width: 90, height: 10),
                ],
              ),
            ),
          ],
        ),
      ],
    ],
  );
}

/// A tab whose content didn't load: "Failed to load" and Retry, under
/// [title]. Retry is a stop of its own for the remote ([node]).
class MarqueeTabError extends StatefulWidget {
  final String title;
  final MarqueeMetrics metrics;
  final FocusNode node;
  final VoidCallback onRetry;
  final VoidCallback onUp;
  final VoidCallback onDown;

  const MarqueeTabError({
    super.key,
    required this.title,
    required this.metrics,
    required this.node,
    required this.onRetry,
    required this.onUp,
    required this.onDown,
  });

  @override
  State<MarqueeTabError> createState() => _MarqueeTabErrorState();
}

class _MarqueeTabErrorState extends State<MarqueeTabError> {
  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final s = m.scale;
    final l10n = AppLocalizations.of(context);
    final retry = MarqueeRetryButton(
      metrics: m,
      node: widget.node,
      onRetry: widget.onRetry,
      onUp: widget.onUp,
      onDown: widget.onDown,
    );
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          MarqueeRowTitle(title: widget.title, metrics: m),
          SizedBox(height: (m.isTv ? 10 : 12) * s),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all((m.isPhone ? 20 : 40) * s),
            decoration: BoxDecoration(
              color: MarqueeTheme.bar,
              borderRadius: MarqueeTheme.circular(12 * s),
            ),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 28 * s,
              runSpacing: 16,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 28 * s,
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      size: 56 * s,
                      color: MarqueeTheme.faint,
                    ),
                    Text(
                      l10n.failedToLoad,
                      style: TextStyle(
                        fontSize: m.rowTitleFont,
                        fontWeight: FontWeight.w600,
                        color: MarqueeTheme.text,
                      ),
                    ),
                  ],
                ),
                retry,
              ],
            ),
          ),
        ],
    );
  }
}

/// Retry, as a pill in the accent. Select or a click presses it; Up and
/// Down, when given, hand focus on.
class MarqueeRetryButton extends StatefulWidget {
  final MarqueeMetrics metrics;
  final VoidCallback onRetry;
  final FocusNode? node;
  final VoidCallback? onUp;
  final VoidCallback? onDown;

  const MarqueeRetryButton({
    super.key,
    required this.metrics,
    required this.onRetry,
    this.node,
    this.onUp,
    this.onDown,
  });

  @override
  State<MarqueeRetryButton> createState() => _MarqueeRetryButtonState();
}

class _MarqueeRetryButtonState extends State<MarqueeRetryButton> {
  bool _hovered = false;

  KeyEventResult _onKey(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isSelectKey && event is KeyDownEvent) {
      widget.onRetry();
      return KeyEventResult.handled;
    }
    final move = switch (key) {
      LogicalKeyboardKey.arrowUp => widget.onUp,
      LogicalKeyboardKey.arrowDown => widget.onDown,
      _ => null,
    };
    if (move == null) return KeyEventResult.ignored;
    move();
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final s = m.scale;
    return Focus(
      focusNode: widget.node,
      onKeyEvent: (_, event) => _onKey(event),
      onFocusChange: (_) => setState(() {}),
      child: Builder(
        builder: (context) {
          final lit =
              m.drawsFocus && (Focus.of(context).hasFocus || _hovered);
          return MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: widget.onRetry,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                padding: EdgeInsets.symmetric(
                  horizontal: 36 * s,
                  vertical: 9 * s,
                ),
                decoration: BoxDecoration(
                  color: MarqueeTheme.accent,
                  borderRadius: MarqueeTheme.circular(999),
                  border: Border.all(
                    color: lit ? MarqueeTheme.focusRing : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context).retry,
                  style: TextStyle(
                    fontSize: m.infoFont + 1,
                    fontWeight: FontWeight.w700,
                    color: MarqueeTheme.onAccent,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
