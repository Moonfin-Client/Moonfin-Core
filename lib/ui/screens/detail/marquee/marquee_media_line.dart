import 'package:flutter/material.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/detail_track_highlight.dart';
import '../../../../util/media_source_summary.dart';
import '../item_detail_screen.dart';
import 'marquee_layout.dart';
import 'marquee_theme.dart';

/// What Play will play: the audio and subtitle languages it picks, the
/// resolution and the file size. Nothing for an item without a file.
class MarqueeMediaLine extends StatelessWidget {
  final AggregatedItem item;
  final ItemDetailViewModel vm;
  final String? selectedMediaSourceId;
  final MarqueeMetrics metrics;

  /// Whether the resolution shows (the Version badge section).
  final bool showResolution;

  const MarqueeMediaLine({
    super.key,
    required this.item,
    required this.vm,
    required this.selectedMediaSourceId,
    required this.metrics,
    required this.showResolution,
  });

  @override
  Widget build(BuildContext context) {
    final source = selectedMediaSourceForItem(item, selectedMediaSourceId);
    if (source == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final streams = mediaSourceStreams(source);
    final audio = [
      for (final s in streams)
        if (s['Type'] == 'Audio') s,
    ];
    final subtitles = [
      for (final s in streams)
        if (s['Type'] == 'Subtitle') s,
    ];
    final audioIndex = highlightedAudioIndex(
      audioStreams: audio,
      seriesId: item.seriesId,
      originalLanguage: item.originalLanguage,
      selectedIndex: vm.selectedAudioIndex,
    );
    final subtitleIndex = highlightedSubtitleIndex(
      subtitleStreams: subtitles,
      audioStreams: audio,
      seriesId: item.seriesId,
      selectedIndex: vm.selectedSubtitleIndex,
      activeAudioIndex: audioIndex,
    );
    String? language(List<Map<String, dynamic>> list, int? index) {
      final stream = list.where((s) => s['Index'] == index).firstOrNull;
      return stream == null
          ? null
          : streamLanguageLabel(
              stream['Language'] as String?,
              unknown: l10n.unknown,
            );
    }

    final m = metrics;
    final style = TextStyle(
      fontSize: m.infoFont,
      fontWeight: FontWeight.w600,
      color: MarqueeTheme.muted,
    );
    final iconSize = m.infoFont + 3;
    final parts = <Widget>[
      if (language(audio, audioIndex) case final lang?)
        _part(Icons.music_note_outlined, lang, style, iconSize),
      if (language(subtitles, subtitleIndex) case final lang?)
        _part(Icons.subtitles_outlined, lang, style, iconSize),
      if (showResolution)
        if (_resolution(streams) case final res?) Text(res, style: style),
      if (formatMediaSourceSize((source['Size'] as num?)?.toInt() ?? 0)
          case final size?)
        Text(size, style: style),
    ];
    if (parts.isEmpty) return const SizedBox.shrink();
    return Wrap(
      alignment: m.isPhone ? WrapAlignment.center : WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 4,
      children: [
        for (var i = 0; i < parts.length; i++) ...[
          if (i > 0) Text('·', style: style),
          parts[i],
        ],
      ],
    );
  }

  Widget _part(IconData icon, String text, TextStyle style, double size) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      Icon(icon, size: size, color: style.color),
      Text(text, style: style),
    ],
  );

  /// "4K", "1080p", with "HDR" or the HDR kind when the video has one.
  String? _resolution(List<Map<String, dynamic>> streams) {
    final res = resolutionFromStreams(streams);
    if (res == null) return null;
    final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final range = video?['VideoRange']?.toString();
    return range == null || range.isEmpty || range == 'SDR'
        ? res
        : '$res $range';
  }
}
