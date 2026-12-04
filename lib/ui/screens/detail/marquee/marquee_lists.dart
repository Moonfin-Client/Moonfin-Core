import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../util/focus/dpad_keys.dart';
import '../../../widgets/offline_aware_image.dart';
import 'marquee_layout.dart';
import 'marquee_rows.dart';
import 'marquee_theme.dart';

/// One line of a [MarqueeNumberedList]: an album's track or a playlist's
/// entry.
class MarqueeListEntry {
  final String title;

  /// Under the title: a playlist entry's year, show or artist.
  final String? line;

  /// At the end of the line: its length.
  final String? trailing;

  /// A thumbnail for a playlist entry, and its shape.
  final String? imageUrl;
  final double aspectRatio;

  const MarqueeListEntry({
    required this.title,
    this.line,
    this.trailing,
    this.imageUrl,
    this.aspectRatio = 1,
  });
}

/// A numbered list: an album's tracks (two columns on TV and desktop, read
/// down then across) or a playlist's entries with their thumbnails. One
/// focus stop on TV: it enters on [current], the arrows move along it, and
/// Up or Down leave it at its ends through [onLeave]. A tap or Select plays
/// from that line; the phone's ⋮ or a right click opens [onMenu].
class MarqueeNumberedList extends StatefulWidget {
  final String title;
  final List<MarqueeListEntry> entries;
  final MarqueeMetrics metrics;
  final FocusNode node;
  final int columns;
  final bool thumbnails;

  /// The line marked and where focus enters: the track Play resumes on.
  final int? current;
  final ValueChanged<int> onPlay;
  final ValueChanged<int>? onMenu;

  /// Up (true) or Down past the list's ends.
  final void Function(bool isUp) onLeave;

  const MarqueeNumberedList({
    super.key,
    required this.title,
    required this.entries,
    required this.metrics,
    required this.node,
    required this.onPlay,
    required this.onLeave,
    this.onMenu,
    this.columns = 1,
    this.thumbnails = false,
    this.current,
  });

  @override
  State<MarqueeNumberedList> createState() => _MarqueeNumberedListState();
}

class _MarqueeNumberedListState extends State<MarqueeNumberedList> {
  int? _focused;
  int? _hovered;
  final _keys = <int, GlobalKey>{};

  int get _count => widget.entries.length;
  int get _columns => widget.metrics.isPhone ? 1 : widget.columns;
  int get _rows => (_count / _columns).ceil();

  void _onFocus(bool has) {
    setState(() {
      _focused = has
          ? (_focused ?? widget.current ?? 0).clamp(0, _count - 1)
          : null;
    });
    if (has) _reveal();
  }

  void _move(int to) {
    setState(() => _focused = to);
    _reveal();
  }

