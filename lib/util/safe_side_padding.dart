import 'package:flutter/widgets.dart';

import 'platform_detection.dart';

/// [padding] plus the side safe area, for a scroll view that spans the full
/// width: its content clears a notch or status column, and a drag beside it
/// still scrolls. A TV keeps [padding] as it is.
EdgeInsets withSafeSides(BuildContext context, EdgeInsets padding) {
  if (PlatformDetection.isTV) return padding;
  final safe = MediaQuery.paddingOf(context);
  return padding.copyWith(
    left: padding.left + safe.left,
    right: padding.right + safe.right,
  );
}
