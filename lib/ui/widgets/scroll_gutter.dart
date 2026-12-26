import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Lays [child] out [left] and [right] in from its sides, and passes touches
/// in those gutters to the child's nearest edge so a drag there still scrolls
/// while a tap there does nothing.
class ScrollGutter extends StatelessWidget {
  const ScrollGutter({
    super.key,
    required this.left,
    required this.right,
    required this.child,
  });

  final double left;
  final double right;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return _GutterHitArea(
      left: left,
      right: right,
      child: MediaQuery.removePadding(
        context: context,
        removeLeft: left > 0,
        removeRight: right > 0,
        child: child,
      ),
    );
  }
}

/// A [SafeArea] whose side insets are a [ScrollGutter], so a drag beside a
/// notch or status column still scrolls [child].
class ScrollGutterSafeArea extends StatelessWidget {
  const ScrollGutterSafeArea({
    super.key,
    this.top = true,
    this.bottom = true,
    required this.child,
  });

  final bool top;
  final bool bottom;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.paddingOf(context);
    return SafeArea(
      left: false,
      right: false,
      top: top,
      bottom: bottom,
      child: ScrollGutter(left: safe.left, right: safe.right, child: child),
    );
  }
}

class _GutterHitArea extends SingleChildRenderObjectWidget {
  const _GutterHitArea({
    required this.left,
    required this.right,
    required super.child,
  });

  final double left;
  final double right;

  @override
  _RenderGutterHitArea createRenderObject(BuildContext context) =>
      _RenderGutterHitArea(left, right);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderGutterHitArea renderObject,
  ) {
    renderObject
      ..left = left
      ..right = right;
  }
}

class _RenderGutterHitArea extends RenderShiftedBox {
  _RenderGutterHitArea(this._left, this._right) : super(null);

  final _longPress = LongPressGestureRecognizer()..onLongPress = () {};
  final _tap = TapGestureRecognizer()..onTap = () {};

  double _left;
  set left(double value) {
    if (value == _left) return;
    _left = value;
    markNeedsLayout();
  }

  double _right;
  set right(double value) {
    if (value == _right) return;
    _right = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    size = constraints.biggest;
    final child = this.child;
    if (child == null) return;
    final width = (size.width - _left - _right).clamp(0.0, size.width);
    child.layout(BoxConstraints.tight(Size(width, size.height)));
    (child.parentData! as BoxParentData).offset = Offset(_left, 0);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      size.contains(position) && hitTestChildren(result, position: position);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final child = this.child;
    if (child == null || child.size.width < 1) return false;
    final offset = (child.parentData! as BoxParentData).offset;
    final left = offset.dx;
    final right = left + child.size.width;
    final inGutter = position.dx < left || position.dx >= right;
    final x = inGutter ? position.dx.clamp(left, right - 1) : position.dx;
    // Ahead of the child's entries, so a tap or long press here goes nowhere.
    if (inGutter) result.add(BoxHitTestEntry(this, position));
    final hit = result.addWithPaintOffset(
      offset: offset,
      position: Offset(x, position.dy),
      hitTest: (result, transformed) =>
          child.hitTest(result, position: transformed),
    );
    return hit || inGutter;
  }

  @override
  void handleEvent(PointerEvent event, BoxHitTestEntry entry) {
    if (event is! PointerDownEvent) return;
    _longPress.addPointer(event);
    _tap.addPointer(event);
  }

  @override
  void dispose() {
    _longPress.dispose();
    _tap.dispose();
    super.dispose();
  }
}
