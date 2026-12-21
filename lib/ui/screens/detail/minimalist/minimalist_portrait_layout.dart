import 'package:flutter/material.dart';

import '../../../../util/platform_detection.dart';
import '../../../../util/safe_scroll_padding.dart';
import '../../../widgets/bottom_nav/bottom_navbar.dart';
import 'widgets/minimalist_rail_insets.dart';

/// Phone and tablet: the artwork runs edge to edge and the content is anchored
/// to the bottom over it, the way a modern detail screen reads.
class MinimalistPortraitLayout extends StatelessWidget {
  final Widget branding;
  final Widget actions;

  final Widget? ratings;
  final Widget? episodes;

  /// Phone rather than tablet. Tablets have the height for more breathing
  /// room, so only the narrow case tightens up.
  final bool compact;

  const MinimalistPortraitLayout({
    super.key,
    required this.branding,
    required this.actions,
    this.ratings,
    this.episodes,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final gap = compact ? 20.0 : 28.0;
    final sides = withSafeSides(
      context,
      EdgeInsets.symmetric(horizontal: compact ? 20 : 36),
    );
    // Off TV the episode rail runs to the screen's edges, so it takes the
    // sides as its own padding rather than sitting inside them.
    return SafeArea(
      bottom: false,
      left: PlatformDetection.isTV,
      right: PlatformDetection.isTV,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          0,
          24,
          0,
          (compact ? 24 : 36) + bottomContentInset(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Padding(
              padding: sides,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  branding,
                  if (ratings != null) ...[
                    SizedBox(height: compact ? 10 : 14),
                    ratings!,
                  ],
                  SizedBox(height: gap),
                  actions,
                ],
              ),
            ),
            if (episodes != null) ...[
              SizedBox(height: gap),
              MinimalistRailInsets(insets: sides, child: episodes!),
            ],
          ],
        ),
      ),
    );
  }
}
