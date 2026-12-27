import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../../data/models/aggregated_item.dart';
import '../../../../../util/focus/input_mode_tracker.dart';
import '../../../../../util/playback_time_label.dart';
import '../../../../widgets/media_badge.dart';
import '../../../../widgets/offline_aware_image.dart';

/// One episode in the Minimalist rail: the still with its number, the title,
/// and when the style wants them, the runtime, progress and description.
///
/// The number sits on the artwork rather than in front of the title, so a
/// child who can't read the title still has something to count along.
class MinimalistEpisodeCard extends StatefulWidget {
  // The rail reserves the room the title needs before the card is built, so
  // both sides read these rather than each writing the numbers out.
  static const double titleGap = 8;
  static const double titleLineHeight = 1.25;
  static const int titleMaxLines = 2;

  /// The face steps down on a card too narrow to carry the larger one.
  static double titleFontSize(double width) => width >= 240 ? 18 : 15;

  static const double descriptionGap = 4;
  static const double descriptionLineHeight = 1.35;
  static const int descriptionMaxLines = 2;

  static double descriptionFontSize(double width) => width >= 240 ? 14 : 13;

  /// The room the rail keeps under the still, at the faces a card [width]
  /// wide draws.
  static double textHeight(
    TextScaler scaler,
    double width, {
    required bool description,
  }) {
    final title = scaler.scale(titleFontSize(width)) * titleLineHeight;
    final body =
        scaler.scale(descriptionFontSize(width)) * descriptionLineHeight;
    return titleGap +
        title * titleMaxLines +
        (description ? descriptionGap + body * descriptionMaxLines : 0);
  }

  final AggregatedItem episode;
  final String? imageUrl;
  final double width;
  final bool isFocused;
  final bool isCurrent;

  /// The description under the title, or null for none. The rail decides,
  /// from the viewer's Hide Description setting, so every card keeps the same
  /// room.
  final String? description;

  /// Whether the still carries the runtime and the progress bar.
  final bool showDetails;

  /// A mark in the still's top corner, such as a Seerr season's status.
  final Widget? badge;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const MinimalistEpisodeCard({
    super.key,
    required this.episode,
    required this.imageUrl,
    required this.width,
    this.isFocused = false,
    this.isCurrent = false,
    this.description,
    this.showDetails = false,
    this.badge,
    this.onTap,
    this.onLongPress,
  });

  @override
  State<MinimalistEpisodeCard> createState() => _MinimalistEpisodeCardState();
}

class _MinimalistEpisodeCardState extends State<MinimalistEpisodeCard> {
  bool _hovered = false;

  bool get _highlighted =>
      widget.isFocused ||
      (_hovered && InputModeTracker.of(context) == InputMode.pointer);

  @override
  Widget build(BuildContext context) {
    final thumbHeight = widget.width * 9 / 16;
    final episode = widget.episode;
    // "3-4" for a multi-episode file
    final number = episode.episodeNumberText;
    final runtime = widget.showDetails ? episode.runtime : null;
    final played = widget.showDetails ? episode.playedPercentage ?? 0 : 0.0;
    final description = widget.description ?? '';
    // The rail sits straight on the artwork, with no scrim under it, so the
    // text carries its own separation.
    const shadows = [
      Shadow(blurRadius: 8, color: Color(0xEB000000)),
      Shadow(blurRadius: 3, color: Color(0xD9000000)),
    ];

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: SizedBox(
          width: widget.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // The border is painted over the artwork rather than around it.
              // Drawn around, it would make the focused card wider than its
              // neighbours and knock the rail's scrolling out of step.
              SizedBox(
                width: widget.width,
                height: thumbHeight,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  curve: Curves.easeOutCubic,
                  foregroundDecoration: BoxDecoration(
                    borderRadius: AppRadius.circular(14),
                    border: Border.all(
                      color: _highlighted
                          ? AppColorScheme.onSurface
                          : Colors.transparent,
                      width: 3,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: AppRadius.circular(14),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _buildImage(),
                        if (widget.isCurrent && !_highlighted)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: IgnorePointer(
                              child: Container(
                                height: 3,
                                color: AppColorScheme.edgeGlow
                                    ? AppColorScheme.accentSecondary
                                    : AppColorScheme.accent,
                              ),
                            ),
                          ),
                        if (number != null)
                          Positioned(
                            left: 8,
                            bottom: 8,
                            child: _StillBadge(label: number, fontSize: 17),
                          ),
                        if (runtime != null && runtime > Duration.zero)
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: _StillBadge(
                              label: formatRuntimeShort(runtime),
                              fontSize: 13,
                            ),
                          ),
                        if (episode.isPlayed)
                          const Positioned(
                            right: 8,
                            top: 8,
                            child: MediaWatchedBadge(size: 22),
                          )
                        else if (widget.badge case final badge?)
                          Positioned(right: 8, top: 8, child: badge),
                        if (!episode.isPlayed && played > 0 && played.isFinite)
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: LinearProgressIndicator(
                              value: (played / 100).clamp(0.0, 1.0),
                              minHeight: 4,
                              backgroundColor: AppColors.black.withValues(
                                alpha: 0.45,
                              ),
                              color: AppColorScheme.accent,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: MinimalistEpisodeCard.titleGap),
              // The rail reserves two lines at the font's nominal height, and
              // a two line title can lay out a pixel taller than that.
              Flexible(
                child: Text(
                  episode.name,
                  maxLines: MinimalistEpisodeCard.titleMaxLines,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: MinimalistEpisodeCard.titleFontSize(widget.width),
                    height: MinimalistEpisodeCard.titleLineHeight,
                    shadows: shadows,
                  ),
                ),
              ),
              if (description.isNotEmpty) ...[
                const SizedBox(height: MinimalistEpisodeCard.descriptionGap),
                Flexible(
                  child: Text(
                    description,
                    maxLines: MinimalistEpisodeCard.descriptionMaxLines,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.75),
                      fontSize: MinimalistEpisodeCard.descriptionFontSize(
                        widget.width,
                      ),
                      height: MinimalistEpisodeCard.descriptionLineHeight,
                      shadows: shadows,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    final url = widget.imageUrl;
    if (url == null || url.isEmpty) return _placeholder();
    return OfflineAwareImage(
      imageUrl: url,
      fit: BoxFit.cover,
      placeholder: (_, _) => _placeholder(),
      errorWidget: (_, _, _) => _placeholder(),
    );
  }

  /// A flat tile rather than a stretched poster. A special with no still of
  /// its own should read as artwork that's missing, not as the wrong shape.
  Widget _placeholder() => ColoredBox(
    color: AppColorScheme.surfaceVariant,
    child: Center(
      child: Icon(
        Icons.movie_outlined,
        size: 28,
        color: AppColorScheme.onSurface.withValues(alpha: 0.35),
      ),
    ),
  );
}

class _StillBadge extends StatelessWidget {
  final String label;
  final double fontSize;

  const _StillBadge({required this.label, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 1),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.78),
        borderRadius: AppRadius.circular(14),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: AppColorScheme.onSurface,
          fontWeight: FontWeight.w700,
          fontSize: fontSize,
        ),
      ),
    );
  }
}
