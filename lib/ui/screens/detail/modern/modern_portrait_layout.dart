import 'package:flutter/material.dart';

import '../../../widgets/bottom_nav/bottom_navbar.dart';
import '../detail_layout_metrics.dart';
import '../detail_hold.dart';
import '../detail_selection.dart';

/// Arranges the Modern detail pieces for portrait phones and tablets: a
/// full-bleed backdrop fading into the content, then a vertical stack of hero,
/// Up Next, tabs and the active tab content. Pure arrangement, with all of the
/// pieces built by the host, which leaves [tabBar] out when there are no tabs.
class ModernPortraitLayout extends StatelessWidget {
  /// As in the landscape layout.
  final UnderSelectionBar underBar;
  final double barBottom;
  final Widget backdrop;
  final Widget hero;
  final Widget? upNext;
  final Widget? tabBar;
  final Widget tabContent;
  final double topInset;
  final ScrollController? scrollController;

  const ModernPortraitLayout({
    super.key,
    this.underBar = noSelectionBar,
    this.barBottom = 0,
    required this.backdrop,
    required this.hero,
    required this.tabBar,
    required this.tabContent,
    required this.topInset,
    this.upNext,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        backdrop,
        DetailHold(
          child: underBar(
            topInset: barBottom,
            page: (_) => SafeArea(
              top: barBottom == 0,
              bottom: false,
              child: SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.only(bottom: bottomContentInset(context)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height:
                          detailPortraitBackdropGap(size, topInset) +
                          (barBottom > 0
                              ? MediaQuery.paddingOf(context).top - barBottom
                              : 0),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: hero,
                    ),
                    if (upNext != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                        child: upNext!,
                      ),
                    const SizedBox(height: 24),
                    if (tabBar != null) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: tabBar,
                      ),
                      const SizedBox(height: 12),
                    ],
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: tabContent,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
