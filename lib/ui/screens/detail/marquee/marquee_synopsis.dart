import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/overlay_sheet.dart';
import 'marquee_layout.dart';
import 'marquee_theme.dart';

/// The synopsis under the title, cut to a few lines. When it is cut, a click
/// or Select opens it in place to the full text, and Back or another press
/// closes it. Only a cut synopsis takes focus.
class MarqueeSynopsis extends StatefulWidget {
  final String text;
  final MarqueeMetrics metrics;
  final FocusNode node;
  final VoidCallback onUp;
  final VoidCallback onDown;

  /// Fits in the same lines whether cut or not: a cut text gives its last
  /// line to "More", so the hero keeps its height.
  final bool steady;

  /// Lines in place of the layout's, with More (and Less) at the end of
  /// the last one rather than on a line of its own.
  final int? lines;

  const MarqueeSynopsis({
    super.key,
    required this.text,
    required this.metrics,
    required this.node,
    required this.onUp,
    required this.onDown,
    this.steady = false,
    this.lines,
  });

  @override
  State<MarqueeSynopsis> createState() => _MarqueeSynopsisState();
}

class _MarqueeSynopsisState extends State<MarqueeSynopsis> {
  bool _expanded = false;
  bool _hovered = false;

  @override
  void didUpdateWidget(MarqueeSynopsis oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text && _expanded) {
      _expanded = false;
      InlineBackInterceptor.remove(_onBack);
    }
  }

  @override
  void dispose() {
    InlineBackInterceptor.remove(_onBack);
    super.dispose();
  }

  void _toggle() => _setExpanded(!_expanded);

  /// The app hears Back before the focus tree does, so an open synopsis
  /// claims it there: Back closes the synopsis, not the page.
  void _setExpanded(bool value) {
    if (value == _expanded) return;
    setState(() => _expanded = value);
    if (value) {
      InlineBackInterceptor.push(_onBack);
    } else {
      InlineBackInterceptor.remove(_onBack);
    }
  }

  bool _onBack() {
    if (!_expanded) return false;
    _setExpanded(false);
    return true;
  }

  KeyEventResult _onKey(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isSelectKey && event is KeyDownEvent) {
      _toggle();
      return KeyEventResult.handled;
    }
    if (key.isBackKey && _expanded) {
      _setExpanded(false);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      widget.onUp();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      widget.onDown();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final align = TextAlign.justify;
    // Measured as drawn: the app's font comes from the default text style,
    // and a measure without it fits text the real font spills from.
    final style = DefaultTextStyle.of(context).style.merge(
      TextStyle(
        fontSize: m.infoFont + 1,
        height: 1.45,
        color: MarqueeTheme.muted,
      ),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: m.heroWidth),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final inline = widget.lines != null;
          final lines = widget.lines ?? m.synopsisLines;
          final direction = Directionality.of(context);
          final scaler = MediaQuery.textScalerOf(context);
          final cut = _exceeds(
            TextSpan(text: widget.text, style: style),
            lines,
            constraints.maxWidth,
            direction,
            scaler,
          );
          // Now fitting (a wider window), it has nothing to close: Back
          // goes back to the page.
          if (!cut && _expanded) {
            _expanded = false;
            InlineBackInterceptor.remove(_onBack);
          }
          final l10n = AppLocalizations.of(context);
          final linkStyle = style.copyWith(
            fontWeight: FontWeight.w700,
            color: MarqueeTheme.text,
          );
          final Widget text;
          if (inline && cut) {
            final link = TextSpan(
              text: _expanded ? l10n.less : l10n.more,
              style: linkStyle,
            );
            final shown = _expanded
                ? '${widget.text} '
                : '${_fittingStart(widget.text, style, link, lines, constraints.maxWidth, direction, scaler)}… ';
            text = Text.rich(
              TextSpan(children: [TextSpan(text: shown), link]),
              textAlign: align,
              style: style,
            );
          } else {
            text = Text(
              widget.text,
              maxLines: _expanded
                  ? null
                  : lines - (cut && widget.steady ? 1 : 0),
              overflow: _expanded ? null : TextOverflow.ellipsis,
              textAlign: align,
              style: style,
            );
          }
          if (!cut) return text;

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
                    onTap: _toggle,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // The highlight reaches past the text, so the text
                        // stays lined up with the lines above it.
                        Positioned(
                          left: -10,
                          right: -10,
                          top: -6,
                          bottom: -6,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 120),
                            decoration: BoxDecoration(
                              color: lit ? MarqueeTheme.pillFocusFill : null,
                              borderRadius: MarqueeTheme.circular(10),
                            ),
                          ),
                        ),
                        AnimatedSize(
                          alignment: Alignment.topCenter,
                          duration: const Duration(milliseconds: 150),
                          child: Column(
                            crossAxisAlignment: m.isPhone
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              text,
                              if (!inline)
                                Text(
                                  _expanded ? l10n.less : l10n.more,
                                  style: linkStyle,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

bool _exceeds(
  InlineSpan span,
  int lines,
  double width,
  TextDirection direction,
  TextScaler scaler,
) {
  final painter = TextPainter(
    text: span,
    maxLines: lines,
    textDirection: direction,
    textScaler: scaler,
  )..layout(maxWidth: width);
  final exceeds = painter.didExceedMaxLines;
  painter.dispose();
  return exceeds;
}

/// The longest start of [text] that, followed by "… " and [link], still
/// fits in [lines].
String _fittingStart(
  String text,
  TextStyle style,
  TextSpan link,
  int lines,
  double width,
  TextDirection direction,
  TextScaler scaler,
) {
  bool fits(int n) => !_exceeds(
    TextSpan(
      style: style,
      children: [TextSpan(text: '${text.substring(0, n).trimRight()}… '), link],
    ),
    lines,
    width,
    direction,
    scaler,
  );
  // ponytail: a binary search over characters, a dozen layouts; cut at a
  // word if a cut mid-word reads wrong.
  var low = 0;
  var high = text.length;
  while (low < high) {
    final mid = (low + high + 1) ~/ 2;
    if (fits(mid)) {
      low = mid;
    } else {
      high = mid - 1;
    }
  }
  // Not between the two halves of an emoji.
  if (low > 0 && _isHighSurrogate(text.codeUnitAt(low - 1))) low--;
  return text.substring(0, low).trimRight();
}

bool _isHighSurrogate(int unit) => unit >= 0xD800 && unit <= 0xDBFF;
