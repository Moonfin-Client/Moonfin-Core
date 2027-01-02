import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/media_badge.dart';
import '../../../widgets/offline_aware_image.dart';

/// Cinema's episode face. Loading, ordering and actions belong to the caller.
class CinemaEpisodeRow extends StatelessWidget {
  const CinemaEpisodeRow({
    super.key,
    required this.episode,
    required this.imageUrl,
    required this.onTap,
    this.onLongPress,
    this.focusNode,
    this.onKeyEvent,
    this.onFocusChange,
    this.description,
    this.current = false,
    this.externalIsFocused,
  });

  final AggregatedItem episode;
  final String? imageUrl;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final FocusNode? focusNode;
  final KeyEventResult Function(FocusNode, KeyEvent)? onKeyEvent;
  final ValueChanged<bool>? onFocusChange;
  final String? description;
  final bool current;
  final bool? externalIsFocused;

  /// Space for two title lines, runtime and two description lines at user scale.
  static double height(BuildContext context, double width) {
    final text = MediaQuery.textScalerOf(context);
    final still = width < 464 ? 104.0 : 180.0;
    return 24 + (still * 9 / 16 > text.scale(112)
        ? still * 9 / 16
        : text.scale(112));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = episode.playedPercentage;
    final runtime = episode.runtime;
    final number = episode.episodeNumberText;
    final radius = BorderRadius.circular(10);
    return Focus(
      canRequestFocus: false,
      onKeyEvent: onKeyEvent,
      child: Material(
        color: current ? AppColorScheme.surfaceVariant : AppColorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: (current || externalIsFocused == true)
                ? AppColorScheme.accent.withValues(alpha: 0.6)
                : AppColorScheme.onSurface.withValues(alpha: 0.08),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          focusNode: focusNode,
          canRequestFocus: externalIsFocused == null,
          onTap: onTap,
          onLongPress: onLongPress,
          onSecondaryTap: onLongPress,
          onFocusChange: (focused) {
            onFocusChange?.call(focused);
            if (focused) {
              Scrollable.ensureVisible(
                context,
                alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
                duration: Duration.zero,
              );
            }
          },
          focusColor: AppColorScheme.accent.withValues(alpha: 0.18),
          hoverColor: AppColorScheme.accent.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: LayoutBuilder(builder: (context, constraints) {
              final stillWidth = constraints.maxWidth < 440 ? 104.0 : 180.0;
              final url = imageUrl;
              final placeholder = ColoredBox(
                color: AppColorScheme.surfaceVariant,
                child: const Center(child: Icon(Icons.movie_outlined)),
              );
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: stillWidth,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Stack(fit: StackFit.expand, children: [
                          if (url == null || url.isEmpty)
                            placeholder
                          else
                            OfflineAwareImage(
                              imageUrl: url,
                              fit: BoxFit.cover,
                              placeholder: (_, _) => placeholder,
                              errorWidget: (_, _, _) => placeholder,
                            ),
                          if (episode.isPlayed)
                            const Positioned(
                              top: 4,
                              right: 4,
                              child: MediaWatchedBadge(size: 20),
                            )
                          else if (progress != null && progress.isFinite && progress > 0)
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: LinearProgressIndicator(
                                value: (progress / 100).clamp(0.0, 1.0),
                                minHeight: 3,
                                color: AppColorScheme.accent,
                                backgroundColor: Colors.black54,
                              ),
                            ),
                        ]),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          [if (number != null) number, episode.name].join(' · '),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        if (runtime != null && runtime > Duration.zero) ...[
                          const SizedBox(height: 4),
                          Text(formatRuntimeShort(runtime), style: theme.textTheme.bodySmall),
                        ],
                        if (description case final text? when text.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Text(
                            text,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: AppColorScheme.onSurface.withValues(alpha: 0.65),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}
