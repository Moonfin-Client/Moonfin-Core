import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'platform_detection.dart';

/// Padding of at least [horizontal] at each side, widened to the side safe
/// area so a header's controls stay clear of a notch, camera or status column.
/// A TV keeps [horizontal], since Apple TV reports its overscan as side insets.
EdgeInsets safeSidePadding(
  BuildContext context, {
  required double horizontal,
  double top = 0,
  double bottom = 0,
}) {
  final padding = PlatformDetection.isTV
      ? EdgeInsets.zero
      : MediaQuery.paddingOf(context);
  return EdgeInsets.fromLTRB(
    math.max(horizontal, padding.left),
    top,
    math.max(horizontal, padding.right),
    bottom,
  );
}
