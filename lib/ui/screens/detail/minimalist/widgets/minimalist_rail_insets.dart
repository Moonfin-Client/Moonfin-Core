import 'package:flutter/widgets.dart';

/// The room either side of the episode rail: the page's margin plus the side
/// safe area. The rail spans the full width and keeps its cards inside this.
class MinimalistRailInsets extends InheritedWidget {
  const MinimalistRailInsets({
    super.key,
    required this.insets,
    required super.child,
  });

  final EdgeInsets insets;

  static EdgeInsets of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<MinimalistRailInsets>()
          ?.insets ??
      EdgeInsets.zero;

  @override
  bool updateShouldNotify(MinimalistRailInsets oldWidget) =>
      oldWidget.insets != insets;
}
