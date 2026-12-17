import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preview/preview_block_bounds.dart';
import '../../preview/preview_mode.dart';
import '../widgets/scroll_edge_arrows.dart';
import 'screen_layout.dart';

/// Lays out a layout tree whose blocks are already built. [blocks] holds the
/// widget for each block the screen has right now. The others drop out of
/// [root], with any container that leaves empty. [fill] names the blocks that
/// take the whole of an overlay instead of sizing it.
class LayoutTreeView extends StatelessWidget {
  const LayoutTreeView({
    super.key,
    required this.root,
    required this.blocks,
    this.fill = const {},
    this.rootInsets = EdgeInsets.zero,
    this.bleed = const {},
    this.card = layoutCard,
    this.previewScreen,
    this.spacing,
    this.place,
  });

  final LayoutContainer root;
  final Map<String, Widget> blocks;
  final Set<String> fill;

  /// Room an overlay at the top keeps clear for the app's own chrome, such as
  /// a sidebar or a toolbar. Blocks in [bleed] that fill it ignore this and
  /// run to its edges.
  final EdgeInsetsGeometry rootInsets;
  final Set<String> bleed;

  /// Draws a container's `card` surface behind its children.
  final Widget Function(Widget child) card;

  /// The theme screen this tree lays out, such as `details`, when the theme
  /// editor's preview is told where each block lands. A settings preview
  /// that draws a tree leaves it null.
  final String? previewScreen;

  /// The space between two neighbors in a column or row, in place of the
  /// container's gap, for a look that spaces its pieces its own way.
  final double Function(LayoutNode before, LayoutNode after)? spacing;

  /// Places each child of the top box in place of its overlay, for a look
  /// that puts each piece where its own bar does. Blocks in [fill] still take
  /// the whole box.
  final Widget Function(LayoutNode child, Widget built)? place;

  @override
  Widget build(BuildContext context) =>
      _node(context, pruneLayout(root, blocks.keys.toSet()));

  Widget _node(BuildContext context, LayoutNode node) => switch (node) {
    LayoutBlock(:final id) =>
      previewScreen != null && PreviewMode.active
          ? PreviewBlockBounds(
              screen: previewScreen!,
              id: id,
              child: blocks[id]!,
            )
          : blocks[id]!,
    LayoutContainer() when place != null && node.path == root.path => Stack(
      fit: StackFit.expand,
      children: [
        for (final child in node.children)
          child is LayoutBlock && fill.contains(child.id)
              ? Positioned.fill(child: _node(context, child))
              : place!(child, _node(context, child)),
      ],
    ),
    LayoutContainer(surface: LayoutSurface.card) => card(
      _laidOut(context, node),
    ),
    LayoutContainer() => _laidOut(context, node),
  };

  double _between(LayoutContainer c, int i) =>
      spacing?.call(c.children[i - 1], c.children[i]) ?? c.gap.points;

  /// [node] in a line, placed across it by its own alignment.
  Widget _inLine(BuildContext context, LayoutNode node) {
    final child = _node(context, node);
    final align = node.align;
    if (align == null) return child;
    return Align(
      alignment: AlignmentDirectional(align.start, -1),
      child: child,
    );
  }

