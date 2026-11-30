import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// Where [NouveauHero] puts its [NouveauTrackSummary].
enum NouveauTrackSummaryPlace {
  /// At the end of the action buttons.
  afterActions,

  /// In place of the technical badges, under the ratings.
  withMetadata,

  /// On its own line under the action buttons.
  underActions,
}

/// One line of what will play: the audio and subtitle tracks picked, then the
/// resolution and the file size. Quiet text beside the action buttons, since
/// the buttons are what change it.
class NouveauTrackSummary extends StatelessWidget {
  final String? audio;
  final String? subtitles;
  final String? resolution;
  final String? size;
  final double scale;

  const NouveauTrackSummary({
    super.key,
    this.audio,
    this.subtitles,
    this.resolution,
    this.size,
    this.scale = 1,
  });

  bool get isEmpty =>
      audio == null && subtitles == null && resolution == null && size == null;

  @override
  Widget build(BuildContext context) {
    final color = AppColorScheme.onSurface.withValues(alpha: 0.72);
    final style = TextStyle(
      color: color,
      fontSize: (15.0 * scale).clamp(14.0, 16.0),
      fontWeight: FontWeight.w600,
      height: 1,
    );
    final iconSize = (18.0 * scale).clamp(16.0, 19.0);

    InlineSpan icon(IconData icon) => WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          end: (6.0 * scale).clamp(5.0, 7.0),
        ),
        child: Icon(icon, size: iconSize, color: color),
      ),
    );

    final entries = <List<InlineSpan>>[
      if (audio case final audio?) [icon(Icons.audiotrack), TextSpan(text: audio)],
      if (subtitles case final subtitles?)
        [icon(Icons.subtitles), TextSpan(text: subtitles)],
      if (resolution case final resolution?) [TextSpan(text: resolution)],
      if (size case final size?) [TextSpan(text: size)],
    ];

    // One line that loses its end when the row runs out of room.
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const TextSpan(text: '   ·   '),
            ...entries[i],
          ],
        ],
      ),
      style: style,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
    );
  }
}
