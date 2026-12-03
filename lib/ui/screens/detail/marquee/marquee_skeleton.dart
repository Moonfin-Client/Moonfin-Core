import 'package:flutter/material.dart';

import '../../../widgets/skeleton/skeleton_shimmer.dart';
import '../../../widgets/top_toolbar.dart';

/// Grey stand-ins for the Marquee page while the item loads: tab bar, kicker,
/// logo, info lines, the ticket strip and a row of cards.
class MarqueeSkeleton extends StatelessWidget {
  const MarqueeSkeleton({super.key});

  // ponytail: one rough layout for every size; the states ticket puts each
  // box at its final TV, desktop and phone position.
  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;
    final side = narrow ? 16.0 : 48.0;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        side,
        TopToolbar.baseHeightFor(context) + 8,
        0,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(
            width: narrow ? 272 : 528,
            height: 44,
            borderRadius: BorderRadius.circular(22),
          ),
          const SizedBox(height: 24),
          const SkeletonBox(width: 96, height: 10),
          const SizedBox(height: 10),
          SkeletonBox(
            width: narrow ? 240 : 360,
            height: narrow ? 64 : 96,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 16),
          const SkeletonBox(width: 220, height: 14),
          const SizedBox(height: 8),
          const SkeletonBox(width: 280, height: 12),
          const SizedBox(height: 20),
          SkeletonBox(
            width: narrow ? 368 : 600,
            height: 48,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 24),
          const SkeletonBox(width: 120, height: 16),
          const SizedBox(height: 14),
          Expanded(
            child: OverflowBox(
              alignment: Alignment.topLeft,
              maxWidth: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 20,
                children: [
                  for (var i = 0; i < 6; i++)
                    SkeletonBox(
                      width: narrow ? 200 : 280,
                      height: narrow ? 112 : 158,
                      borderRadius: BorderRadius.circular(8),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
