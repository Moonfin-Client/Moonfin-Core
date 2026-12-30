import 'package:flutter/widgets.dart';

/// Where a previewed screen sits on the display while it only takes up part of
/// it. [insets] is the display left past each edge of that screen and [screen]
/// its size, both in the screen's own units.
class PreviewBleed extends InheritedWidget {
  final EdgeInsets insets;
  final Size screen;

  const PreviewBleed({
    super.key,
    required this.insets,
    required this.screen,
    required super.child,
  });

  static PreviewBleed? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PreviewBleed>();

  /// [gradient] for a box that [PreviewRunOut] runs out to the display's edges.
  /// It keeps its place and length over the previewed screen and its end colors
  /// carry on past it, where stretching it would lighten the part behind the
  /// text. [size] is the box's own size when it isn't the whole screen.
  static Gradient gradient(
    BuildContext context,
    Gradient gradient, {
    Size? size,
    bool bottom = true,
  }) {
    final bleed = maybeOf(context);
    if (bleed == null) return gradient;
    return runOutGradient(
      gradient,
      size ?? bleed.screen,
      bottom ? bleed.insets : bleed.insets.copyWith(bottom: 0),
    );
  }

  EdgeInsets _insets(bool left, bool top, bool right, bool bottom) =>
      EdgeInsets.fromLTRB(
        left ? insets.left : 0,
        top ? insets.top : 0,
        right ? insets.right : 0,
        bottom ? insets.bottom : 0,
      );

  @override
  bool updateShouldNotify(PreviewBleed oldWidget) =>
      insets != oldWidget.insets || screen != oldWidget.screen;
}

@visibleForTesting
Gradient runOutGradient(Gradient gradient, Size size, EdgeInsets insets) {
  if (insets == EdgeInsets.zero || size.isEmpty) return gradient;
  final outer = insets.inflateSize(size);
  Alignment place(AlignmentGeometry at) {
    final point = (at as Alignment).alongSize(size);
    return Alignment(
      (point.dx + insets.left) / outer.width * 2 - 1,
      (point.dy + insets.top) / outer.height * 2 - 1,
    );
  }

  switch (gradient) {
    case LinearGradient(
      begin: final Alignment begin,
      end: final Alignment end,
      :final colors,
      :final stops,
    ):
      final vertical =
          begin.x == end.x && begin.y.abs() == 1 && end.y == -begin.y;
      final across =
          begin.y == end.y && begin.x.abs() == 1 && end.x == -begin.x;
      if (!vertical && !across) {
        return LinearGradient(
          begin: place(begin),
          end: place(end),
          colors: colors,
          stops: stops,
        );
      }
      // Only the stops move, so it still runs edge to edge, which is the kind
      // BakedGradient draws cheapest.
      final (length, whole, before) = vertical
          ? (
              size.height,
              outer.height,
              begin.y < 0 ? insets.top : insets.bottom,
            )
          : (size.width, outer.width, begin.x < 0 ? insets.left : insets.right);
      return LinearGradient(
        begin: begin,
        end: end,
        colors: colors,
        stops: [
          for (var i = 0; i < colors.length; i++)
            ((stops?[i] ?? i / (colors.length - 1)) * length + before) / whole,
        ],
      );
    case RadialGradient(center: final Alignment center):
      return RadialGradient(
        center: place(center),
        radius: gradient.radius * size.shortestSide / outer.shortestSide,
        colors: gradient.colors,
        stops: gradient.stops,
      );
    default:
      return gradient;
  }
}

/// Scenery of a previewed screen, such as its backdrop, carried on past the
/// screen's edges to the display's. Everywhere else it's only its child.
class PreviewRunOut extends StatelessWidget {
  final bool left;
  final bool top;
  final bool right;
  final bool bottom;
  final Widget child;

  const PreviewRunOut({
    super.key,
    this.left = true,
    this.top = true,
    this.right = true,
    this.bottom = true,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final insets = PreviewBleed.maybeOf(context)
        ?._insets(left, top, right, bottom);
    if (insets == null || insets == EdgeInsets.zero) return child;
    return CustomSingleChildLayout(delegate: _RunOut(insets), child: child);
  }
}

class _RunOut extends SingleChildLayoutDelegate {
  final EdgeInsets insets;

  const _RunOut(this.insets);

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints.tight(insets.inflateSize(constraints.biggest));

  @override
  Offset getPositionForChild(Size size, Size childSize) =>
      Offset(-insets.left, -insets.top);

  @override
  bool shouldRelayout(_RunOut oldDelegate) => insets != oldDelegate.insets;
}
