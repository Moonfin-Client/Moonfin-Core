import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// One line of the grid, across whichever axis it scrolls.
typedef GridGeometry = ({
  int perLine,
  double lineExtent,
  double lineSpacing,
  double leadingPad,
});

/// Leading edge of the line holding [index], in the scroll view's own
/// coordinates.
double gridLineStart(GridGeometry geometry, int index) =>
    geometry.leadingPad +
    (index ~/ geometry.perLine) *
        (geometry.lineExtent + geometry.lineSpacing);

/// Card and scroll offset one page away, a page being the whole lines in view.
/// A line only counts as in view with its leading pad showing, which is the
/// room a focused card zooms into.
({int index, double offset})? gridPageTarget(
  GridGeometry geometry, {
  required int fromIndex,
  required int direction,
  required int itemCount,
  required double scrollOffset,
  required double viewportExtent,
  required double maxScrollExtent,
}) {
  if (itemCount <= 0 || direction == 0) return null;
  final stride = geometry.lineExtent + geometry.lineSpacing;
  if (stride <= 0) return null;
  final perLine = math.max(1, geometry.perLine);
  final firstWhole = math.max(0, ((scrollOffset - 0.5) / stride).ceil());
  final lastWhole = ((scrollOffset +
                  viewportExtent +
                  0.5 -
                  geometry.leadingPad -
                  geometry.lineExtent) /
              stride)
          .floor();
  final lines = math.max(1, lastWhole - firstWhole + 1);
  final lastLine = (itemCount - 1) ~/ perLine;
  final fromLine = fromIndex ~/ perLine;
  final targetLine = (fromLine + direction * lines).clamp(0, lastLine);
  final index = (targetLine * perLine + fromIndex % perLine).clamp(
    0,
    itemCount - 1,
  );
  if (index == fromIndex) return null;
  // Focus and the view step from different lines when the focused one is cut
  // off, so keep the target among the lines the new offset shows whole.
  final topLine = (firstWhole + direction * lines).clamp(
    math.max(0, targetLine - lines + 1),
    targetLine,
  );
  final offset = (topLine * stride)
      .clamp(0.0, math.max(0.0, maxScrollExtent))
      .toDouble();
  return (index: index, offset: offset);
}

/// A page whose focus hasn't landed yet. Each press makes its own, as the list
/// can grow between one repeat and the next.
class _PendingPage {
  _PendingPage(this.index, this.focusNodeFor);

  final int index;
  final FocusNode? Function(int index) focusNodeFor;

  /// Frames left for the card to build before the page is dropped.
  int framesLeft = 60;

  /// Whether the viewer has moved focus since the press.
  bool wentElsewhere = false;
}

/// Pages still landing, so key repeats arriving before they do page on from
/// there instead of from the old card.
final _pendingPages = Expando<_PendingPage>('pendingPage');

FocusNode? _pagedFocus;

/// True once for a node paging just focused, so its own focus scroll can skip
/// a card paging already put in place.
bool takePagedFocus(FocusNode node) {
  if (!identical(node, _pagedFocus)) return false;
  _pagedFocus = null;
  return true;
}

/// Pages [controller]'s grid from the card at [fromIndex] and focuses the card
/// it lands on. False when there was nowhere to go. [focusNodeFor] answers null
/// once the list it was asked about is gone, which drops the page.
bool pageGrid(
  BuildContext context, {
  required ScrollController controller,
  required GridGeometry geometry,
  required int fromIndex,
  required int direction,
  required int itemCount,
  required FocusNode? Function(int index) focusNodeFor,
}) {
  if (!controller.hasClients || controller.positions.length != 1) return false;
  final position = controller.position;
  if (!position.hasPixels || !position.hasContentDimensions) return false;
  _pagedFocus = null;
  final pending = _pendingPages[position];
  // A page the viewer left, or whose list has been replaced, is no start.
  final landing =
      pending != null &&
          !pending.wentElsewhere &&
          pending.focusNodeFor(pending.index) != null
      ? pending.index
      : null;
  final page = gridPageTarget(
    geometry,
    fromIndex: landing ?? fromIndex,
    direction: direction,
    itemCount: itemCount,
    scrollOffset: position.pixels,
    viewportExtent: position.viewportDimension,
    maxScrollExtent: position.maxScrollExtent,
  );
  if (page == null) return false;
  position.jumpTo(page.offset);
  _pendingPages[position] = _PendingPage(page.index, focusNodeFor);
  if (pending != null) return true;

  // A TV builds cards a few a frame, so the target can take several to appear.
  // Asking it for focus sooner would leave the request on a card a later repeat
  // passes over, to steal focus whenever that card is built.
  final focusManager = FocusManager.instance;
  var holder = focusManager.primaryFocus;
  // Focus leaves the old card on its own when that scrolls away. Leaving one
  // that is still there means the viewer went elsewhere, which only shows as it
  // happens: by the end of the frame the old card can be gone either way.
  void onFocusMoved() {
    final focused = focusManager.primaryFocus;
    if (identical(focused, holder)) return;
    if (holder?.context?.mounted ?? false) {
      _pendingPages[position]?.wentElsewhere = true;
    }
    holder = focused;
  }

  focusManager.addListener(onFocusMoved);
  void landAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onFocusMoved();
      final target = _pendingPages[position];
      final node =
          target == null || !context.mounted || target.wentElsewhere
          ? null
          : target.focusNodeFor(target.index);
      final built = node?.context?.mounted ?? false;
      if (node != null && !built && target!.framesLeft-- > 0) {
        landAfterFrame();
        return;
      }
      focusManager.removeListener(onFocusMoved);
      _pendingPages[position] = null;
      if (node == null || !built) return;
      if (!node.hasPrimaryFocus) _pagedFocus = node;
      node.requestFocus();
    });
    // At either end the view may not move, which leaves no frame on its way.
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  landAfterFrame();
  return true;
}
