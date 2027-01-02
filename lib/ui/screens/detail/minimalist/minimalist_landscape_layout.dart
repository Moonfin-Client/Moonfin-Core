import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../util/platform_detection.dart';
import '../../../../util/safe_side_padding.dart';
import '../../../widgets/bottom_nav/bottom_navbar.dart';
import 'widgets/minimalist_rail_insets.dart';

/// TV and desktop: the title and buttons sit low on the left over the artwork,
/// with the episodes along the bottom. Nothing competes with them for the
/// upper half, which is where the picture is. A phone held sideways is too
/// short for all of it, so there the page scrolls.
class MinimalistLandscapeLayout extends StatelessWidget {
  /// The share of the column the episodes may take.
  ///
  /// The title and the buttons are the fixed part and the rail is what gives,
  /// so the rail gets a ceiling rather than what it likes. Without one it
  /// grows past the room below and the page has to scroll.
  static const double _kEpisodesShare = 0.46;

  /// Below this the designed gaps are a real share of the screen, so they
  /// tighten along with everything else.
  static const double _kShortCanvas = 640;

  static const double _kAsideGap = 48;

  /// Built knowing whether the [aside] leaves the column beside it too narrow
  /// for a row of buttons.
  final Widget Function({required bool narrow}) branding;
  final Widget actions;

  /// Whether [actions] stay in one row at a width.
  final bool Function(double width) actionsFit;

  final Widget? ratings;

  /// Built against the height it's allowed, which the layout only knows once
  /// it has its own constraints.
  final Widget Function(double maxHeight)? episodes;

  /// Sits opposite the title, in the space the artwork was using. An episode
  /// puts its own still here, since the backdrop behind is the whole show and
  /// says nothing about which part of it you're on.
  final Widget? aside;
  final double asideWidth;

  const MinimalistLandscapeLayout({
    super.key,
    required this.branding,
    required this.actions,
    required this.actionsFit,
    this.ratings,
    this.episodes,
    this.aside,
    this.asideWidth = 0,
  });

  @override
  Widget build(BuildContext context) {
    // Off TV the sides carry the safe area, so the rail can reach the edges.
    return SafeArea(
      bottom: false,
      left: PlatformDetection.isTV,
      right: PlatformDetection.isTV,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bottomInset = bottomContentInset(context);
          final short =
              constraints.hasBoundedHeight &&
              constraints.maxHeight - bottomInset < _kShortCanvas;
          final brandingToActions = short ? 16.0 : 26.0;
          final contentToEpisodes = short ? 20.0 : 34.0;
          final padding = EdgeInsets.only(
            top: short ? 24 : 40,
            bottom: 44 + bottomInset,
          );
          final sides = withSafeSides(
            context,
            const EdgeInsets.symmetric(horizontal: 56),
          );

          // An unbounded column carries its infinity through, which the rail
          // reads as no ceiling at all.
          final column = constraints.hasBoundedHeight
              ? constraints.maxHeight - padding.vertical
              : double.infinity;
          final episodesBox = episodes?.call(
            (column - contentToEpisodes) * _kEpisodesShare,
          );

          const measure = BoxConstraints(maxWidth: 760);
          // The buttons go under the aside rather than wrap beside it.
          final narrow =
              aside != null &&
              !PlatformDetection.isTV &&
              !actionsFit(
                math.min(
                  measure.maxWidth,
                  constraints.maxWidth -
                      sides.horizontal -
                      _kAsideGap -
                      asideWidth,
                ),
              );

          final heading = [
            ConstrainedBox(
              constraints: measure,
              child: branding(narrow: narrow),
            ),
            if (ratings != null) ...[
              SizedBox(height: short ? 10 : 14),
              ratings!,
            ],
          ];
          final buttons = [
            SizedBox(height: brandingToActions),
            ConstrainedBox(constraints: measure, child: actions),
          ];

          return SingleChildScrollView(
            clipBehavior: Clip.none,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: padding,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: sides,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ...heading,
                                    if (!narrow) ...buttons,
                                  ],
                                ),
                              ),
                              if (aside != null) ...[
                                const SizedBox(width: _kAsideGap),
                                aside!,
                              ],
                            ],
                          ),
                          if (narrow) ...buttons,
                        ],
                      ),
                    ),
                    if (episodesBox != null) ...[
                      SizedBox(height: contentToEpisodes),
                      MinimalistRailInsets(insets: sides, child: episodesBox),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
