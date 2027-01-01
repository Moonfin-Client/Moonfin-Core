import 'dart:math' show max;

import 'package:flutter/material.dart';

/// Keeps [header] at the top of the page over a grid that runs past the
/// bottom of it, as a Library page keeps its details over its grid. It sits
/// in [height] of room above [child] and, once the page scrolls that room off
/// the top, stays at the top while [child] scrolls on under it. [child] is cut
/// off at the header's bottom edge, so no card shows behind it and the page's
/// backdrop does.
///
/// It follows the page as it paints, so scrolling rebuilds nothing. It takes
/// no focus and no pointer, so a D-pad or a click goes to the cards.
class PinnedGridHeader extends StatelessWidget {
  final Widget header;
  final double height;
  final Widget child;

  const PinnedGridHeader({
    super.key,
    required this.header,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final scrollable = Scrollable.maybeOf(context);
    final header = IgnorePointer(
      child: ExcludeFocus(
        // Lined up with the grid's left edge, as it is on a Library page.
        child: Align(
          alignment: AlignmentDirectional.topStart,
          child: this.header,
        ),
      ),
    );
    // As wide as the room it's given, since a short collection's grid is only
    // as wide as its few cards.
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: height),
            child: scrollable == null
                ? child
                : Builder(
                    builder: (grid) => ClipRect(
                      clipper: _BelowHeader(
                        scrollable: scrollable,
                        grid: grid,
                        height: height,
                      ),
                      child: child,
                    ),
                  ),
          ),
          if (scrollable == null)
            Positioned(top: 0, left: 0, right: 0, height: height, child: header)
          else
            Positioned.fill(
              child: Builder(
                builder: (room) => Flow(
                  clipBehavior: Clip.none,
                  delegate: _PinnedHeaderDelegate(
                    scrollable: scrollable,
                    room: room,
                    height: height,
                  ),
                  children: [header],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// How far the header has come down from its room: how far the page has
/// scrolled the top of [box] past the top of [scrollable], up to [limit].
double _drop(ScrollableState scrollable, BuildContext box, double limit) {
  final page = scrollable.context.findRenderObject();
  final render = box.findRenderObject();
  if (page is! RenderBox || render is! RenderBox) return 0;
  if (!page.attached || !render.attached) return 0;
  final top = render.localToGlobal(Offset.zero, ancestor: page).dy;
  return (-top).clamp(0.0, max(0.0, limit));
}

/// Paints the header in its room above the grid until the page scrolls that
/// room off the top, then at the top, until the end of the grid takes it off.
class _PinnedHeaderDelegate extends FlowDelegate {
  final ScrollableState scrollable;
  final BuildContext room;
  final double height;

  _PinnedHeaderDelegate({
    required this.scrollable,
    required this.room,
    required this.height,
  }) : super(repaint: scrollable.position);

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) =>
      BoxConstraints.tightFor(width: constraints.maxWidth, height: height);

  @override
  void paintChildren(FlowPaintingContext context) {
    final drop = _drop(scrollable, room, context.size.height - height);
    context.paintChild(0, transform: Matrix4.translationValues(0, drop, 0));
  }

  @override
  bool shouldRepaint(_PinnedHeaderDelegate oldDelegate) =>
      scrollable != oldDelegate.scrollable ||
      room != oldDelegate.room ||
      height != oldDelegate.height;

  @override
  bool shouldRelayout(_PinnedHeaderDelegate oldDelegate) =>
      height != oldDelegate.height;
}

/// Cuts the grid off at the header's bottom edge once the header has come
/// down over it, leaving room around it for the cards' focus rings.
class _BelowHeader extends CustomClipper<Rect> {
  final ScrollableState scrollable;
  final BuildContext grid;
  final double height;

  _BelowHeader({
    required this.scrollable,
    required this.grid,
    required this.height,
  }) : super(reclip: scrollable.position);

  /// Room past the grid's edges for a focused card's ring.
  static const _ringRoom = 24.0;

  @override
  Rect getClip(Size size) {
    // The header's room is [height] above the grid, so once the grid's top is
    // nearer the top of the page than that, the header's bottom edge is that
    // far down the grid.
    final page = scrollable.context.findRenderObject();
    final render = grid.findRenderObject();
    var top = -_ringRoom;
    if (page is RenderBox &&
        render is RenderBox &&
        page.attached &&
        render.attached) {
      final gridTop = render.localToGlobal(Offset.zero, ancestor: page).dy;
      final over = (height - gridTop).clamp(0.0, size.height);
      if (over > 0) top = over;
    }
    return Rect.fromLTRB(
      -_ringRoom,
      top,
      size.width + _ringRoom,
      size.height + _ringRoom,
    );
  }

  @override
  bool shouldReclip(_BelowHeader oldClipper) =>
      scrollable != oldClipper.scrollable ||
      grid != oldClipper.grid ||
      height != oldClipper.height;
}
