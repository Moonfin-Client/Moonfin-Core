import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../offline_aware_image.dart';
import 'channel_carousel.dart';
import 'live_tv_recording_icon.dart';

/// The modern strip card: the centred channel grows and lifts while its
/// neighbours recede.
class ModernCarouselCard extends StatelessWidget {
  final ChannelCarouselEntry entry;
  final bool centered;
  final double width;

  const ModernCarouselCard({
    super.key,
    required this.entry,
    required this.centered,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColorScheme.accent;
    final foreground = centered ? Colors.black : Colors.white;
    final dim = TextStyle(
      color: foreground.withValues(alpha: 0.65),
      fontSize: 13,
    );
    const duration = Duration(milliseconds: 220);
    const curve = Curves.easeOutCubic;
    return AnimatedScale(
      scale: centered ? 1 : 0.9,
      duration: duration,
      curve: curve,
      child: AnimatedContainer(
        duration: duration,
        curve: curve,
        width: width,
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(
          color: centered ? Colors.white : const Color(0xCC121826),
          borderRadius: AppRadius.circular(18),
          border: Border.all(
            color: centered ? accent : Colors.white12,
            width: centered ? 2 : 1,
          ),
          boxShadow: [
            if (centered)
              BoxShadow(
                color: accent.withValues(alpha: 0.45),
                blurRadius: 22,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 56,
                  height: 36,
                  child: entry.logoUrl == null
                      ? Icon(Icons.tv, color: foreground)
                      : OfflineAwareImage(
                          imageUrl: entry.logoUrl!,
                          fit: BoxFit.contain,
                          errorWidget: (_, _, _) =>
                              Icon(Icons.tv, color: foreground),
                        ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    [?entry.channelNumber, entry.channelName].join('  '),
                    style: dim,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (entry.isFavorite)
                  Icon(Icons.favorite, size: 14, color: AppColors.red500),
                if (LiveTvRecordingIcon.shows(
                  hasTimer: entry.hasTimer,
                  hasSeriesTimer: entry.hasSeriesTimer,
                ))
                  LiveTvRecordingIcon(
                    hasTimer: entry.hasTimer,
                    hasSeriesTimer: entry.hasSeriesTimer,
                    size: 16,
                  ),
              ],
            ),
            const Spacer(),
            Text(
              entry.programTitle ?? (entry.programLoading ? '…' : ''),
              style: TextStyle(
                color: foreground,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 3),
            Text(
              entry.timeLabel ?? '',
              style: dim,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: entry.isLive ? entry.progress.clamp(0.0, 1.0) : 0,
                minHeight: 4,
                color: accent,
                backgroundColor: foreground.withValues(alpha: 0.14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