  void _reveal() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final line = _keys[_focused]?.currentContext;
    if (line == null || !line.mounted) return;
    Scrollable.ensureVisible(
      line,
      alignment: 0.5,
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      duration: const Duration(milliseconds: 150),
    );
  });

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final at = _focused;
    if (at == null || _count == 0) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isSelectKey) {
      if (event is KeyDownEvent) widget.onPlay(at);
      return KeyEventResult.handled;
    }
    if (key.isContextMenuKey && widget.onMenu != null) {
      widget.onMenu!(at);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      if (at + 1 < _count) {
        _move(at + 1);
      } else {
        widget.onLeave(false);
      }
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      if (at > 0) {
        _move(at - 1);
      } else {
        widget.onLeave(true);
      }
      return KeyEventResult.handled;
    }
    // Across the columns; past the edge the list keeps focus.
    if (key == LogicalKeyboardKey.arrowRight) {
      if (_columns > 1 && at + _rows < _count) _move(at + _rows);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft) {
      if (_columns > 1 && at - _rows >= 0) {
        _move(at - _rows);
        return KeyEventResult.handled;
      }
      // The first column hands Left on, to a left sidebar say.
      return KeyEventResult.ignored;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.metrics;
    final columns = [
      for (var c = 0; c < _columns; c++)
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = c * _rows; i < math.min((c + 1) * _rows, _count); i++)
              _line(i, m),
          ],
        ),
    ];
    return Focus(
      focusNode: widget.node,
      // The phone has no remote: its lines are taps.
      canRequestFocus: m.drawsFocus,
      onFocusChange: _onFocus,
      onKeyEvent: _onKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.only(right: m.side),
            child: MarqueeRowTitle(
              title: widget.title,
              count: _count,
              metrics: m,
            ),
          ),
          SizedBox(height: (m.isTv ? 8 : 12) * m.scale),
          Padding(
            padding: EdgeInsets.only(right: m.side),
            child: columns.length == 1
                ? columns.single
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: (m.isTv ? 32 : 64) * m.scale,
                    children: [for (final c in columns) Expanded(child: c)],
                  ),
          ),
        ],
      ),
    );
  }

  double _height(MarqueeMetrics m) => widget.thumbnails
      ? switch (m.layout) {
          MarqueeLayout.tv => 44.0,
          MarqueeLayout.desktop => 76 * m.scale,
          MarqueeLayout.phone => 64.0,
        }
      : switch (m.layout) {
          MarqueeLayout.tv => 26.0,
          MarqueeLayout.desktop => 39 * m.scale,
          MarqueeLayout.phone => 44.0,
        };

  Widget _line(int index, MarqueeMetrics m) {
    final entry = widget.entries[index];
    final focused = _focused == index;
    final lit = focused || _hovered == index;
    final current = widget.current == index;
    final height = _height(m);
    final font = switch (m.layout) {
      MarqueeLayout.tv => 12.0,
      MarqueeLayout.desktop => 15 * m.scale,
      MarqueeLayout.phone => 14.0,
    };
    final ink = focused || widget.thumbnails
        ? MarqueeTheme.text
        : MarqueeTheme.muted;
    final small = TextStyle(
      fontSize: font - 2,
      fontWeight: FontWeight.w600,
      color: MarqueeTheme.muted,
    );
    final thumbHeight = height - (m.isTv ? 8 : 16) * m.scale;
    final line = AnimatedContainer(
      key: _keys.putIfAbsent(index, GlobalKey.new),
      duration: const Duration(milliseconds: 120),
      height: height,
      padding: EdgeInsets.symmetric(horizontal: 8 * m.scale),
      decoration: BoxDecoration(
        color: focused
            ? MarqueeTheme.pillFocusFill
            : (lit ? MarqueeTheme.pillHoverFill : Colors.transparent),
        borderRadius: MarqueeTheme.circular(8 * m.scale),
        border: focused
            ? Border.all(color: MarqueeTheme.pillFocusBorder, width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: (m.isTv ? 22 : 32) * m.scale,
            child: Text(
              '${index + 1}',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: font - 1,
                fontWeight: FontWeight.w600,
                color: current ? MarqueeTheme.accent : MarqueeTheme.muted,
              ),
            ),
          ),
          SizedBox(width: (m.isTv ? 10 : 16) * m.scale),
          if (widget.thumbnails) ...[
            SizedBox(
              width: thumbHeight * 16 / 9,
              height: thumbHeight,
              child: Center(
                child: ClipRRect(
                  borderRadius: MarqueeTheme.circular(4 * m.scale),
                  child: SizedBox(
                    width: math.min(
                      thumbHeight * entry.aspectRatio,
                      thumbHeight * 16 / 9,
                    ),
                    height: thumbHeight,
                    child: entry.imageUrl == null
                        ? ColoredBox(color: MarqueeTheme.placeholder)
                        : OfflineAwareImage(
                            imageUrl: entry.imageUrl!,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              ),
            ),
            SizedBox(width: (m.isTv ? 12 : 20) * m.scale),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  entry.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: font,
                    fontWeight: current || widget.thumbnails
                        ? FontWeight.w700
                        : FontWeight.w600,
                    color: current ? MarqueeTheme.text : ink,
                  ),
                ),
                if (entry.line case final text?)
                  Text(
                    text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: small,
                  ),
              ],
            ),
          ),
          if (entry.trailing case final text?) ...[
            SizedBox(width: 12 * m.scale),
            Text(text, style: small.copyWith(fontSize: font - 1)),
          ],
          if (m.isPhone && widget.onMenu != null)
            SizedBox(
              width: 32,
              child: IconButton(
                padding: EdgeInsets.zero,
                iconSize: 20,
                color: MarqueeTheme.muted,
                icon: const Icon(Icons.more_vert),
                onPressed: () => widget.onMenu!(index),
              ),
            ),
        ],
      ),
    );
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: !m.drawsFocus ? null : (_) => setState(() => _hovered = index),
      onExit: !m.drawsFocus
          ? null
          : (_) {
              if (_hovered == index) setState(() => _hovered = null);
            },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onPlay(index),
        onLongPress: widget.onMenu == null
            ? null
            : () => widget.onMenu!(index),
        onSecondaryTap: widget.onMenu == null
            ? null
            : () => widget.onMenu!(index),
        child: line,
      ),
    );
  }
}