  Widget _laidOut(BuildContext context, LayoutContainer c) {
    final gap = c.gap.points;
    final children = c.children;
    switch (c.type) {
      case LayoutContainerType.column:
        return _ShrinkToFit(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) SizedBox(height: _between(c, i)),
                _inLine(context, children[i]),
              ],
            ],
          ),
        );
      case LayoutContainerType.row:
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) SizedBox(width: _between(c, i)),
              Expanded(
                flex: children[i].flex,
                child: _cell(
                  context,
                  i,
                  children.length,
                  gap,
                  _inLine(context, children[i]),
                ),
              ),
            ],
          ],
        );
      case LayoutContainerType.grid:
        final rows = (children.length + c.columns - 1) ~/ c.columns;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var r = 0; r < rows; r++) ...[
              if (r > 0) SizedBox(height: gap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var col = 0; col < c.columns; col++) ...[
                    if (col > 0) SizedBox(width: gap),
                    Expanded(
                      child: r * c.columns + col < children.length
                          ? _cell(
                              context,
                              col,
                              c.columns,
                              gap,
                              _inLine(context, children[r * c.columns + col]),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ],
          ],
        );
      case LayoutContainerType.rail:
        return _Rail(
          gap: gap,
          itemWidth: c.itemWidth,
          children: [for (final child in children) _inLine(context, child)],
        );
      case LayoutContainerType.overlay:
        final top = c.path == root.path;
        return _OverlayStack(
          minHeight: (c.height ?? 0) * MediaQuery.sizeOf(context).height,
          padding: gap,
          insets: top ? rootInsets : EdgeInsets.zero,
          children: [
            for (final child in children)
              _OverlaySlot(
                fill: child is LayoutBlock && fill.contains(child.id),
                bleed: top && child is LayoutBlock && bleed.contains(child.id),
                alignment: child.align ?? AlignmentDirectional.topStart,
                child: _node(context, child),
              ),
          ],
        );
    }
  }
}

/// Scales [child] down when it's taller than the height it's given, as in the
/// media bar, which doesn't grow.
class _ShrinkToFit extends StatelessWidget {
  const _ShrinkToFit({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => !constraints.hasBoundedHeight
        ? child
        : FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.topStart,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: constraints.maxWidth),
              child: child,
            ),
          ),
  );
}

/// Artwork as a block: a rounded picture that fills its cell, or is 16:9 where
/// the cell has no height of its own.
Widget layoutPicture(Widget art) => LayoutBuilder(
  builder: (context, constraints) {
    final picture = ClipRRect(borderRadius: AppRadius.circular(16), child: art);
    return constraints.hasBoundedHeight
        ? picture
        : AspectRatio(aspectRatio: 16 / 9, child: picture);
  },
);

/// A block [width] wide at the top start of its cell, or as wide as the cell
/// when that's narrower. [child] gets the width it ends up with.
Widget layoutFixedWidth(double width, Widget Function(double width) child) =>
    LayoutBuilder(
      builder: (context, constraints) => Align(
        alignment: AlignmentDirectional.topStart,
        widthFactor: 1,
        heightFactor: 1,
        child: child(math.min(width, constraints.maxWidth)),
      ),
    );

/// The theme's card: [color], its surface color by default, over a blur, or
/// its glass, with the card border.
Widget layoutCard(Widget child, {Color? color}) =>
    _LayoutCard(color: color, child: child);

class _LayoutCard extends StatelessWidget {
  const _LayoutCard({required this.color, required this.child});

  final Color? color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.symmetric(horizontal: 16, vertical: 12);
    final color = this.color ?? AppColorScheme.surface.withValues(alpha: 0.75);
    if (AppColorScheme.isGlass) {
      return GlassSurface(
        cornerRadius: 16,
        fallbackColor: color,
        padding: padding,
        child: child,
      );
    }
    final box = DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.circular(16),
        border: Border.fromBorderSide(ThemeRegistry.active.borders.cardBorder),
      ),
      child: Padding(padding: padding, child: child),
    );
    return ClipRRect(
      borderRadius: AppRadius.circular(16),
      child: GlassSettings.blursBackdrop
          ? BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: GlassSettings.capSigma(20),
                sigmaY: GlassSettings.capSigma(20),
              ),
              child: box,
            )
          : box,
    );
  }
}

/// Cell [index] of a line of [count], clipped halfway across the [gap] to its
/// neighbors so a row of cards never runs over the cell beside it.
Widget _cell(
  BuildContext context,
  int index,
  int count,
  double gap,
  Widget child,
) => count < 2
    ? child
    : ClipRect(
        clipper: LineCellClipper(
          leading: index > 0,
          trailing: index < count - 1,
          room: gap / 2,
          textDirection: Directionality.of(context),
        ),
        child: child,
      );

/// A line of items that scrolls sideways, each [itemWidth] of its width, and
/// keeps the focused item in view.
class _Rail extends StatefulWidget {
  const _Rail({
    required this.gap,
    required this.itemWidth,
    required this.children,
  });

