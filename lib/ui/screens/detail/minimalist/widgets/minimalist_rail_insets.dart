import 'package:flutter/widgets.dart';

import '../../../../../util/platform_detection.dart';

/// Gives the episode rail [insets], the page's margin plus the side safe
/// area, to keep inside itself, so it spans the full width and scrolls to the
/// screen's edges. A TV rail sits inside that room instead, where focus keeps
/// its first card at the margin.
class MinimalistRailInsets extends StatelessWidget {
  const MinimalistRailInsets({
    super.key,
    required this.insets,
    required this.child,
  });

  final EdgeInsets insets;
  final Widget child;

  static EdgeInsets of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_RailInsets>()?.insets ??
      EdgeInsets.zero;

  @override
  Widget build(BuildContext context) => PlatformDetection.isTV
      ? Padding(padding: insets, child: child)
      : _RailInsets(insets: insets, child: child);
}

class _RailInsets extends InheritedWidget {
  const _RailInsets({required this.insets, required super.child});

  final EdgeInsets insets;

  @override
  bool updateShouldNotify(_RailInsets oldWidget) => oldWidget.insets != insets;
}
