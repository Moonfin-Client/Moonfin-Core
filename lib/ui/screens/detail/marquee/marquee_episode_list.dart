import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/overview_text.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/offline_aware_image.dart';
import '../nouveau/hero/nouveau_hero.dart' show formatEndTime;

/// A season's episodes as a list, for a phone held upright: the thumbnail
/// plays, the text opens up the whole synopsis, and ⋮ opens the menu.
class MarqueeEpisodeList extends StatelessWidget {
  final List<AggregatedItem> episodes;
  final bool loading;
  final String? Function(AggregatedItem item) imageUrlOf;
  final ValueChanged<AggregatedItem> onPlay;
  final ValueChanged<AggregatedItem> onMore;

  const MarqueeEpisodeList({
    super.key,
    required this.episodes,
    required this.loading,
    required this.imageUrlOf,
    required this.onPlay,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) return const SizedBox(height: 96);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final episode in episodes)
          _MarqueeEpisodeTile(
            key: ValueKey<String>(episode.id),
            episode: episode,
            imageUrl: imageUrlOf(episode),
            onPlay: () => onPlay(episode),
            onMore: () => onMore(episode),
          ),
      ],
    );
  }
}

class _MarqueeEpisodeTile extends StatefulWidget {
  final AggregatedItem episode;
  final String? imageUrl;
  final VoidCallback onPlay;
  final VoidCallback onMore;

  const _MarqueeEpisodeTile({
    super.key,
    required this.episode,
    required this.imageUrl,
    required this.onPlay,
    required this.onMore,
  });

  @override
  State<_MarqueeEpisodeTile> createState() => _MarqueeEpisodeTileState();
}

class _MarqueeEpisodeTileState extends State<_MarqueeEpisodeTile> {
  Duration _left(Duration runtime) {
    final left = runtime - (widget.episode.playbackPosition ?? Duration.zero);
    return left > Duration.zero ? left : runtime;
  }

  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final foreground = AppColorScheme.onSurface;
    final episode = widget.episode;
    final number = episode.indexNumber;
    final runtime = episode.runtime;
    final overview = cleanOverview(episode.overview?.trim());
    final progress = ((episode.playedPercentage ?? 0) / 100).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            button: true,
            label: '${l10n.play} ${episode.name}',
            child: GestureDetector(
              onTap: widget.onPlay,
              child: ClipRRect(
                borderRadius: AppRadius.circular(10),
                child: SizedBox(
                  width: 136,
                  height: 76.5,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (widget.imageUrl != null)
                        OfflineAwareImage(
                          imageUrl: widget.imageUrl!,
                          fit: BoxFit.cover,
                        )
                      else
                        ColoredBox(color: foreground.withValues(alpha: 0.06)),
                      Center(
                        child: Icon(
                          Icons.play_circle_fill_rounded,
                          size: 32,
                          color: foreground.withValues(alpha: 0.92),
                        ),
                      ),
                      if (episode.isPlayed)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Icon(
                            Icons.check_circle_rounded,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      if (progress > 0 && !episode.isPlayed)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 3,
                            backgroundColor: foreground.withValues(alpha: 0.18),
                            color: theme.colorScheme.primary,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: overview.isEmpty
                  ? null
                  : () => setState(() => _expanded = !_expanded),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    number == null ? episode.name : '$number. ${episode.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (runtime != null && runtime > Duration.zero) ...[
                    const SizedBox(height: 2),
                    Text(
                      // Part way through, it ends when what is left does.
                      '${formatRuntimeShort(runtime)} · ${l10n.endsAt(
                        formatEndTime(context, _left(runtime)),
                      )}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: foreground.withValues(alpha: 0.62),
                      ),
                    ),
                  ],
                  if (overview.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topLeft,
                      child: Text(
                        overview,
                        maxLines: _expanded ? null : 2,
                        overflow: _expanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: foreground.withValues(alpha: 0.74),
                          height: 1.38,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.more,
            onPressed: widget.onMore,
            icon: Icon(
              Icons.more_vert_rounded,
              color: foreground.withValues(alpha: 0.82),
            ),
          ),
        ],
      ),
    );
  }
}
