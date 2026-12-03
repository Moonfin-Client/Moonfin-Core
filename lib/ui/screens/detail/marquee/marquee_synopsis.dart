import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../util/focus/dpad_keys.dart';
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

  const MarqueeSynopsis({
    super.key,
    required this.text,
    required this.metrics,
    required this.node,
    required this.onUp,
    required this.onDown,
    this.steady = false,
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
    if (oldWidget.text != widget.text) _expanded = false;
  }

  void _toggle() => setState(() => _expanded = !_expanded);

  KeyEventResult _onKey(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isSelectKey && event is KeyDownEvent) {
      _toggle();
      return KeyEventResult.handled;
    }
    final back =
        key == LogicalKeyboardKey.escape ||
        key == LogicalKeyboardKey.goBack ||
        key == LogicalKeyboardKey.browserBack ||
        key == LogicalKeyboardKey.gameButtonB ||
        key == LogicalKeyboardKey.backspace;
    if (back && _expanded) {
      setState(() => _expanded = false);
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
    final style = TextStyle(
      fontSize: m.infoFont + 1,
      height: 1.45,
      color: MarqueeTheme.muted,
    );
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: m.synopsisMaxWidth),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cut = (TextPainter(
            text: TextSpan(text: widget.text, style: style),
            maxLines: m.synopsisLines,
            textDirection: Directionality.of(context),
            textScaler: MediaQuery.textScalerOf(context),
          )..layout(maxWidth: constraints.maxWidth)).didExceedMaxLines;
          final text = Text(
            widget.text,
            maxLines: _expanded
                ? null
                : m.synopsisLines - (cut && widget.steady ? 1 : 0),
            overflow: _expanded ? null : TextOverflow.ellipsis,
            textAlign: align,
            style: style,
          );
          if (!cut) return text;

          final l10n = AppLocalizations.of(context);
          return Focus(
            focusNode: widget.node,
            onKeyEvent: (_, event) => _onKey(event),
            onFocusChange: (_) => setState(() {}),
            child: Builder(
              builder: (context) {
                final lit =
                    !m.isPhone && (Focus.of(context).hasFocus || _hovered);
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
                              Text(
                                _expanded ? l10n.less : l10n.more,
                                style: style.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: MarqueeTheme.text,
                                ),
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