  final double gap;
  final double itemWidth;
  final List<Widget> children;

  @override
  State<_Rail> createState() => _RailState();
}

class _RailState extends State<_Rail> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls only as far as it takes to show all of [item], and only this
  /// rail, so the page around it stays put.
  void _reveal(BuildContext item) {
    final box = item.findRenderObject();
    final viewport = box == null ? null : RenderAbstractViewport.maybeOf(box);
    if (box == null || viewport == null || !_scroll.hasClients) return;
    final position = _scroll.position;
    final leading = viewport.getOffsetToReveal(box, 0).offset;
    final trailing = viewport.getOffsetToReveal(box, 1).offset;
    final target = position.pixels
        .clamp(math.min(leading, trailing), math.max(leading, trailing))
        .clamp(position.minScrollExtent, position.maxScrollExtent)
        .toDouble();
    if (target == position.pixels) return;
    position.animateTo(
      target,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  /// A row of cards in a cell takes a touch drag for itself, so the rest of a
  /// drag past that row's end moves the rail instead of stopping dead.
  bool _handOn(ScrollNotification note) {
    final row = note.metrics;
    if (note.depth == 0 || row.axis != Axis.horizontal || !_scroll.hasClients) {
      return false;
    }
    final double excess;
    if (note is OverscrollNotification && note.dragDetails != null) {
      excess = note.overscroll;
    } else if (note is ScrollUpdateNotification &&
        note.dragDetails != null &&
        row.outOfRange) {
      // Bouncing physics reports updates beyond the edge, not overscroll.
      // Pass only the outward part of this drag, never the spring back.
      final delta = note.scrollDelta ?? 0.0;
      final overflow = row.pixels -
          row.pixels.clamp(row.minScrollExtent, row.maxScrollExtent);
      if (delta * overflow <= 0) return false;
      // Once past the edge the row resists the finger. The rail shouldn't.
      excess = delta.abs() < overflow.abs()
          ? delta.sign * (note.dragDetails!.primaryDelta?.abs() ?? delta.abs())
          : overflow;
    } else {
      return false;
    }
    final position = _scroll.position;
    final forward = row.axisDirection == position.axisDirection;
    final target = (position.pixels + (forward ? excess : -excess))
        .clamp(position.minScrollExtent, position.maxScrollExtent)
        .toDouble();
    if (target != position.pixels) position.jumpTo(target);
    return false;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth * widget.itemWidth;
      return ScrollEdgeArrows(
        controller: _scroll,
        child: NotificationListener<ScrollNotification>(
          onNotification: _handOn,
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < widget.children.length; i++) ...[
                  if (i > 0) SizedBox(width: widget.gap),
                  SizedBox(
                    width: width,
                    child: Builder(
                      builder: (item) => Focus(
                        canRequestFocus: false,
                        skipTraversal: true,
                        onFocusChange: (has) {
                          if (has) _reveal(item);
                        },
                        child: _cell(
                          context,
                          i,
                          widget.children.length,
                          widget.gap,
                          widget.children[i],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// Cuts a cell off [room] past its [leading] and [trailing] edges and leaves
/// the other sides open, so a focused card can still grow a little.
class LineCellClipper extends CustomClipper<Rect> {
  const LineCellClipper({
    required this.leading,
    required this.trailing,
    this.room = 16,
    this.textDirection = TextDirection.ltr,
  });

  final bool leading;
  final bool trailing;
  final double room;
  final TextDirection textDirection;

  @override
  Rect getClip(Size size) {
    const open = 2000.0;
    final start = leading ? -room : -open;
    final end = size.width + (trailing ? room : open);
    return textDirection == TextDirection.ltr
        ? Rect.fromLTRB(start, -size.height, end, size.height * 2)
        : Rect.fromLTRB(
            size.width - end,
            -size.height,
            size.width - start,
            size.height * 2,
          );
  }

  @override
  bool shouldReclip(LineCellClipper oldClipper) =>
      oldClipper.leading != leading ||
      oldClipper.trailing != trailing ||
      oldClipper.room != room ||
      oldClipper.textDirection != textDirection;
}

class _OverlayParentData extends ContainerBoxParentData<RenderBox> {
  bool fill = false;
  bool bleed = false;
  AlignmentGeometry alignment = AlignmentDirectional.topStart;
}

class _OverlaySlot extends ParentDataWidget<_OverlayParentData> {
  const _OverlaySlot({
    required this.fill,
    required this.bleed,
    required this.alignment,
    required super.child,
  });

  final bool fill;
  final bool bleed;
  final AlignmentGeometry alignment;

  @override
  void applyParentData(RenderObject renderObject) {
    final data = renderObject.parentData! as _OverlayParentData;
    if (data.fill == fill &&
        data.bleed == bleed &&
        data.alignment == alignment) {
      return;
    }
    data
      ..fill = fill
      ..bleed = bleed
      ..alignment = alignment;
    renderObject.parent?.markNeedsLayout();
  }

  @override
  Type get debugTypicalAncestorWidgetClass => _OverlayStack;
}

/// Layers its children. It's as tall as its tallest child or [minHeight],
/// so nothing in it is cut off. Each child sits by its own alignment,
/// [padding] and [insets] in from the edges, and fill children take the
/// area inside [insets], or all of it when they bleed, behind or over the
/// rest.
class _OverlayStack extends MultiChildRenderObjectWidget {
  const _OverlayStack({
    required this.minHeight,
    required this.padding,
    required this.insets,
    required super.children,
  });

  final double minHeight;
  final double padding;
  final EdgeInsetsGeometry insets;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderOverlayStack(
    minHeight,
    padding,
    insets,
    Directionality.of(context),
  );

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderOverlayStack renderObject,
  ) {
    renderObject
      ..minHeight = minHeight
      ..padding = padding
      ..insets = insets
      ..textDirection = Directionality.of(context);
  }
}

class _RenderOverlayStack extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _OverlayParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _OverlayParentData> {
  _RenderOverlayStack(
    this._minHeight,
    this._padding,
    this._insets,
    this._textDirection,
  );

  double _minHeight;
  set minHeight(double value) {
    if (value == _minHeight) return;
    _minHeight = value;
    markNeedsLayout();
  }

  double _padding;
  set padding(double value) {
    if (value == _padding) return;
    _padding = value;
    markNeedsLayout();
  }

  EdgeInsetsGeometry _insets;
  set insets(EdgeInsetsGeometry value) {
    if (value == _insets) return;
    _insets = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _OverlayParentData) {
      child.parentData = _OverlayParentData();
    }
  }

  @override
  void performLayout() {
    final insets = _insets.resolve(_textDirection);
    final edge = insets + EdgeInsets.all(_padding);
    final loose = constraints.loosen().deflate(edge);
    var width = constraints.hasBoundedWidth ? constraints.maxWidth : 0.0;
    var height = _minHeight;
    var child = firstChild;
    while (child != null) {
      final data = child.parentData! as _OverlayParentData;
      if (!data.fill) {
        child.layout(loose, parentUsesSize: true);
        width = math.max(width, child.size.width + edge.horizontal);
        height = math.max(height, child.size.height + edge.vertical);
      }
      child = data.nextSibling;
    }
    size = constraints.constrain(Size(width, height));
    final inner = edge.deflateSize(size);
    final clear = insets.deflateSize(size);
    child = firstChild;
    while (child != null) {
      final data = child.parentData! as _OverlayParentData;
      if (data.fill && data.bleed) {
        child.layout(BoxConstraints.tight(size));
        data.offset = Offset.zero;
      } else if (data.fill) {
        child.layout(
          BoxConstraints.tight(
            Size(math.max(0, clear.width), math.max(0, clear.height)),
          ),
        );
        data.offset = insets.topLeft;
      } else {
        data.offset =
            edge.topLeft +
            data.alignment
                .resolve(_textDirection)
                .alongOffset(
                  Size(math.max(0, inner.width), math.max(0, inner.height)) -
                          child.size
                      as Offset,
                );
      }
      child = data.nextSibling;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
