import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/scroll_edge_arrows.dart';
import 'marquee_bulbs.dart';
import 'marquee_layout.dart';
import 'marquee_theme.dart';

/// How many of [count] tabs the phone bar shows before a last tab that
/// opens the others in a sheet: all of them when they fit in [perLine].
int marqueePhoneTabs(int count, int perLine) =>
    count <= perLine ? count : perLine - 1;

/// The tab bar, with the bulb ring round the selected tab. One line that
/// scrolls, centered on the phone.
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
  /// season picker, or its other tabs), drawn with a ▾ after its label.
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
  void initState() {
    super.initState();
    _revealSelected(animate: false);
  }

  @override
  void didUpdateWidget(MarqueeTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected ||
        oldWidget.labels.length != widget.labels.length) {
      _revealSelected(animate: true);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls the bar so the selected tab shows, even when focus is elsewhere
  /// (a page opened on an episode of a late season). Only the bar moves, not
  /// the page.
  void _revealSelected({required bool animate}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final i = widget.selected;
      if (!mounted || !_scroll.hasClients || i < 0 || i >= widget.nodes.length) {
        return;
      }
      final box = widget.nodes[i].context?.findRenderObject();
      if (box == null || !box.attached) return;
      final viewport = RenderAbstractViewport.maybeOf(box);
      if (viewport == null) return;
      final p = _scroll.position;
      final to = viewport
          .getOffsetToReveal(box, 0.5)
          .offset
          .clamp(p.minScrollExtent, p.maxScrollExtent);
      if ((to - p.pixels).abs() < 1) return;
      if (animate) {
        _scroll.animateTo(
          to,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      } else {
        _scroll.jumpTo(to);
      }
    });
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
          // A touch screen has nothing to focus with, so it never draws focus.
          final focused = m.drawsFocus && Focus.of(context).hasFocus;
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
                  ? Border.all(color: MarqueeTheme.focusRing, width: 1.5)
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
          return Semantics(
            button: true,
            selected: selected,
            child: MouseRegion(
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
          ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final lines = Row(
      mainAxisSize: MainAxisSize.min,
      children: [for (var i = 0; i < widget.labels.length; i++) _tab(i)],
    );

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
      // A long show's tabs stop where the hero does and scroll from there.
      child: m.isPhone
          ? bar
          : ConstrainedBox(
              constraints: BoxConstraints(maxWidth: m.heroWidth),
              child: bar,
            ),
    );
  }
}

/// The phone's tabs that don't fit on the bar, in a sheet: a tap opens one.
class MarqueeTabSheet extends StatelessWidget {
  final List<String> labels;

  /// The one open now, if it's among them.
  final int? current;
  final ValueChanged<int> onPick;
  final MarqueeMetrics metrics;

  const MarqueeTabSheet({
    super.key,
    required this.labels,
    required this.current,
    required this.onPick,
    required this.metrics,
  });

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.fromLTRB(m.side - 8, 0, m.side - 8, 16),
      itemCount: labels.length,
      itemBuilder: (context, i) {
        final picked = i == current;
        return Semantics(
          button: true,
          selected: picked,
          child: InkWell(
            onTap: () => onPick(i),
            borderRadius: MarqueeTheme.circular(12),
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: AlignmentDirectional.centerStart,
              decoration: BoxDecoration(
                color: picked ? MarqueeTheme.pillFocusFill : null,
                borderRadius: MarqueeTheme.circular(12),
              ),
              child: Text(
                labels[i],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: picked ? FontWeight.w700 : FontWeight.w500,
                  color: MarqueeTheme.text,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
