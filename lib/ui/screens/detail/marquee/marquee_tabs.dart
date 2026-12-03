import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/scroll_edge_arrows.dart';
import 'marquee_bulbs.dart';
import 'marquee_layout.dart';
import 'marquee_theme.dart';

/// How many tabs go on each line of the phone bar. Up to [perLine] fit on
/// one line; past that the bar takes two lines, the first one the longer,
/// and both scroll sideways together.
List<int> marqueeTabLines(int count, int perLine) {
  if (count <= perLine) return [count];
  final first = (count + 1) ~/ 2;
  return [first, count - first];
}

/// The tab bar, with the bulb ring round the selected tab. One line that
/// scrolls on TV and desktop; on the phone it's centered and wraps to a
/// second line.
class MarqueeTabs extends StatefulWidget {
  final List<String> labels;
  final int selected;

  /// The selected tab's content is still loading, so its bulbs chase.
  final bool loading;
  final MarqueeMetrics metrics;

  /// One per tab, owned by the page so it can send focus back to a tab.
  final List<FocusNode> nodes;
  final ValueChanged<int> onSelect;
  final VoidCallback onUp;
  final VoidCallback onDown;
  final VoidCallback? onLeftEdge;

  /// The tab that opens a menu rather than a tab of its own (the phone's
  /// season picker), drawn with a ▾ after its label.
  final int? menuIndex;

  const MarqueeTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.loading,
    required this.metrics,
    required this.nodes,
    required this.onSelect,
    required this.onUp,
    required this.onDown,
    this.onLeftEdge,
    this.menuIndex,
  });

  @override
  State<MarqueeTabs> createState() => _MarqueeTabsState();
}

class _MarqueeTabsState extends State<MarqueeTabs> {
  final _scroll = ScrollController();

  /// The tab under the mouse, which gets a light fill until it's picked.
  int? _hovered;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  KeyEventResult _onKey(int index, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key.isSelectKey && event is KeyDownEvent) {
      widget.onSelect(index);
      return KeyEventResult.handled;
    }
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final step = switch (key) {
      LogicalKeyboardKey.arrowLeft => rtl ? 1 : -1,
      LogicalKeyboardKey.arrowRight => rtl ? -1 : 1,
      _ => 0,
    };
    if (step != 0) {
      final next = index + step;
      if (next >= 0 && next < widget.nodes.length) {
        widget.nodes[next].requestFocus();
      } else if (next < 0) {
        widget.onLeftEdge?.call();
      }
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

  Widget _tab(int index) {
    final m = widget.metrics;
    final selected = index == widget.selected;
    return Focus(
      focusNode: widget.nodes[index],
      onKeyEvent: (_, event) => _onKey(index, event),
      onFocusChange: (focused) {
        setState(() {});
        final ctx = widget.nodes[index].context;
        if (focused && ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            alignment: 0.5,
            duration: const Duration(milliseconds: 200),
          );
        }
      },
      child: Builder(
        builder: (context) {
          // A phone has nothing to focus with, so it never draws focus.
          final focused = !m.isPhone && Focus.of(context).hasFocus;
          final hovered = _hovered == index && !selected && !focused;
          final ink = selected || focused || hovered
              ? MarqueeTheme.text
              : MarqueeTheme.muted;
          final pill = AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            height: m.tabHeight,
            constraints: BoxConstraints(
              minWidth: m.tabMinWidth,
              maxWidth: m.tabMaxWidth,
            ),
            padding: EdgeInsets.symmetric(horizontal: 14 * m.scale),
            decoration: BoxDecoration(
              color: selected || focused
                  ? MarqueeTheme.pillFocusFill
                  : (hovered ? MarqueeTheme.pillHoverFill : null),
              borderRadius: MarqueeTheme.circular(m.tabRadius),
              border: focused
                  ? Border.all(color: MarqueeTheme.pillFocusBorder, width: 1.5)
                  : null,
            ),
            // Centers the label but hugs it, so the pill is as wide as its
            // label (within min and max) rather than stretched to the max.
            child: Center(
              widthFactor: 1,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      widget.labels[index],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: m.tabFont,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: ink,
                      ),
                    ),
                  ),
                  if (index == widget.menuIndex)
                    Icon(
                      Icons.expand_more_rounded,
                      size: m.tabFont + 6,
                      color: ink,
                    ),
                ],
              ),
            ),
          );
          return MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _hovered = index),
            onExit: (_) {
              if (_hovered == index) setState(() => _hovered = null);
            },
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => widget.onSelect(index),
              // The ring covers the whole pill, padding included, so it
              // follows the pill's own edge.
              child: selected
                  ? Stack(
                      children: [
                        pill,
                        Positioned.fill(
                          child: IgnorePointer(
                            child: MarqueeBulbs(
                              key: ValueKey('bulbs-$index'),
                              chasing: widget.loading,
                              radius: MarqueeTheme.radius(m.tabRadius),
                            ),
                          ),
                        ),
                      ],
                    )
                  : pill,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final count = widget.labels.length;
    final Widget lines;
    if (m.isPhone) {
      final split = marqueeTabLines(count, m.tabsPerLine);
      final starts = [0, if (split.length > 1) split.first];
      lines = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var line = 0; line < split.length; line++)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = starts[line]; i < starts[line] + split[line]; i++)
                  _tab(i),
              ],
            ),
        ],
      );
    } else {
      lines = Row(
        mainAxisSize: MainAxisSize.min,
        children: [for (var i = 0; i < count; i++) _tab(i)],
      );
    }

    final bar = DecoratedBox(
      decoration: BoxDecoration(
        color: MarqueeTheme.tabBar,
        borderRadius: MarqueeTheme.circular(m.tabRadius),
        border: Border.all(color: MarqueeTheme.barBorder),
      ),
      // The pills touch the bar's edge, so the picked one sits flush in it.
      // The clip keeps the bar's round ends while the tabs scroll.
      child: ClipRRect(
        borderRadius: MarqueeTheme.circular(m.tabRadius),
        child: ScrollEdgeArrows(
          controller: _scroll,
          size: m.tabHeight,
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.hardEdge,
            child: lines,
          ),
        ),
      ),
    );
    return Align(
      alignment: m.isPhone
          ? Alignment.center
          : AlignmentDirectional.centerStart,
      child: bar,
    );
  }
}
