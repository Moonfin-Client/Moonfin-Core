import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../../util/focus/dpad_keys.dart';

/// Lets fast forward and rewind (or Page Up and Down) move focus a screenful
/// through the cards in [child], a list or grid that scrolls along [axis].
class FocusPager extends StatefulWidget {
  final Widget child;
  final Axis axis;

  /// A heading above [child]. The keys page on from it, but never back to it.
  final Widget? heading;

  const FocusPager({
    super.key,
    required this.child,
    this.axis = Axis.vertical,
    this.heading,
  });

  @override
  State<FocusPager> createState() => _FocusPagerState();
}

class _FocusPagerState extends State<FocusPager> {
  final _heading = FocusNode(canRequestFocus: false, skipTraversal: true);

  @override
  void dispose() {
    _heading.dispose();
    super.dispose();
  }

  bool get _vertical => widget.axis == Axis.vertical;

  /// Where [rect] begins along the list, growing towards its end.
  double _startOf(Rect rect) {
    if (_vertical) return rect.top;
    return Directionality.of(context) == TextDirection.rtl
        ? -rect.right
        : rect.left;
  }

  double _start(FocusNode node) => _startOf(node.rect);

  double _extent(FocusNode node) =>
      _vertical ? node.rect.height : node.rect.width;

  double _across(FocusNode node) => _vertical ? node.rect.left : node.rect.top;

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final direction = event.logicalKey.pageDirection;
    if (direction == 0 || !event.isActionable) return KeyEventResult.ignored;
    final cards = node.traversalDescendants
        .where((card) => card.context?.mounted ?? false)
        .toSet();
    // Only whole cards, not the controls inside one.
    cards.removeWhere((card) => card.ancestors.any(cards.contains));
    final current = cards.where((card) => card.hasFocus).firstOrNull;
    final at = current?.context;
    if (current == null || at == null) return KeyEventResult.ignored;

    final from = _start(current);
    double distance(FocusNode card) => (_start(card) - from) * direction;
    final ahead =
        cards
            .where((c) => distance(c) > 1 && !c.ancestors.contains(_heading))
            .toList()
          ..sort((a, b) => distance(a).compareTo(distance(b)));
    if (ahead.isEmpty) return KeyEventResult.handled;

    // Measured on screen, as the cards are, since the page may be drawn scaled.
    final list = Scrollable.maybeOf(at, axis: widget.axis)?.context
        .findRenderObject();
    final view = list is RenderBox && list.hasSize
        ? MatrixUtils.transformRect(
            list.getTransformTo(null),
            Offset.zero & list.size,
          )
        : Offset.zero & MediaQuery.sizeOf(context);
    final shown = _vertical ? view.height : view.width;
    // From this card's middle to the edge of the view being paged towards.
    final middle = from + _extent(current) / 2;
    final toEdge = direction > 0
        ? _startOf(view) + shown - middle
        : middle - _startOf(view);
    // The furthest card that a screen starting at this one still shows a good
    // part of. The card lands mid-screen, so from near the edge it's less, or
    // the cards between the two screens would never show.
    final reach = distance(
      ahead.lastWhere(
        (card) =>
            distance(card) <=
            math.min(shown - _extent(card) / 4, toEdge + shown / 2),
        orElse: () => ahead.first,
      ),
    );
    final across = _across(current);
    final target = ahead
        .where((card) => (distance(card) - reach).abs() < 1)
        .reduce(
          (a, b) =>
              (_across(b) - across).abs() < (_across(a) - across).abs() ? b : a,
        );
    target.requestFocus();
    // The cards scroll themselves elsewhere on focus, some a frame later, so
    // this goes after them.
    scheduleMicrotask(() {
      WidgetsBinding.instance
        ..addPostFrameCallback((_) {
          final card = target.context;
          if (card == null || !card.mounted || !target.hasFocus) return;
          Scrollable.ensureVisible(
            card,
            alignment: 0.5,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
          );
        })
        ..ensureVisualUpdate();
    });
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
    canRequestFocus: false,
    skipTraversal: true,
    onKeyEvent: _onKey,
    child: widget.heading == null
        ? widget.child
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Focus(focusNode: _heading, child: widget.heading!),
              widget.child,
            ],
          ),
  );
}
